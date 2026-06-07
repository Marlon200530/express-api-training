import { AppError } from "@/utils/appError";
import { rolesRepository } from "./roles.repository";
import type{ createRoleInput } from "./roles.types";



export const rolesService = {
    async create(data : createRoleInput) {
        const role = rolesRepository.create(data);

        if (!role) {
            throw AppError.badRequest("Ocorreu algum problema ao criar a role");
        }

        //por tratar: pode haver casos de conflitos nas roles dependendo do schema

        return role;
    }
} 