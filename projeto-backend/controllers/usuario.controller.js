import { db } from "../db.js";

// ============================
//  Rotas CRUD
// ============================

export async function criarUsuario(req, res) {
    try {
        const {
            nome,
            cpf,
            email,
            senha,
            data_nascimento,
            celular,
            curso,
            perfil
        } = req.body;

        if (!nome || !cpf || !email || !senha || !perfil)
            return res.status(400).json({ erro: "Campos obrigatórios: nome, cpf, email, senha, perfil" });

        await db.execute(
            `INSERT INTO usuarios
            (nome, cpf, email, senha, data_nascimento, celular, curso, perfil)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
            [
                nome,
                cpf,
                email,
                senha,
                data_nascimento || null,
                celular || null,
                curso || null,
                perfil || "Visitante"
            ]
        );

        res.json({ mensagem: "Usuário criado com sucesso!" });
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}

export async function listarUsuarios(req, res) {
    try {
        const [rows] = await db.execute("SELECT * FROM usuarios");
        res.json(rows);
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}

export async function obterUsuario(req, res) {
    try {
        const [rows] = await db.execute("SELECT * FROM usuarios WHERE id = ?", [
            req.params.id,
        ]);

        if (rows.length === 0)
            return res.status(404).json({ erro: "Usuário não encontrado" });

        res.json(rows[0]);
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}

export async function atualizarUsuario(req, res) {
    try {
        const {
            nome,
            cpf,
            email,
            senha,
            data_nascimento,
            celular,
            curso,
            perfil
        } = req.body;

        await db.execute(
            `UPDATE usuarios SET
                nome = ?,
                cpf = ?,
                email = ?,
                senha = ?,
                data_nascimento = ?,
                celular = ?,
                curso = ?,
                perfil = ?
            WHERE id = ?`,
            [
                nome,
                cpf,
                email,
                senha,
                data_nascimento || null,
                celular || null,
                curso || null,
                perfil || "Visitante",
                req.params.id
            ]
        );

        res.json({ mensagem: "Usuário atualizado com sucesso!" });
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}

export async function deletarUsuario(req, res) {
    try {
        await db.execute("DELETE FROM usuarios WHERE id = ?", [req.params.id]);
        res.json({ mensagem: "Usuário deletado com sucesso!" });
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}
