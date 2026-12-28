import LoginPage from '../pages/LoginPage';
import usuarios from '../fixtures/usuarios.json';

describe('template spec', () => {

beforeEach(() => {
  cy.visit('/')
  cy.get('.logo').should('be.visible')
})

  it('Login com sucesso', () => {
    cy.login()
    cy.get('.slide-filter').should('be.visible')
  })
/*
  it('Login com email invalido', () => {
    LoginPage.visitar()
    LoginPage.preencherEmailESenhaELogar(usuarios.email_invalido.email, usuarios.email_invalido.senha)
    cy.get('.w-full > .mat-icon').should('be.visible')
  })

  it('Login com senha invalida', () => {
    LoginPage.visitar()
    LoginPage.preencherEmailESenhaELogar(usuarios.senha_invalida.email, usuarios.senha_invalida.senha)
    cy.get('[data-testid="button-2"]').should('be.visible')
    
  })

  it('Campo de Login e senha em branco', () => {
    LoginPage.visitar()
    LoginPage.elements.loginButton().click()
    cy.contains('Fechar').should('be.visible')
  })*/
})