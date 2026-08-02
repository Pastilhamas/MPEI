% 7a

p = 0.3;
k = 3;
n = 5;
ex7a = nchoosek(n,k)*p^k*(1-p)^(n-k)


% 7b

N= 1e5; 
p = 0.3; 
k = 2; 
n = 5; 
lancamentos = rand(n,N) > p;
sucessos= sum(lancamentos)<=k;
ex7b = sum(sucessos)/N

% 7c

