function generateVideo(outputDir, frameRate, videoFilename)
% Inputs: output frame directory, frame rate, destination video filename.
% TODO: Choose video generation approach and implement.

    %Gets the files needed to set up
    frameFiles = dir(fullfile(outputDir, '*.png'));
    [~, sortIndex] = sort({frameFiles.name});
    frameFiles = frameFiles(sortIndex);
    
    %Sets up video writer
    videoWriter = VideoWriter(videoFilename, "MPEG-4");
    videoWriter.FrameRate = frameRate;
    open(videoWriter);
    
    %Go through and add it up
    for frameIndex = 1:numel(frameFiles)
        frame = imread(fullfile(outputDir, frameFiles(frameIndex).name));
        writeVideo(videoWriter, frame);
    end
    close(videoWriter);
end
