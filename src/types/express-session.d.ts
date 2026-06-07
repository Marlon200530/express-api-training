import type { AuthUser } from '@/modules/auth/auth.service';

declare module 'express-session' {
  interface SessionData {
    user: AuthUser;
  }
}