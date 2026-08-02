%% a)
clear all
% T ( linha <- coluna)
%   1  2  3  4  5
% 1
% 2
% 3
% 4
% 5
% preencher matriz
T (1,1) = 0.8
T (1,2) = 0
T (1,3) = 0
T (1,4) = 0.3
T (1,5) = 0

T (2,1) = 0.2
T (2,2) = 0.6
T (2,3) = 0
T (2,4) = 0.2
T (2,5) = 0

T(3,1) = 0
T(3,2) = 0.3
T(3,3) = 1
T(3,4) = 0
T(3,5) = 0

T(4,1) = 0
T(4,2) = 0.1
T(4,3) = 0
T(4,4) = 0.4
T(4,5) = 0

T(5,1) = 0
T(5,2) = 0
T(5,3) = 0
T(5,4) = 0.1
T(5,5) = 1

T

%% b)

v0 = [1 0 0 0 0]';

for n = 1:100
    
    vn = (T^n)*v0;
    p(n) = vn(2); % p serve para guarda probs

end

plot(1:100,p, 'bo:')

%% c)
clf

v0 = [1 0 0 0 0]';

for n = 1:100
    
    vn = (T^n)*v0;
    p3(n) = vn(3); % p serve para guardar probs
    p5(n) = vn(5)

end

plot(1:100,p3, 'bo:', 1:100, p5, 'rx-.')

p3(end)
p5(end)

%% d)

% coluna 1 = estado1
% coluna 2 = estado2
% coluna 3 = estado 4
% coluna 4 = estado 3
% coluna 5 = estado 5

e1 = 1; e2=2; e3=4; e4=3; e5=5;

Tcan = T
num_estados_transientes = 3

Q = T(1:num_estados_transientes, 1:num_estados_transientes)
Q

%% e)
% matriz F é importante
% F = (I-Q)^-1
% matriz F dá nos o numero de vezes por onde se passa num certo estado
F = inv( eye(3) - Q);

%% f)

sum(F)

%% g)

%determinar matriz B
% B = R*F
% é uma matriz que nos dá as probabilidades de sair de um estado transiente
% e de ir para um estado absorvente

R = Tcan(num_estados_transientes+1:end,1:num_estados_transientes)

B = R * F
