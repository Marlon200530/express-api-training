# Revisao do Schema da Base de Dados

Documento de revisao tecnica do `docs/db-schema-completo.md`.

Objectivo: alinhar o schema com o frontend actual e com os contratos separados em `docs/api`.

## Veredicto

O schema esta bem encaminhado e ja cobre a maioria dos dominios importantes. A estrutura tem boas decisoes: UUIDs, enums, auditoria, eventos de dominio, pagamentos por obrigacoes financeiras e separacao entre candidatura, estudante, matricula e cadeira.

Mas antes de construir o backend, existem inconsistencias que devem ser corrigidas para evitar regras duplicadas, estados contraditorios e endpoints a devolver valores diferentes dos esperados pelo frontend.

## Correcoes obrigatorias antes do backend

### 1. Estados de candidatura estao desalinhados

Schema actual:

```text
submetida | em_analise | pendente_correcao | aprovada | rejeitada | cancelada | revertida
```

Frontend/API actual:

```text
pendente | aprovada | rejeitada
```

Correcao recomendada:

```text
pendente | aprovada | rejeitada
```

Tambem alterar `candidaturas.estado` default de `submetida` para `pendente`.

Motivo: o utilizador definiu que candidatura tera apenas tres estados. Manter estados extras agora vai criar ruido na UI e regras desnecessarias.

### 2. `candidaturas.regime_id` deve ser NOT NULL

Schema actual:

```text
regime_id uuid NULL
```

Correcao:

```text
regime_id uuid NOT NULL
```

Motivo: a turma do estudante novo sera inferida por:

```text
curso_id + regime_id + ano_lectivo_actual + ano_curricular = 1
```

Sem `regime_id`, o backend nao consegue atribuir turma automaticamente.

### 3. Relacao candidatura-estudante esta duplicada

Schema actual tem:

```text
candidaturas.estudante_id
estudantes.candidatura_id
```

Isto cria uma relacao circular desnecessaria.

Correcao recomendada para MVP:

```text
candidaturas.estudante_id uuid NULL UNIQUE FK -> estudantes.id
```

E remover `estudantes.candidatura_id`.

Motivo: a candidatura e o pedido original. Quando aprovada, ela aponta para o estudante criado. A origem do estudante pode ser obtida consultando `candidaturas.estudante_id`.

### 4. Estados de estudante estao excessivos

Schema actual:

```text
pre_inscrito | activo | nao_matriculado | matricula_pendente | matriculado | regularizado | em_divida | suspenso | interrompido | desistente | reintegrado | reiniciado | concluido
```

API actual:

```text
pre_matricula | activo | inactivo | suspenso
```

Correcao recomendada para MVP:

```text
pre_matricula | activo | inactivo | suspenso
```

Motivo: divida, matricula pendente e regularizacao devem vir de `matriculas` e `obrigacoes_financeiras`, nao do estado principal do estudante.

### 5. Estados de matricula precisam alinhar com o fluxo real

Schema actual:

```text
pendente | regularizada | bloqueada | cancelada | revertida
```

Fluxo actual:

```text
pendente_pagamento | activa | bloqueada | cancelada
```

Correcao recomendada:

```text
pendente_pagamento | activa | bloqueada | cancelada
```

Motivo: a matricula nasce pendente de pagamento e fica activa quando a taxa de matricula ou inscricao inicial for paga.

### 6. `inscricoes` duplica parte de `candidaturas` e `matriculas`

O schema inclui `inscricoes` como acto administrativo depois da candidatura aprovada.

Para o MVP, isto pode complicar sem necessidade. O fluxo pode ser:

```text
candidatura aprovada
-> estudante criado
-> matricula tipo primeira_matricula criada como pendente_pagamento
-> obrigacao taxa_inscricao criada
-> pagamento activa matricula
```

Correcao recomendada:

- Remover `inscricoes` do MVP; ou
- Manter apenas como tabela interna futura, sem endpoint inicial.

Se a tabela ficar, nao deve duplicar responsabilidades de `matriculas`.

### 7. `turmas` precisa guardar horario

Frontend de registo de turma usa:

```text
horaInicio
horaFim
```

Schema actual de `turmas` nao tem esses campos.

Adicionar:

```text
hora_inicio time NOT NULL
hora_fim time NOT NULL
```

Tambem tornar `capacidade` obrigatoria:

```text
capacidade int NOT NULL CHECK (capacidade > 0)
```

Motivo: capacidade e horario sao usados no frontend e capacidade e necessaria para atribuir turma automaticamente com vaga.

### 8. Estado de turma precisa de `por_iniciar`

Schema actual:

```text
activa | encerrada | cancelada
```

Frontend/API:

```text
activa | por_iniciar | encerrada
```

Correcao recomendada:

```text
activa | por_iniciar | encerrada
```

Se precisar de cancelamento, usar `encerrada` com motivo ou adicionar `cancelada` depois, mas nao antes do MVP.

### 9. Cadeiras precisam alinhar `ano` e preco

Schema actual:

```text
ano_recomendado
```

API/frontend usam:

```text
ano
preco
```

Correcao recomendada:

```text
ano_curricular int NOT NULL
preco_base numeric(12,2) NOT NULL
```

Manter `cadeiras_abertas.propina_valor` como snapshot do preco no momento da oferta.

Motivo: o preco da cadeira pode mudar no futuro, mas uma oferta antiga deve preservar o valor aplicado naquele periodo.

### 10. `cadeiras_abertas.data_inicio` e `data_fim` duplicam periodo lectivo

Schema actual exige:

```text
data_inicio NOT NULL
data_fim NOT NULL
```

Mas a UI atribui cadeira a um `periodo_lectivo_id`. O periodo ja possui datas.

Correcao recomendada:

- Remover `data_inicio` e `data_fim` de `cadeiras_abertas`; ou
- Tornar opcionais apenas se houver excecao.

Para MVP, usar datas do `periodos_lectivos`.

### 11. Tipos de obrigacao financeira devem bater com a API

Schema actual:

```text
inscricao | matricula | cartao_estudante | propina_cadeira | multa | documento | outro
```

API actual:

```text
taxa_inscricao | taxa_matricula | propina | multa | documento | outro
```

Correcao recomendada:

```text
taxa_inscricao | taxa_matricula | cartao_estudante | propina_cadeira | multa | documento | outro
```

Motivo: deixa claro que inscricao/matricula sao taxas, nao entidades.

### 12. Estados de pagamento devem ser simples no MVP

Schema actual:

```text
rascunho | confirmado | cancelado | estornado | revertido
```

API actual:

```text
confirmado | anulado
```

Correcao recomendada:

```text
confirmado | anulado
```

Se futuramente houver estorno contabilistico real, introduzir `estornado` com regra propria. Para MVP, anulacao basta.

### 13. Pendencias devem ser views ou consultas derivadas

O schema nao tem tabela `pendencias`, apenas `vw_relatorio_pendencias`.

Isto esta correcto para MVP.

Pendencias devem ser derivadas de:

- `obrigacoes_financeiras`
- documentos pendentes/invalidos
- matriculas bloqueadas
- candidaturas pendentes

Nao criar tabela `pendencias` agora.

### 14. Secao de endpoints naturais esta desactualizada

O schema ainda sugere:

```http
PATCH /candidaturas/:id/aprovar
PATCH /candidaturas/:id/rejeitar
POST /cadeiras-abertas
```

Contratos actuais usam:

```http
POST /candidaturas/:id/aprovar
POST /candidaturas/:id/rejeitar
PUT /turmas/:turmaId/periodos-lectivos/:periodoLectivoId/cadeiras
```

Correcao:

- Remover a secao `19. Endpoints Naturais para Integracao API`; ou
- Substituir por referencia para `docs/api`.

Fonte oficial dos endpoints deve ser `docs/api`.

## Ajustes recomendados de constraints

### Turma com vaga

`ocupacao` nao precisa ser coluna fisica. Deve ser calculada por matriculas activas/pre-matriculas.

Para atribuicao automatica:

```sql
where turma.capacidade > (
  select count(*)
  from matriculas
  where matriculas.turma_id = turma.id
    and matriculas.estado in ('pendente_pagamento', 'activa')
)
```

### Unicidade de turma

Adicionar unicidade pratica:

```text
(curso_id, ano_lectivo_id, regime_id, ano_curricular, nome)
```

### Unicidade de cadeira por curso

Se o codigo for global, `codigo UNIQUE` basta.

Se o codigo puder repetir por curso:

```text
(curso_id, codigo) UNIQUE
```

Escolher uma regra e manter.

### Pagamento

Adicionar check:

```text
pagamentos.valor_total > 0
pagamento_itens.valor_pago > 0
```

### Obrigacao financeira

Adicionar check:

```text
valor_total >= 0
valor_pago >= 0
valor_pago <= valor_total
```

## Modelo de fluxo recomendado

### Candidatura aprovada

1. Validar candidatura pendente.
2. Buscar ano lectivo activo.
3. Inferir turma de primeiro ano por curso/regime/ano lectivo.
4. Criar estudante com estado `pre_matricula`.
5. Actualizar `candidaturas.estudante_id`.
6. Criar matricula `primeira_matricula` com estado `pendente_pagamento`.
7. Criar obrigacao financeira `taxa_inscricao`.
8. Registar `eventos_dominio`.
9. Devolver proximo passo para pagamento inicial.

### Renovacao de matricula

1. Validar estudante antigo.
2. Validar aprovacao academica.
3. Validar ausencia de divida.
4. Inferir proxima turma por curso/regime/proximo ano.
5. Criar matricula `renovacao` com estado `pendente_pagamento`.
6. Criar obrigacao financeira `taxa_matricula`.
7. Pagamento activa matricula.

### Atribuicao de cadeiras por periodo

1. Receber `turmaId`, `periodoLectivoId`, `cadeiraIds`.
2. Validar curso da cadeira igual ao curso da turma.
3. Validar ano da cadeira igual ao ano curricular da turma.
4. Criar/cancelar `cadeiras_abertas`.
5. Bloquear cancelamento se a oferta tiver estudante, nota ou pagamento.

## Conclusao

Antes de gerar migrations, alinhar os enums e campos acima. A maior prioridade e eliminar divergencias de estados e simplificar o fluxo de candidatura/matricula.

