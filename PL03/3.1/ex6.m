%% a)
T = zeros(5);
A = 1; B = 2; C = 3; D = 4; E = 5;
T(A,A) = 0.8;
T(B,A) = 0.2;
T(B,B) = 0.6;
T(C,B) = 0.3;
T(D,B) = 0.1;
T(C,C) = 1;
T(A,D) = 0.3;
T(B,D) = 0.2;
T(D,D) = 0.4;
T(E,D) = 0.1;
T(E,E) = 1;

%% b)/c)
x0 = [1 0 0 0 0]';
for i = 1:100
    vn = T^i * x0;
    p(i) = vn(2);
    p3(i) = vn(3);
    p5(i) = vn(5);
end
plot(1:100,p,'bo:', 1:100, p3, 'rx: ', 1:100, p5, 'gx: ')

%% d)



