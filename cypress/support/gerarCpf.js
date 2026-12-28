export default function gerarCpf() {
    const n = Array.from({ length: 9 }, () => Math.floor(Math.random() * 10))

    for (const peso of [10, 11]) {          // calcula os 2 dígitos finais
        const soma = n.reduce((total, d, i) => total + d * (peso - i), 0)
        const resto = (soma * 10) % 11
        n.push(resto === 10 ? 0 : resto)
    }

    return n.join('')
}