
---

## 🧱 Estrutura do Banco de Dados

As tabelas principais são:

- **cardapio** → contém os cafés (nome, descrição e preço unitário)  
- **comanda** → registra a venda (código, data, mesa e nome do cliente)  
- **item_comanda** → relaciona as comandas aos cafés vendidos (quantidade, preço total)

Relacionamentos:
- `item_comanda` → possui **FK** para `comanda` e para `cardapio`
- Cada comanda pode ter **vários cafés**, mas **sem repetir o mesmo café**

---

## ⚙️ Como Executar o Projeto no pgAdmin 4

1. **Abra o pgAdmin 4**  
   (vem junto com a instalação do PostgreSQL)

2. **Crie um novo banco de dados:**
   - Clique com o botão direito em **Databases → Create → Database**
   - Nomeie como `bomgosto`
   - Clique em **Save**

3. **Execute o script principal (`database.sql`):**
   - Vá em **Tools → Query Tool**
   - Clique em **Open File** (ícone de pasta) e selecione `database.sql`
   - Clique em **Execute (F5)** para criar as tabelas e inserir os dados

4. **Execute as consultas:**
   - Abra um dos arquivos em `sql/` (ex: `01_cardapio_ordenado.sql`)
   - Execute (F5) para ver o resultado de cada exercício

---

## 🧮 Consultas Incluídas

| Nº | Arquivo SQL | Descrição |
|----|--------------|-----------|
| 01 | `01_cardapio_ordenado.sql` | Lista o cardápio ordenado por nome do café |
| 02 | `02_comandas_itens_detalhadas.sql` | Mostra cada comanda com seus itens e valores totais |
| 03 | `03_total_por_comanda.sql` | Exibe o total de cada comanda (soma dos itens) |
| 04 | `04_comandas_varios_cafes.sql` | Exibe apenas comandas com mais de um tipo de café |
| 05 | `05_faturamento_diario.sql` | Mostra o faturamento total por data |

---

## 💡 Tecnologias Utilizadas

- **PostgreSQL 16+**
- **pgAdmin 4**
- **VS Code** (para editar os arquivos SQL)

---

## 👨‍💻 Autor

**Seu Nome Aqui**  
📧 enzogmartins@gmail.com  
🔗 [GitHub - grigolenzo](https://github.com/grigolenzo)

---

📝 *Projeto para fins de estudo — Banco de Dados SQL em PostgreSQL.*
