const unidade = "Total:";
const quan = "Quantidade: ";
const preco = 25;
const uni = 4;
const total = (preco * uni);

console.log("Nome");
console.log(quantidade + entrada);
console.log(quantidade + number (entrada));
console.log(`Nome: ${nome} | Quantidade: ${quantidade} | Total: R$ ${total} `);
// console.log(quan + uni);
// console.log(unidade + total);

function verificar(nome,quantidade) {
    if (nome.trim() !== "" && Number.isInteger (quantidade && quantidade >= 0)) {
        console.log("Pode cadastrar");
    } else {
        console.log("Dados Inválidos");
    }
}

verificar("Mouse", 4);
verificar("Mouse", 0);
verificar("Mouse", -1);
verificar("Mouse", -4);
verificar("", );
verificar("     ", 4);
verificar("Mouse", 2.5);
