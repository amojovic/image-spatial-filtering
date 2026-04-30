im = imread('testpattern1024.tif');
im = double(im);

ksize = 5;

imf = f_nelin(im, ksize);

figure;
subplot(1,2,1);
imshow(uint8(im));
title('Originalna slika');

subplot(1,2,2);
imshow(uint8(imf));
title('Slika nakon nelinearnog max filtera');

