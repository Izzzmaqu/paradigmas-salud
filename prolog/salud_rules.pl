% =========================
% CONDICIONES DE SALUD
% =========================

condicion(diabetes_tipo_2).
condicion(hipertension).
condicion(hipotiroidismo).
condicion(obesidad).
condicion(anemia).
condicion(intolerancia_lactosa).
condicion(celiaquia).

% =========================
% ALIMENTOS RECOMENDADOS
% =========================

alimento_recomendado(diabetes_tipo_2, avena).
alimento_recomendado(diabetes_tipo_2, vegetales_verdes).
alimento_recomendado(diabetes_tipo_2, legumbres).

alimento_recomendado(hipertension, banano).
alimento_recomendado(hipertension, espinaca).
alimento_recomendado(hipertension, avena).

alimento_recomendado(hipotiroidismo, pescado).
alimento_recomendado(hipotiroidismo, huevos).
alimento_recomendado(hipotiroidismo, frutas).

alimento_recomendado(obesidad, proteina_magra).
alimento_recomendado(obesidad, vegetales_verdes).
alimento_recomendado(obesidad, agua).

alimento_recomendado(anemia, carnes_magras).
alimento_recomendado(anemia, lentejas).
alimento_recomendado(anemia, espinaca).

alimento_recomendado(intolerancia_lactosa, leche_deslactosada).
alimento_recomendado(intolerancia_lactosa, yogurt_sin_lactosa).
alimento_recomendado(intolerancia_lactosa, almendras).

alimento_recomendado(celiaquia, arroz).
alimento_recomendado(celiaquia, quinoa).
alimento_recomendado(celiaquia, papa).

% =========================
% ALIMENTOS RESTRINGIDOS
% =========================

alimento_restringido(diabetes_tipo_2, azucar_refinada).
alimento_restringido(diabetes_tipo_2, pan_blanco).
alimento_restringido(diabetes_tipo_2, bebidas_azucaradas).

alimento_restringido(hipertension, sal_excesiva).
alimento_restringido(hipertension, embutidos).
alimento_restringido(hipertension, comida_procesada).

alimento_restringido(hipotiroidismo, ultraprocesados).
alimento_restringido(hipotiroidismo, exceso_soya).

alimento_restringido(obesidad, frituras).
alimento_restringido(obesidad, comida_rapida).
alimento_restringido(obesidad, postres_industriales).

alimento_restringido(anemia, exceso_cafe).
alimento_restringido(anemia, alcohol_excesivo).

alimento_restringido(intolerancia_lactosa, leche_entera).
alimento_restringido(intolerancia_lactosa, queso_regular).

alimento_restringido(celiaquia, trigo).
alimento_restringido(celiaquia, cebada).
alimento_restringido(celiaquia, centeno).

% =========================
% GRUPOS DE ALIMENTOS Y PROPIEDADES
% =========================

grupo_alimento(avena, carbohidratos).
grupo_alimento(arroz, carbohidratos).
grupo_alimento(quinoa, carbohidratos).
grupo_alimento(papa, carbohidratos).
grupo_alimento(legumbres, carbohidratos).
grupo_alimento(lentejas, carbohidratos).

grupo_alimento(pescado, proteinas).
grupo_alimento(huevos, proteinas).
grupo_alimento(carnes_magras, proteinas).
grupo_alimento(proteina_magra, proteinas).
grupo_alimento(yogurt_sin_lactosa, proteinas).

grupo_alimento(almendras, grasas).
grupo_alimento(pescado, grasas).
grupo_alimento(aceite_oliva, grasas).
grupo_alimento(aguacate, grasas).

grupo_alimento(espinaca, vitaminas).
grupo_alimento(frutas, vitaminas).
grupo_alimento(banano, vitaminas).
grupo_alimento(vegetales_verdes, vitaminas).

grupo_alimento(avena, fibra).
grupo_alimento(vegetales_verdes, fibra).
grupo_alimento(frutas, fibra).
grupo_alimento(lentejas, fibra).

% =========================
% TIPOS DE ACTIVIDAD FISICA
% =========================

nivel_actividad(sedentario).
nivel_actividad(levemente_activo).
nivel_actividad(moderadamente_activo).
nivel_actividad(muy_activo).

actividad(caminata_suave, aerobica).
actividad(bicicleta_estatica, aerobica).
actividad(natacion, aerobica).
actividad(trote_suave, aerobica).
actividad(caminata_rapida, aerobica).
actividad(ciclismo, aerobica).
actividad(eliptica, aerobica).

actividad(musculacion_ligera, anaerobica).
actividad(pesas, anaerobica).
actividad(calisthenia, anaerobica).

actividad(yoga, bajo_impacto).
actividad(pilates, bajo_impacto).
actividad(estiramientos, bajo_impacto).

actividad(hiit, alta_intensidad).
actividad(sprints, alta_intensidad).
actividad(crossfit, alta_intensidad).

nivel_esfuerzo(aerobica, medio).
nivel_esfuerzo(anaerobica, alto).
nivel_esfuerzo(bajo_impacto, bajo).
nivel_esfuerzo(alta_intensidad, muy_alto).

beneficio(aerobica, mejora_cardiovascular).
beneficio(aerobica, mejora_resistencia).

beneficio(anaerobica, ganancia_muscular).
beneficio(anaerobica, aumento_fuerza).

beneficio(bajo_impacto, protege_articulaciones).
beneficio(bajo_impacto, mejora_movilidad).

beneficio(alta_intensidad, quema_grasa).
beneficio(alta_intensidad, mejora_condicion_fisica).

% =========================
% EJERCICIOS RECOMENDADOS POR CONDICION
% =========================

ejercicio_recomendado(diabetes_tipo_2, sedentario, caminata_suave).
ejercicio_recomendado(diabetes_tipo_2, levemente_activo, bicicleta_estatica).
ejercicio_recomendado(diabetes_tipo_2, moderadamente_activo, trote_suave).
ejercicio_recomendado(diabetes_tipo_2, muy_activo, hiit).
ejercicio_recomendado(diabetes_tipo_2, muy_activo, ciclismo).

ejercicio_recomendado(hipertension, sedentario, caminata_suave).
ejercicio_recomendado(hipertension, levemente_activo, yoga).
ejercicio_recomendado(hipertension, moderadamente_activo, natacion).
ejercicio_recomendado(hipertension, muy_activo, natacion).

ejercicio_recomendado(hipotiroidismo, sedentario, caminata_suave).
ejercicio_recomendado(hipotiroidismo, levemente_activo, musculacion_ligera).
ejercicio_recomendado(hipotiroidismo, moderadamente_activo, bicicleta_estatica).
ejercicio_recomendado(hipotiroidismo, muy_activo, musculacion_ligera).

ejercicio_recomendado(obesidad, sedentario, caminata_suave).
ejercicio_recomendado(obesidad, levemente_activo, bicicleta_estatica).
ejercicio_recomendado(obesidad, moderadamente_activo, natacion).
ejercicio_recomendado(obesidad, muy_activo, hiit).

ejercicio_recomendado(anemia, sedentario, yoga).
ejercicio_recomendado(anemia, levemente_activo, caminata_suave).
ejercicio_recomendado(anemia, moderadamente_activo, bicicleta_estatica).
ejercicio_recomendado(anemia, muy_activo, trote_suave).

ejercicio_recomendado(intolerancia_lactosa, sedentario, caminata_suave).
ejercicio_recomendado(intolerancia_lactosa, levemente_activo, trote_suave).
ejercicio_recomendado(intolerancia_lactosa, moderadamente_activo, natacion).
ejercicio_recomendado(intolerancia_lactosa, muy_activo, hiit).

ejercicio_recomendado(celiaquia, sedentario, caminata_suave).
ejercicio_recomendado(celiaquia, levemente_activo, yoga).
ejercicio_recomendado(celiaquia, moderadamente_activo, trote_suave).
ejercicio_recomendado(celiaquia, muy_activo, musculacion_ligera).


% =========================
% OBJETIVOS DE BIENESTAR
% =========================

objetivo(perdida_peso).
objetivo(ganancia_muscular).
objetivo(mantenimiento).
objetivo(mejora_cardiovascular).
objetivo(reduccion_estres).

ejercicio_por_objetivo(perdida_peso, caminata_suave).
ejercicio_por_objetivo(perdida_peso, bicicleta_estatica).

ejercicio_por_objetivo(ganancia_muscular, musculacion_ligera).
ejercicio_por_objetivo(ganancia_muscular, pesas).
ejercicio_por_objetivo(ganancia_muscular, calisthenia).

ejercicio_por_objetivo(mantenimiento, yoga).
ejercicio_por_objetivo(mantenimiento, pilates).
ejercicio_por_objetivo(mantenimiento, estiramientos).

ejercicio_por_objetivo(mejora_cardiovascular, natacion).
ejercicio_por_objetivo(mejora_cardiovascular, ciclismo).
ejercicio_por_objetivo(mejora_cardiovascular, caminata_rapida).
ejercicio_por_objetivo(reduccion_estres, yoga).


% =========================
% DESCANSO Y SUEÑO
% =========================

horas_sueno_recomendadas(adulto, 7, 9).

habito_descanso(alto_estres, meditacion_nocturna).
habito_descanso(alto_estres, evitar_pantallas_antes_dormir).
habito_descanso(pocas_horas_sueno, dormir_horario_regular).
habito_descanso(pocas_horas_sueno, evitar_cafe_nocturno).
habito_descanso(sedentario, pausas_activas_diarias).

% =========================
% NIVELES DE ESTRES
% =========================

nivel_estres(bajo).
nivel_estres(medio).
nivel_estres(alto).

recomendacion_estres(bajo, mantener_rutina_saludable).
recomendacion_estres(bajo, caminatas_recreativas).

recomendacion_estres(medio, ejercicios_respiracion).
recomendacion_estres(medio, yoga).

recomendacion_estres(alto, meditacion_nocturna).
recomendacion_estres(alto, evitar_pantallas_antes_dormir).
recomendacion_estres(alto, respiracion_profunda).

% =========================
% REGLAS DE CONSULTA SIMPLE
% =========================

recomendar_alimento(Condicion, Alimento) :-
    alimento_recomendado(Condicion, Alimento).

restringir_alimento(Condicion, Alimento) :-
    alimento_restringido(Condicion, Alimento).

recomendar_ejercicio(Condicion, NivelActividad, Ejercicio) :-
    ejercicio_recomendado(Condicion, NivelActividad, Ejercicio).

recomendar_ejercicio_objetivo(Objetivo, Ejercicio) :-
    ejercicio_por_objetivo(Objetivo, Ejercicio).

recomendar_descanso(Perfil, Habito) :-
    habito_descanso(Perfil, Habito).

% =========================
% INTERSECCIONES DE CONDICIONES
% =========================

recomendar_alimento_multiple(Condicion1, Condicion2, Alimento) :-
    alimento_recomendado(Condicion1, Alimento),
    alimento_recomendado(Condicion2, Alimento).

restringir_alimento_multiple(Condicion1, Condicion2, Alimento) :-
    alimento_restringido(Condicion1, Alimento);
    alimento_restringido(Condicion2, Alimento).

recomendar_ejercicio_seguro(Condicion, NivelActividad, Objetivo, Ejercicio) :-
    ejercicio_recomendado(Condicion, NivelActividad, Ejercicio),
    ejercicio_por_objetivo(Objetivo, Ejercicio).

recomendacion_integral(Condicion, NivelActividad, Objetivo, Alimento, Ejercicio) :-
    recomendar_alimento(Condicion, Alimento),
    recomendar_ejercicio_seguro(Condicion, NivelActividad, Objetivo, Ejercicio).

% =========================
% CONSULTAS SOBRE PROPIEDADES DE ALIMENTOS
% =========================

propiedad_alimento(Alimento, Propiedad) :-
    grupo_alimento(Alimento, Propiedad).

% =========================
% CONSULTAS SOBRE ACTIVIDAD FISICA
% =========================

beneficio_ejercicio(Ejercicio, Beneficio) :-
    actividad(Ejercicio, Tipo),
    beneficio(Tipo, Beneficio).

esfuerzo_ejercicio(Ejercicio, Nivel) :-
    actividad(Ejercicio, Tipo),
    nivel_esfuerzo(Tipo, Nivel).