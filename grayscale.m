function newImg = grayscale(img)
%Creates usable gray scale
    newImg =rgb2gray(img);
    newImg = double(newImg);
end
