%% a)
T = zeros(6);
a = 1; b = 2; c = 3; d = 4; e = 5; f = 6;
T(b,a) = 1.0;
T(a,b) = 0.5;
T(f,b) = 0.5;
T(a,c) = 0.5;
T(d,c) = 0.5;
T(c,d) = 1.0;
T(a,e) = 0.25;
T(b,e) = 0.25;
T(c,e) = 0.25;
T(d,e) = 0.25;
T(d,f) = 1.0;

%fator de amortecimento
beta = 0.85;
x = ones(6) / 6;
A = beta * T + (1-beta) * x;

while 1
    x_old = x;
    x = A * x;
    if max(abs(x - x_old)) < 0.01
        break
    end
end

[~, maxIndex] = max(x);
[~, minIndex] = min(x);

disp('Maximum PageRank:');
disp(['Page Index: ', num2str(maxIndex(1))]);
disp(['PageRank Value: ', num2str(max(x, [], 'all'))]);

disp('Minimum PageRank:');
disp(['Page Index: ', num2str(minIndex(1))]);
disp(['PageRank Value: ', num2str(min(x, [], 'all'))]);
