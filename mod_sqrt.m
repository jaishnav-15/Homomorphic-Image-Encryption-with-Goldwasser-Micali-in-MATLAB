
% Function to compute modular square root (using Tonelli-Shanks algorithm)
function result = mod_sqrt(a, p)
    % Check if a is a quadratic residue modulo p
    if mod_power(a, (p-1)/2, p) ~= 1
        result = -1; % No square root exists
        return;
    end

    % Initialize variables
    q = p - 1;
    s = 0;
    while mod(q, 2) == 0
        q = q / 2;
        s = s + 1;
    end

    % Find a quadratic non-residue modulo p
    n = 2;
    while mod_power(n, (p-1)/2, p) ~= p - 1
        n = n + 1;
    end

    % Initialize x and b
    x = mod_power(a, (q + 1) / 2, p);
    b = mod_power(a, q, p);
    g = mod_power(n, q, p);
    r = s;

    % Main loop
    while true
        t = b;
        m = 0;
        for i = 0:r-1
            if t == 1
                break;
            end
            t = mod_power(t, 2, p);
            m = i;
        end

        if m == 0
            result = x;
            return;
        end

        y = mod_power(g, 2^(r - m - 1), p);
        x = mod(x * y, p);
        g = mod_power(y, 2, p);
        b = mod(b * g, p);
        r = m;
    end
end