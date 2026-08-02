
function J = criar_matriz_distancias_usando_MinHash ( Set,Nu,nfh,v)
%% parte 1
%%%%%%%%%%% colunas = utilizadores
%%%%%%%%%%% linhas  = diferentes hash functions


MA = zeros(nfh,Nu);
% repetir para todos os utilizadores
for u=1:Nu

    %repetir para k funcoes de hash
    for fh=1:nfh
        % minimo para cada funcao
        % aplicar hf() a todo o conjunto C


    % repetir para os conjuntos de filmes (de cada utilizador)
        % para obter o mínimo
        C = Set{u};
        minimo= hash_function(C(1),v,1);
        for filme = 1:length(C)
            %calcular hash code
            hc = hash_function(C(filme),v,fh);
            if hc < minimo
                minimo = hc;
            end
        end
        MA(fh,u) = minimo;
    end
end
%% parte 2
%%%%%% colunas = 
%%%%%% linhas  =
J = zeros(Nu)
for u1=1:Nu
    for u2=u1+1;Nu
        C1 = MA(:,u1);
        C2 = MA(:,u2);
        iguais = sum (C1==C2);
        distancia = 1 - iguais/nfh;

        J(u1,u2) = distancia
    end
end