import UsuariosPage from '../pages/UsuariosPage'
import usuarios from '../fixtures/usuarios.json'
import gerarCpf from '../support/gerarCpf'

describe('Usuarios', () => {
    it('Abrir lista de usuarios', () => {
        cy.login()
        cy.get('.slide-filter').should('be.visible')
        UsuariosPage.abrirLista()
        cy.get('.mat-mdc-table').should('be.visible')
    })

    it('Cadastrar novo usuario', () => {
        //gerar massa de dados randomicos
        const numero = Date.now()
        const nome = 'QA Paulo'  + numero
        const email = 'qa.paulo' + numero + '@example.com'
        const cpf = gerarCpf()

        cy.login()
        cy.get('.slide-filter').should('be.visible')
        UsuariosPage.abrirCadastro()       
        UsuariosPage.preencherDadosPessoais(nome, email, cpf, usuarios.novoUsuario)
        UsuariosPage.preencherSenha(usuarios.novoUsuario.senha)
        UsuariosPage.clicarSalvar();

        cy.contains(nome).should('be.visible')
        
    })

    it('Cadastrar novo usuario com senha em branco', () => {
        //gerar massa de dados randomicos
        const numero = Date.now()
        const nome = 'QA Paulo'  + numero
        const email = 'qa.paulo' + numero + '@example.com'
        const cpf = gerarCpf()

        cy.login()
        cy.get('.slide-filter').should('be.visible')
        UsuariosPage.abrirCadastro()       
        UsuariosPage.preencherDadosPessoais(nome, email, cpf, usuarios.novoUsuario)
        UsuariosPage.clicarSalvar();
        cy.get('[data-testid="button-salvar"] > .ng-star-inserted').should('be.visible')
        cy.get('.title-text').should('be.visible')
        
        
    })

    
})