# EBA Backend Boilerplate

Starter backend em Node.js com Express 5, TypeScript, Drizzle ORM, PostgreSQL e arquitetura modular por domínio.

## Stack

- Node.js + Express.js v5
- TypeScript
- Drizzle ORM + PostgreSQL
- Helmet, CORS, Morgan em desenvolvimento
- Logger estruturado com Pino
- Zod para validação de input
- ESLint, Prettier, Nodemon e path aliases

## Primeiros passos

```bash
cp .env.example .env
npm install
npm run db:generate
npm run db:migrate
npm run dev
```

API base: `http://localhost:3333`

## Scripts

- `npm run dev`: inicia o servidor com Nodemon + TSX
- `npm run build`: compila TypeScript para `dist`
- `npm start`: executa o build
- `npm run lint`: executa ESLint
- `npm run db:generate`: gera migrations Drizzle
- `npm run db:migrate`: aplica migrations
- `npm run db:push`: sincroniza schema diretamente no banco
- `npm run db:studio`: abre Drizzle Studio

## Estrutura

```text
src/
  config/
  database/
  lib/
  middlewares/
  modules/
    auth/
    users/
  services/
  types/
  utils/
  app.ts
  server.ts
```

Cada módulo separa rotas, controllers, services e repository/data access layer.

## Endpoints iniciais

- `GET /health`
- `POST /api/auth/login`
- `POST /api/auth/logout`
- `POST /api/users`
- `GET /api/users`
- `GET /api/users/:id`
