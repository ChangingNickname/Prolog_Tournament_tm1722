
% ------------------------- Winner Stays On Puzzle Question --------------------%

%  Example Problem Instance.
%  #########################

% player(?P)
%   P is a player in the tournament.
player(a).
player(b).
player(c).

% played(+P, ?NG)
%   Player P played NG games in the tournament.
played(a, 12).
played(b, 8).
played(c, 14).

% played_game(+P, +G)
%   The problem instance states that Player P played in the Gth game.
played_game(a, G) :-
  total_games(GG),
  G + 7 > GG.

