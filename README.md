# Math-176-MiniProj-SVT-Based-Facial-Image-Reconstruction
MATLAB implementation of SVT-based facial image reconstruction and recognition
# SVT-Based Facial Image Reconstruction and Recognition

## Project Description

This project investigates the use of Singular Value Thresholding (SVT) to reconstruct grayscale facial images degraded by random pixel loss at different missing-pixel rates. It also evaluates how reconstruction affects facial recognition performance using a QR factorization and least-squares-based recognition system.

## Dataset

The project uses ten selected subjects from the ORL Database of Faces. The dataset is organized into ten folders (`s1`–`s10`), with each folder corresponding to one subject and containing ten grayscale facial images in PGM format. For each subject, images 1–9 are used for training, while image 10 is reserved for testing.

## Requirements
- MATLAB
- ORL Database of Faces

## Files

- `SVT_FACEOFF.m` – Main script that runs the experiment and evaluates reconstruction and recognition performance.
- `identiface.m` – Performs facial recognition using QR factorization and least squares.
- `missingpixels.m` – Applies random missing-pixel degradation to facial images.
- `svt_inpaint.m` – Reconstructs degraded images using Singular Value Thresholding.
- `loadface.m` – Loads facial image data.
- `showface.m` – Displays facial images.

## How to Run
1. Download or clone this repository.
2. Open MATLAB.
3. Set the project folder as the working directory.
4. Run SVT_FACEOFF.m.

## Expected Outputs

Running `SVT_FACEOFF.m` produces:

- Original, damaged, and SVT-reconstructed facial images.
- Recognition accuracy for each image condition.
- PSNR values for reconstructed images.
- Mean Faceoff confidence scores.
- Visualizations of image degradation and reconstruction.

These outputs correspond to the results presented in the written report.
