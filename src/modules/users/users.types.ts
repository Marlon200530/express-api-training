
export type createUserInput = {
    name: string,
    email: string,
    telefone: string,
    roleId: string,
    passwordHash: string
}

export type updateUserInput = Omit<createUserInput, 'passwordHash' | 'roleId' >;

