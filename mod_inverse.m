function inv = mod_inverse(a, m)
    [~, inv, ~] = gcd(a, m);
    inv = mod(inv, m);
end
