%% a)
M = zeros(20);
for i = 1:20
    coluna = rand(20,1);
    coluna = coluna / sum(coluna);
    M(:,i) = coluna;
end
sum(sum(M)) / 20
%% b)
