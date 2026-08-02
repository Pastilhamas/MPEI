%% b)

T = zeros(6);
A = 1; E = 2; I = 3; O = 4; U = 5; FIM = 6;
T(E,A) = 1/3;
T(I,A) = 1/3;
T(FIM,A) = 1/3;
T(I,E) = 0.25;
T(O,E) = 0.25;
T(U,E) = 0.25;
T(FIM,E) = 0.25;
T(A,I) = 0.5;
T(O,I) = 0.5;
T(E,O) = 0.25;
T(I,O) = 0.25;
T(U,O) = 0.25;
T(FIM,O) = 0.25;
T(FIM,U) = 1.0;

disp(T)


%% c)

letras = 'AEIOU#';
x0 = [0.5 0 0.5 0 0 0];
estado_inicial = discrete_rnd([1 2 3 4 5], x0);

ger = crawl(T, estado_inicial, 6)
disp(letras(ger))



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