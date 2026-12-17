# Math-176-MiniProj-SVT-Based-Facial-Image-Reconstruction
MATLAB implementation of SVT-based facial image reconstruction and recognition
# SVT-Based Facial Image Reconstruction and Recognition

## Project Description
This project evaluates Singular Value Thresholding (SVT)
for reconstructing facial images under random pixel loss
and examines its effect on facial recognition performance.

## Dataset
The experiment uses ten selected subjects from the
ORL Database of Faces. Each subject folder (s1–s10)
contains ten grayscale facial images in PGM format.
Images 1–9 are used for training, while image 10 is
used for testing.

## Requirements
- MATLAB
- ORL Database of Faces

## Files
- SVT_FACEOFF.m – Main experiment script
- identiface.m – Facial recognition function
- missingpixels.m – Random pixel degradation
- svt_inpaint.m – SVT reconstruction

## How to Run
1. Download or clone this repository.
2. Open MATLAB.
3. Set the project folder as the working directory.
4. Run SVT_FACEOFF.m.

## Expected Outputs
The script generates the reconstruction results,
recognition accuracy, PSNR, confidence measurements,
and figures used in the written report.
