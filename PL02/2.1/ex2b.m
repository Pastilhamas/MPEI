n = 10:10:100;
m = [1e3 1e5];
N = 1e3;

for k=1:2
  subplot(2,1,k);
  probs = 0*n;
  for i=1:length(n)
    probs(i) =  1 - alvo(n(i), N, m(k));
  end
  
  plot(n(1:i),probs(1:i),"r.");
  xlabel('dardos');
  ylabel('alvos');
end