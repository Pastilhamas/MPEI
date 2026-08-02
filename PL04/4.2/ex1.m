n = 8000;

F = inicializar(n);

if sum(F) == 0
    length(F) == n

end

%% 
k = 3
F = adicionar_elemento('abcdef',F,k);

sum(F)
stem(F)

%%

r = testar_pretenca('abcd',F,k);


r2 = testar_pretenca('xabcd',F,k);

%%
alphabet = ['a':'z' 'A':'Z'];
lista1 = random_string(n,6,30,alphabet)





%fprintf(1,"k = %d, Falsos positivos = %d (%.5f)\n",)

m = N1;
pfp = (1-exp(-l*m/n))^k;
fprintf(1, "            teorico      = %.5f\n",pfp)


plot(1:20, fp_teorico, 'ro:', 1:20, fp_simul, 'bx-.')