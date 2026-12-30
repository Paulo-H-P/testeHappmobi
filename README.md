# Teste prático de QA: Módulo de Usuários (HappLearning)

Casos de teste manuais e automação em Cypress do módulo **Admin > Usuários > Listar**.

## Testes manuais

Com a documentação recebida e o acesso ao site, criei uma documentação mais completa, com auxílio de IA. A partir dela, criei os casos de teste e registrei os resultados no **QA AI Assistant**, um sistema que eu mesmo desenvolvi.

- **Acesso:** https://qa-assistant-frontend.onrender.com/login
- **Usuário:** happmobi@qa-assistant.local
- **Senha:** enviada por mensagem aos avaliadores

Ao entrar, espere alguns segundos: a hospedagem é gratuita, e a API e o banco demoram um pouco para carregar. Depois, no menu lateral, abra **Projetos > Meus Projetos**.

Os casos também estão em `testes_manuais/usuarios.feature`, e as regras que eles citam estão em `Documentacao Modulo Usuarios.md`.

## Testes automatizados (Cypress)

Você precisa ter o Node.js e o Google Chrome instalados.

1. Coloque o arquivo `usuarios.json` (enviado por mensagem) na pasta `cypress/fixtures/`
2. Rode `npm install`
3. Rode `npm run cy:open`, escolha **E2E Testing**, depois o **Chrome**, e abra os testes

A URL base está em `cypress.config.js`.

| Teste | O que confere |
|---|---|
| Login com sucesso | O administrador entra na plataforma |
| Abrir lista de usuários | O menu leva até a listagem |
| Cadastrar novo usuário | O cadastro funciona com todos os campos preenchidos |
| Cadastrar com senha em branco | O sistema não deixa salvar sem senha |

Escolhi o cadastro porque ele é a porta de entrada do módulo: se falhar, nenhum usuário novo é criado.

## Estrutura da automação

- `cypress/e2e`: testes
- `cypress/pages`: seletores e ações de cada tela (Page Objects)
- `cypress/fixtures`: dados que não mudam
- `cypress/support`: comando de login e gerador de CPF

Nome, e-mail e CPF são gerados a cada execução, porque o ambiente é compartilhado.

## Observações

- Use o Chrome. Em 28/12, as 2 execuções no Electron tiveram uma falha cada, e as 2 no Chrome passaram.
- Em 29/12/2026, o ambiente ficou fora do ar com erro 503. Nesse caso, os testes falham já no login.

## Autor

Paulo Pinheiro
























