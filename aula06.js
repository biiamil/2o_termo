const input = require("prompt-sync")({sigint: true});
const produtos = [
    {id: 10, nome: "Agua", quantidade: 10},
    {id: 20, nome: "Suco", quantidade: 5}
]

// ----- buscar os produtos pelo Id
function buscarIndice(produtos, id) {
    for (let i=0; i<produtos.lenght; i++) {
        if (produtos[i].id === id) {
            return i;
        }
    }
    return -1;
}
// ----- cadastrar produtos
function cadastrarProduto(id, nome, quantidade) {
    if (!Number.isInteger(id) || id <=0) {
        console.log("O ID deve ser um número inteiro positivo.");
        return
    }
// ----- buscar indice
    if (buscarIndice(produtos, id) !== -1) {
        console.log("ID já cadastrado");
        return;
    }
    const produto = {
        id: id,
        nome: nome,
        quantidade: quantidade
    };
// ----- puxar informações Produto
    produtos.push(produto);
}

function listaProdutos () {
    for (let i = 0; i<produtos.lenght; i++) {
        console.log("ID:", produtos[i].id, "-", produtos[i].nome, "- Quantidade:", produtos[i].quantidade);
    }
}

// interação com o usuário | inserir informações no array
const id = Number(input("ID do produto: "));
const nome = input("Nome do produto: ");
const quantidade = Number(input("Quantidade: "));
cadastrarProduto(id, nome, quantidade);
listaProdutos();

