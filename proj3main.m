function proj3main(dirstring, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter)
% Required interface: dirstring, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter
% TODO: Initialize four independent reference images and motion history.
% TODO: Read and convert each numbered input frame.
% TODO: Call each algorithm, assemble quad output, and save matching frame number.
%{
dirstring = directory where numbered input image files are read from. You can assume the
filename format of the images is f0001.jpg , f0002.jpg, f0003.jpg, … and so on.

maxframenum = integer which is the frame number of the last image file in the sequence (the
frame number of the first image file will always be 1). For example, if maxframenum is 123, then
you will be reading a sequence of files f0001.jpg to f0123.jpg

abs_diff_threshold = number between 0 and 255. It is the threshold called "lambda" in the
lecture slide pseudocode, responsible for converting absolute intensity difference values into
binary values 0 and 1.

alpha_parameter = floating point number between 0 and 1. It is the alpha "blending" parameter
used in adaptive background subtraction algorithm.

gamma_parameter = number between 0 and 255. It is the gamma "decay" parameter used in
the pseudocode for persistent frame differencing.
%}

referenceImages = cell(1, 4);
motionHistory = [];
for frameNumber = 1:maxframenum
    framePath = fullfile(dirstring, sprintf('f%04d.jpg', frameNumber));
    currentFrame = im2double(imread(framePath));
    if frameNumber == 1
        referenceImages(:) = {currentFrame};
    end
end
