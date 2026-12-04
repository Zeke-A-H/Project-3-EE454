function [hist, prevRef] = persistentFrameDiff(img, prevRef, hist, lambda, gamma)
% Inputs: current image, previous reference, previous history, threshold, gamma.
% Outputs: motion history, updated reference.
    
    %check if no previous reference
    if isempty(prevRef)
        prevRef = img;
    end

    %find difference and set as motionMask if above lambda
    difference = abs(double(img)-double(prevRef));
    motionMask = difference > lambda;
    hist = max(0, hist - gamma);
    hist(motionMask) = 255;
    prevRef = img;

end
