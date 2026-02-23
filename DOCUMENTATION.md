# Documentation

- Server: `cosmos15@vision13.idav.ucdavis.edu`.
- Project root directory: `/home/cosmos15/SimpleClick/`.
- Activate the Conda environment with `conda activate sc`.

## Training and evaluation:

- To train the model, run `./run_train.sh`.
- To evaluate the model, run `./run_evaluate.sh`.
- Evaluation is done on COCO_MVal and took about 13.5 minutes.
- Training is done on COCO 2017 + LVIS and took about 12 hours 40 minutes.

## Changes:

- `./weights/load_weights.py`:

    - Splits the MAE weights ViT-base [given by Kaiming He](https://github.com/facebookresearch/mae/issues/8#issuecomment-1009377423)
      into 2 separate files containing the encoder and decoder weights (which are found in
      `./weights/pretrained/`).

- `./weights/rename_dc_weights.py`:

    - Renames the keys of the weights dictionary for the decoder weights.

- `./models/iter_mask/plainvit_base224_cocolvis_itermask.py`: 

- `./isegm/model/is_plainvit_model.py`:

    - The linear projections are meant to convert from the encoder features (768) to the `Decoder`
    input (512). Then, we convert from the `Decoder` output (512) to what the `SimpleFPN` wants (768).
    - There are 8 `Block`s in total inside of the `Decoder` class. These blocks are the same ones
    used to construct the encoder for ViT and are defined in `./isegm/model/modeling/models_vit.py`.
    - We load the MAE decoder weights in the `__init__` method of the class on line 31.
    - In the forward pass of the `SimpleFPN`, we combine the decoder output with the feature
    pyramid. The first layer of the transformer decoder goes to the x32 layer of the pyramid, the
    second layer to x16, and so on.
    - We added 3 layer normalizations. One for the encoder output, one for the linear projection
    output, and one for the decoder output.
    - Inside of the `PlainVitModel` class, we combine our ViT, decoder, and simple feature pyramid
    together
    - We do the reshaping using `einops.rearrange`.
    - Right after we do a linear projection from the decoder output (512) to the SFPN (768), we do
    another, separate layer normalization.
    - This reduces the weights being overinflated by the decoder and linear layer.

- `./isegm/model/modeling/models_vit.py`:

    - We load the MAE encoder weights using a function created by the SimpleClick authors.

- Other changes made include the train and evaluation scripts which don't matter too much. If you
still want, I can describe them but I think you care more about the implementation details.
