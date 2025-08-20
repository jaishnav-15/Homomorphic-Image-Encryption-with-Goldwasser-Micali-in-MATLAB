% Function to hash data using SHA-256 (Fixed version)
function hashValue = hashData(inputData)
    % Ensure inputData is in uint8 (byte format) before hashing
    if ischar(inputData) || isstring(inputData)
        inputData = uint8(inputData);  % Convert string to uint8 byte array
    end
    
    % Using java.security.MessageDigest for SHA-256 hashing
    md = java.security.MessageDigest.getInstance('SHA-256');
    md.update(inputData);  % Feed data into the MessageDigest
    hashBytes = md.digest();  % Get the hash as a byte array
    
    % Convert hash to hexadecimal string for easier readability
    hashValue = sprintf('%02x', typecast(hashBytes, 'uint8'));  % Convert bytes to hex string
end
