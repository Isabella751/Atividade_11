import { db } from "../db.js";

// ============================
//  Rotas CRUD - reserva_itens
// ============================

export async function criarReservaItem(req, res) {
    try {
        const { reserva_id, livro_id, data_emprestimo, data_devolucao } = req.body;

        if (!reserva_id || !livro_id)
            return res.status(400).json({ erro: "Campos obrigatórios" });

        await db.execute(
            "INSERT INTO reserva_itens (reserva_id, livro_id, data_emprestimo, data_devolucao) VALUES (?, ?, ?, ?)",
            [reserva_id, livro_id, data_emprestimo, data_devolucao]
        );

        res.json({ mensagem: "Item de reserva criado com sucesso!" });
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}

export async function listarReservaItens(req, res) {
    try {
        const [rows] = await db.execute("SELECT * FROM reserva_itens");

        if (!rows || rows.length === 0)
            return res.status(404).json({ erro: "Nenhum item encontrado" });

        res.json(rows);
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}

export async function buscarReservaItem(req, res) {
    try {
        const [rows] = await db.execute(
            "SELECT * FROM reserva_itens WHERE id = ?",
            [req.params.id]
        );

        if (rows.length === 0)
            return res.status(404).json({ erro: "Item não encontrado" });

        res.json(rows[0]);
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}

export async function atualizarReservaItem(req, res) {
    try {
        const { reserva_id, livro_id, data_emprestimo, data_devolucao } = req.body;

        await db.execute(
            "UPDATE reserva_itens SET reserva_id = ?, livro_id = ?, data_emprestimo = ?, data_devolucao = ? WHERE id = ?",
            [reserva_id, livro_id, data_emprestimo, data_devolucao, req.params.id]
        );

        res.json({ mensagem: "Item atualizado com sucesso!" });
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}

export async function excluirReservaItem(req, res) {
    try {
        await db.execute(
            "DELETE FROM reserva_itens WHERE id = ?",
            [req.params.id]
        );

        res.json({ mensagem: "Item deletado com sucesso!" });
    } catch (err) {
        res.status(500).json({ erro: err.message });
    }
}
