import { db } from '@/database/client';
import { permissions } from '@/database/schema/tables';

const permissionsSeed = [
  {
    codigo: 'dashboard.admin.view',
    nome: 'Ver dashboard administrativo',
    grupo: 'dashboards'
  },
  {
    codigo: 'dashboard.tesouraria.view',
    nome: 'Ver dashboard da tesouraria',
    grupo: 'dashboards'
  },
  {
    codigo: 'dashboard.secretaria.view',
    nome: 'Ver dashboard da secretaria',
    grupo: 'dashboards'
  },
  {
    codigo: 'dashboard.professor.view',
    nome: 'Ver dashboard do professor',
    grupo: 'dashboards'
  },
  {
    codigo: 'pending.view',
    nome: 'Ver pendencias',
    grupo: 'pendencias'
  },
  {
    codigo: 'students.list',
    nome: 'Listar estudantes',
    grupo: 'estudantes'
  },
  {
    codigo: 'students.create',
    nome: 'Criar estudantes',
    grupo: 'estudantes'
  },
  {
    codigo: 'students.documents.view',
    nome: 'Ver documentos de estudantes',
    grupo: 'estudantes'
  },
  {
    codigo: 'applications.view',
    nome: 'Ver candidaturas',
    grupo: 'candidaturas'
  },
  {
    codigo: 'applications.manage',
    nome: 'Gerir candidaturas',
    grupo: 'candidaturas'
  },
  {
    codigo: 'classes.view',
    nome: 'Ver turmas',
    grupo: 'turmas'
  },
  {
    codigo: 'classes.create',
    nome: 'Criar turmas',
    grupo: 'turmas'
  },
  {
    codigo: 'enrollments.create',
    nome: 'Criar matriculas',
    grupo: 'matriculas'
  },
  {
    codigo: 'enrollments.reintegration',
    nome: 'Gerir reintegracoes',
    grupo: 'matriculas'
  },
  {
    codigo: 'finance.payments.view',
    nome: 'Ver pagamentos',
    grupo: 'financas'
  },
  {
    codigo: 'finance.history.view',
    nome: 'Ver historico financeiro',
    grupo: 'financas'
  },
  {
    codigo: 'finance.debtors.view',
    nome: 'Ver devedores',
    grupo: 'financas'
  },
  {
    codigo: 'subjects.open.view',
    nome: 'Ver cadeiras abertas',
    grupo: 'cadeiras'
  },
  {
    codigo: 'subjects.grades.view',
    nome: 'Ver pautas de cadeiras',
    grupo: 'cadeiras'
  },
  {
    codigo: 'teachers.create',
    nome: 'Criar professores',
    grupo: 'professores'
  },
  {
    codigo: 'teachers.list',
    nome: 'Listar professores',
    grupo: 'professores'
  },
  {
    codigo: 'reports.enrolled.view',
    nome: 'Ver relatorio de inscritos',
    grupo: 'relatorios'
  },
  {
    codigo: 'reports.active.view',
    nome: 'Ver relatorio de estudantes activos',
    grupo: 'relatorios'
  },
  {
    codigo: 'reports.pending.view',
    nome: 'Ver relatorio de pendencias',
    grupo: 'relatorios'
  },
  {
    codigo: 'access.permissions.manage',
    nome: 'Gerir permissoes',
    grupo: 'acessos'
  },
  {
    codigo: 'access.users.manage',
    nome: 'Gerir utilizadores',
    grupo: 'acessos'
  },
  {
    codigo: 'access.audit.view',
    nome: 'Ver auditoria',
    grupo: 'acessos'
  },
  {
    codigo: 'system.logs.view',
    nome: 'Ver logs do sistema',
    grupo: 'sistema'
  },
  {
    codigo: 'settings.profile.view',
    nome: 'Ver configuracoes do perfil institucional',
    grupo: 'configuracoes'
  },
  {
    codigo: 'settings.academic.manage',
    nome: 'Gerir configuracoes academicas',
    grupo: 'configuracoes'
  },
  {
    codigo: 'teaching.classes.view',
    nome: 'Ver turmas do professor',
    grupo: 'docencia'
  },
  {
    codigo: 'teaching.subjects.view',
    nome: 'Ver cadeiras do professor',
    grupo: 'docencia'
  },
  {
    codigo: 'teaching.lesson-plans.view',
    nome: 'Ver planos de aulas',
    grupo: 'docencia'
  },
  {
    codigo: 'assessment.grades.create',
    nome: 'Lancar notas',
    grupo: 'avaliacao'
  },
  {
    codigo: 'assessment.grade-sheets.view',
    nome: 'Ver pautas',
    grupo: 'avaliacao'
  },
  {
    codigo: 'assessment.attendance.view',
    nome: 'Ver frequencias',
    grupo: 'avaliacao'
  },
  {
    codigo: 'teaching.reports.view',
    nome: 'Ver relatorios do professor',
    grupo: 'docencia'
  },
  {
    codigo: 'profile.view',
    nome: 'Ver perfil',
    grupo: 'perfil'
  }
];

export async function seedPermissions() {
  await db.insert(permissions).values(permissionsSeed).onConflictDoNothing();
}
