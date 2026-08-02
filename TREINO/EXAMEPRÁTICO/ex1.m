a = [0.2,0, 0.3, 0.1 ,0.44];
T = zeros(6);
T(2,1) = a(1);
T(5,1) = 1 - a(1);
T(5,2) = 1;
T(4,3)  = a(3);
T(5,3) = 1 - a(3);
T(3,4) = a(4);
T(6,4) = 1 - a(4);
T(3,5) = a(5);
T(4,5) = 1 - a(5);
T(6,6) = 1;
T
sum(T)


% 1.2


states = [1, 5, 4, 6];
p = 1;

for i = 1:length(states)-1
    cstate = states(i);
    nstate = states(i+1);
    p = p * T(nstate, cstate);
end

p


% 1.3
% Canonical form of T
Q = T(1:5,1:5);

% Fundamental matrix
N = inv(eye(size(Q)) - Q);

% Initial state vector
x1 = [1 0 0 0 0]';

expected_times = N * x1
media = sum(expected_times)