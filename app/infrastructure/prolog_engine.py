import itertools

from pyswip import Prolog


prolog = Prolog()
prolog.consult("prolog/salud_rules.pl")


def _valores(query: str, variable: str = "X") -> set:
    return {r[variable] for r in prolog.query(query)}


def _ejercicios_multi(condiciones, perfil):
    # recomendar_ejercicio_seguro toma una sola condicion; unir por condicion
    # equivale a filtrar por objetivo antes o despues (union/interseccion distribuyen)
    seguros = set()
    sin_filtrar = set()
    for condicion in condiciones:
        seguros |= _valores(
            f"recomendar_ejercicio_seguro({condicion}, {perfil.nivel_actividad}, "
            f"{perfil.objetivo}, X)"
        )
        sin_filtrar |= _valores(
            f"recomendar_ejercicio({condicion}, {perfil.nivel_actividad}, X)"
        )
    return sorted(seguros) if seguros else sorted(sin_filtrar)


def obtener_recomendaciones_desde_prolog(perfil):
    condiciones = perfil.condiciones
    descanso = set()

    if len(condiciones) < 2:
        # sin cambios respecto al comportamiento original
        recomendados = set()
        restringidos = set()
        ejercicios = set()

        for condicion in condiciones:
            for r in prolog.query(f"recomendar_alimento({condicion}, X)"):
                recomendados.add(r["X"])
            for r in prolog.query(f"restringir_alimento({condicion}, X)"):
                restringidos.add(r["X"])
            for r in prolog.query(
                f"recomendar_ejercicio({condicion}, {perfil.nivel_actividad}, X)"
            ):
                ejercicios.add(r["X"])

        ejercicios_objetivo = _valores(
            f"recomendar_ejercicio_objetivo({perfil.objetivo}, X)"
        )
        ejercicios_finales = sorted(ejercicios.intersection(ejercicios_objetivo))
        if not ejercicios_finales:
            ejercicios_finales = sorted(ejercicios)

    elif len(condiciones) == 2:
        # recomendacion_integral no se usa: toma una sola condicion y
        # devuelve pares (alimento, ejercicio) cruzados, no listas separadas
        condicion_uno, condicion_dos = condiciones
        recomendados = _valores(
            f"recomendar_alimento_multiple({condicion_uno}, {condicion_dos}, X)"
        )
        restringidos = _valores(
            f"restringir_alimento_multiple({condicion_uno}, {condicion_dos}, X)"
        )
        ejercicios_finales = _ejercicios_multi(condiciones, perfil)

    else:
        # las reglas *_multiple solo aceptan pares; se combinan todos los
        # pares posibles y se unen los resultados
        recomendados = set()
        restringidos = set()
        for condicion_uno, condicion_dos in itertools.combinations(condiciones, 2):
            recomendados |= _valores(
                f"recomendar_alimento_multiple({condicion_uno}, {condicion_dos}, X)"
            )
            restringidos |= _valores(
                f"restringir_alimento_multiple({condicion_uno}, {condicion_dos}, X)"
            )
        ejercicios_finales = _ejercicios_multi(condiciones, perfil)

    if perfil.nivel_estres:
        consulta_descanso = list(
            prolog.query(f"recomendar_descanso({perfil.nivel_estres}, X)")
        )
        for r in consulta_descanso:
            descanso.add(r["X"])

    return {
        "perfil": perfil,
        "alimentacion": {
            "recomendados": sorted(recomendados),
            "restringidos": sorted(restringidos)
        },
        "ejercicio": ejercicios_finales,
        "descanso": sorted(descanso)
    }
