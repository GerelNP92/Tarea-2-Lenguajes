# Tarea 2 - Prolog

**Nombre:** Gerel Negreira Peruzzi  
**Carnet:** 09-11163

## Archivos

- `prelaciones.pl` - Problema 1 sobre prelaciones de materias
- `academico.pl` - Problema 2 sobre base de datos académica

## Problema 1: Prelaciones

Implementé dos predicados:
- `prelacion_directa(A, B)` - chequea si A es prelación directa de B
- `prelacion_total(A, B)` - chequea si A es prelación de B (directa o indirecta)

El segundo usa recursión para encontrar prelaciones transitivas.

## Problema 2: Base de Datos

Los predicados implementados son:
- `profesor_de(Prof, Est)` - verifica si un profesor le da clases a un estudiante
- `aprobado(Est, Mat)` - verifica si aprobó con nota >= 50
- `aplazado(Est)` - verifica si tiene alguna materia con nota < 50
- `cursando_sin_nota(Est, Mat)` - usa negación para verificar si cursa algo sin nota

## Cómo usar

```bash
swipl prelaciones.pl
```

Luego haces las consultas normales de prolog.

Lo mismo con `academico.pl`.