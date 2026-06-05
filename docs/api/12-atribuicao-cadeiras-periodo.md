# Atribuicao de Cadeiras por Periodo

Base path: `/api/v1`

Este modulo corresponde a tela `Configuracoes > Academico > Cadeiras por periodo`. Ele define quais cadeiras uma turma pode cursar dentro de um periodo lectivo. A oferta criada aqui tambem alimenta pautas, inscricoes em cadeiras e cobranca por cadeira.

## Estados

```text
activa | cancelada | concluida
```

## Listar cadeiras atribuidas a turma em um periodo

```http
GET /turmas/:turmaId/periodos-lectivos/:periodoLectivoId/cadeiras
```

Response `200`:

```json
{
  "data": [
    {
      "id": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "turmaId": "2ab0c048-9c38-4481-b24c-6278742a940b",
      "periodoLectivoId": "978a1015-5916-40dd-afc6-a8a50986f9c2",
      "cadeira": {
        "id": "79de847c-1162-49d8-a650-a1f996f5cc35",
        "codigo": "CAD-TEO-101",
        "nome": "Introducao a Teologia",
        "anoCurricular": 1,
        "preco": 750
      },
      "precoSnapshot": 750,
      "estado": "activa",
      "createdAt": "2026-05-31T13:00:00Z"
    }
  ]
}
```

Erros:

```json
{
  "error": {
    "code": "turma_periodo_incompativel",
    "message": "A turma e o periodo lectivo pertencem a anos lectivos diferentes."
  }
}
```

## Guardar conjunto de cadeiras do periodo

```http
PUT /turmas/:turmaId/periodos-lectivos/:periodoLectivoId/cadeiras
```

Request:

```json
{
  "cadeiraIds": [
    "79de847c-1162-49d8-a650-a1f996f5cc35",
    "f1db6b41-4284-4e89-a9cc-28da7146da8c"
  ]
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `cadeiraIds` | Obrigatorio, array, minimo 1. |
| `cadeiraIds.*` | UUID de cadeira activa. |

Regras de negocio:

- O `PUT` sincroniza a lista exacta enviada pelo frontend.
- A turma deve estar `por_iniciar` ou `activa`.
- O periodo lectivo deve pertencer ao mesmo ano lectivo da turma.
- A cadeira deve pertencer ao mesmo curso da turma.
- A cadeira deve ter `anoCurricular` igual ao ano curricular da turma.
- Ao criar oferta, guardar o preco vigente da cadeira em `precoSnapshot`.
- Se uma cadeira enviada ja existir como `cancelada` e nao tiver movimento, pode ser reactivada.
- Cadeiras removidas do array devem ser canceladas quando nao tiverem movimento.
- Se a oferta removida tiver estudante inscrito, nota, pauta ou pagamento, devolver `409 oferta_com_movimento`.

Processamento esperado:

1. Validar compatibilidade de curso, ano curricular e ano lectivo.
2. Comparar as cadeiras enviadas com as cadeiras ja atribuidas.
3. Criar ofertas novas.
4. Reactivar ofertas canceladas sem movimento quando voltarem no payload.
5. Cancelar ofertas ausentes no payload apenas quando nao houver movimento.
6. Retornar lista final de ofertas activas.

Response `200`:

```json
{
  "data": [
    {
      "id": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "turmaId": "2ab0c048-9c38-4481-b24c-6278742a940b",
      "periodoLectivoId": "978a1015-5916-40dd-afc6-a8a50986f9c2",
      "cadeiraId": "79de847c-1162-49d8-a650-a1f996f5cc35",
      "precoSnapshot": 750,
      "estado": "activa"
    }
  ],
  "meta": {
    "created": 1,
    "reactivated": 0,
    "cancelled": 0
  }
}
```

Response `409`:

```json
{
  "error": {
    "code": "oferta_com_movimento",
    "message": "A cadeira ja possui estudantes, notas ou pagamentos e nao pode ser removida deste periodo.",
    "details": {
      "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "cadeira": "Introducao a Teologia"
    }
  }
}
```

## Cancelar cadeira do periodo

```http
DELETE /turmas/:turmaId/periodos-lectivos/:periodoLectivoId/cadeiras/:ofertaId
```

Response `204`: sem body.

Regra: cancelar apenas se a oferta nao tiver movimento. Caso exista movimento, devolver `409 oferta_com_movimento`.

## Cadeiras abertas de uma turma

```http
GET /turmas/:turmaId/cadeiras?anoLectivoId=&periodoLectivoId=&estado=activa
```

Uso no frontend:

- matricula/renovacao, quando for preciso calcular cadeiras abertas;
- pautas, para sugerir pautas por turma e periodo;
- pagamentos, quando houver item de cadeira especifica.

Response `200`:

```json
{
  "data": [
    {
      "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "cadeira": {
        "id": "79de847c-1162-49d8-a650-a1f996f5cc35",
        "codigo": "CAD-TEO-101",
        "nome": "Introducao a Teologia"
      },
      "turma": {
        "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
        "nome": "1o Ano - Pos-Laboral"
      },
      "periodo": {
        "id": "978a1015-5916-40dd-afc6-a8a50986f9c2",
        "nome": "1o Trimestre",
        "dataInicio": "2026-01-20",
        "dataFim": "2026-04-20"
      },
      "preco": 750,
      "estado": "activa"
    }
  ]
}
```

## Pesquisar ofertas para pautas

```http
GET /cadeiras-abertas/sugestoes?search=&turmaId=&periodoLectivoId=&limit=8
```

Este endpoint alimenta a barra de sugestoes da tela de pautas. Nao devolve uma tabela; devolve opcoes curtas para dropdown/autocomplete.

Response `200`:

```json
{
  "data": [
    {
      "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "label": "Introducao a Teologia - 1o Ano Pos-Laboral",
      "cadeira": "Introducao a Teologia",
      "turma": "1o Ano - Pos-Laboral",
      "regime": "Pos-Laboral",
      "periodo": "1o Trimestre",
      "anoLectivo": 2026
    }
  ]
}
```
