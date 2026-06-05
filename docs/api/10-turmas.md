# Turmas

Base path: `/api/v1`

Turma e a unidade operacional onde estudantes sao agrupados por curso, regime, ano curricular e ano lectivo. Ela tambem serve de base para inferir a turma de novos estudantes aprovados em candidaturas.

## Estados

```text
por_iniciar | activa | encerrada | cancelada
```

## Regra de inferencia de turma

Ao aprovar candidatura, o backend deve encontrar uma turma com:

- mesmo `cursoId` da candidatura;
- mesmo `regimeId` da candidatura;
- `anoCurricular = 1`;
- ano lectivo activo;
- estado `por_iniciar` ou `activa`;
- vagas disponiveis.

Se nao existir turma compativel, a aprovacao deve falhar com `409 turma_nao_disponivel`. O frontend nao envia `turmaId` na aprovacao.

## Listar turmas

```http
GET /turmas?search=&cursoId=&regimeId=&anoLectivoId=&anoCurricular=&estado=&comVagas=&page=1&pageSize=20&sort=nome
```

Query params:

| Campo | Tipo | Regra |
| --- | --- | --- |
| `search` | string | Pesquisa por nome, curso ou regime. |
| `cursoId` | uuid | Filtra por curso. |
| `regimeId` | uuid | Filtra por regime. |
| `anoLectivoId` | uuid | Filtra pelo ano lectivo. |
| `anoCurricular` | integer | Minimo 1. Maximo depende da duracao do curso. |
| `estado` | enum | `por_iniciar`, `activa`, `encerrada`, `cancelada`. |
| `comVagas` | boolean | Quando `true`, retorna apenas turmas com capacidade disponivel. |

Response `200`:

```json
{
  "data": [
    {
      "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
      "nome": "1o Ano - Pos-Laboral",
      "curso": {
        "id": "524c399e-f269-4810-b51b-6615b57138e6",
        "codigo": "TEO-BAS",
        "nome": "Teologia Basica"
      },
      "regime": {
        "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
        "nome": "Pos-Laboral"
      },
      "anoLectivo": {
        "id": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76",
        "ano": 2026,
        "estado": "activo"
      },
      "anoCurricular": 1,
      "horario": {
        "horaInicio": "18:00",
        "horaFim": "20:30"
      },
      "capacidade": 45,
      "ocupacao": 18,
      "vagas": 27,
      "estado": "activa"
    }
  ],
  "meta": {
    "page": 1,
    "pageSize": 20,
    "total": 1,
    "totalPages": 1
  }
}
```

## Criar turma

```http
POST /turmas
```

Request:

```json
{
  "nome": "1o Ano - Pos-Laboral",
  "cursoId": "524c399e-f269-4810-b51b-6615b57138e6",
  "regimeId": "2707c90e-4374-4d36-b63d-62a37717dd9b",
  "anoLectivoId": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76",
  "anoCurricular": 1,
  "horaInicio": "18:00",
  "horaFim": "20:30",
  "capacidade": 45,
  "estado": "por_iniciar"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `nome` | Obrigatorio, max 120. |
| `cursoId` | Obrigatorio, curso activo. |
| `regimeId` | Obrigatorio, regime activo. |
| `anoLectivoId` | Obrigatorio, ano lectivo existente e nao encerrado. |
| `anoCurricular` | Obrigatorio, integer, entre 1 e `curso.duracaoAnos`. |
| `horaInicio` | Obrigatorio, formato `HH:mm`. |
| `horaFim` | Obrigatorio, formato `HH:mm`, posterior a `horaInicio`. |
| `capacidade` | Obrigatorio, integer, minimo 1. |

Regra: nao deve existir outra turma com o mesmo curso, regime, ano lectivo, ano curricular e nome.

Response `201`:

```json
{
  "data": {
    "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
    "nome": "1o Ano - Pos-Laboral",
    "anoCurricular": 1,
    "horario": {
      "horaInicio": "18:00",
      "horaFim": "20:30"
    },
    "capacidade": 45,
    "ocupacao": 0,
    "vagas": 45,
    "estado": "por_iniciar",
    "createdAt": "2026-05-31T13:00:00Z"
  }
}
```

## Obter turma

```http
GET /turmas/:id
```

Response `200`:

```json
{
  "data": {
    "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
    "nome": "1o Ano - Pos-Laboral",
    "curso": {
      "id": "524c399e-f269-4810-b51b-6615b57138e6",
      "codigo": "TEO-BAS",
      "nome": "Teologia Basica"
    },
    "regime": {
      "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
      "nome": "Pos-Laboral"
    },
    "anoLectivo": {
      "id": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76",
      "ano": 2026
    },
    "anoCurricular": 1,
    "horario": {
      "horaInicio": "18:00",
      "horaFim": "20:30"
    },
    "capacidade": 45,
    "ocupacao": 18,
    "vagas": 27,
    "estado": "activa",
    "resumo": {
      "totalEstudantes": 18,
      "cadeirasAtribuidas": 6,
      "periodosComOferta": 1
    },
    "createdAt": "2026-05-31T13:00:00Z",
    "updatedAt": "2026-05-31T13:20:00Z"
  }
}
```

## Actualizar turma

```http
PATCH /turmas/:id
```

Request:

```json
{
  "nome": "1o Ano - Pos-Laboral",
  "horaInicio": "18:00",
  "horaFim": "20:30",
  "capacidade": 50,
  "estado": "activa"
}
```

Response `200`:

```json
{
  "data": {
    "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
    "nome": "1o Ano - Pos-Laboral",
    "capacidade": 50,
    "ocupacao": 18,
    "vagas": 32,
    "estado": "activa",
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

Erros:

```json
{
  "error": {
    "code": "capacidade_inferior_ocupacao",
    "message": "A capacidade nao pode ser menor que o numero actual de estudantes."
  }
}
```

## Estudantes da turma

```http
GET /turmas/:id/estudantes?search=&estado=&page=1&pageSize=20
```

Response `200`:

```json
{
  "data": [
    {
      "id": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
      "codigo": "EBA-2026-001",
      "nomeCompleto": "Celeste Macamo",
      "telefonePrincipal": "840000010",
      "email": "celeste@example.com",
      "matriculaId": "73499593-66f3-4e2d-8e71-5e95102cf64f",
      "estadoMatricula": "activa",
      "estado": "activo"
    }
  ],
  "meta": {
    "page": 1,
    "pageSize": 20,
    "total": 1,
    "totalPages": 1
  }
}
```

## Accao da UI: atribuir cadeiras

A lista de turmas deve exibir a accao "Atribuir cadeiras" quando o utilizador tiver `classes.assign_subjects`.

Destino no frontend:

```text
/configuracoes/academico?tab=cadeiras-por-periodo&turmaId=:id
```

Endpoint usado por essa tela:

```http
GET /turmas/:turmaId/periodos-lectivos/:periodoLectivoId/cadeiras
PUT /turmas/:turmaId/periodos-lectivos/:periodoLectivoId/cadeiras
```

## Remover turma

```http
DELETE /turmas/:id
```

Response `204`: sem body.

Regra: turma com estudantes, matriculas ou cadeiras atribuidas nao deve ser removida fisicamente. Nesses casos, usar `PATCH /turmas/:id` com `estado = encerrada` ou `cancelada`.

Response `409`:

```json
{
  "error": {
    "code": "turma_com_movimento",
    "message": "Esta turma possui estudantes, matriculas ou cadeiras atribuidas. Encerre ou cancele a turma em vez de remover."
  }
}
```
