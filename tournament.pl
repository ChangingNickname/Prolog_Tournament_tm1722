%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                           Winner Stays on Tournament                         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% (a) total_games(-TG)
total_games(TG) :-
  findall(NumGames, (played(Player, NumGames), player(Player)), GamesList),
  sum_games(GamesList, TotalSum),
  TG is TotalSum // 2.
  
sum_games([], 0).
sum_games([H|T], Total) :-
  sum_games(T, Rest),
  Total is H + Rest.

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




