# SVT Face-Off: Facial Recognition with Singular Value Thresholding

**Course:** MATH 176 – Numerical Analysis I (Mini-Project)  
**Environment:** MATLAB

## Overview

This project explores how Singular Value Thresholding (SVT) can be used to reconstruct grayscale facial images with missing pixels and how the reconstructed images affect facial recognition performance.

We used images from ten selected subjects in the ORL Database of Faces. Random pixels were removed at three missing-pixel rates: 10%, 30%, and 50%. The damaged images were then reconstructed using SVT.

To evaluate the results, we compared facial recognition performance on the original, damaged, and reconstructed images using a recognition program based on QR factorization and least squares.

The experiment also evaluated image reconstruction quality using Peak Signal-to-Noise Ratio (PSNR) and examined the mean recognition confidence.

## Requirements and Dataset

**Software:** MATLAB with Image Processing Toolbox (for image display functions).

**Dataset:** The project uses ten selected subjects from the AT&T (ORL) Database of Faces.

Each subject has ten grayscale facial images in PGM format. The images have a resolution of 112 × 92 pixels, equivalent to 10,304 pixels per image.

For each subject:
- Images 1–9 are used for training.
- Image 10 is reserved for testing.

The dataset is organized into ten subject folders, from `s1` to `s10`, inside the `Dataset` folder.

Expected folder structure:

    SVT-Faceoff-Project/
    │
    ├── Dataset/
    │   ├── s1/
    │   │   ├── 1.pgm
    │   │   ├── ...
    │   │   └── 10.pgm
    │   ├── s2/
    │   ├── ...
    │   └── s10/
    │
    ├── SVT_FACEOFF.m
    ├── identiface.m
    ├── missingpixels.m
    ├── svt_inpaint.m
    ├── loadface.m
    ├── showface.m
    └── README.md

## How to Run

To run the experiment:

1. Download or clone this repository.
2. Make sure the `Dataset` folder and all MATLAB files are in the project directory.
3. Check that the subject folders (`s1`–`s10`) are inside `Dataset`.
4. Open MATLAB and set the project directory as the Current Folder.
5. Run `SVT_FACEOFF.m`.

The main script performs the following tasks:

- Loads the facial images and separates the training and testing images.
- Uses images 1–9 to build the training library and computes its reduced QR factorization.
- Applies random missing-pixel masks at 10%, 30%, and 50% missing rates.
- Reconstructs the damaged images using SVT.
- Evaluates recognition performance on the original, damaged, and reconstructed images.
- Displays a summary of the results and visual comparisons.

A fixed random seed (`rng(42)`) is used in the main experiment to help make the results reproducible.

## Repository Files

| **File** | **Description** |
|---|---|
| `SVT_FACEOFF.m` | Main script that runs the experiment and evaluates facial recognition performance. |
| `identiface.m` | Identifies the subject of a facial image using QR factorization and least squares. |
| `missingpixels.m` | Randomly removes a specified percentage of pixels from an image. |
| `svt_inpaint.m` | Reconstructs images with missing pixels using Singular Value Thresholding. |
| `loadface.m` | Loads facial images from the dataset. |
| `showface.m` | Displays facial images for visual comparison. |

## Experimental Parameters

The following settings are used in the main experiment:

- **Random seed:** `rng(42)`
- **Image dimensions:** 112 × 92 pixels
- **Number of subjects:** 10
- **Training images:** 9 per subject
- **Testing images:** 1 per subject
- **Missing-pixel rates:** 10%, 30%, and 50%
- **Maximum iterations:** 1,000
- **Stopping tolerance:** `1e-4`

The SVT threshold is adjusted according to the missing-pixel rate:

$$
\tau = (12 + 0.45r)\sqrt{mn}
$$

where \(r\) is the missing-pixel rate expressed as a percentage, and \(m\) and \(n\) are the image dimensions.

The step size is calculated as:

$$
\delta = \min\left(0.85\frac{mn}{|\Omega|},1.95\right)
$$

where \(|\Omega|\) is the number of observed pixels.

## Evaluation Metrics

The experiment uses the following measures:

- **Recognition Accuracy:** Measures the percentage of test images correctly identified.
- **Peak Signal-to-Noise Ratio (PSNR):** Evaluates reconstruction quality by measuring the difference between the original and reconstructed images over the missing pixel locations.
- **Mean Face-Off Confidence:** Measures the average confidence of the recognition predictions based on the normalized subject scores and relative residual.

## Notes

- Make sure the dataset folders are placed in the expected directory before running the main script.
- The main experiment uses a fixed random seed to support reproducibility.
- Observed pixel values are preserved during the final image reconstruction.
- The reconstructed image values are restricted to the grayscale range of 0–255 before evaluation.
