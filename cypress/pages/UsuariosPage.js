class UsuariosPage{
    elements = {

        //navegar até o menu usuarios
        menuAdmin: () => cy.get('[aria-label="Menu do administrador"]'),
        menuUsuarios: () => cy.get('[data-testid="menu-item-user"]'),
        menuListarUsuarios: () => cy.get('[data-testid="menu-item-list"]'),

        //cadastrar novo ususario

        adicionarUsuario: () => cy.get('[data-testid="button-1"]'),
        nome: () => cy.get('[data-testid="input-name"]'),
        email: () => cy.get('[data-testid="input-email"]'),       
        cpf: () => cy.get('[data-testid="input-cpf"]'),
        senha: () => cy.get('#password-password'),
        empresa: () => cy.get('[data-testid="input-company"]'),
        pais: () => cy.get('[data-testid="input-country"]'),
        cidade: () => cy.get('[data-testid="input-city"]'),
        dataCriacao: () => cy.get('[data-testid="input-createDate"]'),
        listaAnos: () => cy.get('.mat-calendar-period-button'),
        voltarAnos: () => cy.get('.mat-calendar-previous-button'),
        dia15: () => cy.contains('.mat-calendar-body-cell', '15'),
        matricula: () => cy.get('[data-testid="input-registration"]'),
        dataNascimento: () => cy.get('[data-testid="input-birthDate"]'),
        anoNascimento: () => cy.contains('.mat-calendar-body-cell', '1992'),
        mesNascimento: () => cy.contains('.mat-calendar-body-cell', 'DEZ.'),
        estado: () => cy.get('[data-testid="input-state"]'),
        dataAdmissao: () => cy.get('[data-testid="input-admission"]'),
        diaAdmissao: () => cy.contains('.mat-calendar-body-cell', '22'),
        fecharCalendario: () => cy.get('body').type('{esc}'),
        gestor: () => cy.get('#inputSelect > .mat-mdc-text-field-wrapper > .mat-mdc-form-field-flex > .mat-mdc-form-field-infix'),
        opcaoGestorNao: () => cy.get('#mat-option-6'),
        matricuaGestor: () => cy.get('[data-testid="input-managerRegistration"]'),
        cargo: () => cy.get('[data-testid="input-office"]'),
        salvar: () => cy.get('[data-testid="button-salvar"]'),
        confirmarUsuario: () => cy.get('.swal2-confirm'),

                


    }

    abrirLista(){

        this.elements.menuAdmin().click()
        this.elements.menuUsuarios().click()
        this.elements.menuListarUsuarios().click()
    }

    abrirCadastro(){

        this.abrirLista()
        this.elements.adicionarUsuario().click()
    }

  




    


    preencherDadosPessoais(nome, email, cpf, dados){

        this.elements.nome().type(nome)
        this.elements.email().type(email)
        this.elements.cpf().type(cpf)

        this.elements.empresa().type(dados.empresa)
        this.elements.pais().type(dados.pais)
        this.elements.cidade().type(dados.cidade)


        this.elements.dataCriacao().click()        
        this.elements.voltarAnos().click()
        this.elements.dia15().click() 
       

        this.elements.matricula().type(dados.matricula)


        this.elements.dataNascimento().click()
        this.elements.listaAnos().click()       
        this.elements.voltarAnos().click()
        this.elements.anoNascimento().click() 
        this.elements.mesNascimento().click()             
        this.elements.dia15().click()

        this.elements.estado().type(dados.estado)

        this.elements.dataAdmissao().click()
        this.elements.diaAdmissao().click()
        this.elements.fecharCalendario().click() //fecha o calendario

        this.elements.gestor().click()
        this.elements.opcaoGestorNao().click() //opção não

        this.elements.matricuaGestor().type(dados.matricuaGestor)
        this.elements.cargo().type(dados.cargo)
        
    }

    preencherSenha(senha){
        this.elements.senha().type(senha)        
       
    }

    clicarSalvar(){

        this.elements.salvar().click()
        this.elements.confirmarUsuario().click()
        

    }

    
        
       
        
    

}

export default new UsuariosPage()