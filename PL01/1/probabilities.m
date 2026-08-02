function [probSimulacao] = probabilities(k,n)
%Probability of a coin toss with k faces and n launches
%   14/9/2023
N= 1e5; %nu´mero de experieˆncias
p = 0.5; %probabilidade de cara
lancamentos = rand(n,N) > p;
sucessos= sum(lancamentos)==k;
probSimulacao= sum(sucessos)/N
end