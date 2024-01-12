%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                           Winner Stays on Tournament                         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% (a) total_games(-TG)
total_games(TG) :-
  played(a, GA),
  played(b, GB),
  played(c, GC),
  TG is (GA + GB + GC) // 2.

% (b) permutation(+List, ?Perm)
permutation([],[]).
permutation(List, [X|Perm]) :-
  append(Left, [X|Right], List),
  append(Left, Right, Rest),
  permutation(Rest, Perm).

% (c) first_state(?State)
first_state([(X, 1), (Y, 1), (Z, 0)]) :-
  permutation([a, b, c], [X, Y, Z]).



% (d) sequence(+N, +State, -Sequence)




% (e) nth_game(+N, -Results)




