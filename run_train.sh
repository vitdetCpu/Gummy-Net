MODEL_PATH="/home/cosmos15/SimpleClick/models/iter_mask/plainvit_base448_cocolvis_itermask.py"
SCRIPT_PATH="/home/cosmos15/SimpleClick/train.py"

python3 train.py ./models/iter_mask/plainvit_base448_cocolvis_itermask.py --ngpus=4 --batch-size=32
