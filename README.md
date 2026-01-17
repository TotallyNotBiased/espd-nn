# espd-nn

This repository is an attempt to iterate on and explore the speed control reinforcement learning (SCoRL) algorithm proposed by An et al. (2025) in this [paper](https://arxiv.org/html/2503.06627v1) for the purposes of detection via online grooming.

## Instructions

Everything is in the `espd-nn.ipynb` file right now. Requirements can be installed via

```bash
pip install -r requirements.txt
```

like most ML projects. However, a Nix flake is also provided that loads CUDA via the Nix binary cache, for compatibility with WSL2.

