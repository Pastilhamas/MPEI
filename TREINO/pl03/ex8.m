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


N = 1e3

for inic = 1:3
    num_passos = 0
    for i = 1:N
        state = crawl(T, inic, [4 5]);
    
        num_passos = num_passos + length(state) - 1
    end
    media = num_passos/N;

    fprintf(1,"Inicio = %d -> %.2f\n", inic, media);
end

%% b)
N = 100;
for i = 1:N
    estados = crawl(T, 1, [4 5]);
    resultados{i} = estados;
end
