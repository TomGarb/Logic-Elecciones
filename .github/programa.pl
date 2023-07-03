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

ganador(Eleccion, Ganador):-
    elecciones(Eleccion),
    votos(Ganador, Votos, _, Eleccion),
    forall(votos(_, Votos2, _, Eleccion), Votos >= Votos2).

%1.2)
ganaSiempreElMismo :-
    elecciones(Eleccion),
    ganador(Eleccion, Ganador),
    forall((elecciones(Otra), Otra \= Eleccion), ganador(Otra, Ganador)).

%1.3)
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

%1.4) 
eleccionesConFraude(Eleccion):-
    huboFraude(Eleccion).
    

% Parte 2

%realizoAccion(franjaNaranja, lucha(salarioDocente)).
realizoAccion(franjaNaranja, gestionIndividual(excepcionCorrelativas, juanPerez, 2019)).
realizoAccion(franjaNaranja, obra(2019)).
realizoAccion(agosto29, lucha(salarioDocente)).
realizoAccion(agosto29, lucha(boletoEstudiantil)).

%2.1)
agrupacion(Agrupacion):-
    votos(Agrupacion,_,_,_).

agrupacionDemagogica(Agrupacion):-
    agrupacion(Agrupacion),
    noParticipoEn(lucha(_),Agrupacion),
    noParticipoEn(obra(_),Agrupacion),
    realizoAccion(Agrupacion,gestionIndividual(_,_,_)).

noParticipoEn(Que,Agrupacion):-
    not(realizoAccion(Agrupacion,Que)).


%2.2)

agrupacionBurocrata(Agrupacion):-
    agrupacion(Agrupacion),
    noParticipoEn(lucha(_),Agrupacion).

%2.3)

agrupacionTransparente(Agrupacion):-
    agrupacion(Agrupacion),
    forall(realizoAccion(Agrupacion,Accion), accionGenuina(Accion)).

accionGenuina(obra(Anio)):-
    not(elecciones(Anio)).
    
accionGenuina(lucha(_)).
        
accionGenuina(gestionIndividual(_,Persona,Anio)):-
    estudiantes(_, Anio, Persona).
    

agrupacionSimultanea(Agrupacion):-
    agrupacionBurocrata(Agrupacion),
    agrupacionDemagogica(Agrupacion).

agrupacionSimultanea(Agrupacion):-
    agrupacionBurocrata(Agrupacion),
    agrupacionTransparente(Agrupacion).

agrupacionSimultanea(Agrupacion):-
    agrupacionDemagogica(Agrupacion),
    agrupacionTransparente(Agrupacion).

agrupacionSimultanea(Agrupacion):-
    agrupacionBurocrata(Agrupacion),
    agrupacionDemagogica(Agrupacion),
    agrupacionTransparente(Agrupacion).


/*
noParticipoEn(Que,Agrupacion) no es inversible ya que el alcance de este predicado de limita a los predicados de tipos de agrupaciones, 
donde ya es previamente chequeado que Agrupacion sea correctamente una agrupacion.

Por ejemplo, cuando quevemos ver si agrupacionBurocrata(Agrupacion), aca se limita a Agrupacion a la base de conocimientos de agrupacion previamente conocida.

?- noParticipoEn(Que,Agrupacion).
false.


?- agrupacionBurocrata(Agrupacion).
Agrupacion = franjaNaranja . (Comentamos la accion de lucha de franja para que funcione)
*/
