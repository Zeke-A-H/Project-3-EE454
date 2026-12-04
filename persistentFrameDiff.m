function [H, B] = persistentFrameDiff(I, B, H, lambda, gamma)
% Inputs: current image, previous reference, previous history, threshold, gamma.
% Outputs: motion history, updated reference.

    if isempty(B)
        B = I;
    end
    difference = imabsdiff(I, B);
    motionMask = difference > lambda;
    H = gamma * H + double(motionMask);
    B = I;

end
