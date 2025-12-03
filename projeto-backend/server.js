// ============================
//  Dependências
// ============================
import express from "express";
import bodyParser from "body-parser";
import cors from "cors";

import usuarioRoutes from "./routes/usuario.routes.js";
import livrosRoutes from "./routes/livros.routes.js";
import avaliacoesRoutes from "./routes/avaliacoes.routes.js";
import favoritosRoutes from "./routes/favoritos.routes.js";
import reservasRoutes from "./routes/reservas.routes.js";
import reservasItensRoutes from "./routes/reservasItens.routes.js";

// ============================
//  Configuração do servidor
// ============================
const app = express();
app.use(cors());
app.use(bodyParser.json());
const PORT = process.env.PORT || 3000;

app.get("/", (req, res) => {
  res.send("API de Biblioteca funcionando!");
});

app.use("/usuarios", usuarioRoutes);
app.use("/livros", livrosRoutes);
app.use("/avaliacoes", avaliacoesRoutes);
app.use("/favoritos", favoritosRoutes);
app.use("/reservas", reservasRoutes);
app.use("/reservaitens", reservasItensRoutes); 

app.listen(PORT, () => console.log(`https://localhost:${PORT}`));
