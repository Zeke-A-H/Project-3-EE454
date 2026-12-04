function motionMask = simpleBackground(img, fixedB, lambda)
% Inputs: current image, fixed background, threshold.
% Output: binary motion mask.

    differenceImage = abs(double(img) - double(fixedB));
    motionMask = differenceImage > lambda;

end
