function [F] = adicionar_elemento(elem, F, k)
% adicionar elemento
n = length(k);
key = elem
%repetir
for i = 1:k
    %aplica has function diferente
    
    key = [key num2str(i)];
    hc = string2hash(key);
    %obter posicao
    posicao = mod(hc,n) + 1;
    % se bit ~= 1 não pertence
    if F(posicao) ~= 1
        r = false
        break
    end
end