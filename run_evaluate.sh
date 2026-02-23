MODEL_PATH=/home/cosmos15/SimpleClick/output/iter_mask/cocolvis_plainvit_base448/005/checkpoints/054.pth
SCRIPT_PATH=/home/cosmos15/SimpleClick/scripts/evaluate_model.py

python3 ${SCRIPT_PATH} NoBRS --gpu=0 --checkpoint=${MODEL_PATH} --eval-mode=cvpr --datasets=SBD,PascalVOC,GrabCut,Berkeley,DAVIS
