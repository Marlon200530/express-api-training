CREATE EXTENSION IF NOT EXISTS "pgcrypto";--> statement-breakpoint
CREATE EXTENSION IF NOT EXISTS "citext";--> statement-breakpoint
CREATE TYPE "public"."academic_period_status" AS ENUM('planeado', 'aberto', 'encerrado', 'cancelado');--> statement-breakpoint
CREATE TYPE "public"."academic_year_status" AS ENUM('planeado', 'aberto', 'encerrado', 'cancelado');--> statement-breakpoint
CREATE TYPE "public"."application_decision" AS ENUM('aprovar', 'rejeitar', 'devolver_correcao');--> statement-breakpoint
CREATE TYPE "public"."application_status" AS ENUM('pendente', 'aprovada', 'rejeitada');--> statement-breakpoint
CREATE TYPE "public"."assessment_status" AS ENUM('activa', 'inactiva', 'arquivada');--> statement-breakpoint
CREATE TYPE "public"."attendance_status" AS ENUM('nao_marcado', 'presente', 'falta', 'atraso', 'justificado');--> statement-breakpoint
CREATE TYPE "public"."audit_result" AS ENUM('sucesso', 'falha', 'negado');--> statement-breakpoint
CREATE TYPE "public"."audit_severity" AS ENUM('baixa', 'media', 'alta', 'critica');--> statement-breakpoint
CREATE TYPE "public"."backlog_request_status" AS ENUM('submetido', 'em_analise', 'aprovado', 'rejeitado', 'cancelado', 'revertido');--> statement-breakpoint
CREATE TYPE "public"."class_status" AS ENUM('activa', 'por_iniciar', 'encerrada');--> statement-breakpoint
CREATE TYPE "public"."course_status" AS ENUM('activo', 'inactivo');--> statement-breakpoint
CREATE TYPE "public"."document_owner_type" AS ENUM('candidatura', 'estudante', 'professor');--> statement-breakpoint
CREATE TYPE "public"."document_status" AS ENUM('pendente', 'submetido', 'valido', 'invalido', 'substituido', 'dispensado');--> statement-breakpoint
CREATE TYPE "public"."enrollment_status" AS ENUM('pendente_pagamento', 'activa', 'bloqueada', 'cancelada');--> statement-breakpoint
CREATE TYPE "public"."enrollment_type" AS ENUM('primeira_matricula', 'renovacao', 'reintegracao', 'reinicio');--> statement-breakpoint
CREATE TYPE "public"."final_result_status" AS ENUM('aprovado', 'reprovado', 'reprovado_por_faltas', 'pendente');--> statement-breakpoint
CREATE TYPE "public"."financial_obligation_status" AS ENUM('pendente', 'paga', 'vencida', 'multada', 'parcial', 'isenta', 'cancelada', 'revertida');--> statement-breakpoint
CREATE TYPE "public"."financial_obligation_type" AS ENUM('taxa_inscricao', 'taxa_matricula', 'cartao_estudante', 'propina_cadeira', 'multa', 'documento', 'outro');--> statement-breakpoint
CREATE TYPE "public"."gender" AS ENUM('masculino', 'feminino', 'outro', 'nao_informado');--> statement-breakpoint
CREATE TYPE "public"."grade_sheet_status" AS ENUM('em_lancamento', 'fechada', 'disponibilizada', 'rectificada', 'arquivada');--> statement-breakpoint
CREATE TYPE "public"."grade_status" AS ENUM('pendente', 'lancada', 'alterada', 'revertida');--> statement-breakpoint
CREATE TYPE "public"."lesson_status" AS ENUM('planeada', 'em_edicao', 'realizada', 'cancelada', 'revertida');--> statement-breakpoint
CREATE TYPE "public"."marital_status" AS ENUM('solteiro', 'casado', 'divorciado', 'viuvo', 'nao_informado');--> statement-breakpoint
CREATE TYPE "public"."open_subject_status" AS ENUM('planeada', 'aberta', 'a_decorrer', 'concluida', 'cancelada');--> statement-breakpoint
CREATE TYPE "public"."payment_method" AS ENUM('numerario', 'pos', 'mpesa', 'emola', 'transferencia', 'deposito', 'outro');--> statement-breakpoint
CREATE TYPE "public"."payment_status" AS ENUM('confirmado', 'anulado');--> statement-breakpoint
CREATE TYPE "public"."permission_effect" AS ENUM('permitir', 'negar');--> statement-breakpoint
CREATE TYPE "public"."permission_status" AS ENUM('activa', 'inactiva');--> statement-breakpoint
CREATE TYPE "public"."regime_status" AS ENUM('activo', 'inactivo');--> statement-breakpoint
CREATE TYPE "public"."registration_status" AS ENUM('pendente_pagamento', 'activa', 'cancelada', 'revertida');--> statement-breakpoint
CREATE TYPE "public"."reversal_status" AS ENUM('pendente', 'executada', 'bloqueada', 'cancelada');--> statement-breakpoint
CREATE TYPE "public"."role_status" AS ENUM('activa', 'inactiva');--> statement-breakpoint
CREATE TYPE "public"."scholarship_benefit_status" AS ENUM('pendente', 'aplicado', 'cancelado', 'revertido');--> statement-breakpoint
CREATE TYPE "public"."scholarship_indicated_status" AS ENUM('activo', 'inactivo', 'desistente', 'removido');--> statement-breakpoint
CREATE TYPE "public"."scholarship_indicated_type" AS ENUM('principal', 'reserva');--> statement-breakpoint
CREATE TYPE "public"."scholarship_status" AS ENUM('rascunho', 'submetida', 'activa', 'parcial', 'suspensa', 'cancelada', 'expirada', 'revertida');--> statement-breakpoint
CREATE TYPE "public"."scholarship_type" AS ENUM('social', 'condicional', 'institucional', 'outro');--> statement-breakpoint
CREATE TYPE "public"."session_status" AS ENUM('activa', 'expirada', 'terminada', 'revogada');--> statement-breakpoint
CREATE TYPE "public"."student_status" AS ENUM('pre_matricula', 'activo', 'inactivo', 'suspenso');--> statement-breakpoint
CREATE TYPE "public"."student_subject_origin" AS ENUM('regular', 'manual', 'pedido_atraso', 'excepcao_direccao');--> statement-breakpoint
CREATE TYPE "public"."student_subject_result" AS ENUM('em_curso', 'aprovado', 'reprovado_nota', 'reprovado_falta', 'cancelado', 'pendente');--> statement-breakpoint
CREATE TYPE "public"."student_subject_status" AS ENUM('pendente_pagamento', 'regularizada', 'activa', 'cancelada', 'concluida', 'revertida');--> statement-breakpoint
CREATE TYPE "public"."subject_status" AS ENUM('activa', 'inactiva');--> statement-breakpoint
CREATE TYPE "public"."system_log_level" AS ENUM('debug', 'info', 'warning', 'error', 'critical');--> statement-breakpoint
CREATE TYPE "public"."system_log_status" AS ENUM('novo', 'em_analise', 'resolvido', 'ignorado');--> statement-breakpoint
CREATE TYPE "public"."teacher_status" AS ENUM('activo', 'inactivo', 'suspenso');--> statement-breakpoint
CREATE TYPE "public"."user_status" AS ENUM('activo', 'inactivo', 'bloqueado');--> statement-breakpoint
CREATE TABLE "academic_settings" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"ano_lectivo_activo_id" uuid,
	"taxa_inscricao" numeric(12, 2) DEFAULT '600.00' NOT NULL,
	"taxa_matricula" numeric(12, 2) DEFAULT '600.00' NOT NULL,
	"taxa_cartao_estudante" numeric(12, 2) DEFAULT '400.00' NOT NULL,
	"propina_base" numeric(12, 2) DEFAULT '750.00' NOT NULL,
	"nota_minima_padrao" numeric(5, 2) DEFAULT '10.00' NOT NULL,
	"presenca_minima_padrao" numeric(5, 2) DEFAULT '75.00' NOT NULL,
	"updated_by" uuid,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "anos_lectivos" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"nome" varchar(50) NOT NULL,
	"data_inicio" date NOT NULL,
	"data_fim" date NOT NULL,
	"estado" "academic_year_status" DEFAULT 'planeado' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "anos_lectivos_nome_unique" UNIQUE("nome")
);
--> statement-breakpoint
CREATE TABLE "audit_logs" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"request_id" varchar(80),
	"actor_id" uuid,
	"accao" varchar(140) NOT NULL,
	"modulo" varchar(80) NOT NULL,
	"entidade" varchar(120),
	"entidade_id" uuid,
	"resultado" "audit_result" DEFAULT 'sucesso' NOT NULL,
	"severidade" "audit_severity" DEFAULT 'media' NOT NULL,
	"ip_address" "inet",
	"user_agent" text,
	"metadata" jsonb,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "aulas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"plano_aula_id" uuid,
	"cadeira_aberta_id" uuid NOT NULL,
	"professor_id" uuid NOT NULL,
	"data_aula" date NOT NULL,
	"hora_inicio" time,
	"hora_fim" time,
	"duracao_minutos" integer,
	"sala" varchar(80),
	"modalidade" varchar(80) DEFAULT 'Presencial' NOT NULL,
	"tema" varchar(180),
	"sumario" text,
	"observacao_geral" text,
	"estado" "lesson_status" DEFAULT 'em_edicao' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "avaliacoes" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cadeira_aberta_id" uuid NOT NULL,
	"nome" varchar(120) NOT NULL,
	"peso_percentual" numeric(5, 2) NOT NULL,
	"nota_maxima" numeric(5, 2) DEFAULT '20.00' NOT NULL,
	"data_avaliacao" date,
	"ordem" integer NOT NULL,
	"estado" "assessment_status" DEFAULT 'activa' NOT NULL,
	"created_by" uuid,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "bolsa_beneficios" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"bolsa_id" uuid NOT NULL,
	"obrigacao_financeira_id" uuid NOT NULL,
	"estudante_cadeira_id" uuid,
	"valor_original" numeric(12, 2) NOT NULL,
	"percentual_cobertura_aplicado" numeric(5, 2) NOT NULL,
	"valor_coberto" numeric(12, 2) NOT NULL,
	"valor_a_pagar" numeric(12, 2) NOT NULL,
	"estado" "scholarship_benefit_status" DEFAULT 'pendente' NOT NULL,
	"motivo" text,
	"aplicado_por" uuid,
	"aplicado_at" timestamp with time zone,
	"cancelado_por" uuid,
	"cancelado_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "bolsa_condicional_indicados" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"bolsa_id" uuid NOT NULL,
	"estudante_indicado_id" uuid NOT NULL,
	"tipo" "scholarship_indicated_type" NOT NULL,
	"estado" "scholarship_indicated_status" DEFAULT 'activo' NOT NULL,
	"activo_para_calculo" boolean DEFAULT true NOT NULL,
	"ordem" integer,
	"promovido_de_reserva" boolean DEFAULT false NOT NULL,
	"promovido_por" uuid,
	"promovido_at" timestamp with time zone,
	"motivo_promocao" text,
	"observacao" text,
	"associado_por" uuid,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "bolsas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"beneficiario_id" uuid NOT NULL,
	"originador_id" uuid,
	"tipo" "scholarship_type" NOT NULL,
	"percentual_cobertura_base" numeric(5, 2) DEFAULT '100.00' NOT NULL,
	"percentual_cobertura_actual" numeric(5, 2) DEFAULT '0.00' NOT NULL,
	"percentual_pagamento_actual" numeric(5, 2) DEFAULT '100.00' NOT NULL,
	"principais_activos_count" integer DEFAULT 0 NOT NULL,
	"principais_minimos" integer DEFAULT 6 NOT NULL,
	"data_inicio" date NOT NULL,
	"data_fim" date,
	"estado" "scholarship_status" DEFAULT 'rascunho' NOT NULL,
	"motivo" text,
	"ultima_recalculo_at" timestamp with time zone,
	"aprovada_por" uuid,
	"aprovada_at" timestamp with time zone,
	"suspensa_por" uuid,
	"suspensa_at" timestamp with time zone,
	"cancelada_por" uuid,
	"cancelada_at" timestamp with time zone,
	"motivo_cancelamento" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cadeiras" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"curso_id" uuid NOT NULL,
	"codigo" varchar(30) NOT NULL,
	"nome" varchar(150) NOT NULL,
	"descricao" text,
	"ano_curricular" integer NOT NULL,
	"carga_horaria" integer,
	"preco_base" numeric(12, 2) NOT NULL,
	"nota_minima" numeric(5, 2) DEFAULT '10.00' NOT NULL,
	"presenca_minima_percentual" numeric(5, 2) DEFAULT '75.00' NOT NULL,
	"estado" "subject_status" DEFAULT 'activa' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "cadeiras_codigo_unique" UNIQUE("codigo")
);
--> statement-breakpoint
CREATE TABLE "cadeiras_abertas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"turma_id" uuid NOT NULL,
	"cadeira_id" uuid NOT NULL,
	"periodo_lectivo_id" uuid NOT NULL,
	"professor_id" uuid,
	"propina_valor" numeric(12, 2) NOT NULL,
	"estado" "open_subject_status" DEFAULT 'planeada' NOT NULL,
	"estado_pauta" "grade_sheet_status" DEFAULT 'em_lancamento' NOT NULL,
	"pauta_fechada_at" timestamp with time zone,
	"pauta_disponibilizada_at" timestamp with time zone,
	"pauta_arquivada_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "candidatura_documentos" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"candidatura_id" uuid NOT NULL,
	"documento_obrigatorio_id" uuid,
	"nome_documento" varchar(150) NOT NULL,
	"ficheiro_url" text NOT NULL,
	"ficheiro_nome_original" varchar(255),
	"ficheiro_mime_type" varchar(120),
	"ficheiro_tamanho_bytes" bigint,
	"estado" "document_status" DEFAULT 'submetido' NOT NULL,
	"observacoes" text,
	"validado_por" uuid,
	"validado_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "candidaturas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"numero_pedido" varchar(40) NOT NULL,
	"curso_id" uuid NOT NULL,
	"regime_id" uuid NOT NULL,
	"nome_completo" varchar(180) NOT NULL,
	"data_nascimento" date,
	"sexo" "gender" DEFAULT 'nao_informado' NOT NULL,
	"estado_civil" "marital_status" DEFAULT 'nao_informado' NOT NULL,
	"nome_conjuge" varchar(180),
	"nacionalidade" varchar(100),
	"tipo_documento" varchar(80),
	"numero_documento" varchar(80),
	"telefone_principal" varchar(30) NOT NULL,
	"telefone_alternativo" varchar(30),
	"email" "citext",
	"morada" text,
	"igreja_origem" varchar(180),
	"pastor_responsavel" varchar(180),
	"telefone_pastor" varchar(30),
	"nivel_academico" varchar(120),
	"profissao" varchar(120),
	"experiencia_ministerial" text,
	"como_soube" varchar(150),
	"estado" "application_status" DEFAULT 'pendente' NOT NULL,
	"motivo_pendencia" text,
	"motivo_rejeicao" text,
	"estudante_id" uuid,
	"submetida_at" timestamp with time zone DEFAULT now() NOT NULL,
	"analisada_por" uuid,
	"analisada_at" timestamp with time zone,
	"aprovada_por" uuid,
	"aprovada_at" timestamp with time zone,
	"rejeitada_por" uuid,
	"rejeitada_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "candidaturas_numero_pedido_unique" UNIQUE("numero_pedido"),
	CONSTRAINT "candidaturas_estudante_id_unique" UNIQUE("estudante_id")
);
--> statement-breakpoint
CREATE TABLE "cursos" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"codigo" varchar(30) NOT NULL,
	"nome" varchar(150) NOT NULL,
	"descricao" text,
	"duracao_anos" integer DEFAULT 3 NOT NULL,
	"estado" "course_status" DEFAULT 'activo' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "cursos_codigo_unique" UNIQUE("codigo")
);
--> statement-breakpoint
CREATE TABLE "documentos_obrigatorios" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"nome" varchar(150) NOT NULL,
	"descricao" text,
	"owner_type" "document_owner_type" NOT NULL,
	"obrigatorio" boolean DEFAULT true NOT NULL,
	"formatos_permitidos" text[] DEFAULT ARRAY['pdf', 'jpg', 'jpeg', 'png']::text[] NOT NULL,
	"tamanho_max_mb" integer DEFAULT 10 NOT NULL,
	"estado" varchar(20) DEFAULT 'activo' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "estudante_cadeiras" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"estudante_id" uuid NOT NULL,
	"matricula_id" uuid NOT NULL,
	"cadeira_aberta_id" uuid NOT NULL,
	"origem" "student_subject_origin" DEFAULT 'regular' NOT NULL,
	"estado" "student_subject_status" DEFAULT 'pendente_pagamento' NOT NULL,
	"media_final" numeric(5, 2),
	"percentual_presenca" numeric(5, 2),
	"resultado" "student_subject_result" DEFAULT 'em_curso' NOT NULL,
	"alocado_por" uuid,
	"alocado_at" timestamp with time zone DEFAULT now() NOT NULL,
	"regularizada_por" uuid,
	"regularizada_at" timestamp with time zone,
	"cancelada_por" uuid,
	"cancelada_at" timestamp with time zone,
	"motivo_cancelamento" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "estudante_documentos" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"estudante_id" uuid NOT NULL,
	"documento_obrigatorio_id" uuid,
	"nome_documento" varchar(150) NOT NULL,
	"ficheiro_url" text,
	"estado" "document_status" DEFAULT 'pendente' NOT NULL,
	"observacoes" text,
	"validado_por" uuid,
	"validado_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "estudantes" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"codigo" varchar(40) NOT NULL,
	"nome_completo" varchar(180) NOT NULL,
	"data_nascimento" date,
	"sexo" "gender" DEFAULT 'nao_informado' NOT NULL,
	"estado_civil" "marital_status" DEFAULT 'nao_informado' NOT NULL,
	"telefone_principal" varchar(30),
	"telefone_alternativo" varchar(30),
	"email" "citext",
	"morada" text,
	"tipo_documento" varchar(80),
	"numero_documento" varchar(80),
	"nacionalidade" varchar(100),
	"igreja_origem" varchar(180),
	"pastor_responsavel" varchar(180),
	"telefone_pastor" varchar(30),
	"nivel_academico" varchar(120),
	"estado" "student_status" DEFAULT 'pre_matricula' NOT NULL,
	"motivo_estado" text,
	"data_estado" date,
	"data_ultima_frequencia" date,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "estudantes_codigo_unique" UNIQUE("codigo")
);
--> statement-breakpoint
CREATE TABLE "eventos_dominio" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"estudante_id" uuid,
	"modulo" varchar(80) NOT NULL,
	"tipo_evento" varchar(120) NOT NULL,
	"titulo" varchar(180) NOT NULL,
	"descricao" text,
	"entidade" varchar(120) NOT NULL,
	"entidade_id" uuid NOT NULL,
	"estado_anterior" varchar(80),
	"estado_novo" varchar(80),
	"motivo" text,
	"dados_resumo" jsonb,
	"actor_id" uuid,
	"ocorrido_at" timestamp with time zone DEFAULT now() NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "inscricoes" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"candidatura_id" uuid NOT NULL,
	"estudante_id" uuid NOT NULL,
	"curso_id" uuid NOT NULL,
	"ano_lectivo_id" uuid NOT NULL,
	"estado" "registration_status" DEFAULT 'pendente_pagamento' NOT NULL,
	"data_inscricao" date NOT NULL,
	"observacoes" text,
	"criada_por" uuid,
	"criada_at" timestamp with time zone DEFAULT now() NOT NULL,
	"cancelada_por" uuid,
	"cancelada_at" timestamp with time zone,
	"motivo_cancelamento" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "inscricoes_candidatura_id_unique" UNIQUE("candidatura_id")
);
--> statement-breakpoint
CREATE TABLE "institution_settings" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"nome_instituicao" varchar(180) NOT NULL,
	"sigla" varchar(40) DEFAULT 'EBA' NOT NULL,
	"nuit" varchar(30),
	"email" "citext",
	"telefone" varchar(30),
	"endereco" text,
	"logo_url" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "matriculas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"estudante_id" uuid NOT NULL,
	"curso_id" uuid NOT NULL,
	"turma_id" uuid NOT NULL,
	"ano_lectivo_id" uuid NOT NULL,
	"tipo" "enrollment_type" NOT NULL,
	"estado" "enrollment_status" DEFAULT 'pendente_pagamento' NOT NULL,
	"data_matricula" date NOT NULL,
	"motivo_bloqueio" text,
	"motivo_cancelamento" text,
	"regularizada_por" uuid,
	"regularizada_at" timestamp with time zone,
	"bloqueada_por" uuid,
	"bloqueada_at" timestamp with time zone,
	"cancelada_por" uuid,
	"cancelada_at" timestamp with time zone,
	"observacoes" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "nota_alteracoes" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"nota_id" uuid NOT NULL,
	"valor_anterior" numeric(5, 2),
	"valor_novo" numeric(5, 2),
	"motivo" text NOT NULL,
	"alterada_por" uuid NOT NULL,
	"alterada_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "notas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"avaliacao_id" uuid NOT NULL,
	"estudante_cadeira_id" uuid NOT NULL,
	"estudante_id" uuid NOT NULL,
	"valor" numeric(5, 2),
	"estado" "grade_status" DEFAULT 'pendente' NOT NULL,
	"lancada_por" uuid,
	"lancada_at" timestamp with time zone,
	"observacao" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "obrigacoes_financeiras" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"estudante_id" uuid NOT NULL,
	"ano_lectivo_id" uuid NOT NULL,
	"candidatura_id" uuid,
	"inscricao_id" uuid,
	"matricula_id" uuid,
	"estudante_cadeira_id" uuid,
	"bolsa_id" uuid,
	"obrigacao_origem_id" uuid,
	"regra_multa_id" uuid,
	"tipo" "financial_obligation_type" NOT NULL,
	"descricao" text,
	"valor_base" numeric(12, 2) NOT NULL,
	"valor_desconto" numeric(12, 2) DEFAULT '0.00' NOT NULL,
	"valor_multa" numeric(12, 2) DEFAULT '0.00' NOT NULL,
	"valor_total" numeric(12, 2) NOT NULL,
	"valor_pago" numeric(12, 2) DEFAULT '0.00' NOT NULL,
	"data_vencimento" date NOT NULL,
	"estado" "financial_obligation_status" DEFAULT 'pendente' NOT NULL,
	"observacoes" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "obrigacoes_financeiras_origem_check" CHECK ("obrigacoes_financeiras"."candidatura_id" is not null or "obrigacoes_financeiras"."inscricao_id" is not null or "obrigacoes_financeiras"."matricula_id" is not null or "obrigacoes_financeiras"."estudante_cadeira_id" is not null or "obrigacoes_financeiras"."obrigacao_origem_id" is not null),
	CONSTRAINT "obrigacoes_financeiras_valor_total_check" CHECK ("obrigacoes_financeiras"."valor_total" >= 0),
	CONSTRAINT "obrigacoes_financeiras_valor_pago_check" CHECK ("obrigacoes_financeiras"."valor_pago" >= 0),
	CONSTRAINT "obrigacoes_financeiras_valor_pago_total_check" CHECK ("obrigacoes_financeiras"."valor_pago" <= "obrigacoes_financeiras"."valor_total")
);
--> statement-breakpoint
CREATE TABLE "pagamento_itens" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"pagamento_id" uuid NOT NULL,
	"obrigacao_financeira_id" uuid NOT NULL,
	"descricao" text,
	"valor_pago" numeric(12, 2) NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "pagamento_itens_valor_pago_positive_check" CHECK ("pagamento_itens"."valor_pago" > 0)
);
--> statement-breakpoint
CREATE TABLE "pagamentos" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"estudante_id" uuid NOT NULL,
	"numero_recibo" varchar(100) NOT NULL,
	"metodo" "payment_method" NOT NULL,
	"valor_total" numeric(12, 2) NOT NULL,
	"data_pagamento" date NOT NULL,
	"referencia_externa" varchar(120),
	"notas" text,
	"estado" "payment_status" DEFAULT 'confirmado' NOT NULL,
	"confirmado_por" uuid,
	"confirmado_at" timestamp with time zone,
	"cancelado_por" uuid,
	"cancelado_at" timestamp with time zone,
	"motivo_cancelamento" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "pagamentos_numero_recibo_unique" UNIQUE("numero_recibo"),
	CONSTRAINT "pagamentos_valor_total_positive_check" CHECK ("pagamentos"."valor_total" > 0)
);
--> statement-breakpoint
CREATE TABLE "pautas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cadeira_aberta_id" uuid NOT NULL,
	"estado" "grade_sheet_status" DEFAULT 'em_lancamento' NOT NULL,
	"media_turma" numeric(5, 2),
	"total_estudantes" integer DEFAULT 0 NOT NULL,
	"total_aprovados" integer DEFAULT 0 NOT NULL,
	"total_reprovados" integer DEFAULT 0 NOT NULL,
	"fechada_por" uuid,
	"fechada_at" timestamp with time zone,
	"disponibilizada_por" uuid,
	"disponibilizada_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "pautas_cadeira_aberta_id_unique" UNIQUE("cadeira_aberta_id")
);
--> statement-breakpoint
CREATE TABLE "pedidos_cadeiras_atraso" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"estudante_id" uuid NOT NULL,
	"matricula_id" uuid NOT NULL,
	"cadeira_id" uuid NOT NULL,
	"cadeira_aberta_id" uuid,
	"motivo" text NOT NULL,
	"estado" "backlog_request_status" DEFAULT 'submetido' NOT NULL,
	"registado_por" uuid NOT NULL,
	"registado_at" timestamp with time zone DEFAULT now() NOT NULL,
	"decidido_por" uuid,
	"decidido_at" timestamp with time zone,
	"observacao_decisao" text,
	"estudante_cadeira_id" uuid,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "periodos_lectivos" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"ano_lectivo_id" uuid NOT NULL,
	"nome" varchar(100) NOT NULL,
	"ordem" integer NOT NULL,
	"data_inicio" date NOT NULL,
	"data_fim" date NOT NULL,
	"estado" "academic_period_status" DEFAULT 'planeado' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "permissions" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"codigo" varchar(140) NOT NULL,
	"nome" varchar(150) NOT NULL,
	"grupo" varchar(80) NOT NULL,
	"descricao" text,
	"estado" "permission_status" DEFAULT 'activa' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "permissions_codigo_unique" UNIQUE("codigo")
);
--> statement-breakpoint
CREATE TABLE "planos_aula" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cadeira_aberta_id" uuid NOT NULL,
	"professor_id" uuid NOT NULL,
	"unidade_tema" varchar(180) NOT NULL,
	"semana" varchar(80),
	"titulo" varchar(180) NOT NULL,
	"data_prevista" date NOT NULL,
	"duracao_minutos" integer NOT NULL,
	"modalidade" varchar(80) DEFAULT 'Presencial' NOT NULL,
	"objectivo_geral" text,
	"objectivos_especificos" text,
	"conteudos" text,
	"metodologia" text,
	"recursos_didacticos" text,
	"estado" "lesson_status" DEFAULT 'planeada' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "presencas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"aula_id" uuid NOT NULL,
	"estudante_cadeira_id" uuid NOT NULL,
	"estudante_id" uuid NOT NULL,
	"estado" "attendance_status" DEFAULT 'nao_marcado' NOT NULL,
	"observacao" text,
	"marcado_por" uuid,
	"marcado_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "professor_documentos" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"professor_id" uuid NOT NULL,
	"documento_obrigatorio_id" uuid,
	"nome_documento" varchar(150) NOT NULL,
	"ficheiro_url" text,
	"ficheiro_nome_original" varchar(255),
	"ficheiro_mime_type" varchar(120),
	"ficheiro_tamanho_bytes" bigint,
	"estado" "document_status" DEFAULT 'pendente' NOT NULL,
	"observacoes" text,
	"validado_por" uuid,
	"validado_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "professores" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid,
	"nome_completo" varchar(180) NOT NULL,
	"sexo" "gender" DEFAULT 'nao_informado' NOT NULL,
	"data_nascimento" date,
	"tipo_documento" varchar(80),
	"numero_documento" varchar(80),
	"nuit" varchar(30),
	"telefone_principal" varchar(30),
	"telefone_alternativo" varchar(30),
	"email" "citext",
	"morada" text,
	"especialidade" varchar(150),
	"estado" "teacher_status" DEFAULT 'activo' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "professores_user_id_unique" UNIQUE("user_id")
);
--> statement-breakpoint
CREATE TABLE "regimes" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"nome" varchar(80) NOT NULL,
	"descricao" text,
	"estado" "regime_status" DEFAULT 'activo' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "regimes_nome_unique" UNIQUE("nome")
);
--> statement-breakpoint
CREATE TABLE "regras_multa" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"nome" varchar(120) NOT NULL,
	"dias_apos_vencimento" integer NOT NULL,
	"percentual" numeric(5, 2) NOT NULL,
	"estado" varchar(20) DEFAULT 'activa' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "reversoes" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"entidade" varchar(120) NOT NULL,
	"entidade_id" uuid NOT NULL,
	"tipo_actividade" varchar(120) NOT NULL,
	"motivo" text NOT NULL,
	"impacto" jsonb,
	"estado_anterior" varchar(80),
	"estado_novo" varchar(80),
	"estado" "reversal_status" DEFAULT 'executada' NOT NULL,
	"solicitada_por" uuid NOT NULL,
	"executada_por" uuid,
	"evento_dominio_id" uuid,
	"audit_log_id" uuid,
	"executada_at" timestamp with time zone,
	"bloqueio_motivo" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "role_permissions" (
	"role_id" uuid NOT NULL,
	"permission_id" uuid NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "role_permissions_role_id_permission_id_pk" PRIMARY KEY("role_id","permission_id")
);
--> statement-breakpoint
CREATE TABLE "roles" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"codigo" varchar(80) NOT NULL,
	"nome" varchar(100) NOT NULL,
	"descricao" text,
	"estado" "role_status" DEFAULT 'activa' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "roles_codigo_unique" UNIQUE("codigo")
);
--> statement-breakpoint
CREATE TABLE "system_logs" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"level" "system_log_level" NOT NULL,
	"origem" varchar(120) NOT NULL,
	"mensagem" text NOT NULL,
	"contexto" jsonb,
	"status" "system_log_status" DEFAULT 'novo' NOT NULL,
	"resolvido_por" uuid,
	"resolvido_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "turmas" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"curso_id" uuid NOT NULL,
	"ano_lectivo_id" uuid NOT NULL,
	"regime_id" uuid NOT NULL,
	"nome" varchar(120) NOT NULL,
	"ano_curricular" integer NOT NULL,
	"capacidade" integer NOT NULL,
	"hora_inicio" time NOT NULL,
	"hora_fim" time NOT NULL,
	"estado" "class_status" DEFAULT 'por_iniciar' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "turmas_capacidade_positive_check" CHECK ("turmas"."capacidade" > 0)
);
--> statement-breakpoint
CREATE TABLE "user_permission_overrides" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"permission_id" uuid NOT NULL,
	"efeito" "permission_effect" NOT NULL,
	"motivo" text,
	"atribuido_por" uuid NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "user_roles" (
	"user_id" uuid NOT NULL,
	"role_id" uuid NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "user_roles_user_id_role_id_pk" PRIMARY KEY("user_id","role_id")
);
--> statement-breakpoint
CREATE TABLE "user_sessions" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"refresh_token_hash" text NOT NULL,
	"ip_address" "inet",
	"user_agent" text,
	"estado" "session_status" DEFAULT 'activa' NOT NULL,
	"expires_at" timestamp with time zone NOT NULL,
	"revoked_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "users" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"nome" varchar(150) NOT NULL,
	"email" "citext" NOT NULL,
	"telefone" varchar(30),
	"password_hash" text NOT NULL,
	"estado" "user_status" DEFAULT 'activo' NOT NULL,
	"ultimo_login_at" timestamp with time zone,
	"criado_por" uuid,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "users_email_unique" UNIQUE("email")
);
--> statement-breakpoint
ALTER TABLE "academic_settings" ADD CONSTRAINT "academic_settings_ano_lectivo_activo_id_anos_lectivos_id_fk" FOREIGN KEY ("ano_lectivo_activo_id") REFERENCES "public"."anos_lectivos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "academic_settings" ADD CONSTRAINT "academic_settings_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_actor_id_users_id_fk" FOREIGN KEY ("actor_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "aulas" ADD CONSTRAINT "aulas_plano_aula_id_planos_aula_id_fk" FOREIGN KEY ("plano_aula_id") REFERENCES "public"."planos_aula"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "aulas" ADD CONSTRAINT "aulas_cadeira_aberta_id_cadeiras_abertas_id_fk" FOREIGN KEY ("cadeira_aberta_id") REFERENCES "public"."cadeiras_abertas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "aulas" ADD CONSTRAINT "aulas_professor_id_professores_id_fk" FOREIGN KEY ("professor_id") REFERENCES "public"."professores"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "avaliacoes" ADD CONSTRAINT "avaliacoes_cadeira_aberta_id_cadeiras_abertas_id_fk" FOREIGN KEY ("cadeira_aberta_id") REFERENCES "public"."cadeiras_abertas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "avaliacoes" ADD CONSTRAINT "avaliacoes_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_beneficios" ADD CONSTRAINT "bolsa_beneficios_bolsa_id_bolsas_id_fk" FOREIGN KEY ("bolsa_id") REFERENCES "public"."bolsas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_beneficios" ADD CONSTRAINT "bolsa_beneficios_obrigacao_financeira_id_obrigacoes_financeiras_id_fk" FOREIGN KEY ("obrigacao_financeira_id") REFERENCES "public"."obrigacoes_financeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_beneficios" ADD CONSTRAINT "bolsa_beneficios_estudante_cadeira_id_estudante_cadeiras_id_fk" FOREIGN KEY ("estudante_cadeira_id") REFERENCES "public"."estudante_cadeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_beneficios" ADD CONSTRAINT "bolsa_beneficios_aplicado_por_users_id_fk" FOREIGN KEY ("aplicado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_beneficios" ADD CONSTRAINT "bolsa_beneficios_cancelado_por_users_id_fk" FOREIGN KEY ("cancelado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_condicional_indicados" ADD CONSTRAINT "bolsa_condicional_indicados_bolsa_id_bolsas_id_fk" FOREIGN KEY ("bolsa_id") REFERENCES "public"."bolsas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_condicional_indicados" ADD CONSTRAINT "bolsa_condicional_indicados_estudante_indicado_id_estudantes_id_fk" FOREIGN KEY ("estudante_indicado_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_condicional_indicados" ADD CONSTRAINT "bolsa_condicional_indicados_promovido_por_users_id_fk" FOREIGN KEY ("promovido_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsa_condicional_indicados" ADD CONSTRAINT "bolsa_condicional_indicados_associado_por_users_id_fk" FOREIGN KEY ("associado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsas" ADD CONSTRAINT "bolsas_beneficiario_id_estudantes_id_fk" FOREIGN KEY ("beneficiario_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsas" ADD CONSTRAINT "bolsas_originador_id_estudantes_id_fk" FOREIGN KEY ("originador_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsas" ADD CONSTRAINT "bolsas_aprovada_por_users_id_fk" FOREIGN KEY ("aprovada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsas" ADD CONSTRAINT "bolsas_suspensa_por_users_id_fk" FOREIGN KEY ("suspensa_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "bolsas" ADD CONSTRAINT "bolsas_cancelada_por_users_id_fk" FOREIGN KEY ("cancelada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cadeiras" ADD CONSTRAINT "cadeiras_curso_id_cursos_id_fk" FOREIGN KEY ("curso_id") REFERENCES "public"."cursos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cadeiras_abertas" ADD CONSTRAINT "cadeiras_abertas_turma_id_turmas_id_fk" FOREIGN KEY ("turma_id") REFERENCES "public"."turmas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cadeiras_abertas" ADD CONSTRAINT "cadeiras_abertas_cadeira_id_cadeiras_id_fk" FOREIGN KEY ("cadeira_id") REFERENCES "public"."cadeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cadeiras_abertas" ADD CONSTRAINT "cadeiras_abertas_periodo_lectivo_id_periodos_lectivos_id_fk" FOREIGN KEY ("periodo_lectivo_id") REFERENCES "public"."periodos_lectivos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cadeiras_abertas" ADD CONSTRAINT "cadeiras_abertas_professor_id_professores_id_fk" FOREIGN KEY ("professor_id") REFERENCES "public"."professores"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidatura_documentos" ADD CONSTRAINT "candidatura_documentos_candidatura_id_candidaturas_id_fk" FOREIGN KEY ("candidatura_id") REFERENCES "public"."candidaturas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidatura_documentos" ADD CONSTRAINT "candidatura_documentos_documento_obrigatorio_id_documentos_obrigatorios_id_fk" FOREIGN KEY ("documento_obrigatorio_id") REFERENCES "public"."documentos_obrigatorios"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidatura_documentos" ADD CONSTRAINT "candidatura_documentos_validado_por_users_id_fk" FOREIGN KEY ("validado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidaturas" ADD CONSTRAINT "candidaturas_curso_id_cursos_id_fk" FOREIGN KEY ("curso_id") REFERENCES "public"."cursos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidaturas" ADD CONSTRAINT "candidaturas_regime_id_regimes_id_fk" FOREIGN KEY ("regime_id") REFERENCES "public"."regimes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidaturas" ADD CONSTRAINT "candidaturas_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidaturas" ADD CONSTRAINT "candidaturas_analisada_por_users_id_fk" FOREIGN KEY ("analisada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidaturas" ADD CONSTRAINT "candidaturas_aprovada_por_users_id_fk" FOREIGN KEY ("aprovada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "candidaturas" ADD CONSTRAINT "candidaturas_rejeitada_por_users_id_fk" FOREIGN KEY ("rejeitada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_cadeiras" ADD CONSTRAINT "estudante_cadeiras_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_cadeiras" ADD CONSTRAINT "estudante_cadeiras_matricula_id_matriculas_id_fk" FOREIGN KEY ("matricula_id") REFERENCES "public"."matriculas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_cadeiras" ADD CONSTRAINT "estudante_cadeiras_cadeira_aberta_id_cadeiras_abertas_id_fk" FOREIGN KEY ("cadeira_aberta_id") REFERENCES "public"."cadeiras_abertas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_cadeiras" ADD CONSTRAINT "estudante_cadeiras_alocado_por_users_id_fk" FOREIGN KEY ("alocado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_cadeiras" ADD CONSTRAINT "estudante_cadeiras_regularizada_por_users_id_fk" FOREIGN KEY ("regularizada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_cadeiras" ADD CONSTRAINT "estudante_cadeiras_cancelada_por_users_id_fk" FOREIGN KEY ("cancelada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_documentos" ADD CONSTRAINT "estudante_documentos_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_documentos" ADD CONSTRAINT "estudante_documentos_documento_obrigatorio_id_documentos_obrigatorios_id_fk" FOREIGN KEY ("documento_obrigatorio_id") REFERENCES "public"."documentos_obrigatorios"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "estudante_documentos" ADD CONSTRAINT "estudante_documentos_validado_por_users_id_fk" FOREIGN KEY ("validado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "eventos_dominio" ADD CONSTRAINT "eventos_dominio_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "eventos_dominio" ADD CONSTRAINT "eventos_dominio_actor_id_users_id_fk" FOREIGN KEY ("actor_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "inscricoes" ADD CONSTRAINT "inscricoes_candidatura_id_candidaturas_id_fk" FOREIGN KEY ("candidatura_id") REFERENCES "public"."candidaturas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "inscricoes" ADD CONSTRAINT "inscricoes_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "inscricoes" ADD CONSTRAINT "inscricoes_curso_id_cursos_id_fk" FOREIGN KEY ("curso_id") REFERENCES "public"."cursos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "inscricoes" ADD CONSTRAINT "inscricoes_ano_lectivo_id_anos_lectivos_id_fk" FOREIGN KEY ("ano_lectivo_id") REFERENCES "public"."anos_lectivos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "inscricoes" ADD CONSTRAINT "inscricoes_criada_por_users_id_fk" FOREIGN KEY ("criada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "inscricoes" ADD CONSTRAINT "inscricoes_cancelada_por_users_id_fk" FOREIGN KEY ("cancelada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "matriculas" ADD CONSTRAINT "matriculas_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "matriculas" ADD CONSTRAINT "matriculas_curso_id_cursos_id_fk" FOREIGN KEY ("curso_id") REFERENCES "public"."cursos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "matriculas" ADD CONSTRAINT "matriculas_turma_id_turmas_id_fk" FOREIGN KEY ("turma_id") REFERENCES "public"."turmas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "matriculas" ADD CONSTRAINT "matriculas_ano_lectivo_id_anos_lectivos_id_fk" FOREIGN KEY ("ano_lectivo_id") REFERENCES "public"."anos_lectivos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "matriculas" ADD CONSTRAINT "matriculas_regularizada_por_users_id_fk" FOREIGN KEY ("regularizada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "matriculas" ADD CONSTRAINT "matriculas_bloqueada_por_users_id_fk" FOREIGN KEY ("bloqueada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "matriculas" ADD CONSTRAINT "matriculas_cancelada_por_users_id_fk" FOREIGN KEY ("cancelada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "nota_alteracoes" ADD CONSTRAINT "nota_alteracoes_nota_id_notas_id_fk" FOREIGN KEY ("nota_id") REFERENCES "public"."notas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "nota_alteracoes" ADD CONSTRAINT "nota_alteracoes_alterada_por_users_id_fk" FOREIGN KEY ("alterada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "notas" ADD CONSTRAINT "notas_avaliacao_id_avaliacoes_id_fk" FOREIGN KEY ("avaliacao_id") REFERENCES "public"."avaliacoes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "notas" ADD CONSTRAINT "notas_estudante_cadeira_id_estudante_cadeiras_id_fk" FOREIGN KEY ("estudante_cadeira_id") REFERENCES "public"."estudante_cadeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "notas" ADD CONSTRAINT "notas_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "notas" ADD CONSTRAINT "notas_lancada_por_users_id_fk" FOREIGN KEY ("lancada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_ano_lectivo_id_anos_lectivos_id_fk" FOREIGN KEY ("ano_lectivo_id") REFERENCES "public"."anos_lectivos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_candidatura_id_candidaturas_id_fk" FOREIGN KEY ("candidatura_id") REFERENCES "public"."candidaturas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_inscricao_id_inscricoes_id_fk" FOREIGN KEY ("inscricao_id") REFERENCES "public"."inscricoes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_matricula_id_matriculas_id_fk" FOREIGN KEY ("matricula_id") REFERENCES "public"."matriculas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_estudante_cadeira_id_estudante_cadeiras_id_fk" FOREIGN KEY ("estudante_cadeira_id") REFERENCES "public"."estudante_cadeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_bolsa_id_bolsas_id_fk" FOREIGN KEY ("bolsa_id") REFERENCES "public"."bolsas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_obrigacao_origem_id_obrigacoes_financeiras_id_fk" FOREIGN KEY ("obrigacao_origem_id") REFERENCES "public"."obrigacoes_financeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obrigacoes_financeiras" ADD CONSTRAINT "obrigacoes_financeiras_regra_multa_id_regras_multa_id_fk" FOREIGN KEY ("regra_multa_id") REFERENCES "public"."regras_multa"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pagamento_itens" ADD CONSTRAINT "pagamento_itens_pagamento_id_pagamentos_id_fk" FOREIGN KEY ("pagamento_id") REFERENCES "public"."pagamentos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pagamento_itens" ADD CONSTRAINT "pagamento_itens_obrigacao_financeira_id_obrigacoes_financeiras_id_fk" FOREIGN KEY ("obrigacao_financeira_id") REFERENCES "public"."obrigacoes_financeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pagamentos" ADD CONSTRAINT "pagamentos_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pagamentos" ADD CONSTRAINT "pagamentos_confirmado_por_users_id_fk" FOREIGN KEY ("confirmado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pagamentos" ADD CONSTRAINT "pagamentos_cancelado_por_users_id_fk" FOREIGN KEY ("cancelado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pautas" ADD CONSTRAINT "pautas_cadeira_aberta_id_cadeiras_abertas_id_fk" FOREIGN KEY ("cadeira_aberta_id") REFERENCES "public"."cadeiras_abertas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pautas" ADD CONSTRAINT "pautas_fechada_por_users_id_fk" FOREIGN KEY ("fechada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pautas" ADD CONSTRAINT "pautas_disponibilizada_por_users_id_fk" FOREIGN KEY ("disponibilizada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pedidos_cadeiras_atraso" ADD CONSTRAINT "pedidos_cadeiras_atraso_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pedidos_cadeiras_atraso" ADD CONSTRAINT "pedidos_cadeiras_atraso_matricula_id_matriculas_id_fk" FOREIGN KEY ("matricula_id") REFERENCES "public"."matriculas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pedidos_cadeiras_atraso" ADD CONSTRAINT "pedidos_cadeiras_atraso_cadeira_id_cadeiras_id_fk" FOREIGN KEY ("cadeira_id") REFERENCES "public"."cadeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pedidos_cadeiras_atraso" ADD CONSTRAINT "pedidos_cadeiras_atraso_cadeira_aberta_id_cadeiras_abertas_id_fk" FOREIGN KEY ("cadeira_aberta_id") REFERENCES "public"."cadeiras_abertas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pedidos_cadeiras_atraso" ADD CONSTRAINT "pedidos_cadeiras_atraso_registado_por_users_id_fk" FOREIGN KEY ("registado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pedidos_cadeiras_atraso" ADD CONSTRAINT "pedidos_cadeiras_atraso_decidido_por_users_id_fk" FOREIGN KEY ("decidido_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "pedidos_cadeiras_atraso" ADD CONSTRAINT "pedidos_cadeiras_atraso_estudante_cadeira_id_estudante_cadeiras_id_fk" FOREIGN KEY ("estudante_cadeira_id") REFERENCES "public"."estudante_cadeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "periodos_lectivos" ADD CONSTRAINT "periodos_lectivos_ano_lectivo_id_anos_lectivos_id_fk" FOREIGN KEY ("ano_lectivo_id") REFERENCES "public"."anos_lectivos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "planos_aula" ADD CONSTRAINT "planos_aula_cadeira_aberta_id_cadeiras_abertas_id_fk" FOREIGN KEY ("cadeira_aberta_id") REFERENCES "public"."cadeiras_abertas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "planos_aula" ADD CONSTRAINT "planos_aula_professor_id_professores_id_fk" FOREIGN KEY ("professor_id") REFERENCES "public"."professores"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "presencas" ADD CONSTRAINT "presencas_aula_id_aulas_id_fk" FOREIGN KEY ("aula_id") REFERENCES "public"."aulas"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "presencas" ADD CONSTRAINT "presencas_estudante_cadeira_id_estudante_cadeiras_id_fk" FOREIGN KEY ("estudante_cadeira_id") REFERENCES "public"."estudante_cadeiras"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "presencas" ADD CONSTRAINT "presencas_estudante_id_estudantes_id_fk" FOREIGN KEY ("estudante_id") REFERENCES "public"."estudantes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "presencas" ADD CONSTRAINT "presencas_marcado_por_users_id_fk" FOREIGN KEY ("marcado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "professor_documentos" ADD CONSTRAINT "professor_documentos_professor_id_professores_id_fk" FOREIGN KEY ("professor_id") REFERENCES "public"."professores"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "professor_documentos" ADD CONSTRAINT "professor_documentos_documento_obrigatorio_id_documentos_obrigatorios_id_fk" FOREIGN KEY ("documento_obrigatorio_id") REFERENCES "public"."documentos_obrigatorios"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "professor_documentos" ADD CONSTRAINT "professor_documentos_validado_por_users_id_fk" FOREIGN KEY ("validado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "professores" ADD CONSTRAINT "professores_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "reversoes" ADD CONSTRAINT "reversoes_solicitada_por_users_id_fk" FOREIGN KEY ("solicitada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "reversoes" ADD CONSTRAINT "reversoes_executada_por_users_id_fk" FOREIGN KEY ("executada_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "reversoes" ADD CONSTRAINT "reversoes_evento_dominio_id_eventos_dominio_id_fk" FOREIGN KEY ("evento_dominio_id") REFERENCES "public"."eventos_dominio"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "reversoes" ADD CONSTRAINT "reversoes_audit_log_id_audit_logs_id_fk" FOREIGN KEY ("audit_log_id") REFERENCES "public"."audit_logs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "role_permissions" ADD CONSTRAINT "role_permissions_role_id_roles_id_fk" FOREIGN KEY ("role_id") REFERENCES "public"."roles"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "role_permissions" ADD CONSTRAINT "role_permissions_permission_id_permissions_id_fk" FOREIGN KEY ("permission_id") REFERENCES "public"."permissions"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "system_logs" ADD CONSTRAINT "system_logs_resolvido_por_users_id_fk" FOREIGN KEY ("resolvido_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "turmas" ADD CONSTRAINT "turmas_curso_id_cursos_id_fk" FOREIGN KEY ("curso_id") REFERENCES "public"."cursos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "turmas" ADD CONSTRAINT "turmas_ano_lectivo_id_anos_lectivos_id_fk" FOREIGN KEY ("ano_lectivo_id") REFERENCES "public"."anos_lectivos"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "turmas" ADD CONSTRAINT "turmas_regime_id_regimes_id_fk" FOREIGN KEY ("regime_id") REFERENCES "public"."regimes"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "user_permission_overrides" ADD CONSTRAINT "user_permission_overrides_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "user_permission_overrides" ADD CONSTRAINT "user_permission_overrides_permission_id_permissions_id_fk" FOREIGN KEY ("permission_id") REFERENCES "public"."permissions"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "user_permission_overrides" ADD CONSTRAINT "user_permission_overrides_atribuido_por_users_id_fk" FOREIGN KEY ("atribuido_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "user_roles" ADD CONSTRAINT "user_roles_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "user_roles" ADD CONSTRAINT "user_roles_role_id_roles_id_fk" FOREIGN KEY ("role_id") REFERENCES "public"."roles"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "user_sessions" ADD CONSTRAINT "user_sessions_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "users" ADD CONSTRAINT "users_criado_por_users_id_fk" FOREIGN KEY ("criado_por") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "audit_logs_actor_created_idx" ON "audit_logs" USING btree ("actor_id","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "audit_logs_modulo_created_idx" ON "audit_logs" USING btree ("modulo","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "audit_logs_entidade_idx" ON "audit_logs" USING btree ("entidade","entidade_id");--> statement-breakpoint
CREATE INDEX "audit_logs_resultado_created_idx" ON "audit_logs" USING btree ("resultado","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "audit_logs_request_id_idx" ON "audit_logs" USING btree ("request_id");--> statement-breakpoint
CREATE INDEX "aulas_cadeira_data_idx" ON "aulas" USING btree ("cadeira_aberta_id","data_aula");--> statement-breakpoint
CREATE INDEX "aulas_professor_data_idx" ON "aulas" USING btree ("professor_id","data_aula");--> statement-breakpoint
CREATE UNIQUE INDEX "avaliacoes_cadeira_nome_uidx" ON "avaliacoes" USING btree ("cadeira_aberta_id","nome");--> statement-breakpoint
CREATE UNIQUE INDEX "bolsa_beneficios_bolsa_obrigacao_uidx" ON "bolsa_beneficios" USING btree ("bolsa_id","obrigacao_financeira_id");--> statement-breakpoint
CREATE INDEX "bolsa_beneficios_obrigacao_idx" ON "bolsa_beneficios" USING btree ("obrigacao_financeira_id");--> statement-breakpoint
CREATE INDEX "bolsa_beneficios_estado_idx" ON "bolsa_beneficios" USING btree ("estado");--> statement-breakpoint
CREATE UNIQUE INDEX "bolsa_condicional_indicados_bolsa_estudante_uidx" ON "bolsa_condicional_indicados" USING btree ("bolsa_id","estudante_indicado_id");--> statement-breakpoint
CREATE INDEX "bolsa_condicional_indicados_bolsa_tipo_estado_idx" ON "bolsa_condicional_indicados" USING btree ("bolsa_id","tipo","estado");--> statement-breakpoint
CREATE INDEX "bolsa_condicional_indicados_estudante_idx" ON "bolsa_condicional_indicados" USING btree ("estudante_indicado_id");--> statement-breakpoint
CREATE INDEX "bolsas_beneficiario_estado_idx" ON "bolsas" USING btree ("beneficiario_id","estado");--> statement-breakpoint
CREATE INDEX "bolsas_originador_idx" ON "bolsas" USING btree ("originador_id");--> statement-breakpoint
CREATE INDEX "bolsas_tipo_estado_idx" ON "bolsas" USING btree ("tipo","estado");--> statement-breakpoint
CREATE INDEX "bolsas_datas_idx" ON "bolsas" USING btree ("data_inicio","data_fim");--> statement-breakpoint
CREATE INDEX "cadeiras_curso_idx" ON "cadeiras" USING btree ("curso_id");--> statement-breakpoint
CREATE INDEX "cadeiras_estado_idx" ON "cadeiras" USING btree ("estado");--> statement-breakpoint
CREATE UNIQUE INDEX "cadeiras_abertas_turma_cadeira_periodo_uidx" ON "cadeiras_abertas" USING btree ("turma_id","cadeira_id","periodo_lectivo_id");--> statement-breakpoint
CREATE UNIQUE INDEX "candidatura_documentos_candidatura_nome_uidx" ON "candidatura_documentos" USING btree ("candidatura_id","nome_documento");--> statement-breakpoint
CREATE INDEX "candidaturas_estado_idx" ON "candidaturas" USING btree ("estado");--> statement-breakpoint
CREATE INDEX "candidaturas_curso_idx" ON "candidaturas" USING btree ("curso_id");--> statement-breakpoint
CREATE INDEX "candidaturas_numero_documento_idx" ON "candidaturas" USING btree ("numero_documento");--> statement-breakpoint
CREATE INDEX "candidaturas_telefone_principal_idx" ON "candidaturas" USING btree ("telefone_principal");--> statement-breakpoint
CREATE INDEX "candidaturas_submetida_at_idx" ON "candidaturas" USING btree ("submetida_at");--> statement-breakpoint
CREATE UNIQUE INDEX "estudante_cadeiras_matricula_cadeira_uidx" ON "estudante_cadeiras" USING btree ("matricula_id","cadeira_aberta_id");--> statement-breakpoint
CREATE UNIQUE INDEX "estudante_cadeiras_estudante_cadeira_uidx" ON "estudante_cadeiras" USING btree ("estudante_id","cadeira_aberta_id");--> statement-breakpoint
CREATE UNIQUE INDEX "estudante_documentos_estudante_nome_uidx" ON "estudante_documentos" USING btree ("estudante_id","nome_documento");--> statement-breakpoint
CREATE INDEX "estudantes_nome_completo_idx" ON "estudantes" USING btree ("nome_completo");--> statement-breakpoint
CREATE INDEX "estudantes_estado_idx" ON "estudantes" USING btree ("estado");--> statement-breakpoint
CREATE INDEX "estudantes_numero_documento_idx" ON "estudantes" USING btree ("numero_documento");--> statement-breakpoint
CREATE INDEX "eventos_dominio_estudante_ocorrido_idx" ON "eventos_dominio" USING btree ("estudante_id","ocorrido_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "eventos_dominio_entidade_idx" ON "eventos_dominio" USING btree ("entidade","entidade_id");--> statement-breakpoint
CREATE INDEX "eventos_dominio_modulo_tipo_idx" ON "eventos_dominio" USING btree ("modulo","tipo_evento");--> statement-breakpoint
CREATE INDEX "eventos_dominio_actor_ocorrido_idx" ON "eventos_dominio" USING btree ("actor_id","ocorrido_at" DESC NULLS LAST);--> statement-breakpoint
CREATE UNIQUE INDEX "inscricoes_estudante_curso_uidx" ON "inscricoes" USING btree ("estudante_id","curso_id");--> statement-breakpoint
CREATE INDEX "inscricoes_estado_idx" ON "inscricoes" USING btree ("estado");--> statement-breakpoint
CREATE INDEX "inscricoes_ano_lectivo_idx" ON "inscricoes" USING btree ("ano_lectivo_id");--> statement-breakpoint
CREATE INDEX "inscricoes_data_inscricao_idx" ON "inscricoes" USING btree ("data_inscricao");--> statement-breakpoint
CREATE UNIQUE INDEX "matriculas_estudante_ano_uidx" ON "matriculas" USING btree ("estudante_id","ano_lectivo_id");--> statement-breakpoint
CREATE UNIQUE INDEX "notas_avaliacao_estudante_uidx" ON "notas" USING btree ("avaliacao_id","estudante_id");--> statement-breakpoint
CREATE UNIQUE INDEX "notas_avaliacao_estudante_cadeira_uidx" ON "notas" USING btree ("avaliacao_id","estudante_cadeira_id");--> statement-breakpoint
CREATE UNIQUE INDEX "pagamento_itens_pagamento_obrigacao_uidx" ON "pagamento_itens" USING btree ("pagamento_id","obrigacao_financeira_id");--> statement-breakpoint
CREATE INDEX "pedidos_cadeiras_atraso_estudante_idx" ON "pedidos_cadeiras_atraso" USING btree ("estudante_id");--> statement-breakpoint
CREATE INDEX "pedidos_cadeiras_atraso_estado_idx" ON "pedidos_cadeiras_atraso" USING btree ("estado");--> statement-breakpoint
CREATE INDEX "pedidos_cadeiras_atraso_cadeira_idx" ON "pedidos_cadeiras_atraso" USING btree ("cadeira_id");--> statement-breakpoint
CREATE UNIQUE INDEX "periodos_lectivos_ano_ordem_uidx" ON "periodos_lectivos" USING btree ("ano_lectivo_id","ordem");--> statement-breakpoint
CREATE UNIQUE INDEX "periodos_lectivos_ano_nome_uidx" ON "periodos_lectivos" USING btree ("ano_lectivo_id","nome");--> statement-breakpoint
CREATE UNIQUE INDEX "presencas_aula_estudante_uidx" ON "presencas" USING btree ("aula_id","estudante_id");--> statement-breakpoint
CREATE UNIQUE INDEX "presencas_aula_estudante_cadeira_uidx" ON "presencas" USING btree ("aula_id","estudante_cadeira_id");--> statement-breakpoint
CREATE UNIQUE INDEX "professor_documentos_professor_nome_uidx" ON "professor_documentos" USING btree ("professor_id","nome_documento");--> statement-breakpoint
CREATE INDEX "professores_estado_idx" ON "professores" USING btree ("estado");--> statement-breakpoint
CREATE INDEX "professores_nome_completo_idx" ON "professores" USING btree ("nome_completo");--> statement-breakpoint
CREATE INDEX "professores_email_idx" ON "professores" USING btree ("email");--> statement-breakpoint
CREATE INDEX "reversoes_entidade_idx" ON "reversoes" USING btree ("entidade","entidade_id");--> statement-breakpoint
CREATE INDEX "reversoes_tipo_created_idx" ON "reversoes" USING btree ("tipo_actividade","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "reversoes_solicitada_created_idx" ON "reversoes" USING btree ("solicitada_por","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "reversoes_estado_created_idx" ON "reversoes" USING btree ("estado","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "system_logs_level_created_idx" ON "system_logs" USING btree ("level","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "system_logs_origem_created_idx" ON "system_logs" USING btree ("origem","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE INDEX "system_logs_status_created_idx" ON "system_logs" USING btree ("status","created_at" DESC NULLS LAST);--> statement-breakpoint
CREATE UNIQUE INDEX "turmas_curso_ano_regime_curricular_nome_uidx" ON "turmas" USING btree ("curso_id","ano_lectivo_id","regime_id","ano_curricular","nome");--> statement-breakpoint
CREATE UNIQUE INDEX "user_permission_overrides_user_permission_uidx" ON "user_permission_overrides" USING btree ("user_id","permission_id");--> statement-breakpoint
CREATE INDEX "user_sessions_user_estado_idx" ON "user_sessions" USING btree ("user_id","estado");--> statement-breakpoint
CREATE INDEX "user_sessions_expires_at_idx" ON "user_sessions" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "users_estado_idx" ON "users" USING btree ("estado");
