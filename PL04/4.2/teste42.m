function [F] = testar_pretenca(lista1, lista2, F, N1, N2, k)
fn = 0
for i = 1:N1
    r = testar_pretenca(lista1{i}, F, k);
    if r == 1
        fn = fn + 1;
    end
end

fp = 0
for i = 1:N2
    r = testar_pretenca(lista2{i}, F, k)
    if r == 1
        fp = fp + 1;
    end
end