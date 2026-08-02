%A - Um dos filhos é rapaz
%B - Um outro filho tambem é rapaz
%P(B | A) = P(A∩B) / P(A)

% P(A∩B) = 0.15
%N= 1e5; %número de experiências
p = 0.5; %probabilidade de rapaz
k = 2;  % Dois ser rapaz
numFilhos = 5;  % filhos por família
rapazes = rand(numFilhos,N) > p;
sucessos= sum(rapazes)==k; % 2 filho ser rapaz
sucessos= sum(sucessos)/N;


% P(A)
umRapaz = sum(rapazes)>=1;
umRapaz = sum(umRapaz)/N;

%Resposta
R = sucessos/umRapaz