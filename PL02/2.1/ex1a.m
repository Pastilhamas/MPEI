N= 1e5; %número de experiências
p = 0.5; %probabilidade de filho
k = 1;  % 1 filho rapaz
n = 2;  % filhos por família
lancamentos = rand(n,N) > p;
sucessos= sum(lancamentos)>=k; % ter pelo menos 1 rapaz
probSimulacao= sum(sucessos)/N