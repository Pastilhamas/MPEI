%% b)

T = zeros(7);
zero = 1; cem = 2; qui = 3; mil = 4; cinmil = 5; dezmil = 6; vinmil = 7;
% Avançar dois valores (sair 5 ou 6)
T(mil,cem) = 1/3;
T(cinmil,qui) = 1/3;
T(dezmil, mil) = 1/3;
T(vinmil,cinmil) = 1/3;
T(dezmil,dezmil) = 1/3;

% Perder jogo (sair 1 ou 3)
T(zero,cem) = 3/6;  % Sai 1,2,3
T(zero,qui) = 1/3;
T(zero,mil) = 1/3;
T(zero,cinmil) = 1/3;
T(zero,dezmil) = 1/3;

%Diminuir uma casa (sair 2)
T(cem,qui) = 1/6;
T(qui,mil) = 1/6;
T(mil,cinmil) = 1/6;
T(cinmil,dezmil) = 1/6;
T(dezmil,cinmil) = 1/6;

%Aumentar uma casa (sair 4)
T(qui,cem) = 1/6;
T(mil,qui) = 1/6;
T(cinmil,mil) = 1/6;
T(dezmil,cinmil) = 1/6;
T(vinmil,dezmil) = 1/6;

disp(T)


%% c)

x0 = [0 1 0 0 0 0 0]';

itenum = 1;

while 1
    res =(T^itenum) * x0;
    itenum = itenum + 1;
    if itenum == 2000
        break
    end
end
disp(res)
disp(itenum-1)




%% d)

M = T;
M(:,6) = 0;
disp(M)

