%Função de massa de probabilidade
% Sx = {xi}
% P [x=xi] ∨ xi ∈ Sx
% xi = {1, 2, 3, 4, 5, 6}

xi = 1:6;
px = ones(1,6)/6;
stem([0 xi 7] ,[0 px 1.01]), xlabel("x"), ylabel("px"),title("Função massa de probabilidade")