% A = 1 dos filhos é rapaz
% B = o outro filho tmb é rapaz
% queremos B sabendo que A
% P (B | A) = P(A∩B) / P(B)

% P(A∩B) = Probabilidade de ambos sere rapazes = 0.25
N= 1e5; %número de experiências
p = 0.5; %probabilidade de rapaz
k = 2;  % Ambos serem rapazes
numFilhos = 2;  % filhos por família
rapazes = rand(numFilhos,N) > p;
sucessos= sum(rapazes)==k; % 2 filhos serem rapazes
sucessos= sum(sucessos)/N

% P(B) = 0.75

peloMenosUm = sum(rapazes)>=1; %pelo menos 1 filho rapaz
peloMenosUm = sum(peloMenosUm) / N;

%Resultados
fprintf("C) %f", sucessos / peloMenosUm);
