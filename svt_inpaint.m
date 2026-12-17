function [X, info] = svt_inpaint(M, Omega, tau, delta, maxIter, tol)
% SVT_INPAINT

% Reconstructs missing pixels in a grayscale image using
% Singular Value Thresholding (SVT).

% INPUTS:
%   M       - Image matrix with missing pixels 
%   Omega   - Logical mask (true = observed, false = missing)
%   tau     - Singular value thresholding parameter
%   delta   - Step size (0 < delta < 2 ; given by the reference study)
%   maxIter - Maximum number of iterations
%   tol     - Convergence tolerance

% OUTPUTS:
%   X       - Inpainted image
%   info    - Information about the iterations

%% Check input image dimensions

% Checks if the sizes of the image and the missing pixels mask are equal
if ~isequal(size(M), size(Omega))
    error('Image and mask must have the same dimensions.');
end

% Checks the values of the image matrix (rejects infinite or invalid values)
if any(~isfinite(M(:)))
    error('Image matrix must contain finite values.');
end

% Checks if Omega has true or false values
if ~islogical(Omega)
    error('Omega must be a logical mask.');
end

% Checks if at least one pixel in the image can be reconstructed
if ~any(Omega(:))
    error('At least one pixel must be observed.');
end

% Checks the value of tau
if tau <= 0
    error('Tau must be positive.');
end

% Checks the validity of delta according to its bounds
if delta <= 0 || delta >= 2
    error('Delta must satisfy 0 < delta < 2.');
end

% Checks the value of the maximum number of iterations 
if ~isscalar(maxIter) || ~isfinite(maxIter) || maxIter <= 0    
    error('The maximum number of iterations must be a positive integer.');
end

% Checks the value of tolerance 
if tol <= 0
    error('The tolerance value must be positive.');
end


%% Initialize necessary inputs and variables

% Initialize the auxiliary matrix
Y = zeros(size(M));

% Initialize reconstructed image
X = zeros(size(M));

% Store convergence information
errors = zeros(maxIter, 1);

% Norm of observed pixel values
observedNorm = norm(M(Omega));

%% Main SVT Process

% SVT iteration loop until convergence or maximum iterations is reached
for k = 1:maxIter

    % STEP 1: Perform Singular Value Decomposition (SVD)
    % Decomposes Y into singular values/vectors
    [U, S, V] = svd(Y, 'econ');

    % STEP 2: Perform Singular Value Thresholding (SVT)
    % Extracts the singular values from the diagonal matrix S
    singularValues = diag(S);   

    % Shrinks the singular values with respect to tau
    thresholdedValues = max(singularValues - tau, 0);

    % Reconstruct the low-rank matrix using the thresholded singular values
    Xnew = U * diag(thresholdedValues) * V';

    % STEP 3: Update the auxiliary matrix
    residual = zeros(size(M));

    % Calculate errors only at observed pixels
    residual(Omega) = M(Omega) - Xnew(Omega);

    % STEP 4: Check if observed pixels are reconstructed with respect to
    % the specified tolerance
    relativeError = norm(residual, 'fro') / ...
                    max(observedNorm, eps);

    errors(k) = relativeError;

    % Update X with newly reconstructed image
    X = Xnew;

    % Stop when the observed-pixel residual meets the tolerance
    if relativeError < tol
        break;
    end

    % STEP 5: Update auxiliary matrix
    Y = Y + delta * residual;

end

%% Finalize outputs of the function

% Preserve the original observed pixel values exactly
X(Omega) = M(Omega);

% Store iteration information
info.iterations = k;
info.converged = (relativeError < tol);
info.errors = errors(1:k);
info.finalError = relativeError;

end
