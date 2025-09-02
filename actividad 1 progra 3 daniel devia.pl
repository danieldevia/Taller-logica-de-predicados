%genero
hombre(bart).
hombre(homero).
hombre(helbert).
hombre(abraham).
hombre(clancy).

mujer(lisa).
mujer(maggie).
mujer(ling).
mujer(marge).
mujer(patty).
mujer(selma).
mujer(jacqueline).
mujer(mona).

%relaciones directas

padre(homero,bart).
padre(homero,lisa).
padre(homero,maggie).
padre(abraham,homero).
padre(abraham,helbert).
padre(clancy,patty).
padre(clancy,selma).
padre(clancy,marge).

madre(marge,bart).
madre(marge,lisa).
madre(marge,maggie).
madre(mona,homero).
madre(selma,ling).
madre(jacqueline,marge).
madre(jacqueline,patty).
madre(jacqueline,selma).

esposos(marge,homero).
esposos(homero,marge).
esposos(clancy,jacqueline).
esposos(jacqueline,clancy).

%reglas
progenitor(X,Y):- madre(X,Y); padre(X,Y).

abuelo(X,Y):- padre(X,Z),
    progenitor(Z,Y).

abuela(X,Y):- madre(X,Z),
    progenitor(Z,Y).

nieto(X,Y):- (abuelo(Y,X);abuela(Y,X)); hombre(X).
nieta(X,Y):- (abuelo(Y,X);abuela(Y,X)); mujer(X).

hermano(X,Y):- progenitor(Z,X),progenitor(Z,Y), X \= Y.

tio(X,Y):- progenitor(Z,Y), hermano(Z,X),hombre(X).
tia(X,Y):- progenitor(Z,Y), hermano(Z,X),mujer(X).

sobrino(X,Y):- tio(Y,X); tia(Y,X).

primos(X,Y):- progenitor(Z,X), progenitor(W,Y), hermano(Z,W).

cuñado(X,Y):- esposos(Y,Z), hermano(Z,X).

%segundo ejercicio

enemigo(corea).
estadounidense(coronelwest).
venderarmas(coronelwest,corea).
criminal(X,Y):- enemigo(Y), estadounidense(X),venderarmas(X,Y).


























