%A - O primeiro filho é rapaz
%B - O segundo filhor é rapaz
%P(B | A) = P(A∩B) / P(A)

% P(A∩B) = Ambos os filhos serem rapazes = 0.25
N= 1e5; %número de experiências
p = 0.5; %probabilidade de rapaz
k = 2;  % Ambos serem rapazes
numFilhos = 2;  % filhos por família
rapazes = rand(numFilhos,N) > p;
sucessos= sum(rapazes)==k; % 2 filhos serem rapazes
sucessos= sum(sucessos)/N;

% P(A) = O primeiro filho é rapaz
rapazes= rapazes(1,:) == 1;
primeiroRapaz =sum(rapazes)/N;

%Resultado
R = sucessos/primeiroRapaz
