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
sequence(1, State, [State]).
sequence(N, [(X, NX), (Y, NY), (Z, NZ)], Seq) :-
    N > 1,
    M is N - 1,
    (NX1 is NX + 1, NZ1 is NZ + 1, sequence(M, [(X, NX1), (Z, NZ1), (Y, NY)], RestSeq);
    NZ1 is NZ + 1, NX1 is NX + 1, sequence(M, [(Z, NZ1), (X, NX1), (Y, NY)], RestSeq)),
    Seq = [[(X, NX), (Y, NY), (Z, NZ)] | RestSeq].




% (e) nth_game(+N, -Results)




