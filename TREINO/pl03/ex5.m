%% a)

%      SOL NUVENS CHUVA
%
% SOL
%
% NUVENS
%
% CHUVA

T = [0.7 0.2 0.3
     0.2 0.3 0.3
     0.1 0.5 0.4];
%% b)

x0 = [1 0 0]';

%S2 = T^1 * x0; 
%fprintf("Probabilidade de estar sol no segundo dia %0.4f\n", S2(1));

%S3 = T^2 * x0;
%fprintf("Probabilidade de estar sol no terceiro dia %0.4f\n", S3(1));
x1 = T*x0
x2 = T*x0

prob = x0(1) * x1(1) * x2(1)
%% c)




