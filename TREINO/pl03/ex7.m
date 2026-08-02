%% a)

N = 6;

% A B C D E F

L = [0 0 0 0 1 0
     1 0 0 0 1 0
     0 1 0 1 0 0
     0 0 1 0 0 0
     0 1 0 0 0 0
     0 0 0 0 1 0];

sum(L);

H = L./sum(L);
H(isnan(H)) = 0; %meter a ultima coluna (nº6) com zeros

pr0 = ones(N,1)/N;
pr = pr0;

for i = 1:10
    pr = H * pr;
    result = pr;
end

result
%% b)

% dead-end seria ir para a página F
% spider trap seria entrar na página C

%% c)

H2 = H;
pr = pr0;
H2(:,6) = 1/N %meter ultima coluna da matriz com 1/N
for i = 1:1000
    pr = H2 * pr;
    result = pr;
end

result

%% d)

beta = 0.8;

A = beta * H2 + (1-beta) * ones(N)/N;
A

pr = ones(N,1)/N;
for i=1:10
    pr = A*pr;
end
pr

%% e)

%r0 = 1/N ...
r_anterior;
epsilon = 1e-4

while 1
    r_anterior = r
    r = A*r
    iter = iter + 1
    if(max(abs(r-r_anterior))<epsilon)
        break;
    end

end

