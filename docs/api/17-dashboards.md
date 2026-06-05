# Dashboards

Base path: `/api/v1`

Dashboards devem devolver agregados prontos para UI. O frontend nao deve calcular totais financeiros, matriculas bloqueadas ou metricas de candidaturas a partir de listas completas.

## Dashboard principal

```http
GET /dashboard?anoLectivoId=&periodoLectivoId=
```

O backend deve detectar a role/permissao do utilizador e devolver a variante adequada.

Response `200` para admin/coordenador:

```json
{
  "data": {
    "periodo": {
      "anoLectivo": 2026,
      "periodoLectivo": "1o Trimestre"
    },
    "cards": {
      "candidaturasPendentes": 12,
      "estudantesActivos": 184,
      "matriculasPendentesPagamento": 9,
      "turmasActivas": 6,
      "pendenciasFinanceiras": 21,
      "receitaMes": 124500
    },
    "candidaturas": {
      "pendentes": 12,
      "aprovadas": 38,
      "rejeitadas": 4
    },
    "financeiro": {
      "recebidoHoje": 9500,
      "recebidoMes": 124500,
      "emAberto": 38200,
      "vencido": 11950
    },
    "academico": {
      "pautasRascunho": 8,
      "pautasSubmetidas": 3,
      "pautasAprovadas": 12
    }
  }
}
```
```

## Dashboard financeiro

```http
GET /dashboard/financeiro?anoLectivoId=&dataInicio=&dataFim=
```

Response `200`:

```json
{
  "data": {
    "resumo": {
      "recebido": 124500,
      "pendente": 38200,
      "vencido": 11950,
      "pagamentosAnulados": 2
    },
    "porTipo": [
      {
        "tipo": "taxa_matricula",
        "label": "Taxa de matricula",
        "recebido": 18000,
        "pendente": 6000
      }
    ],
    "ultimosPagamentos": [
      {
        "id": "d68bd17d-0364-4ae8-b4e6-f8fe7bba98a6",
        "numeroRecibo": "REC-2026-0001",
        "estudante": "Celeste Macamo",
        "valorTotal": 600,
        "metodo": "numerario",
        "pagoAt": "2026-05-31T12:30:00Z"
      }
    ]
  }
}
```

## Dashboard academico

```http
GET /dashboard/academico?anoLectivoId=&periodoLectivoId=
```

Response `200`:

```json
{
  "data": {
    "turmas": {
      "activas": 6,
      "porIniciar": 2,
      "encerradas": 1
    },
    "cadeiras": {
      "ofertasActivas": 18,
      "semProfessor": 4
    },
    "pautas": {
      "rascunho": 8,
      "submetidas": 3,
      "aprovadas": 12
    },
    "renovacoes": {
      "aptos": 42,
      "bloqueados": 9,
      "renovados": 31
    }
  }
}
```

## Dashboard do professor

```http
GET /dashboard/professor?anoLectivoId=&periodoLectivoId=
```

Response `200`:

```json
{
  "data": {
    "cards": {
      "pautasRascunho": 3,
      "pautasSubmetidas": 1,
      "turmas": 2,
      "estudantes": 58
    },
    "pautasRecentes": [
      {
        "id": "86c3fcd7-9f8c-43d7-8e35-3329fdf718d0",
        "cadeira": "Introducao a Teologia",
        "turma": "1o Ano - Pos-Laboral",
        "periodo": "1o Trimestre",
        "estado": "rascunho"
      }
    ]
  }
}
```

## Dashboard de candidaturas

```http
GET /dashboard/candidaturas?anoLectivoId=
```

Response `200`:

```json
{
  "data": {
    "resumo": {
      "pendentes": 12,
      "aprovadas": 38,
      "rejeitadas": 4
    },
    "porCurso": [
      {
        "cursoId": "524c399e-f269-4810-b51b-6615b57138e6",
        "curso": "Teologia Basica",
        "pendentes": 8,
        "aprovadas": 24,
        "rejeitadas": 2
      }
    ],
    "ultimas": [
      {
        "id": "0bb63f4f-2ccb-4496-a859-483afed27532",
        "numeroPedido": "CAND-2026-0001",
        "nomeCompleto": "Celeste Macamo",
        "curso": "Teologia Basica",
        "estado": "pendente",
        "submetidaAt": "2026-05-31T10:00:00Z"
      }
    ]
  }
}
