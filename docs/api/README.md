# Contratos da API

Base path: `/api/v1`

Estes documentos sao contratos HTTP entre frontend e backend. A implementacao pode ser feita em qualquer linguagem ou framework, desde que respeite rotas, payloads, respostas, estados e regras de negocio descritas aqui.

## Convencoes globais

### Autenticacao

- Autenticacao por sessao.
- Cookie `HttpOnly`.
- Se frontend e backend estiverem em dominios/portas diferentes, configurar cookies, CORS e CSRF de forma compativel com sessao.
- Rotas publicas: login, sessao actual, submissao publica de candidatura e upload de documentos de candidatura quando aplicavel.
- Rotas administrativas: protegidas por sessao e permissao.

### Headers

```http
Accept: application/json
Content-Type: application/json
X-Requested-With: XMLHttpRequest
```

Para uploads:

```http
Content-Type: multipart/form-data
```

### Resposta de recurso unico

```json
{
  "data": {}
}
```

### Resposta de lista

```json
{
  "data": [],
  "meta": {
    "page": 1,
    "pageSize": 20,
    "total": 0,
    "totalPages": 0
  }
}
```

### Erro padrao

```json
{
  "error": {
    "code": "validation_error",
    "message": "Existem campos invalidos.",
    "fields": {
      "email": ["O email e obrigatorio."]
    }
  }
}
```

### Codigos HTTP

| Codigo | Uso |
|---|---|
| `200` | Operacao concluida com body |
| `201` | Recurso criado |
| `204` | Operacao concluida sem body |
| `400` | Pedido mal formado |
| `401` | Nao autenticado |
| `403` | Sem permissao |
| `404` | Recurso nao encontrado |
| `409` | Conflito de regra de negocio |
| `422` | Validacao ou estado invalido |
| `500` | Erro inesperado |

### Paginacao

Todos os endpoints de lista devem aceitar:

```http
page=1&pageSize=20
```

Limites:

- `page`: minimo `1`
- `pageSize`: minimo `1`, maximo `100`

### Ordenacao

Quando aplicavel:

```http
sort=createdAt&direction=desc
```

Campos nao permitidos devem devolver `422`.

### Datas e moeda

- Datas: `YYYY-MM-DD`
- Data/hora: ISO 8601
- Moeda: numero decimal em MT, exemplo `600.00`
- IDs: `uuid`

### Nomes dos campos JSON

API usa `camelCase` no JSON.

Exemplo:

```json
{
  "nomeCompleto": "Celeste Macamo",
  "telefonePrincipal": "840000010"
}
```

### Contrato por endpoint

Cada endpoint deve documentar:

- Metodo e URL.
- Parametros de rota e query string.
- Corpo do pedido quando existir.
- Regras de validacao.
- Regras de negocio.
- Resposta de sucesso.
- Erros esperados.
- Permissao necessaria quando for rota administrativa.

## Documentos por modulo

1. [Auth](./01-auth.md)
2. [Roles e permissoes](./02-roles.md)
3. [Utilizadores](./03-utilizadores.md)
4. [Candidaturas](./04-candidaturas.md)
5. [Estudantes](./05-estudantes.md)
6. [Matriculas](./06-matriculas.md)
7. [Cursos](./07-cursos.md)
8. [Regimes](./08-regimes.md)
9. [Periodos lectivos](./09-periodos-lectivos.md)
10. [Turmas](./10-turmas.md)
11. [Cadeiras](./11-cadeiras.md)
12. [Atribuicao de cadeiras por periodo](./12-atribuicao-cadeiras-periodo.md)
13. [Pendencias](./13-pendencias.md)
14. [Pagamentos](./14-pagamentos.md)
15. [Cadeiras do estudante](./15-estudante-cadeiras.md)
16. [Pautas e notas](./16-pautas-notas.md)
17. [Dashboards](./17-dashboards.md)
