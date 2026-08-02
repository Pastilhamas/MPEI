%% a)
% x -> fim = 0.2

T = zeros(6);
A = 1; C = 2; O = 3; R = 4; T1 = 5; FIM = 6;
T(C,A) = 0.8/3;
T(R,A) = 0.8/3;
T(T1,A) = 0.8/3;
T(FIM,A) = 0.2;
T(A,C) = 0.5;
T(O,C) = 0.5;
T(C,O) = 0.8/3;
T(R,O) = 0.8/3;
T(T1,O) = 0.8/3;
T(FIM,O) = 0.2;
T(A,R) = 0.8/3;
T(O,R) = 0.8/3;
T(T1,R) = 0.8/3;
T(FIM,R) = 0.2;
T(A,T1) = 0.5;
T(O,T1) = 0.5;
T;

%% c)
A = [1 2 3 4 5 6];
letras = ['A' 'C' 'O' 'R' 'T' '.'];
probs =  [ 0.2 0.2 0.2 0.2 0.2 0];
randomIndex = discrete_rnd([1 2 3 4 5], probs);

gen = crawl(T, randomIndex, 6);
palavra = zeros(1, length(gen) - 1);

for i = 1:length(gen) - 1
    palavra(i) = letras(gen(i));
end

char(palavra)


%% d)
N = 10^6;
c_array = {N};

for i = 1:N
    randomIndex = discrete_rnd([1 2 3 4 5], probs);
    gen = crawl(T, randomIndex, 6);
    palavra = zeros(1, length(gen) - 1);

    for k = 1:length(gen) - 1
        palavra(k) = letras(gen(k));
    end

    c_array{i} = char(palavra);
    clear palavra
    clear gen
end


%% crawl
function [state] = crawl(H, first, last)
     % the sequence of states will be saved in the vector "state"
     % initially, the vector contains only the initial state:
     state = [first];
     % keep moving from state to state until state "last" is reached:
     while (1)
          state(end+1) = nextState(H, state(end));
          if ismember(state(end), last) % verifies if state(end) is absorving
              break;
          end
     end
end

% Returning the next state
% Inputs:
% H - state transition matrix
% currentState - current state
function state = nextState(H, currentState)
     % find the probabilities of reaching all states starting at the current one:
     probVector = H(:,currentState)';  % probVector is a row vector 
     n = length(probVector);  %n is the number of states
     % generate the next state randomly according to probabilities probVector:
     state = discrete_rnd(1:n, probVector);
end

% Generate randomly the next state.
% Inputs:
% states = vector with state values
% probVector = probability vector 
function state = discrete_rnd(states, probVector)
     U=rand();
     i = 1 + sum(U > cumsum(probVector));
     state= states(i);
end

