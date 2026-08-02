n = 20;
m = 100;
N = 1e5;

alvos = randi([1,m],n, N); % 20 tentativas por coluna
sum = 0;
for a = 1:N
    if length(unique(alvos(:,a))) == n
        sum = sum + 1;
    end
end
R = sum / N