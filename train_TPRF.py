import os
import torch
import argparse
import numpy as np
from timeit import default_timer as timer
import pytorch_lightning as pl
import faiss
from tqdm import tqdm
from pytorch_lightning import Trainer
from torch.utils.data import Dataset, DataLoader
from model import Vector_PRF_Lightning_CLS_SIM, Vector_SIM_PRF
from pytorch_lightning.loggers import WandbLogger


class Training_Dataset(Dataset):
    def __init__(self, doc_query_pair_path):
        passages = []
        queries = []
        qids = []

        # i = 0

        total_size = sum(1 for _ in open(doc_query_pair_path))
        with open(doc_query_pair_path, 'r') as file_in:
            for line in tqdm(file_in, total=total_size, desc=f'Load Train File: '):
                [qid, query, _, passage] = line.strip().split('\t')
                passage_embedding_str = passage.strip().split(',')
                query_embedding_str = query.strip().split(',')
                passage_embeddings = [float(p) for p in passage_embedding_str]
                query_embeddings = [float(q) for q in query_embedding_str]
                passages.append(passage_embeddings)
                queries.append(query_embeddings)
                qids.append(int(qid))

                # i+=1
                # if i ==20000:
                #     break

        # target.shape = (532751, 768)
        # data.shape = (532751, 768)
        self.target = passages
        self.data = queries
        self.qids = qids

    # return:
    # data.shape = (6, 768)
    # target.shape = (1, 768)
    def __getitem__(self, index):
        return self.qids[index], self.data[index], self.target[index]

    def __len__(self):
        return len(self.data)


def collate_function(batch):
    all_batch_data = []
    all_negative_pass = []
    qids = []
    query_embeddings = []
    target = []

    for b_qids, b_query_embeddings, b_target in batch:
        qids.append(b_qids)
        query_embeddings.append(b_query_embeddings)
        target.append(b_target)

    pids, returned_passage_embeddings = get_retrieved_passage_embeddings(qids, RES, INDEX)

    for index, returned_passage_embedding in enumerate(returned_passage_embeddings):
        qid = qids[index]
        pids_in_batch = pids[index]
        rel_pids = qrels_dict[int(qid)]
        ind_dict = dict((int(k), i) for i, k in enumerate(pids_in_batch))
        inter = set(ind_dict).intersection(rel_pids)
        rel_indices = [ind_dict[x] for x in inter]

        rel_indices_after_top = []
        for y in rel_indices:
            if y > args.range_start - 1:
                rel_indices_after_top.append(y)

        for rel_index in rel_indices_after_top:
            returned_passage_embedding = np.delete(returned_passage_embedding, (rel_index), axis=0)

        top = returned_passage_embedding[:args.top]
        extra_hard_negative = returned_passage_embedding[args.top: args.top + args.extra_hard]
        except_top = returned_passage_embedding[args.range_start:]
        idx = np.random.choice(except_top.shape[0], size=args.random, replace=False)
        selected_passage_embeddings = np.concatenate((np.array(except_top[idx, :]), np.array(extra_hard_negative)), axis=0)
        query_embedding = query_embeddings[index]
        per_training_data = np.vstack((np.array(query_embedding), top)).astype('float32')
        all_batch_data.append(per_training_data)
        all_negative_pass.append(selected_passage_embeddings)

    # make (batch size, seq len, emb len) to (seq, batch, emb) from (512, 6, 768) -> (6, 512, 768)
    new_all_batch_data = []
    for indd in range(0, args.top + 1):
        all_batch_data = np.array(all_batch_data)
        new_all_batch_data.append(all_batch_data[:, indd])

    all_negative_pass = np.array(all_negative_pass).astype('float32')
    stacked_all_negative_embeddings = all_negative_pass.reshape(-1, 768)
    all_negative_pass = torch.tensor(stacked_all_negative_embeddings, dtype=torch.float32)

    new_all_batch_data = torch.tensor(np.array(new_all_batch_data), dtype=torch.float32)

    return query_embeddings, np.array(target), new_all_batch_data, all_negative_pass


class CheckpointEveryEpoch(pl.Callback):
    """
    Save a checkpoint every N steps, instead of Lightning's default that checkpoints
    based on validation loss.
    """

    def __init__(
            self,
            start_epoc,
            file_path,
    ):
        self.start_epoc = start_epoc
        self.file_path = file_path

    def on_epoch_end(self, trainer: pl.Trainer, _):
        """ Check if we should save a checkpoint after every train epoch """
        epoch = trainer.current_epoch
        if (epoch >= self.start_epoc and (epoch + 1) % args.save_every == 0) or epoch == 0:
            if args.auto_lr:
                ckpt_path = f"{self.file_path}/sim_model_auto_lr_top{args.top}_random{args.random}_{args.range_start}-{args.range_end}_extrahard{args.extra_hard}_e{epoch}.ckpt"
            else:
                ckpt_path = f"{self.file_path}/sim_model_fixed_lr{args.lr}_top{args.top}_random{args.random}_{args.range_start}-{args.range_end}_extrahard{args.extra_hard}_e{epoch}.ckpt"
            trainer.save_checkpoint(ckpt_path)


def get_retrieved_passage_embeddings(qids, res, index):
    returned_pids = []
    returned_passage_embeddings = []
    k = args.range_end
    for qid in qids:
        all_pids = res[int(qid)]
        topk_pids = all_pids[:k]
        returned_pids.append(np.array(topk_pids))
        temp_passage_embeddings = []
        for p in topk_pids:
            temp_passage_embeddings.append(index[int(p)])
        returned_passage_embeddings.append(np.array(temp_passage_embeddings))
    return np.array(returned_pids), np.array(returned_passage_embeddings)


def read_res_file(train_run_file_path):
    res = dict()
    total = sum(1 for _ in open(train_run_file_path))
    for line in tqdm(open(train_run_file_path), total=total, desc='Load Run File'):
        qid, _, pid, _, _, _ = line.strip().split()
        if int(qid) not in res:
            res[int(qid)] = [int(pid)]
        else:
            res[int(qid)].append(int(pid))
    return res


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Configure')
    # File Location Parameters
    # parser.add_argument("--tb_log_path", type=str, default='./logs/repbert/sim_model_direct_loss', help='Path to Store TensorBoard Log Files')
    parser.add_argument("--base_npy_index_path", type=str, default='./data/trec_deep_2019/index/ANCE_FlatIP_collection.npy')
    parser.add_argument("--train_run_file_path", type=str, default='./data/msmarco_passage/train/ance/train_query_judged_ance_top1000.res')
    parser.add_argument("--checkpoint_path", default='./training/ance/sim_model_direct_loss', type=str, help='Path to Store Model Checkpoint File')
    parser.add_argument("--doc_query_pair_path", type=str, default='./data/msmarco_passage/train/ance/doc_query_pairs.train.embeddings.with_qids_pids.tsv', help='The Doc Query Pair Embedding File Path')
    parser.add_argument("--qrels_file_path", type=str, default='./data/msmarco_passage/qrels/qrels.train.tsv', help='The Qrels File Path For Training')
    parser.add_argument("--search_with_gpu", action="store_true", default=False, help="Use GPU to search or not")
    parser.add_argument("--gpu_id", default=1, type=int, help="Faiss GPU ID")
    parser.add_argument("--top", type=int, default=3, help='Pick a Number of k Top Results as PRF-k')
    parser.add_argument("--extra_hard", type=int, default=0)
    parser.add_argument("--random", type=int, default=20, help='Choose Random Number of Results as Hard Negative')
    parser.add_argument("--range_start", type=int, default=10, help='Choose Hard Negative Between This Start and Range End')
    parser.add_argument("--range_end", type=int, default=200, help='Choose Hard Negative Between 0 and Range End')
    # Training Parameters
    parser.add_argument("--loss_type", type=str, default='direct', help='Choose Loss Type: bidirectional, direct, reverse')
    parser.add_argument("--batch_size", type=int, default=256)
    parser.add_argument("--num_workers", type=int, default=10, help='Dataloader Worker Number')
    parser.add_argument("--epoch", type=int, default=10, help='Training Epoch')
    parser.add_argument("--save_every", type=int, default=1, help='Save ckpt every k epoch.')
    parser.add_argument("--gpus", type=int, default=1)
    parser.add_argument("--lr", type=float, default=1e-5)
    parser.add_argument("--auto_lr", action="store_true", default=False, help="Use Auto Learning Rate")
    # Model Parameters
    parser.add_argument("--ninp", type=int, default=768)
    parser.add_argument("--nhead", type=int, default=6)
    parser.add_argument("--nhid", type=int, default=1024)
    parser.add_argument("--nlayers", type=int, default=8)
    parser.add_argument("--dropout", type=float, default=0.2)
    args = parser.parse_args()

    options = vars(args)
    print('-----------------------------------------')
    print('Configurations:')
    for k, v in options.items():
        print(f'{k}: {v}')
    print('-----------------------------------------')
    print('Creating Searcher...')
    start = timer()
    index = faiss.read_index(args.base_npy_index_path)
    index = faiss.vector_to_array(index.xb)
    INDEX = index.reshape(-1, 768)
    end = timer()
    print(f'Searcher Created Took: {end - start} Seconds')
    print('------------------------------------------------------')

    if 'repbert' in args.base_npy_index_path.lower():
        MODEL = 'repbert'
    elif 'ance' in args.base_npy_index_path.lower():
        MODEL = 'ance'
    elif 'tct' in args.base_npy_index_path.lower():
        MODEL = 'tctv2_hn+'
    elif 'distilbert' in args.base_npy_index_path.lower():
        MODEL = 'distilbert_balanced'
    else:
        raise NotImplementedError()

    if args.auto_lr:
        logger_name = f'sim_model_{MODEL}_base_top{args.top}_{MODEL}_random{args.random}_{args.range_start}-{args.range_end}_extrahard{args.extra_hard}_{args.loss_type}_loss_auto_lr_bs{args.batch_size}_ninp{args.ninp}_nhead{args.nhead}_nhid{args.nhid}_nlayer{args.nlayers}_dropout{args.dropout}_epoch{args.epoch}'
    else:
        logger_name = f'sim_model_{MODEL}_base_top{args.top}_{MODEL}_random{args.random}_{args.range_start}-{args.range_end}_extrahard{args.extra_hard}_{args.loss_type}_loss_fixed_lr{args.lr}_bs{args.batch_size}_ninp{args.ninp}_nhead{args.nhead}_nhid{args.nhid}_nlayer{args.nlayers}_dropout{args.dropout}_epoch{args.epoch}'

    if args.auto_lr:
        args.checkpoint_path = f'{args.checkpoint_path}/ninp{args.ninp}_nhead{args.nhead}_nhid{args.nhid}_nlayer{args.nlayers}_dropout{args.dropout}_auto_lr/{MODEL}_top{args.top}_{MODEL}_random{args.random}_{args.range_start}-{args.range_end}_extrahard{args.extra_hard}_epoch{args.epoch}'
    else:
        args.checkpoint_path = f'{args.checkpoint_path}/ninp{args.ninp}_nhead{args.nhead}_nhid{args.nhid}_nlayer{args.nlayers}_dropout{args.dropout}_lr{args.lr}/{MODEL}_top{args.top}_{MODEL}_random{args.random}_{args.range_start}-{args.range_end}_extrahard{args.extra_hard}_epoch{args.epoch}'

    if not os.path.exists(args.checkpoint_path):
        os.makedirs(args.checkpoint_path)

    wandb_logger = WandbLogger(project="TPRF", name=logger_name)

    RES = read_res_file(args.train_run_file_path)

    qrels_dict = {}
    with open(args.qrels_file_path, 'r') as qrels_in:
        for qrels_line in qrels_in:
            [qid, _, docid, _] = qrels_line.strip().split('\t')
            if int(qid) not in qrels_dict:
                qrels_dict[int(qid)] = [docid]
            else:
                qrels_dict[int(qid)].append(docid)

    model = Vector_SIM_PRF(ninp=args.ninp, nhead=args.nhead, nhid=args.nhid, nlayers=args.nlayers, dropout=args.dropout)
    lightning_model = Vector_PRF_Lightning_CLS_SIM(model, args.loss_type, args.lr)
    # tb_logger = pl_loggers.TensorBoardLogger(args.tb_log_path, name=logger_name)
    dataset = Training_Dataset(doc_query_pair_path=args.doc_query_pair_path)
    loader = DataLoader(dataset, batch_size=args.batch_size, num_workers=args.num_workers, drop_last=True, shuffle=True, pin_memory=True, collate_fn=collate_function)
    trainer = Trainer(max_epochs=args.epoch, gpus=args.gpus, checkpoint_callback=True, callbacks=[CheckpointEveryEpoch(0, args.checkpoint_path)], logger=wandb_logger, log_every_n_steps=10)
    if args.auto_lr:
        lr_finder = trainer.tuner.lr_find(lightning_model, loader)
        suggested_lr = lr_finder.suggestion()
        lightning_model.hparams.lr = suggested_lr
    trainer.fit(lightning_model, loader)
