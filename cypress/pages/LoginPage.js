class LoginPage {
    elements = {
        emailInput: () => cy.get('[data-testid="loginInput"]'),
        passwordInput: () =>cy.get('[data-testid="passwordInput"]'),
        loginButton: () => cy.get('[data-testid="button"]'),
    }

    
    
    visitar(){
        cy.visit('/login/entrar')
    


    }

    preencherEmailESenhaELogar(email, senha) {
        this.elements.emailInput().type(email)
        this.elements.passwordInput().type(senha)
        this.elements.loginButton().click()
    }

   

    
    
  
}
export default new LoginPage();