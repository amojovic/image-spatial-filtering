function imf = f_lin(im, filt)
im = double(im);
filt = rot90(filt, 2);  
[H, W] = size(im);
[kh, kw] = size(filt);
ph = floor(kh/2);
pw = floor(kw/2);
padded = zeros(H + 2*ph, W + 2*pw);
padded(1+ph:end-ph, 1+pw:end-pw) = im;
imf = zeros(H, W);
for i = 1:H
    for j = 1:W
        region = padded(i:i+kh-1, j:j+kw-1);
        imf(i,j) = sum(sum(region .* filt));
    end
end
if isa(im, 'uint8')
    imf = uint8(imf);
end
end
