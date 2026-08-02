%A – a soma dos dois valores e igual a 9
N= 1e5; 
k = 9;  
n = 2;  
lancamentos = randi([1 6],n,N);
sucessos= sum(lancamentos)==k; % ser igual a 9
probSimulacao= sum(sucessos)/N

%0.11

%B – o segundo valor é par
b = lancamentos(2, :);
biseven = rem(b,2) == 0;
probB = sum(biseven)/N

%0.5

%"C – pelo menos um dos valores é igual a 5

cinco = lancamentos == 5;
sucessoscinco = sum(cinco);
c = sucessoscinco >= 1;
probc = sum(c)/N

%0.3

%D – nenhum dos valores ´ e igual a 1

um = lancamentos ~=1;
sumiguala1 = sum(um);
d = sumiguala1 == 2;
probd = sum(d)/N

%0.7

