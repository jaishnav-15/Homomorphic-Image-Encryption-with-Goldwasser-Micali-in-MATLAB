% 1. Parameters for Goldwasser-Micali cryptosystem
p = 23; % A prime number
q = 11; % A prime number (should be a large number in a real system)
n = p * q; % Modulus for encryption
g = 2; % Generator, should be chosen carefully in real scenarios

% 2. Key generation (public and private keys)
% Public key consists of n and g
publicKey = struct('n', n, 'g', g);

% Private key (a secret key to decrypt the data)
privateKey = struct('p', p, 'q', q);

% 3. Image loading using uigetfile
[imageFileName, imagePath] = uigetfile({'*.jpeg;*.png;*.bmp', 'Image Files (*.jpeg, *.png, *.bmp)'}, 'Select an Image');
if imageFileName == 0
    disp('No image selected');
    return; % Exit if no image is selected
end
fullImagePath = fullfile(imagePath, imageFileName); % Full path to the image

% Read the selected image
image = imread(fullImagePath);

% Display the original image
subplot(2, 3, 1);
imshow(image);
title('Original Image');

% Convert the image to grayscale and binarize it (for simplicity)
imageGray = rgb2gray(image); % Convert to grayscale
imageBinary = imbinarize(imageGray); % Binarize the image

% Display the grayscale and binary images
subplot(2, 3, 2);
imshow(imageGray);
title('Grayscale Image');

subplot(2, 3, 3);
imshow(imageBinary);
title('Binarized Image');

% 4. Encryption using GM Cryptosystem
ciphertext = cell(size(imageBinary));

for i = 1:numel(imageBinary)
    m = imageBinary(i); % Plaintext bit
    r = randi([1, n-1]); % Random value for encryption
    
    % Compute ciphertext (c1, c2)
    c1 = mod(g^r, n);
    c2 = mod(m * (publicKey.g^r), n);
    ciphertext{i} = [c1, c2]; % Store ciphertext pair (c1, c2)
end

% Display some of the ciphertext values (just for illustration)
disp('Ciphertext (first 5):');
disp(ciphertext(1:5));

% 5. Decryption using GM Cryptosystem
decryptedImageBinary = zeros(size(imageBinary));

for i = 1:numel(ciphertext)
    c1 = ciphertext{i}(1);
    c2 = ciphertext{i}(2);
    
    % Compute the private key
    s = mod(c1^(privateKey.p-1), n); % s = c1^(p-1) mod n
    decryptedBit = mod(c2 * s, n); % Decrypted bit
    
    % Determine the original plaintext bit
    decryptedImageBinary(i) = decryptedBit == 1; % 1 if decrypted bit is 1, else 0
end

% Convert the decrypted binary image back to grayscale
decryptedImage = uint8(decryptedImageBinary * 255); % Convert back to image

% Display the decrypted image
subplot(2, 3, 4);
imshow(decryptedImage);
title('Decrypted Image');

% 6. Display the original image again for comparison
subplot(2, 3, 5);
imshow(image);
title('Original Image (Final)');

% 7. Save the decrypted image
outputPath = fullfile(imagePath, 'decrypted_image.jpg');
imwrite(decryptedImage, outputPath);
disp(['Decrypted image saved to: ', outputPath]);
