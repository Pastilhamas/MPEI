%% a)
A = 1; B = 2; C = 3; D = 4; E = 5; F = 6;
H = zeros(6);
N = 6;
H(B,A) = 1.0;
H(C,B) = 0.5;
H(E,B) = 0.5;
H(D,C) = 1.0;
H(C,D) = 1.0;
H(A,E) = 1/3;
H(B,E) = 1/3;
H(F,E) = 1/3;

pr = [1/6 1/6 1/6 1/6 1/6 1/6]';

for i= 1:10
    pr = H * pr;
    result = pr
end

%% b)

%% a spider trap acontece ao entrar na página C
%% o dead end acontece ao entrar na página F

%% c)
H2 = H;
H2(:,6) = 1/6;

pr = ones(6,1)/6;

for i= 1:10
    pr = H2 * pr;
    result = pr
end


%% d)
beta = 0.8; % fator de amortecimento
A = beta*H+(1-beta) * ones(6,1)/6;
A

pr = ones(N,1)/N;
for i = 1:10
    pr = A*pr
end

%% e)
pr = ones(N,1)/N;
r_anterior = zeros(N,1);
%diference = aos(pr-r_anterior);
