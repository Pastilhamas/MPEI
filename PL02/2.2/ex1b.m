%Função da distribuição acomulada
% Sx = {xi}
% P [x=xi] ∨ xi ∈ Sx
% xi = {1, 2, 3, 4, 5, 6}
% Fx(x) = P[X <= x] =  ε Px(xi)
%                   xi <= x


xi = 1:6;
px = ones(1,6)/6;
prob_cum = cumsum(px);
stairs(xi,prob_cum), xlabel("x"), ylabel("px acolulado"), title("Funcao de distribuicao acumulada"), axis([-0.5 7.5 -0.005 1.1]);