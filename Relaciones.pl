:- discontiguous hombre/1.
:- discontiguous mujer/1.
:- discontiguous matrimonio/2.
:- discontiguous progenitor_biologico/2.

% ==========================================
% 1. PERSONAS Y ESTADOS CIVILES
% ==========================================

% Hombres
hombre(ernesto).
hombre(rodrigo).
hombre(fernando).
hombre(freddy).
hombre(javier).
hombre(sergio).
hombre(alvaro).
hombre(gonzalo).
hombre(sebastian).
hombre(alejandro).
hombre(adrian).
hombre(emilio).
hombre(thiago).
hombre(santiago).
hombre(benjamin).
hombre(joaquin).

% Mujeres
mujer(teresa).
mujer(patricia).
mujer(gloria).
mujer(monica).
mujer(natalia).
mujer(gabriela).
mujer(andrea).
mujer(veronica).
mujer(carolina).
mujer(mariana).
mujer(jimena).
mujer(renata).
mujer(silvia).
mujer(antonella).
mujer(valentina).

% Matrimonios actuales: matrimonio(Esposo, Esposa)
matrimonio(ernesto, teresa).
matrimonio(rodrigo, patricia).
matrimonio(fernando, gloria).
matrimonio(freddy, natalia).
matrimonio(javier, gabriela).
matrimonio(sergio, andrea).
matrimonio(gonzalo, veronica).
matrimonio(sebastian, carolina).
matrimonio(alejandro, renata).

% Divorcios / Ex-parejas: divorciados(Persona1, Persona2)
divorciados(rodrigo, monica).
divorciados(javier, silvia).

% Comprometidos (Novios formales): prometidos(Persona1, Persona2)
prometidos(adrian, jimena).

% ==========================================
% 2. PROGENITORES, ADOPCIÓN Y PADRINAZGO
% ==========================================

% progenitor_biologico(Padre_o_Madre, Hijo_o_Hija)
% Gen 1 -> Gen 2
progenitor_biologico(ernesto, rodrigo).
progenitor_biologico(teresa, rodrigo).

% Gen 2 -> Gen 3
progenitor_biologico(rodrigo, freddy).
progenitor_biologico(patricia, freddy).
progenitor_biologico(rodrigo, gabriela).
progenitor_biologico(patricia, gabriela).
progenitor_biologico(rodrigo, sergio).
progenitor_biologico(patricia, sergio).

% Hijo de un matrimonio anterior de Rodrigo con Monica (Medio hermano)
progenitor_biologico(rodrigo, alvaro).
progenitor_biologico(monica, alvaro).

% Padres de Natalia (para consuegros y tíos)
progenitor_biologico(fernando, natalia).
progenitor_biologico(gloria, natalia).
progenitor_biologico(fernando, veronica).
progenitor_biologico(gloria, veronica).

% Gen 3 -> Gen 4
progenitor_biologico(freddy, sebastian).
progenitor_biologico(natalia, sebastian).
progenitor_biologico(freddy, mariana).
progenitor_biologico(natalia, mariana).

progenitor_biologico(javier, alejandro).
progenitor_biologico(gabriela, alejandro).

% Hija de un matrimonio anterior de Javier con Silvia (Hijastra de Gabriela)
progenitor_biologico(javier, antonella).
progenitor_biologico(silvia, antonella).

progenitor_biologico(sergio, adrian).
progenitor_biologico(andrea, adrian).

progenitor_biologico(gonzalo, emilio).
progenitor_biologico(veronica, emilio).

% Gen 4 -> Gen 5
progenitor_biologico(sebastian, santiago).
progenitor_biologico(carolina, santiago).
progenitor_biologico(sebastian, valentina).
progenitor_biologico(carolina, valentina).

progenitor_biologico(alejandro, benjamin).
progenitor_biologico(renata, benjamin).

% Adopción legal: adopto(Padre_o_Madre_Adoptivo, Hijo_Adoptivo)
adopto(sergio, thiago).
adopto(andrea, thiago).

% Padrinazgo (Parentesco espiritual)
padrino_bautizo(freddy, alejandro).
madrina_bautizo(gabriela, sebastian).

% Unificación de paternidad legal/biológica
progenitor(X, Y) :- progenitor_biologico(X, Y).
progenitor(X, Y) :- adopto(X, Y).

% ==========================================
% 3. NÚCLEO FAMILIAR DIRECTO
% ==========================================

padre(X, Y) :- progenitor(X, Y), hombre(X).
madre(X, Y) :- progenitor(X, Y), mujer(X).

padre_biologico(X, Y) :- progenitor_biologico(X, Y), hombre(X).
madre_biologica(X, Y) :- progenitor_biologico(X, Y), mujer(X).

padre_adoptivo(X, Y) :- adopto(X, Y), hombre(X).
madre_adoptiva(X, Y) :- adopto(X, Y), mujer(X).

hijo(X, Y) :- progenitor(Y, X), hombre(X).
hija(X, Y) :- progenitor(Y, X), mujer(X).
hijo_adoptivo(X, Y) :- adopto(Y, X), hombre(X).
hija_adoptiva(X, Y) :- adopto(Y, X), mujer(X).

% Parejas
casados(X, Y) :- matrimonio(X, Y) ; matrimonio(Y, X).
esposo(X, Y) :- casados(X, Y), hombre(X).
esposa(X, Y) :- casados(X, Y), mujer(X).

ex_pareja(X, Y) :- divorciados(X, Y) ; divorciados(Y, X).
ex_esposo(X, Y) :- ex_pareja(X, Y), hombre(X).
ex_esposa(X, Y) :- ex_pareja(X, Y), mujer(X).

novios(X, Y) :- prometidos(X, Y) ; prometidos(Y, X).
prometido(X, Y) :- novios(X, Y), hombre(X).
prometida(X, Y) :- novios(X, Y), mujer(X).

% ==========================================
% 4. LÍNEA ASCENDENTE Y DESCENDENTE (5 GEN)
% ==========================================

abuelo(X, Y) :- padre(X, Z), progenitor(Z, Y).
abuela(X, Y) :- madre(X, Z), progenitor(Z, Y).
nieto(X, Y) :- (abuelo(Y, X) ; abuela(Y, X)), hombre(X).
nieta(X, Y) :- (abuelo(Y, X) ; abuela(Y, X)), mujer(X).

bisabuelo(X, Y) :- padre(X, Z), (abuelo(Z, Y) ; abuela(Z, Y)).
bisabuela(X, Y) :- madre(X, Z), (abuelo(Z, Y) ; abuela(Z, Y)).
bisnieto(X, Y) :- (bisabuelo(Y, X) ; bisabuela(Y, X)), hombre(X).
bisnieta(X, Y) :- (bisabuelo(Y, X) ; bisabuela(Y, X)), mujer(X).

tatarabuelo(X, Y) :- padre(X, Z), (bisabuelo(Z, Y) ; bisabuela(Z, Y)).
tatarabuela(X, Y) :- madre(X, Z), (bisabuelo(Z, Y) ; bisabuela(Z, Y)).
tataranieto(X, Y) :- (tatarabuelo(Y, X) ; tatarabuela(Y, X)), hombre(X).
tataranieta(X, Y) :- (tatarabuelo(Y, X) ; tatarabuela(Y, X)), mujer(X).

% Recursividad general segura
ancestro(X, Y) :- ancestro_seguro(X, Y, [X]).

ancestro_seguro(X, Y, _) :-
    progenitor(X, Y).
ancestro_seguro(X, Y, Visitados) :-
    progenitor(X, Z),
    \+ member(Z, Visitados),
    ancestro_seguro(Z, Y, [Z | Visitados]).

descendiente(X, Y) :- ancestro(Y, X).

% ==========================================
% 5. HERMANOS, MEDIOS HERMANOS Y HERMANASTROS
% ==========================================

hermanos_carnales(X, Y) :-
    padre(P, X), padre(P, Y),
    madre(M, X), madre(M, Y),
    X \= Y.

hermano(X, Y) :- hermanos_carnales(X, Y), hombre(X).
hermana(X, Y) :- hermanos_carnales(X, Y), mujer(X).

medio_hermano(X, Y) :-
    progenitor(P, X), progenitor(P, Y),
    X \= Y,
    \+ hermanos_carnales(X, Y),
    hombre(X).

media_hermana(X, Y) :-
    progenitor(P, X), progenitor(P, Y),
    X \= Y,
    \+ hermanos_carnales(X, Y),
    mujer(X).

% Hermanastros: hijos de parejas casadas sin lazo sanguíneo ni adopción mutua
hermanastro(X, Y) :-
    progenitor(P1, X), progenitor(P2, Y),
    casados(P1, P2),
    X \= Y,
    \+ progenitor(P1, Y),
    \+ progenitor(P2, X),
    hombre(X).

hermanastra(X, Y) :-
    progenitor(P1, X), progenitor(P2, Y),
    casados(P1, P2),
    X \= Y,
    \+ progenitor(P1, Y),
    \+ progenitor(P2, X),
    mujer(X).

% Agrupador general de hermandad para cálculos colaterales
fraternidad(X, Y) :-
    hermanos_carnales(X, Y) ;
    medio_hermano(X, Y) ; media_hermana(X, Y) ;
    hermanastro(X, Y) ; hermanastra(X, Y).

% ==========================================
% 6. FAMILIA ENSAMBLADA (Padrastros / Hijastros)
% ==========================================

padrastro(X, Y) :-
    progenitor(P, Y),
    esposo(X, P),
    X \= Y,
    \+ progenitor(X, Y).

madrastra(X, Y) :-
    progenitor(P, Y),
    esposa(X, P),
    X \= Y,
    \+ progenitor(X, Y).

hijastro(X, Y) :- (padrastro(Y, X) ; madrastra(Y, X)), hombre(X).
hijastra(X, Y) :- (padrastro(Y, X) ; madrastra(Y, X)), mujer(X).

% Figura parental ampliada (progenitor biológico/adoptivo o padrastro/madrastra)
figura_parental(X, Y) :- progenitor(X, Y).
figura_parental(X, Y) :- padrastro(X, Y).
figura_parental(X, Y) :- madrastra(X, Y).

% ==========================================
% 7. LÍNEA COLATERAL (Tíos, Primos, Sobrinos)
% ==========================================

% Tíos carnales y políticos
tio(X, Y) :-
    progenitor(P, Y),
    ( (fraternidad(X, P), hombre(X))
    ; (fraternidad(Z, P), esposo(X, Z)) ),
    X \= Y.

tia(X, Y) :-
    progenitor(P, Y),
    ( (fraternidad(X, P), mujer(X))
    ; (fraternidad(Z, P), esposa(X, Z)) ),
    X \= Y.

sobrino(X, Y) :- (tio(Y, X) ; tia(Y, X)), hombre(X).
sobrina(X, Y) :- (tio(Y, X) ; tia(Y, X)), mujer(X).

% Primos hermanos (primer grado colateral)
primo(X, Y) :-
    progenitor(P1, X), progenitor(P2, Y),
    fraternidad(P1, P2),
    X \= Y,
    hombre(X).

prima(X, Y) :-
    progenitor(P1, X), progenitor(P2, Y),
    fraternidad(P1, P2),
    X \= Y,
    mujer(X).

% Primos segundos (hijos de primos hermanos)
primo_segundo(X, Y) :-
    progenitor(P1, X), progenitor(P2, Y),
    (primo(P1, P2) ; prima(P1, P2)),
    X \= Y,
    hombre(X).

prima_segunda(X, Y) :-
    progenitor(P1, X), progenitor(P2, Y),
    (primo(P1, P2) ; prima(P1, P2)),
    X \= Y,
    mujer(X).

% Tíos abuelos y sobrinos nietos
tio_abuelo(X, Y) :- (abuelo(A, Y) ; abuela(A, Y)), fraternidad(X, A), X \= Y, hombre(X).
tia_abuela(X, Y) :- (abuelo(A, Y) ; abuela(A, Y)), fraternidad(X, A), X \= Y, mujer(X).

sobrino_nieto(X, Y) :- (tio_abuelo(Y, X) ; tia_abuela(Y, X)), hombre(X).
sobrina_nieta(X, Y) :- (tio_abuelo(Y, X) ; tia_abuela(Y, X)), mujer(X).

% ==========================================
% 8. FAMILIA POLÍTICA EXTENDIDA (Afinidad)
% ==========================================

suegro(X, Y) :- (casados(Y, Z) ; novios(Y, Z)), padre(X, Z), X \= Y.
suegra(X, Y) :- (casados(Y, Z) ; novios(Y, Z)), madre(X, Z), X \= Y.

yerno(X, Y) :- (suegro(Y, X) ; suegra(Y, X)), hombre(X).
nuera(X, Y) :- (suegro(Y, X) ; suegra(Y, X)), mujer(X).

cunado(X, Y) :-
    ( (casados(Y, Z), fraternidad(X, Z))
    ; (fraternidad(Y, Z), esposo(X, Z)) ),
    X \= Y,
    hombre(X).

cunada(X, Y) :-
    ( (casados(Y, Z), fraternidad(X, Z))
    ; (fraternidad(Y, Z), esposa(X, Z)) ),
    X \= Y,
    mujer(X).

% Concuñados: personas casadas con dos hermanos entre sí
concunado(X, Y) :-
    casados(X, P1),
    casados(Y, P2),
    fraternidad(P1, P2),
    X \= Y,
    hombre(X).

concunada(X, Y) :-
    casados(X, P1),
    casados(Y, P2),
    fraternidad(P1, P2),
    X \= Y,
    mujer(X).

% Consuegros
consuegro(X, Y) :-
    progenitor(X, H1), progenitor(Y, H2),
    casados(H1, H2),
    X \= Y,
    hombre(X).

consuegra(X, Y) :-
    progenitor(X, H1), progenitor(Y, H2),
    casados(H1, H2),
    X \= Y,
    mujer(X).

% ==========================================
% 9. PARENTESCO ESPIRITUAL (Compadrazgo)
% ==========================================

ahijado(X, Y) :- (padrino_bautizo(Y, X) ; madrina_bautizo(Y, X)), hombre(X).
ahijada(X, Y) :- (padrino_bautizo(Y, X) ; madrina_bautizo(Y, X)), mujer(X).

vinculo_compadrazgo(X, Y) :-
    progenitor(Y, Hijo),
    (padrino_bautizo(X, Hijo) ; madrina_bautizo(X, Hijo)),
    X \= Y.
vinculo_compadrazgo(X, Y) :-
    progenitor(X, Hijo),
    (padrino_bautizo(Y, Hijo) ; madrina_bautizo(Y, Hijo)),
    X \= Y.

compadre(X, Y) :- vinculo_compadrazgo(X, Y), hombre(X).
comadre(X, Y) :- vinculo_compadrazgo(X, Y), mujer(X).

% ==========================================
% 10. GRADOS DE PARENTESCO (HASTA 3.ER GRADO)
% ==========================================

% Consanguinidad (1.er, 2.do y 3.er grado)
grado_consanguinidad(X, Y, 1) :-
    (progenitor(X, Y) ; progenitor(Y, X)),
    X \= Y.

grado_consanguinidad(X, Y, 2) :-
    ( abuelo(X, Y) ; abuela(X, Y)
    ; nieto(X, Y) ; nieta(X, Y)
    ; hermanos_carnales(X, Y)
    ; medio_hermano(X, Y) ; media_hermana(X, Y) ),
    X \= Y.

grado_consanguinidad(X, Y, 3) :-
    ( bisabuelo(X, Y) ; bisabuela(X, Y)
    ; bisnieto(X, Y) ; bisnieta(X, Y)
    ; (progenitor(P, Y), (hermanos_carnales(X, P) ; medio_hermano(X, P) ; media_hermana(X, P)))
    ; (progenitor(P, X), (hermanos_carnales(Y, P) ; medio_hermano(Y, P) ; media_hermana(Y, P))) ),
    X \= Y.

% Afinidad (1.er, 2.do y 3.er grado)
grado_afinidad(X, Y, 1) :-
    ( suegro(X, Y) ; suegra(X, Y)
    ; yerno(X, Y) ; nuera(X, Y)
    ; padrastro(X, Y) ; madrastra(X, Y)
    ; hijastro(X, Y) ; hijastra(X, Y) ),
    X \= Y.

grado_afinidad(X, Y, 2) :-
    ( cunado(X, Y) ; cunada(X, Y)
    ; (casados(Y, Z), (abuelo(X, Z) ; abuela(X, Z)))
    ; (casados(X, Z), (abuelo(Y, Z) ; abuela(Y, Z))) ),
    X \= Y.

grado_afinidad(X, Y, 3) :-
    ( (progenitor(P, Y), fraternidad(Z, P), casados(X, Z))
    ; (progenitor(P, X), fraternidad(Z, P), casados(Y, Z))
    ; (casados(Y, Z), (bisabuelo(X, Z) ; bisabuela(X, Z)))
    ; (casados(X, Z), (bisabuelo(Y, Z) ; bisabuela(Y, Z))) ),
    X \= Y.

% ==========================================
% 11. CURIOSIDADES Y PARADOJAS GENEALÓGICAS (HASTA 3.ER GRADO)
% ==========================================

% Caso A: Abuelo de sí mismo (2.do grado)

hombre(ricardo).
hombre(esteban).
hombre(rafael).
hombre(pablo).
mujer(alicia).
mujer(lorena).

matrimonio(esteban, alicia).
matrimonio(ricardo, lorena).

progenitor_biologico(ricardo, esteban).
progenitor_biologico(alicia, lorena).
progenitor_biologico(esteban, rafael).
progenitor_biologico(alicia, rafael).
progenitor_biologico(ricardo, pablo).
progenitor_biologico(lorena, pablo).

% Caso B: Bisabuelo de sí mismo (3.er grado)

hombre(manuel).
hombre(ignacio).
mujer(susana).
mujer(raquel).
mujer(miriam).

matrimonio(ignacio, susana).
matrimonio(manuel, miriam).

progenitor_biologico(manuel, ignacio).
progenitor_biologico(susana, raquel).
progenitor_biologico(raquel, miriam).

% Caso C: Primos dobles

hombre(gustavo).
hombre(alfredo).
hombre(david).
hombre(victor).
hombre(ivan).
mujer(cecilia).
mujer(martha).
mujer(laura).
mujer(sandra).
mujer(clara).

matrimonio(gustavo, cecilia).
matrimonio(alfredo, martha).
matrimonio(david, laura).
matrimonio(victor, sandra).

progenitor_biologico(gustavo, david).
progenitor_biologico(cecilia, david).
progenitor_biologico(gustavo, victor).
progenitor_biologico(cecilia, victor).

progenitor_biologico(alfredo, laura).
progenitor_biologico(martha, laura).
progenitor_biologico(alfredo, sandra).
progenitor_biologico(martha, sandra).

progenitor_biologico(david, ivan).
progenitor_biologico(laura, ivan).
progenitor_biologico(victor, clara).
progenitor_biologico(sandra, clara).

% ==========================================
% REGLAS DE CURIOSIDADES Y PARADOJAS (1.°, 2.° Y 3.° GRADO)
% ==========================================

% Abuelo/a por línea ensamblada (figura parental de figura parental, o cónyuge de este)
abuelo_ensamblado(X, Y) :-
    figura_parental(P, Y),
    ( figura_parental(X, P)
    ; (figura_parental(A, P), casados(X, A)) ),
    hombre(X).

abuela_ensamblada(X, Y) :-
    figura_parental(P, Y),
    ( figura_parental(X, P)
    ; (figura_parental(A, P), casados(X, A)) ),
    mujer(X).

% Bisabuelo/a por línea ensamblada (3.er grado)
bisabuelo_ensamblado(X, Y) :-
    figura_parental(P, Y),
    ( (abuelo(A, P) ; abuela(A, P)), (X = A ; casados(X, A)) ),
    hombre(X).

bisabuela_ensamblada(X, Y) :-
    figura_parental(P, Y),
    ( (abuelo(A, P) ; abuela(A, P)), (X = A ; casados(X, A)) ),
    mujer(X).

% 1. Paradoja de 2.do grado: ser abuelo o abuela de sí mismo
es_su_propio_abuelo(X) :-
    abuelo_ensamblado(X, X).

es_su_propia_abuela(X) :-
    abuela_ensamblada(X, X).

% 2. Paradoja de 3.er grado: ser bisabuelo o bisabuela de sí mismo
es_su_propio_bisabuelo(X) :-
    bisabuelo_ensamblado(X, X).

es_su_propia_bisabuela(X) :-
    bisabuela_ensamblada(X, X).

% 3. Padre e hijo que también son yerno y suegro al mismo tiempo
suegro_ensamblado(X, Y) :-
    casados(Y, Z),
    figura_parental(X, Z),
    hombre(X),
    X \= Y.

padre_y_yerno(Padre, Hijo) :-
    padre(Padre, Hijo),
    suegro_ensamblado(Hijo, Padre).

hijo_y_suegro(Hijo, Padre) :-
    hijo(Hijo, Padre),
    suegro_ensamblado(Hijo, Padre).

% 4. Hijo que a la vez es tío
hijo_y_tio(Hijo, Persona) :-
    hijo(Hijo, Persona),
    figura_parental(Madrastra, Persona),
    fraternidad(Hijo, Madrastra),
    Hijo \= Persona.

% 5. Hermano que a la vez es nieto
hermano_y_nieto(X, Y) :-
    (hermano(X, Y) ; medio_hermano(X, Y)),
    abuelo_ensamblado(Y, X),
    X \= Y.

% 6. Primos dobles
primos_dobles(X, Y) :-
    padre(P1, X), padre(P2, Y),
    madre(M1, X), madre(M2, Y),
    fraternidad(P1, P2),
    fraternidad(M1, M2),
    X \= Y.

% ==========================================
% 12. DEMOSTRACIÓN AUTOMÁTICA EN CONSOLA
% ==========================================

demostrar_todo :-
    writeln('=== FAMILIA PRINCIPAL (5 GENERACIONES) ==='),
    findall(N, tatarabuelo(ernesto, N), Tats), sort(Tats, TatsU),
    format('Tataranietos de ernesto: ~w~n', [TatsU]),
    findall(C, compadre(C, javier), Comps), sort(Comps, CompsU),
    format('Compadres de javier: ~w~n', [CompsU]),
    findall(G3, grado_consanguinidad(santiago, G3, 3), G3s), sort(G3s, G3sU),
    format('Consanguinidad 3er grado de santiago: ~w~n', [G3sU]),
    nl,
    writeln('=== CURIOSIDADES Y PARADOJAS (HASTA 3ER GRADO) ==='),
    findall(A, es_su_propio_abuelo(A), Ab), sort(Ab, AbU),
    format('Abuelo de si mismo (2do grado): ~w~n', [AbU]),
    findall(B, es_su_propio_bisabuelo(B), Bis), sort(Bis, BisU),
    format('Bisabuelo de si mismo (3er grado): ~w~n', [BisU]),
    findall(P-H, padre_y_yerno(P, H), PY), sort(PY, PYU),
    format('Padre y yerno a la vez: ~w~n', [PYU]),
    findall(H-P, hijo_y_tio(H, P), HT), sort(HT, HTU),
    format('Hijo y tio a la vez: ~w~n', [HTU]),
    findall(X-Y, hermano_y_nieto(X, Y), HN), sort(HN, HNU),
    format('Hermano y nieto a la vez: ~w~n', [HNU]),
    findall(X-Y, primos_dobles(X, Y), PD), sort(PD, PDU),
    format('Primos dobles (4 abuelos compartidos): ~w~n', [PDU]).
