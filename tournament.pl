%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                           Winner Stays on Tournament                         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% (a) total_games(-TG)
total_games(TG) :-
  findall(Num, (player(Player), played(Player, Num)), Nums),
  sum_list(Nums, Total),
  TG is Total // 2.

sum_list([], 0).
sum_list([H|T], Sum) :-
  sum_list(T, Sum1),
  Sum is H + Sum1.

% (b) permutation(+List, ?Perm)
permutation([],[]).
permutation(List, [X|Perm]) :-
  append(Left, [X|Right], List),
  append(Left, Right, Rest),
  permutation(Rest, Perm).

% (c) first_state(?State)
first_state([(W, 1), (L, 1), (S, 0)]) :-
  findall(Player, player(Player), PlayerList),
  permutation(PlayerList, [W, L, S]).

% (d) sequence(+N, +State, -Sequence)
sequence(N, [(X, NX), (Y, NY), (Z, NZ)], Seq) :-
  find_sequence(N, N, [(X, NX), (Y, NY), (Z, NZ)], Seq).

find_sequence(TG, CG, CS, Seq) :-
  (CG =:= 1 -> Seq = [CS];
  (
    CG > 1,
    next_state(CS, NS),
    [(_, _), (_, _), (SO, _)] = NS,
    GN is TG - CG + 1,
    \+ played_game(SO, GN),
    NG is CG - 1,
    find_sequence(TG, NG, NS, RestSeq),
    Seq = [CS | RestSeq]
  )).

next_state([(X, NX), (Y, NY), (Z, NZ)], Next) :-
  (Next = [(X, NX1),(Z, NZ1),(Y, NY)];
  Next = [(Z, NZ1),(X, NX1),(Y, NY)]),
  NX1 is NX + 1,
  NZ1 is NZ + 1,
  played(X, XMax), played(Z, ZMax),
  NX1 =< XMax, NZ1 =< ZMax.

% (e) nth_game(+N, -Results)
nth_game(N, Results) :-
  setof(W-L, nth_game_helper(N, W, L), Results).

nth_game_helper(N, W, L) :-
  first_state(State),
  total_games(TG),
  sequence(TG, State, Seq),
  nth_element(N, Seq, [(W, _), (L, _), _]).

% nth_element(+N, +List, -Element)
nth_element(N, List, Element) :-
  (N =:= 1 -> [Element|_] = List;
  (
    N > 1,
    [_|T] = List,
    M is N - 1,
    nth_element(M, T, Element)
  )).