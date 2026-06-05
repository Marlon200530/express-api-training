# Requisitos da Base de Dados para Arquitectura Monolitica

Este documento define os requisitos que a base de dados deve cumprir para suportar o sistema SIGA-EBA em arquitectura monolitica.

Objectivo: garantir uma base simples, consistente e preparada para os fluxos reais do frontend, sem dividir responsabilidades por microservicos nem criar complexidade desnecessaria.

## 1. Principios gerais

- A base de dados e unica para todo o sistema.
- Todas as areas do sistema devem partilhar a mesma fonte de verdade: acesso, candidaturas, estudantes, turmas, matriculas, financeiro, cadeiras, pautas e relatorios.
- Registos criticos nao devem ser apagados fisicamente quando ja possuem historico. Devem ser inactivados, cancelados ou encerrados.
- Toda regra financeira e academica sensivel deve ser protegida tambem na base, nao apenas no backend.
- Estados devem ser poucos, claros e alinhados com a UI.
- Dados derivados, como pendencias e dashboards, devem ser calculados a partir das tabelas reais.
- A base deve favorecer integridade e rastreabilidade antes de conveniencia.

## 2. Convencoes obrigatorias

### 2.1 Identificadores

- Todas as tabelas principais devem usar `uuid` como chave primaria.
- IDs expostos pela API devem ser os mesmos IDs da base.
- Codigos humanos devem existir onde fizer sentido:
  - estudante: `EBA-2026-001`
  - candidatura: `CAND-2026-0001`
  - recibo: `REC-2026-0001`
  - cadeira: `CAD-TEO-101`

### 2.2 Datas

- Datas simples usam `date`.
- Datas com hora usam timestamp com timezone.
- Todas as tabelas principais devem ter:
  - `created_at`
  - `updated_at`
- Tabelas com decisao administrativa devem guardar tambem:
  - actor responsavel;
  - data da decisao;
  - motivo quando aplicavel.

### 2.3 Valores monetarios

- Todos os valores monetarios devem suportar duas casas decimais.
- Moeda padrao: `MT`.
- Valores financeiros nao devem ser guardados como texto.
- Pagamentos, obrigacoes e recibos devem guardar valores historicos, mesmo que configuracoes futuras mudem.

### 2.4 Estados

Estados devem ser controlados por enums, constraints ou tabelas de referencia fechadas.

Nao permitir estados livres em texto.

### 2.5 Soft delete e remocao

- Entidades com historico nao devem ser removidas fisicamente.
- Remocao fisica so deve ser permitida para dados ainda sem movimento.
- Preferir `estado = inactivo`, `cancelada`, `encerrada` ou equivalente.

## 3. Extensoes e capacidades esperadas

A base deve suportar:

- UUID nativo ou equivalente.
- Email case-insensitive ou normalizacao de email.
- Indices por campos usados em pesquisa.
- Constraints de unicidade.
- Transaccoes ACID.
- Foreign keys.
- Checks para valores positivos, intervalos de datas e estados validos.

## 4. Dominios obrigatorios

A base deve cobrir os seguintes dominios:

1. Acesso e permissoes.
2. Configuracoes institucionais e academicas.
3. Cursos, regimes, anos lectivos e periodos.
4. Turmas.
5. Cadeiras.
6. Atribuicao de cadeiras por turma e periodo.
7. Candidaturas.
8. Documentos.
9. Estudantes.
10. Matriculas.
11. Cadeiras do estudante.
12. Professores.
13. Pautas e notas.
14. Financeiro e pagamentos.
15. Pendencias derivadas.
16. Auditoria funcional.
17. Dashboards e relatorios derivados.

## 5. Acesso e permissoes

### Tabelas obrigatorias

- `users`
- `roles`
- `permissions`
- `user_roles`
- `role_permissions`
- `sessions` ou equivalente

### Requisitos

- Um utilizador pode ter uma ou mais roles.
- Uma role pode ter varias permissoes.
- Permissoes devem controlar menus, botoes e accoes do frontend.
- Email do utilizador deve ser unico.
- Role deve ter codigo unico.
- Permission deve ter codigo unico.
- Utilizador deve ter estado:

```text
activo | inactivo | bloqueado
```

Role deve ter estado:

```text
activa | inactiva
```

### Seeds obrigatorias

Roles iniciais:

```text
admin | secretaria | financeiro | professor | coordenador
```

Permissoes devem cobrir pelo menos:

- dashboard;
- utilizadores;
- roles;
- candidaturas;
- estudantes;
- turmas;
- matriculas;
- pagamentos;
- cursos;
- regimes;
- periodos lectivos;
- cadeiras;
- atribuicao de cadeiras;
- pautas;
- relatorios.

## 6. Configuracoes

### Tabelas obrigatorias

- `institution_settings`
- `academic_settings`

### Requisitos

`institution_settings` deve guardar dados da instituicao:

- nome;
- sigla;
- contactos;
- endereco;
- logo quando existir.

`academic_settings` deve guardar valores base:

- taxa de inscricao;
- taxa de matricula;
- taxa de cartao, se aplicavel;
- propina base por cadeira;
- nota minima;
- presenca minima;
- ano lectivo activo.

### Regra importante

Valores base podem mudar no futuro, mas obrigacoes financeiras ja criadas nao devem mudar automaticamente. Por isso, toda obrigacao deve guardar o valor aplicado no momento da criacao.

## 7. Cursos

### Tabela obrigatoria

- `cursos`

### Campos minimos

- `id`
- `codigo`
- `nome`
- `duracao_anos`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
activo | inactivo
```

### Requisitos

- `codigo` deve ser unico.
- `nome` deve ser unico.
- `duracao_anos` deve ser maior que zero.
- Curso com estudantes, turmas, cadeiras ou candidaturas nao deve ser apagado fisicamente.

## 8. Regimes

### Tabela obrigatoria

- `regimes`

### Campos minimos

- `id`
- `nome`
- `descricao`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
activo | inactivo
```

### Requisitos

- `nome` deve ser unico.
- Regime e obrigatorio em candidaturas e turmas.
- Regime e usado para inferir turma na aprovacao da candidatura.

## 9. Anos lectivos

### Tabela obrigatoria

- `anos_lectivos`

### Campos minimos

- `id`
- `ano`
- `data_inicio`
- `data_fim`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
planeado | activo | encerrado | cancelado
```

### Requisitos

- So deve existir um ano lectivo `activo` por vez.
- `ano` deve ser unico.
- `data_fim` deve ser maior ou igual a `data_inicio`.
- Candidaturas aprovadas e renovacoes devem usar o ano lectivo activo.

## 10. Periodos lectivos

### Tabela obrigatoria

- `periodos_lectivos`

### Campos minimos

- `id`
- `ano_lectivo_id`
- `nome`
- `data_inicio`
- `data_fim`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
planeado | aberto | encerrado | cancelado
```

### Requisitos

- Periodo pertence a um ano lectivo.
- Periodos do mesmo ano lectivo nao devem ter datas sobrepostas.
- `data_inicio` e `data_fim` devem estar dentro do intervalo do ano lectivo.
- Cadeiras sao atribuidas a turmas dentro de um periodo lectivo.

## 11. Turmas

### Tabela obrigatoria

- `turmas`

### Campos minimos

- `id`
- `nome`
- `curso_id`
- `regime_id`
- `ano_lectivo_id`
- `ano_curricular`
- `hora_inicio`
- `hora_fim`
- `capacidade`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
por_iniciar | activa | encerrada | cancelada
```

### Requisitos

- Turma pertence a um curso.
- Turma pertence a um regime.
- Turma pertence a um ano lectivo.
- `ano_curricular` deve ser maior que zero e nao pode ultrapassar a duracao do curso.
- `hora_fim` deve ser posterior a `hora_inicio`.
- `capacidade` deve ser maior que zero.
- Nao deve existir turma duplicada com mesmo curso, regime, ano lectivo, ano curricular e nome.
- Turma com estudantes, matriculas ou cadeiras atribuidas nao deve ser removida fisicamente.

### Regra para novos estudantes

Ao aprovar uma candidatura, a base deve permitir encontrar uma turma por:

```text
curso + regime + ano lectivo activo + ano_curricular = 1 + vaga disponivel
```

## 12. Cadeiras

### Tabela obrigatoria

- `cadeiras`

### Campos minimos

- `id`
- `curso_id`
- `codigo`
- `nome`
- `ano_curricular`
- `preco_base`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
activo | inactivo
```

### Requisitos

- Cadeira pertence a um curso.
- `codigo` deve ser unico dentro do curso.
- `nome` deve ser unico dentro do curso e ano curricular.
- `ano_curricular` deve estar dentro da duracao do curso.
- `preco_base` deve ser maior ou igual a zero.
- Cadeira com ofertas, notas ou pagamentos nao deve ser removida fisicamente.

## 13. Atribuicao de cadeiras por turma e periodo

### Tabela obrigatoria

- `turma_periodo_cadeiras`

Tambem pode ser chamada `cadeiras_abertas` ou `ofertas_cadeiras`, mas deve representar a mesma ideia: cadeira aberta para uma turma num periodo lectivo.

### Campos minimos

- `id`
- `turma_id`
- `periodo_lectivo_id`
- `cadeira_id`
- `preco_snapshot`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
activa | cancelada | concluida
```

### Requisitos

- Nao pode haver a mesma cadeira duplicada na mesma turma e periodo.
- A cadeira deve pertencer ao mesmo curso da turma.
- A cadeira deve ter o mesmo `ano_curricular` da turma.
- O periodo lectivo deve pertencer ao mesmo ano lectivo da turma.
- `preco_snapshot` deve guardar o preco da cadeira no momento da atribuicao.
- Remover uma cadeira da turma deve cancelar a oferta, nao apagar, se ja existir movimento.
- Oferta com estudantes inscritos, notas, pauta ou pagamentos nao pode ser removida sem regra administrativa especifica.

### Uso no fluxo

Esta tabela alimenta:

- pautas;
- notas;
- professores;
- cadeiras do estudante;
- pagamentos por cadeira.

## 14. Candidaturas

### Tabelas obrigatorias

- `candidaturas`
- `candidatura_documentos`

### Campos minimos da candidatura

- `id`
- `numero_pedido`
- `curso_id`
- `regime_id`
- dados pessoais preenchidos pelo candidato;
- contactos;
- dados de igreja e formacao;
- `estado`
- `motivo_rejeicao`
- `estudante_id`
- `submetida_at`
- `aprovada_por`
- `aprovada_at`
- `rejeitada_por`
- `rejeitada_at`
- `created_at`
- `updated_at`

### Estados

```text
pendente | aprovada | rejeitada
```

### Requisitos

- Candidatura nasce como `pendente`.
- `numero_pedido` deve ser unico.
- `curso_id` e `regime_id` sao obrigatorios.
- Rejeicao deve ter `motivo_rejeicao`.
- Aprovacao nao deve ter observacao.
- Candidatura aprovada deve apontar para o estudante criado.
- Uma candidatura nao pode gerar mais de um estudante.
- Candidatura aprovada nao pode ser rejeitada sem reversao administrativa futura.
- Candidatura rejeitada nao pode ser aprovada sem reversao administrativa futura.

### Ao aprovar candidatura

A base deve suportar a criacao atomica de:

1. estudante em `pre_matricula`;
2. matricula `primeira_matricula` em `pendente_pagamento`;
3. obrigacao financeira `taxa_inscricao`;
4. ligacao entre candidatura e estudante.

## 15. Documentos

### Tabelas obrigatorias

- `candidatura_documentos`
- `estudante_documentos`

Tambem pode existir uma tabela unica `documentos` com `owner_type` e `owner_id`, desde que a integridade fique clara.

### Campos minimos

- `id`
- dono do documento;
- `tipo`
- `nome_original`
- `mime_type`
- `tamanho_bytes`
- `storage_path`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
recebido | valido | invalido | substituido
```

### Requisitos

- Deve ser possivel baixar documentos entregues.
- Documento deve guardar metadados, nao apenas caminho do ficheiro.
- Ficheiros nao devem depender de URL publica directa.
- Documento invalidado deve manter historico.

## 16. Estudantes

### Tabela obrigatoria

- `estudantes`

### Campos minimos

- `id`
- `codigo`
- `nome_completo`
- dados pessoais;
- contactos;
- `curso_id`
- `regime_id`
- `estado`
- `created_at`
- `updated_at`

### Estados

```text
pre_matricula | activo | inactivo | suspenso
```

### Requisitos

- `codigo` deve ser unico.
- Estudante novo nasce a partir de candidatura aprovada.
- Estudante novo entra no primeiro ano.
- Divida nao deve ser estado principal do estudante; deve vir do financeiro.
- Matricula pendente nao deve ser estado principal do estudante; deve vir de `matriculas`.
- Estudante com historico academico ou financeiro nao deve ser removido fisicamente.

## 17. Matriculas

### Tabela obrigatoria

- `matriculas`

### Campos minimos

- `id`
- `estudante_id`
- `turma_id`
- `ano_lectivo_id`
- `tipo`
- `estado`
- `data_matricula`
- `cancelada_por`
- `cancelada_at`
- `motivo_cancelamento`
- `created_at`
- `updated_at`

### Tipos

```text
primeira_matricula | renovacao
```

### Estados

```text
pendente_pagamento | activa | bloqueada | cancelada
```

### Requisitos

- Um estudante nao pode ter duas matriculas no mesmo ano lectivo.
- Matricula de estudante novo nasce via aprovacao de candidatura.
- Tela de matriculas serve para renovacao de estudante antigo.
- Estudante com divida nao pode renovar.
- Estudante reprovado nao pode renovar.
- Renovacao deve inferir a proxima turma por:

```text
curso + regime + ano lectivo alvo + proximo ano curricular
```

- Renovacao cria obrigacao financeira `taxa_matricula`.
- Matricula fica activa apenas depois do pagamento da taxa correspondente.

## 18. Cadeiras do estudante

### Tabela obrigatoria

- `estudante_cadeiras`

### Campos minimos

- `id`
- `estudante_id`
- `matricula_id`
- `oferta_cadeira_id`
- `estado`
- `resultado`
- `created_at`
- `updated_at`

### Estados

```text
inscrita | concluida | removida | cancelada
```

### Resultados

```text
em_curso | aprovado | reprovado | pendente
```

### Requisitos

- Estudante so pode receber cadeira aberta da sua turma/matricula.
- Nao deve haver duplicacao da mesma cadeira aberta para o mesmo estudante.
- Atribuir cadeira ao estudante pode gerar obrigacao `propina_cadeira`.
- Remocao deve ser bloqueada quando ja houver nota ou pagamento confirmado, salvo fluxo administrativo proprio.

## 19. Professores

### Tabelas obrigatorias

- `professores`
- `professor_cadeiras`

### Requisitos

- Professor pode estar associado a um utilizador.
- Professor pode ser atribuido a uma ou mais cadeiras abertas.
- Professor deve ver apenas turmas/cadeiras/pautas que lhe foram atribuidas, salvo permissao superior.
- Professor nao deve poder criar curso, cadeira, turma ou utilizador por padrao.

## 20. Pautas e notas

### Tabelas obrigatorias

- `pautas`
- `notas`

### Estados da pauta

```text
rascunho | submetida | aprovada | fechada
```

### Estados da nota

```text
pendente | lancada | anulada
```

### Requisitos de pauta

- Pauta pertence a uma cadeira aberta.
- Nao deve existir mais de uma pauta activa para a mesma cadeira aberta.
- Criar pauta deve criar/permitir linhas de notas para estudantes inscritos na cadeira.
- Pauta aprovada nao deve permitir alteracao directa de notas.
- Pauta deve suportar submissao por professor e aprovacao por coordenador/admin.

### Requisitos de nota

- Nota pertence a uma pauta.
- Nota pertence a um estudante inscrito na cadeira.
- Nota deve estar entre 0 e 20.
- Resultado deve ser calculavel:

```text
nota >= nota_minima => aprovado
nota < nota_minima => reprovado
```

- Alteracao de nota aprovada deve exigir motivo e historico.

## 21. Financeiro

### Tabelas obrigatorias

- `obrigacoes_financeiras`
- `pagamentos`
- `pagamento_itens`
- `recibos` ou campos de recibo em `pagamentos`

### Tipos de obrigacao

```text
taxa_inscricao | taxa_matricula | cartao_estudante | propina_cadeira | multa | documento | outro
```

### Estados de obrigacao

```text
pendente | parcial | paga | vencida | cancelada
```

### Estados de pagamento

```text
confirmado | anulado
```

### Metodos de pagamento

```text
numerario | pos | mpesa | emola | transferencia | deposito | outro
```

### Requisitos de obrigacao financeira

- Obrigacao pertence a um estudante.
- Obrigacao deve ter tipo, descricao, valor original, valor pago, valor pendente e estado.
- `valor_pago` nao pode exceder `valor_original`.
- `valor_pendente` deve ser derivavel de `valor_original - valor_pago`.
- Obrigacao cancelada nao pode receber pagamento.
- Obrigacao paga nao pode receber novo pagamento.

### Requisitos de pagamento

- Pagamento deve ter numero de recibo unico.
- Pagamento pode liquidar uma ou varias obrigacoes.
- Pagamento parcial deve ser permitido quando fizer sentido.
- Anulacao de pagamento deve reabrir obrigacoes afectadas.
- Pagamento de `taxa_inscricao` deve activar a primeira matricula e o estudante.
- Pagamento de `taxa_matricula` deve activar a renovacao.
- Pagamento de `propina_cadeira` regulariza a obrigacao da cadeira.

## 22. Pendencias

### Requisito principal

Pendencias nao precisam ser uma tabela principal no MVP.

Devem ser derivadas de:

- obrigacoes financeiras pendentes/vencidas;
- documentos em falta ou invalidos;
- matriculas bloqueadas;
- situacao academica reprovada.

### Views ou queries recomendadas

- pendencias gerais;
- pendencias por estudante;
- pagamento inicial pendente;
- matriculas bloqueadas;
- propinas pendentes;
- estudantes devedores.

## 23. Auditoria funcional

### Tabelas recomendadas

- `audit_logs`
- `eventos_dominio`

### Requisitos

Devem registar accoes criticas como:

- aprovar candidatura;
- rejeitar candidatura;
- criar matricula;
- cancelar matricula;
- registar pagamento;
- anular pagamento;
- atribuir cadeira a turma;
- remover cadeira de estudante;
- lancar nota;
- alterar nota;
- aprovar pauta.

Campos minimos:

- `id`
- actor;
- modulo;
- accao;
- entidade;
- entidade_id;
- dados anteriores quando aplicavel;
- dados novos quando aplicavel;
- motivo quando aplicavel;
- data.

## 24. Dashboards e relatorios

### Requisito principal

Dashboards devem ser derivados dos dados reais.

Nao criar tabelas manuais para:

- total de estudantes;
- total de dividas;
- candidaturas pendentes;
- turmas activas;
- pautas pendentes.

### Views recomendadas

- resumo financeiro;
- estudantes activos;
- candidaturas por estado;
- matriculas por estado;
- turmas com ocupacao;
- dividas por estudante;
- pautas por professor.

## 25. Indices obrigatorios

### Pesquisa geral

Criar indices para campos usados em filtros frequentes:

- nomes;
- codigos;
- telefone;
- email;
- estado;
- ano lectivo;
- curso;
- regime;
- turma;
- estudante;
- periodo lectivo.

### Indices minimos por dominio

- `users.email`
- `roles.codigo`
- `permissions.codigo`
- `cursos.codigo`
- `regimes.nome`
- `anos_lectivos.ano`
- `turmas.curso_id`
- `turmas.regime_id`
- `turmas.ano_lectivo_id`
- `cadeiras.curso_id`
- `candidaturas.numero_pedido`
- `candidaturas.estado`
- `candidaturas.curso_id`
- `candidaturas.regime_id`
- `estudantes.codigo`
- `estudantes.nome_completo`
- `matriculas.estudante_id`
- `matriculas.ano_lectivo_id`
- `obrigacoes_financeiras.estudante_id`
- `obrigacoes_financeiras.estado`
- `pagamentos.numero_recibo`
- `pautas.estado`

## 26. Constraints obrigatorias

A base deve impedir:

- email duplicado de utilizador;
- role duplicada;
- permissao duplicada;
- curso duplicado por codigo;
- regime duplicado por nome;
- ano lectivo duplicado;
- mais de um ano lectivo activo;
- turma duplicada para o mesmo curso, regime, ano lectivo, ano curricular e nome;
- cadeira duplicada por codigo dentro do curso;
- cadeira aberta duplicada para a mesma turma, periodo e cadeira;
- candidatura gerar mais de um estudante;
- estudante com codigo duplicado;
- estudante com duas matriculas no mesmo ano lectivo;
- pagamento com recibo duplicado;
- nota fora do intervalo 0 a 20;
- valores financeiros negativos;
- capacidade de turma menor ou igual a zero;
- hora final da turma menor ou igual a hora inicial.

## 27. Regras atomicas obrigatorias

As seguintes operacoes devem acontecer de forma atomica:

### Aprovar candidatura

Deve criar ou actualizar tudo junto:

- candidatura aprovada;
- estudante;
- matricula inicial;
- obrigacao `taxa_inscricao`.

Se qualquer passo falhar, nada deve ficar gravado parcialmente.

### Renovar matricula

Deve criar ou actualizar tudo junto:

- matricula de renovacao;
- obrigacao `taxa_matricula`.

Se estudante tiver divida ou nao tiver turma disponivel, nao cria nada.

### Registar pagamento

Deve criar ou actualizar tudo junto:

- pagamento;
- itens do pagamento;
- saldos das obrigacoes;
- efeitos academicos quando a taxa activa matricula.

### Atribuir cadeiras a turma

Deve sincronizar:

- ofertas novas;
- ofertas reactivadas;
- ofertas canceladas.

Nao pode deixar a turma com atribuicoes parcialmente actualizadas.

### Lancar/aprovar pauta

Deve garantir:

- pauta consistente;
- notas validas;
- resultado academico calculavel.

## 28. Ordem recomendada de criacao das tabelas

1. Extensoes e tipos auxiliares.
2. Acesso: users, roles, permissions, pivots e sessoes.
3. Configuracoes.
4. Cursos, regimes, anos lectivos e periodos.
5. Turmas.
6. Cadeiras.
7. Atribuicao de cadeiras por turma e periodo.
8. Candidaturas e documentos de candidatura.
9. Estudantes e documentos de estudante.
10. Matriculas.
11. Obrigacoes financeiras.
12. Pagamentos e itens.
13. Cadeiras do estudante.
14. Professores e atribuicoes docentes.
15. Pautas e notas.
16. Auditoria/eventos.
17. Views de pendencias, dashboards e relatorios.

## 29. O que nao deve entrar no MVP

Para manter o monolito simples no arranque, evitar inicialmente:

- bolsas complexas;
- reversoes complexas de todos os modulos;
- portal do estudante;
- microservicos;
- duplicacao de pendencias em tabela manual;
- historico separado para cada entidade;
- workflows longos de candidatura com muitos estados;
- estados excessivos em estudantes e matriculas.

## 30. Checklist final de qualidade da DB

- [ ] Todos os modulos principais usam UUID.
- [ ] Todos os estados estao alinhados com a API.
- [ ] Candidatura tem apenas `pendente`, `aprovada`, `rejeitada`.
- [ ] Estudante tem apenas `pre_matricula`, `activo`, `inactivo`, `suspenso`.
- [ ] Matricula tem apenas `pendente_pagamento`, `activa`, `bloqueada`, `cancelada`.
- [ ] Turma tem horario e capacidade.
- [ ] Regime e obrigatorio em candidatura e turma.
- [ ] Aprovacao de candidatura consegue inferir turma.
- [ ] Renovacao consegue inferir proxima turma.
- [ ] Pagamento activa matricula quando paga a taxa correcta.
- [ ] Cadeiras por turma dependem de periodo lectivo.
- [ ] Pautas dependem de cadeira aberta.
- [ ] Notas pertencem a estudante inscrito na cadeira.
- [ ] Pendencias sao derivadas.
- [ ] Dashboards sao derivados.
- [ ] Operacoes criticas sao atomicas.
- [ ] Existem indices para todos os filtros principais da UI.
- [ ] Existem constraints para impedir duplicacoes e valores invalidos.
