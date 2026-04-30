function imf = f_nelin(im, ksize)

im = double(im);
[H, W] = size(im);
ph = floor(ksize / 2);

padded = zeros(H + 2*ph, W + 2*ph);
padded(1+ph:end-ph, 1+ph:end-ph) = im;

imf = zeros(H, W);

for i = 1:H
    for j = 1:W
        region = padded(i : i+ksize-1, j : j+ksize-1);
        imf(i,j) = max(region(:));
    end
end

imf = uint8(imf);
end
