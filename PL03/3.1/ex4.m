%% a)
       %A          B       C       D
    %A p^2         0       0       q^2
    %B (1-p)^2     0       0       q(1-q)
    %C p(1-p)      0       1       q(1-q)
    %D p(1-p)      1       0       (1-q)^2
    p = 0.4;
    q = 0.6;
    n = 4;
    T = zeros(4);
    A = 1; B = 2; C = 3; D = 4;
    T(A,A) = p^2;
    T(B,A) = (1-p)^2;
    T(C,A) = p*(1-p);
    T(D,A) = p*(1-p);
    T(D,B) = 1;
    T(C,C) = 1;
    T(A,D) = q^2;
    T(B,D) = q*(1-q);
    T(C,D) = q*(1-q);
    T(D,D) = (1-q)^2;
    a = T
%% b)
    x0 = [1 zeros(1,3)]';
    for ntr=[5 10 100 200]
        vn = T^ntr * x0
    end

%% c)
