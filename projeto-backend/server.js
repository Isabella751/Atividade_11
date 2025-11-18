import bodyParser from "body-parser";
import express from "express";
import cors from "cors";
import usuarioRoutes from "./routes/usuario.routes.js"
import livrosRoutes from "./routes/livros.routes.js"
import avaliacoesRoutes from "./routes/avaliacoes.routes.js"

const app = express();
app.use(cors());
app.use(bodyParser.json());
const PORT = process.env.PORT || 3000;

app.use("/usuarios", usuarioRoutes)

app.use("/livros", livrosRoutes)

app.use("/avaliacoes", avaliacoesRoutes)

// ============================
//  Inicia o servidor
// ============================

app.get("/", (req, res) => {
    res.send("API de Biblioteca funcionando!");
});

app.listen(PORT, () => {
    console.log(`http://localhost:${PORT}`);
})
