# Image Spatial Filtering

A from-scratch implementation of two classical spatial filters in MATLAB / Octave: a **linear Gaussian filter** and a **non-linear maximum filter**. Convolution, padding, and kernel construction are all written by hand — no calls to `imfilter`, `fspecial`, or `ordfilt2`.

## What it does

The point of the project is to show, step by step, how a 2D filter actually works on an image: how the kernel is built, why it is rotated by 180° for true convolution, how the image is zero-padded so the kernel does not run off the edges, and how each output pixel is computed as a weighted sum (linear case) or as the max of a neighbourhood (non-linear case).

### `d1a/` — Linear Gaussian filter

- `1a.m` — driver script. Loads `testpattern1024.tif`, builds a Gaussian kernel whose σ is set to 0.5% of the larger image dimension, normalises the kernel so its coefficients sum to 1, and applies it via `f_lin`.
- `f_lin.m` — manual 2D linear convolution: zero-padding, sliding window, element-wise multiply with the kernel, sum.

The mask size is chosen as `ceil(6·σ)` (three-sigma rule, ~99.7% of the Gaussian energy) and forced to be odd so the kernel has a well-defined centre.

### `d1b/` — Non-linear maximum filter

- `1b.m` — driver script with a 5×5 window.
- `f_nelin.m` — slides a window over the padded image and assigns the maximum of each neighbourhood to the output pixel.

The maximum filter is a morphological dilation in disguise; it brightens the image and erodes dark structures.

## Running

In MATLAB or GNU Octave, from inside `d1a/` or `d1b/`:

```matlab
1a   % or: 1b
```

Each script displays the original and filtered images side by side.

## Files

- `d1a/1a.m`, `d1a/f_lin.m`, `d1a/testpattern1024.tif`
- `d1b/1b.m`, `d1b/f_nelin.m`, `d1b/testpattern1024.tif`
- `report.pdf` — full write-up of the implementation.
