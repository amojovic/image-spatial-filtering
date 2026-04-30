im = imread('testpattern1024.tif');
im = double(im);

[visina_slika, sirina_slika] = size(im);
sigma = 0.005 * max(visina_slika, sirina_slika);

velicina_maske = ceil(6*sigma);
if mod(velicina_maske,2) == 0
    velicina_maske = velicina_maske + 1;
end

[x, y] = meshgrid(-floor(velicina_maske/2):floor(velicina_maske/2), ...
                  -floor(velicina_maske/2):floor(velicina_maske/2));

filt = exp(-(x.^2 + y.^2)/(2*sigma^2));
filt = filt / sum(filt(:));

imf = f_lin(im, filt);

figure;
subplot(1,2,1);
imshow(uint8(im));
title('Originalna slika');

subplot(1,2,2);
imshow(uint8(imf));
title('Slika nakon blura');

