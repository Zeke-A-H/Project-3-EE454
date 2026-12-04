function proj3main(dirstring, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter)
% Required interface: dirstring, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter

    % Proj directory and dataset directory
    projectDir = fileparts(mfilename('fullpath'));
    [~, datasetName] = fileparts(dirstring);
    
    % Set output directories
    outputDir = fullfile(projectDir, 'Output', datasetName);
    videoDir = fullfile(projectDir, 'Videos');
    
    % Create directories if they do not exist
    if ~isfolder(outputDir)
        mkdir(outputDir);
    end
    
    if ~isfolder(videoDir)
        mkdir(videoDir);
    end

    % Create history for use of some of the processess
    referenceImages = cell(1, 4);
    motionHistory = [];
    
    for frameNumber = 1:maxframenum
    
        % Read and convert current frame to grayscale
        framePath = fullfile(dirstring, sprintf('f%04d.jpg', frameNumber));
        currentFrame = grayscale(imread(framePath));
    
        % Initialize references using the first frame
        if frameNumber == 1
            referenceImages(:) = {currentFrame};
            motionHistory = zeros(size(currentFrame));
        end
    
        % Simple background subtraction
        binaryMask = simpleBackground( ...
            currentFrame, referenceImages{1}, abs_diff_threshold);
    
        % Adaptive background subtraction
        [adaptiveMask, referenceImages{2}] = adaptiveBackground( ...
            currentFrame, referenceImages{2}, ...
            abs_diff_threshold, alpha_parameter);
    
        % Persistent frame differencing
        [motionHistory, referenceImages{3}] = persistentFrameDiff( ...
            currentFrame, referenceImages{3}, motionHistory, ...
            abs_diff_threshold, gamma_parameter);
    
        % Simple frame differencing
        [frameDiffMask, referenceImages{4}] = simpleFrameDiff( ...
            currentFrame, referenceImages{4}, abs_diff_threshold);
    
        % Combine outputs in the required order
        quadOutput = [double(binaryMask), double(frameDiffMask);
                      double(adaptiveMask), double(motionHistory)/255];
    
        % Save output frame
        outputPath = fullfile(outputDir, ...
            sprintf('out%04d.png', frameNumber));
    
        imwrite(quadOutput, outputPath);
    
    end

    %Create Video for the decided data set
    videoFilename = fullfile(videoDir, [datasetName '.mp4']);
    generateVideo(outputDir, 30, videoFilename);

end
