%a

%Funcao massa de probabilidade de X:
pX = zeros(1, 5); % array de 0's de length 5
xi = 0:4; % numeros de 0 a 4
N = 1e5; %Numero de experiencias
p = 0.5; %Probabilidade de sair coroa
n = 4;   %numero de lancamentos por experiencia

for i=1 : 5
  k = i-1;
  pX(i) = fMassaProb(N,p,k,n);
end
stem(xi,pX), xlabel('x'), ylabel('px(x)'), title('Funcao massa de probabilidade');

%b

%valor esperado 
% (0 + 1 + 2 + 3 + 4) / 5

E = 0;
for i=1 :5 
    E = E + (i -1) * px(i);
end

fprintf("E[X]: %d\n",E);

%Variancia = E[X^2] - E^2[X]
E2 = 0;
for i=1 : 5
  E2 = E2 + (i-1)^2 * pX(i);
end

var = E2 - E^2;

fprintf("Var(X)= %d\n",var);
