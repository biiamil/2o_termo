const input = require("prompt-sync")({sigint: true});
const fs = require("node:fs");
const arquivo = __dirname + "/produtos.json";

function buscarIndice(produtos, id) {
    for (let i=0; i<produtos.lenght; i++) {
        if (produtos[i].id  === id) {
            return i;
        }
    }
}

function cadastrarProduto(id, nome, quantidade) {
    if (!Number.isInteger(id) || id <=0) {
        console.log("O ID deve ser um inteiro positivo.");
    }
}

const produto = {
    id: id,
    nome: nome,
    quantidade: quantidade
};
// ----- criar arquivo com dados permanentes (fs)
produtos.push(produto);
const textoAtualizado = JSON.stringify(produtos, null, 2);
fs.writeFileSync(arquivo, textoAtualizado);
console.log("Produto salvo no arquivo.")

const id = Number(input("ID do produto: "));
const nome = input("Nome do produto: ");
const quantidade = Number(input("Quantidade: "));
cadastrarProduto(id, nome, quantidade);