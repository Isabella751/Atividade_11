import express from "express";
import {
    criarReservaItem,
    listarReservaItens,
    buscarReservaItem,
    atualizarReservaItem,
    excluirReservaItem
} from "../controllers/reservasItens.controller.js";

const router = express.Router();

router.get("/", listarReservaItens);
router.get("/:id", buscarReservaItem);
router.post("/", criarReservaItem);
router.put("/:id", atualizarReservaItem);
router.delete("/:id", excluirReservaItem);

export default router;
