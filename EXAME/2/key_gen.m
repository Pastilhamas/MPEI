function chaves = key_gen(N)

    if nargin == 4
        prob = 1 / length(caracteres);
    end

    chaves = cell(1, N);

    for i = 1:N
        % Generate a random number to decide the length of the key
        U = rand();

        chaves{i} = one_key_gen(comprimento, caracteres, prob);
    end

end



function chave = one_key_gen(comprimento, caracteres, prob)
    chave = '';

    for i = 1:comprimento
        probable_char = discrete_rnd(caracteres, prob); % obter random character de acordo com as probabilidades
        chave = strcat(chave, probable_char); % concatenar esse random character com o que ja existe
    end

end

function state = discrete_rnd(states, probVector)
    U = rand();
    i = 1 + sum(U > cumsum(probVector));
    state = states(i);
end