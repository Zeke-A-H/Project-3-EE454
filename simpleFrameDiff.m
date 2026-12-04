function [motionMask, img] = simpleFrameDiff(img, prevRef, lambda)
% Inputs: current image, previous reference, threshold.
% Outputs: binary motion mask, updated reference.

    if isempty(prevRef)
        prevRef = img;
    end
    motionMask = abs(double(img) - double(prevRef)) > lambda;
end
