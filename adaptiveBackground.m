function [M, B] = adaptiveBackground(I, B, lambda, alpha)
% Inputs: current image, adaptive reference, threshold, alpha.
% Outputs: binary motion mask, updated reference.

    motionMask = abs(double(I) - double(B)) > lambda;
    M = uint8(motionMask);
    B = alpha * double(I) + (1 - alpha) * double(B);
end
