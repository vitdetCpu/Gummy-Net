echo "Installing all dependencies through pip3."

pip3 install -q -r requirements.txt

pip3 uninstall -q -y torch torchvision torchaudio
pip3 install -q torch==1.12.1+cu113 torchvision==0.13.1+cu113 -f https://download.pytorch.org/whl/torch_stable.html

pip3 uninstall -q opencv-python opencv-python-headless
pip3 install -q opencv-python-headless==4.5.3.56

pip3 install -q protobuf==3.20.0

echo "Finished installing."
