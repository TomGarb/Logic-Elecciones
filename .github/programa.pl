elecciones(2017).
elecciones(2019).

estudiantes(sistemas, 2019, juanPerez).
estudiantes(sistemas, 2019, unter).
estudiantes(sistemas, 2019, mathy).
estudiantes(sistemas, 2017, unter).
estudiantes(sistemas, 2017, mathy).
estudiantes(sistemas, 2018, unter).

votos(franjaNaranja, 213, sistemas, 2017).
votos(franjaNaranja, 21323, sistemas, 2019).
votos(agosto29, 21323, sistemas, 2019).

%Parte 1
%1.1)
unicoPostulante(Eleccion, Carrera):-
    findall(Partido, votos(Partido, _, Carrera, Eleccion), Lista),
    length(Lista, 1).

ganadorDeLaEleccion(Eleccion, Carrera, Ganador):-
    elecciones(Eleccion),
    not(unicoPostulante(Eleccion, Carrera)),
    votos(Partido1, Votos1, Carrera, Eleccion),
    votos(Partido2, Votos2, Carrera, Eleccion),
    Partido1 \= Partido2,
    Votos1 > Votos2,
    Ganador = Partido1.

ganadorDeLaEleccion(Eleccion, Carrera, Ganador):-
    elecciones(Eleccion),
    not(unicoPostulante(Eleccion, Carrera)),
    votos(Partido1, Votos1, Carrera, Eleccion),
    votos(Partido2, Votos2, Carrera, Eleccion),
    Partido1 \= Partido2,
    Votos1 is Votos2,
    Ganador = nadie.

ganadorDeLaEleccion(Eleccion, Carrera, Ganador):-
    elecciones(Eleccion),
    unicoPostulante(Eleccion, Carrera),
    votos(Partido, _, Carrera, Eleccion),
    Ganador = Partido.

%1.2)
ganaSiempreElMismo():-
    findall(Ganador, ganadorDeLaEleccion(_,_,Ganador), Ganadores),
    list_to_set(Ganadores, Set),
    length(Set,1).

%1.3)
%votosTotales no inversible
votosTotales(Eleccion, Cantidad):-
    findall(Votos, votos(_, Votos, _, Eleccion), Lista),
    sumlist(Lista, Cantidad).

estudiantesEnElPadron(Eleccion, Cantidad):-
    findall(Estudiante, estudiantes(_, Eleccion, Estudiante), Lista),
    length(Lista, Cantidad).

huboFraude(Eleccion):-
    elecciones(Eleccion),
    votosTotales(Eleccion, Votos),
    estudiantesEnElPadron(Eleccion, Estudiantes),
    Votos \= Estudiantes.

%1.4) Probar despues de hacer el 1.1
eleccionesEnLaQueHuboFraude(Lista):-
    findall(Eleccion, huboFraude(Eleccion), Lista).   

% Parte 2

realizoAccion(franjaNaranja, lucha(salarioDocente)).
realizoAccion(franjaNaranja, gestionIndividual(excepcionCorrelativas, juanPerez, 2019)).
realizoAccion(franjaNaranja, obra(2019)).
realizoAccion(agosto29, lucha(salarioDocente)).
realizoAccion(agosto29, lucha(boletoEstudiantil)).

%2.1)

agrupacionDemagogica(Agrupacion):-
    votos(Agrupacion,_,_,_),
    noParticipoEnLuchas(Agrupacion),
    noParticipoEnObras(Agrupacion),
    realizoAccion(Agrupacion,gestionIndividual(_,_,_)).

noParticipoEnLuchas(Agrupacion):-
    not(realizoAccion(Agrupacion,lucha(_))).

noParticipoEnObras(Agrupacion):-
    not(realizoAccion(Agrupacion,obras(_))).
%2.2)

agrupacionBurocrata(Agrupacion):-
    votos(Agrupacion,_,_,_),
    noParticipoEnLuchas(Agrupacion).

%2.3)

agrupacionTransparente(Agrupacion):-
    votos(Agrupacion,_,_,_),
    forall(Agrupacion,agrupacionTransparente(Agrupacion)).
    

agrupacionTransparente(Agrupacion):-
    votos(Agrupacion,_,_,_),
    realizoAccion(Agrupacion,obra(not(elecciones((anio))))).

agrupacionTransparente(Agrupacion):-
    votos(Agrupacion,_,_,_),
    realizoAccion(Agrupacion,gestionIndividual(_,estudiantes(_,Estudiante,Anio))),
    estudiantes(_,AnioEstudiante,Estudiante),
    elecciones(Anio),
    AnioEstudiante=Anio.

agrupacionTransparente(Agrupacion):-
    votos(Agrupacion,_,_,_),
    realizoAccion(Agrupacion,lucha(_)).