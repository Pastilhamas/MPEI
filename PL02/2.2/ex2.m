% a)
%espaço de amostragem {nota 1 ... nota 100}
% b)
%espaço amostral de X: Sx = [5, 50, 100] 
% c)
xi = [5, 50, 100];
Px = [0.9, 0.09, 0.01];
cumpx = cumsum(Px);
stairs(xi, cumpx), xlabel("x"), ylabel("Px"), title("Distribuicao acomulada de x"), axis([-1 101 -0.01 1.01]);
