echo "Transferring entire SimpleClick directory from vision13 to /home/cosmos15/ on vision14."

rsync -aq --exclude='output/' --exclude='__pycache__/' --exclude='docker/' . cosmos15@vision14.idav.ucdavis.edu:/home/cosmos15/SimpleClick/

echo "Finished transferring."
