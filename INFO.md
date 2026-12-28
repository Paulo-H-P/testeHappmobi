Testes manuais:
Com a documentação recebida e acesso ao site, criei uma documentação mais completa com
auxilio de IA , criei testes manuais exportados da IDE para o QA AI assistant segue a pagina de acesso e login.

https://qa-assistant-frontend.onrender.com/login

usuario : happmobi@qa-assistant.local
senha   : (enviada por mensagem aos avaliadores)

Ao logar, espere alguns segundos pois por se tratar de uma hospedagem no momento Free a api e o banco levam alguns segundos para carregar.

Após o carregamento, acessar na aba lateral o campo PROJETOS > MEUS PROJETOS , lá encontrarão todos os testes manuais criados 

**************************************************
Base Url salva em cypress.config.js

**************************************************
Testes automatizados (Cypress):
1. Coloque o arquivo usuarios.json (enviado por mensagem) na pasta cypress/fixtures/
2. Rode: npm install
3. Rode: npm run cy:open , escolha E2E Testing e abra os testes
