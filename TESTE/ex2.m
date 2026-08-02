%% a)

H = zeros(7);
A = 1; B = 2; C = 3; D = 4; E = 5; F = 6;G = 7;

H(G,A) = 1/3;
H(B,A) = 1/3;
H(C,A) = 1/3;
H(D,B) = 1.0;
H(G,C) = 1.0;
H(E,D) = 0.5;
H(C,D) = 0.5;
H(B,E) = 0.5;
H(D,E) = 0.5;
H(A,F) = 1/3;
H(B,F) = 1/3;
H(G,F) = 1/3;
H(C,G) = 1.0;
disp(H)

%% b) 

pr = [1/7 1/7 1/7 1/7 1/7 1/7 1/7]';

for i = 1: 500
    pr = H * pr;
    result = pr;
end
disp(result)



%% d)
beta = 0.8;
A = beta* H+(1-beta) * ones(7,1) /7;
pr = [1/7 1/7 1/7 1/7 1/7 1/7 1/7]';

for i = 1: 500
    pr = A * pr;
    result = pr;
end
disp(result(1))
disp(result(2))
disp(result(3))
