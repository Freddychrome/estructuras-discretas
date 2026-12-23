% Definicion del grafo
vertices([v1, v2, v3, v4, v5, v6]).

arista(v1, v2).
arista(v1, v3).
arista(v2, v3).
arista(v2, v4).
arista(v3, v5).
arista(v4, v5).
arista(v4, v6).
arista(v5, v6).

% Relacion de adyacencia (grafo no dirigido)
adyacente(X, Y) :-
    arista(X, Y).
adyacente(X, Y) :-
    arista(Y, X).

% Comprobacion de conflicto de color entre vecinos
conflicto(V, Color, Asignados) :-
    adyacente(V, U),
    member(U-Color, Asignados).

% Asignacion de colores sin conflictos
asignar([], _, Asignados, Asignados).
asignar([V | Vs], Colores, Asignados, Resultado) :-
    member(Color, Colores),
    \+ conflicto(V, Color, Asignados),
    asignar(Vs, Colores, [V-Color | Asignados], Resultado).

% Calculo del numero cromatico minimo
numero_cromatico(K, Coloreo) :-
    vertices(Vs),
    length(Vs, N),
    between(1, N, K),
    numlist(1, K, Colores),
    asignar(Vs, Colores, [], ColoreoInv),
    reverse(ColoreoInv, Coloreo),
    !.
