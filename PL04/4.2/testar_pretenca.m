function [F] = testar_pretenca(valor, F, k)
% adicionar elemento
n = length(k);
%repetir
for i = 1:k
    %aplica has function diferente

    key = valor;
    hc = string2hash(key);
    %obter posicao
    posicao = mod(hc,n) + 1;
    % se bit ~= 1 não pertence
    if F(posicao) ~= 1
        r = false
        break
    end
end