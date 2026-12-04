function M = simpleBackground(I, B, lambda)
% Inputs: current image, fixed background, threshold.
% Output: binary motion mask.

differenceImage = abs(double(I) - double(B));
M = differenceImage > lambda;

end
