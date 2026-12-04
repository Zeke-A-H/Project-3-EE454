function [mask, adpRef] = adaptiveBackground(img, adpRef, lambda, alpha)
% Inputs: current image, adaptive reference, threshold, alpha.
% Outputs: binary motion mask, updated reference.

    %creates motion masks then set it to 
    motionMask = abs(double(img) - double(adpRef)) > lambda;
    mask = uint8(motionMask);
    adpRef = alpha * double(img) + (1 - alpha) * double(adpRef);
end
