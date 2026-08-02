
%% a)
num_strings = 1e5;
table_size = 5e5;
hash_codes = zeros(num_strings,1);
for key=1:num_strings
    hc = string2hash(keys{key});
    hc = mod (hc,table_size)+1;
    hash_codes(key) = hc;
end

hist(hash_codes);