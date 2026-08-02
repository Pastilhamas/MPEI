% a
N = 10^3;
imin = 6;
imax = 20;
caracteres = ['A':'Z' 'a':'z'];
prob_caracteres = ones(1, length(caracteres)) / length(caracteres);
chaves = key_gen(N, imin, imax, caracteres, prob_caracteres);
save('chaves_pt.mat', 'chaves');

% b
prob_caracteres = load('prob_pt.txt');
caracteres = ['a':'z'];
chaves = key_gen(N, imin, imax, caracteres, prob_caracteres);