function [M, B] = simpleFrameDiff(I, B, lambda)
% Inputs: current image, previous reference, threshold.
% Outputs: binary motion mask, updated reference.

    if isempty(B)
        B = I;
    end
    motionMask = abs(double(I) - double(B)) > lambda;
    M = motionMask;
    B = I;
end
