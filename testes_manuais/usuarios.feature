Feature: Gestão de Usuários (Admin) - HappLearning
  # Senha: <senha-teste-A> = senha válida do usuário criado no CT, com maiúscula, minúscula, número e especial
  # Senha: <senha-teste-B> = segunda senha válida, diferente de <senha-teste-A>
  # Senha: <senha-fraca> = senha com 8 caracteres, somente números
  # Senha: <senha-7> = senha com 7 caracteres, com maiúscula, minúscula, número e especial
  # Senha: <senha-8> = senha com 8 caracteres, com maiúscula, minúscula, número e especial

  # Área funcional: Listagem, abas e filtros
  # Origem: RN04
  # Prioridade: Alta
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT001 - Exibir as abas Usuários e Gestores
    Dado que o administrador está autenticado
    Quando ele acessa Usuários > Lista
    Então a listagem exibe as abas "Usuários" e "Gestores"

  # Área funcional: Listagem, abas e filtros
  # Origem: RN06
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT002 - Exibir as colunas da listagem
    Dado que o administrador está na listagem de usuários
    Quando ele observa o cabeçalho da tabela
    Então são exibidas as colunas "Status", "Nome", "E-mail", "Último acesso" e "Ações"

  # Área funcional: Listagem, abas e filtros
  # Origem: RN05, RN08
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Comportamento do clique no filtro
  # CT positivo
  Cenário: CT003 - Filtrar usuários ativos
    Dado que o administrador está na listagem de usuários
    Quando ele clica no filtro "Ativos"
    Então todas as linhas exibidas têm o Status ligado
    E o total da paginação é igual ao contador de "Ativos"

  # Área funcional: Listagem, abas e filtros
  # Origem: RN05, RN08
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Comportamento do clique no filtro
  # CT positivo
  Cenário: CT004 - Filtrar usuários inativos
    Dado que o administrador está na listagem de usuários
    Quando ele clica no filtro "Inativos"
    Então todas as linhas exibidas têm o Status desligado
    E o total da paginação é igual ao contador de "Inativos"

  # Área funcional: Listagem, abas e filtros
  # Origem: RN05
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT005 - Somar contadores ao total
    Dado que o administrador está na listagem de usuários sem busca e sem filtro
    Quando ele compara os contadores com a paginação
    Então a soma de "Ativos" e "Inativos" é igual ao total exibido na paginação

  # Área funcional: Listagem, abas e filtros
  # Origem: RN07
  # Prioridade: Média
  # Automação: Não
  # CT positivo
  Cenário: CT006 - Exibir contadores por perfil na aba Gestores
    Dado que o administrador está na listagem de usuários
    Quando ele clica na aba "Gestores"
    Então são exibidos contadores por perfil, cada um com nome e número

  # Área funcional: Listagem, abas e filtros
  # Origem: RN07, RN08
  # Prioridade: Média
  # Automação: Não
  # A confirmar: Comportamento do clique no contador
  # CT positivo
  Cenário: CT007 - Filtrar gestores por perfil
    Dado que o administrador está na aba "Gestores"
    Quando ele clica no contador "Instrutor"
    Então a quantidade de usuários listados é igual ao número do contador "Instrutor"

  # Área funcional: Listagem, abas e filtros
  # Origem: AC03
  # Prioridade: Média
  # Automação: Não
  # Achado: Coluna vazia na aba Gestores
  # CT positivo
  Cenário: CT008 - Exibir o mesmo último acesso nas duas abas
    Dado que existe um usuário criado para este CT com o perfil "Instrutor"
    E esse usuário fez login uma vez
    E o valor de "Último acesso" dele na aba "Usuários" foi anotado
    Quando o administrador abre a aba "Gestores"
    Então a linha desse usuário mostra o mesmo valor de "Último acesso"

  # Área funcional: Busca
  # Origem: RN12
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Busca por nome
  # CT positivo
  Cenário: CT009 - Buscar pelo nome completo
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e nome "QA Busca <data-hora>"
    E que o administrador está na listagem de usuários
    Quando ele pesquisa "QA Busca <data-hora>"
    Então a listagem exibe somente a linha desse usuário

  # Área funcional: Busca
  # Origem: RN09
  # Prioridade: Alta
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT010 - Buscar por parte do e-mail
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E que o administrador está na listagem de usuários
    Quando ele pesquisa o trecho do e-mail antes do "@"
    Então a listagem exibe a linha desse usuário

  # Área funcional: Busca
  # Origem: RN12
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Busca por login
  # CT positivo
  Cenário: CT011 - Buscar pelo login
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E o login dele foi anotado
    E que o administrador está na listagem de usuários
    Quando ele pesquisa o login anotado
    Então a listagem exibe a linha desse usuário

  # Área funcional: Busca
  # Origem: RN11
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT012 - Atualizar contadores conforme a busca
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e Status ligado
    E que o administrador está na listagem de usuários
    Quando ele pesquisa o e-mail completo desse usuário
    Então o contador "Ativos" mostra 1
    E o contador "Inativos" mostra 0

  # Área funcional: Busca
  # Origem: RN12
  # Prioridade: Baixa
  # Automação: Repetitivo
  # A confirmar: Sensibilidade a maiúsculas
  # CT positivo
  Cenário: CT013 - Buscar sem diferenciar maiúsculas
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E que o administrador está na listagem de usuários
    Quando ele pesquisa o e-mail desse usuário em letras maiúsculas
    Então a listagem exibe a linha desse usuário

  # Área funcional: Busca
  # Origem: RN12
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Comportamento ao limpar a busca
  # CT positivo
  Cenário: CT014 - Limpar a busca
    Dado que o administrador anotou o total da paginação e pesquisou "zzzinexistente"
    Quando ele apaga o texto da busca
    Então o total da paginação volta ao valor anotado

  # Área funcional: Busca
  # Origem: RN12
  # Prioridade: Baixa
  # Automação: Repetitivo
  # A confirmar: Busca ignora acentos
  # CT positivo
  Cenário: CT015 - Buscar nome com acento
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e nome "QA João <data-hora>"
    E que o administrador está na listagem de usuários
    Quando ele pesquisa "QA Joao <data-hora>"
    Então a listagem exibe a linha desse usuário

  # Área funcional: Busca
  # Origem: RN10
  # Prioridade: Média
  # Automação: Repetitivo
  # CT negativo
  Cenário: CT016 - Buscar termo inexistente
    Dado que o administrador está na listagem de usuários
    Quando ele pesquisa "zzzinexistente"
    Então a tela exibe "Nenhum dado encontrado"
    E os contadores "Ativos" e "Inativos" mostram 0

  # Área funcional: Busca
  # Origem: RN12
  # Prioridade: Baixa
  # Automação: Repetitivo
  # A confirmar: Tratamento de caracteres especiais
  # CT negativo
  Cenário: CT017 - Buscar com caracteres especiais
    Dado que o administrador está na listagem de usuários
    Quando ele pesquisa "%'<>"
    Então a tela exibe "Nenhum dado encontrado" sem mensagem técnica de erro

  # Área funcional: Paginação
  # Origem: RN13
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT018 - Exibir 10 itens por padrão
    Dado que o administrador está na listagem de usuários com mais de 10 usuários
    Quando ele abre a listagem pela primeira vez
    Então são exibidas 10 linhas
    E o contador começa com "1 - 10 de"

  # Área funcional: Paginação
  # Origem: RN13
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT019 - Avançar para a próxima página
    Dado que o administrador está na listagem de usuários com mais de 10 usuários
    Quando ele clica no botão de próxima página
    Então o contador começa com "11 -"
    E nenhum e-mail da primeira página se repete

  # Área funcional: Paginação
  # Origem: RN13
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT020 - Voltar para a página anterior
    Dado que o administrador está na segunda página da listagem
    Quando ele clica no botão de página anterior
    Então o contador começa com "1 - 10 de"

  # Área funcional: Paginação
  # Origem: RN14
  # Prioridade: Baixa
  # Automação: Repetitivo
  # A confirmar: Opções disponíveis
  # CT positivo
  Cenário: CT021 - Alterar itens por página
    Dado que o administrador está na listagem de usuários com mais de 10 usuários
    E a maior opção de "Itens por página" é menor que o total de usuários
    Quando ele escolhe a maior opção de "Itens por página"
    Então a quantidade de linhas é igual à opção escolhida

  # Área funcional: Paginação
  # Origem: RN13
  # Prioridade: Baixa
  # Automação: Repetitivo
  # CT negativo
  Cenário: CT022 - Bloquear página anterior na primeira página
    Dado que o administrador está na primeira página
    Quando ele clica no botão de página anterior
    Então o contador continua começando com "1 - 10 de"

  # Área funcional: Paginação
  # Origem: RN14
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Comportamento da busca em outra página
  # CT negativo
  Cenário: CT023 - Voltar à primeira página ao buscar
    Dado que o administrador está na terceira página da listagem
    Quando ele pesquisa "QA"
    Então o contador de paginação começa com "1 -"

  # Área funcional: Criação de usuário
  # Origem: RN20, FL05
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Mensagem e destino após salvar
  # CT positivo
  Cenário: CT024 - Criar usuário com dados válidos
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    Quando ele clica em "Salvar"
    Então o usuário aparece na busca pelo e-mail informado
    E o nome e o e-mail exibidos são os informados

  # Área funcional: Criação de usuário
  # Origem: RN20
  # Prioridade: Crítica
  # Automação: E2E
  # CT positivo
  Cenário: CT025 - Persistir os dados após recarregar
    Dado que um usuário foi criado neste CT com cidade "Campinas" e cargo "Analista de Testes"
    E a página foi recarregada
    Quando o administrador abre "Visualizar" desse usuário
    Então os campos Cidade e Cargo mostram os valores informados

  # Área funcional: Criação de usuário
  # Origem: RN20
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Efeito do botão Cancelar
  # CT positivo
  Cenário: CT026 - Cancelar a criação sem gravar
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    Quando ele clica em "Cancelar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN16
  # Prioridade: Média
  # Automação: Não
  # A confirmar: Como o Login é gerado
  # CT positivo
  Cenário: CT027 - Preencher o Login após salvar
    Dado que um usuário foi criado neste CT
    Quando o administrador abre "Visualizar" desse usuário
    Então o campo Login está preenchido

  # Área funcional: Criação de usuário
  # Origem: RN19
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Tamanho mínimo na criação
  # CT positivo
  Cenário: CT028 - Aceitar senha com 8 caracteres
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E a senha foi substituída por <senha-8>
    Quando ele clica em "Salvar"
    Então a busca pelo e-mail informado exibe o usuário

  # Área funcional: Criação de usuário
  # Origem: AC04
  # Prioridade: Baixa
  # Automação: Não
  # Achado: Rótulo atual é "Alterar senha"
  # CT positivo
  Cenário: CT029 - Rotular o campo de senha do novo usuário
    Dado que o administrador está na listagem de usuários
    Quando ele clica em "Adicionar usuário"
    Então o campo de senha tem o rótulo "Senha"

  # Área funcional: Criação de usuário
  # Origem: AC05
  # Prioridade: Baixa
  # Automação: Não
  # A confirmar: Texto esperado para o título
  # Achado: Título "adm" sem contexto
  # CT positivo
  Cenário: CT030 - Exibir título diferente de "adm" no cadastro
    Dado que o administrador está na listagem de usuários
    Quando ele clica em "Adicionar usuário"
    Então o título acima do formulário não é "adm"

  # Área funcional: Criação de usuário
  # Origem: RN15
  # Prioridade: Média
  # Automação: Não
  # A confirmar: Lista de campos obrigatórios
  # CT positivo
  Cenário: CT031 - Sinalizar campos obrigatórios
    Dado que o administrador está no formulário de novo usuário
    Quando ele observa os rótulos dos campos
    Então somente o campo de senha tem asterisco

  # Área funcional: Criação de usuário
  # Origem: RN15, RN19
  # Prioridade: Crítica
  # Automação: Repetitivo
  # CT negativo
  Cenário: CT032 - Impedir salvar sem senha
    Dado que o formulário está preenchido com e-mail "qa.<data-hora>@example.com" e senha vazia
    Quando o administrador clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN19
  # Prioridade: Crítica
  # Automação: Repetitivo
  # A confirmar: Política de senha na criação
  # CT negativo
  Cenário: CT033 - Recusar senha fraca
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E a senha foi substituída por <senha-fraca>
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN19
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Tamanho mínimo na criação
  # CT negativo
  Cenário: CT034 - Recusar senha com 7 caracteres
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E a senha foi substituída por <senha-7>
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN16
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Nome é obrigatório
  # CT negativo
  Cenário: CT035 - Impedir salvar com nome vazio
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E o campo Nome foi apagado
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN16
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: E-mail é obrigatório
  # CT negativo
  Cenário: CT036 - Impedir salvar com e-mail vazio
    Dado que o formulário está preenchido com nome "QA SemEmail <data-hora>" e senha <senha-teste-A>, sem e-mail
    Quando o administrador clica em "Salvar"
    Então a busca por "QA SemEmail <data-hora>" mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN17
  # Prioridade: Alta
  # Automação: Repetitivo
  # CT negativo
  Cenário: CT037 - Recusar e-mail sem arroba
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E o e-mail foi substituído por "qa.<data-hora>.example.com"
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN17
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Unicidade do e-mail
  # CT negativo
  Cenário: CT038 - Recusar e-mail repetido
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E o formulário de novo usuário está preenchido com esse mesmo e-mail
    Quando o administrador clica em "Salvar"
    Então a busca pelo e-mail continua exibindo somente 1 usuário

  # Área funcional: Criação de usuário
  # Origem: RN17
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Validação de CPF
  # CT negativo
  Cenário: CT039 - Recusar CPF com dígitos repetidos
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E o CPF foi substituído por "111.111.111-11"
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN17
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Validação de CPF
  # CT negativo
  Cenário: CT040 - Recusar CPF com dígito verificador errado
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E o CPF foi substituído por "529.982.247-26"
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN17
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Validação de CPF
  # CT negativo
  Cenário: CT041 - Recusar CPF incompleto
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E o CPF foi substituído por "123.456"
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN17
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Unicidade do CPF
  # CT negativo
  Cenário: CT042 - Recusar CPF repetido
    Dado que existe um usuário criado neste CT com um CPF válido
    E o formulário de novo usuário usa esse CPF e outro e-mail
    Quando o administrador clica em "Salvar"
    Então o segundo usuário não aparece na busca pelo e-mail dele

  # Área funcional: Criação de usuário
  # Origem: RN18
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Regra de datas
  # CT negativo
  Cenário: CT043 - Recusar data de nascimento futura
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E a data de nascimento escolhida no calendário é "01/01/2099"
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN18
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Regra de datas
  # CT negativo
  Cenário: CT044 - Impedir digitação no campo de data
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E o campo "Data de nascimento" está vazio
    Quando ele tenta digitar "31/02/1990" no campo "Data de nascimento"
    Então o campo "Data de nascimento" continua vazio
    E a data só pode ser escolhida pelo calendário

  # Área funcional: Criação de usuário
  # Origem: RN18
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Regra de datas
  # CT negativo
  Cenário: CT045 - Recusar admissão antes do nascimento
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E no calendário foram escolhidos nascimento "10/05/1990" e admissão "10/05/1980"
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN18
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Tamanho máximo do campo Nome
  # CT negativo
  Cenário: CT046 - Recusar nome com 300 caracteres
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E o nome tem 300 letras "A"
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Criação de usuário
  # Origem: RN16
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Tratamento de espaços
  # CT negativo
  Cenário: CT047 - Recusar nome só com espaços
    Dado que o administrador está no formulário de novo usuário
    E os demais campos estão preenchidos com nome "QA Teste <data-hora>", e-mail "qa.<data-hora>@example.com", CPF válido ainda não cadastrado e senha <senha-teste-A>
    E o nome tem somente 5 espaços
    Quando ele clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"

  # Área funcional: Visualização
  # Origem: RN21
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT048 - Visualizar sem permitir edição
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E que o administrador está na listagem de usuários
    Quando ele abre "Visualizar" desse usuário
    Então todos os campos da aba "Usuário" estão desabilitados
    E é exibido o botão "Voltar" e não existe botão "Salvar"

  # Área funcional: Visualização
  # Origem: RN22
  # Prioridade: Média
  # Automação: Não
  # CT positivo
  Cenário: CT049 - Exibir as cinco abas do cadastro
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    Quando o administrador abre "Visualizar"
    Então são exibidas as abas "Usuário", "Permissão", "Turmas", "Elegibilidade" e "Histórico de cursos"

  # Área funcional: Visualização
  # Origem: RN21
  # Prioridade: Baixa
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT050 - Voltar da visualização para a listagem
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E o administrador está em "Visualizar" desse usuário
    Quando ele clica em "Voltar"
    Então a listagem de usuários é exibida

  # Área funcional: Visualização
  # Origem: Sem regra documentada
  # Prioridade: Crítica
  # Automação: Não
  # A confirmar: Comportamento para perfil sem acesso
  # CT negativo
  Cenário: CT051 - Bloquear cadastro para perfil sem permissão
    Dado que um usuário criado neste CT, sem o perfil "Administrador de Usuários", está autenticado com <senha-teste-A>
    Quando ele acessa a URL "/app/admin/usuarios/listagem"
    Então a listagem de usuários não é exibida

  # Área funcional: Edição
  # Origem: RN23, RN24
  # Prioridade: Crítica
  # Automação: E2E
  # CT positivo
  Cenário: CT052 - Editar o nome e persistir
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E o administrador está em "Editar" com o nome alterado para "QA Editado <data-hora>"
    Quando ele clica em "Salvar"
    Então após recarregar, a busca pelo e-mail mostra o nome "QA Editado <data-hora>"

  # Área funcional: Edição
  # Origem: RN23
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT053 - Manter o Login bloqueado
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    Quando o administrador abre "Editar"
    Então o campo Login está desabilitado

  # Área funcional: Edição
  # Origem: RN24
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Efeito do botão Cancelar
  # CT positivo
  Cenário: CT054 - Cancelar a edição sem gravar
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e nome "QA Original <data-hora>"
    E o nome foi alterado em "Editar" sem salvar
    Quando o administrador clica em "Cancelar"
    Então a listagem mostra "QA Original <data-hora>" para esse e-mail

  # Área funcional: Edição
  # Origem: RN24
  # Prioridade: Crítica
  # Automação: Repetitivo
  # A confirmar: Unicidade do e-mail
  # CT negativo
  Cenário: CT055 - Recusar e-mail de outro usuário na edição
    Dado que existem dois usuários criados neste CT
    E o segundo está em "Editar" com o e-mail do primeiro
    Quando o administrador clica em "Salvar"
    Então a busca pelo e-mail do primeiro exibe somente 1 usuário

  # Área funcional: Edição
  # Origem: RN24
  # Prioridade: Alta
  # Automação: Repetitivo
  # A confirmar: Nome é obrigatório
  # CT negativo
  Cenário: CT056 - Impedir salvar edição com nome vazio
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e nome "QA Original <data-hora>"
    E o nome foi apagado em "Editar"
    Quando o administrador clica em "Salvar"
    Então a listagem continua mostrando "QA Original <data-hora>"

  # Área funcional: Edição
  # Origem: RN24
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Validação de CPF
  # CT negativo
  Cenário: CT057 - Recusar CPF inválido na edição
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E em "Editar" o CPF é "111.111.111-11"
    Quando o administrador clica em "Salvar"
    Então após recarregar, o CPF salvo não é "111.111.111-11"

  # Área funcional: Ativar e inativar
  # Origem: RN25
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Existe confirmação
  # CT positivo
  Cenário: CT058 - Inativar um usuário
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e Status ligado
    E a listagem mostra somente esse usuário
    Quando o administrador desliga o Status
    Então após recarregar e buscar o e-mail, o Status está desligado

  # Área funcional: Ativar e inativar
  # Origem: RN25
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Existe confirmação
  # CT positivo
  Cenário: CT059 - Reativar um usuário
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e Status desligado
    E a listagem mostra somente esse usuário
    Quando o administrador liga o Status
    Então após recarregar e buscar o e-mail, o Status está ligado

  # Área funcional: Ativar e inativar
  # Origem: RN26
  # Prioridade: Média
  # Automação: Repetitivo
  # A confirmar: Atualização dos contadores; ambiente compartilhado pode alterar os números
  # CT positivo
  Cenário: CT060 - Atualizar contadores ao inativar
    Dado que existe um usuário ativo criado neste CT
    E os contadores "Ativos" e "Inativos" foram anotados após a criação
    Quando o administrador desliga o Status desse usuário
    Então "Ativos" diminui 1
    E "Inativos" aumenta 1

  # Área funcional: Ativar e inativar
  # Origem: RN26
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Regra para usuário inativo
  # CT negativo
  Cenário: CT061 - Impedir acesso de usuário inativo
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e senha <senha-teste-A> e Status desligado
    E a tela de login está preenchida com o login dele e <senha-teste-A>
    Quando o usuário clica em "Entrar"
    Então a plataforma não é aberta

  # Área funcional: Menu de ações e senha
  # Origem: RN27
  # Prioridade: Média
  # Automação: Repetitivo
  # CT positivo
  Cenário: CT062 - Exibir as ações do usuário
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E que o administrador está na listagem de usuários
    Quando ele clica nos três pontos da linha desse usuário
    Então são exibidas "Alterar senha", "Visualizar", "Editar" e "Emular usuário"

  # Área funcional: Menu de ações e senha
  # Origem: RN29
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Primeiro acesso após troca
  # CT positivo
  Cenário: CT063 - Entrar com a senha alterada
    Dado que a senha de um usuário criado neste CT foi alterada pelo administrador para <senha-teste-B>
    E a tela de login está preenchida com o login dele e <senha-teste-B>
    Quando o usuário clica em "Entrar"
    Então é exibida a tela de primeiro acesso

  # Área funcional: Menu de ações e senha
  # Origem: RN29
  # Prioridade: Alta
  # Automação: Não
  # A confirmar: Formato da senha gerada
  # CT positivo
  Cenário: CT064 - Gerar senha aleatória
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E a janela "Alterar senha" está aberta
    Quando o administrador clica no botão de gerar senha aleatória
    Então o campo é preenchido com uma senha de pelo menos 8 caracteres

  # Área funcional: Menu de ações e senha
  # Origem: RN28
  # Prioridade: Média
  # Automação: Não
  # A confirmar: A janela não tem botão Cancelar
  # CT positivo
  Cenário: CT065 - Fechar a janela sem alterar a senha
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e senha <senha-teste-A>
    E a janela "Alterar senha" dele contém <senha-teste-B>
    Quando o administrador pressiona a tecla Esc
    Então a janela é fechada
    E o login com <senha-teste-A> continua funcionando

  # Área funcional: Menu de ações e senha
  # Origem: AC01
  # Prioridade: Baixa
  # Automação: Não
  # Achado: Botão exibe "Gerar aletória"
  # CT positivo
  Cenário: CT066 - Escrever corretamente o botão de senha aleatória
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    Quando o administrador abre "Alterar senha"
    Então o botão é exibido com a palavra "aleatória"

  # Área funcional: Menu de ações e senha
  # Origem: RN29
  # Prioridade: Crítica
  # Automação: E2E
  # CT negativo
  Cenário: CT067 - Recusar a senha antiga após a troca
    Dado que a senha de um usuário criado neste CT foi alterada de <senha-teste-A> para <senha-teste-B>
    E a tela de login está preenchida com o login dele e <senha-teste-A>
    Quando o usuário clica em "Entrar"
    Então a plataforma não é aberta

  # Área funcional: Menu de ações e senha
  # Origem: RN27
  # Prioridade: Alta
  # Automação: Repetitivo
  # CT negativo
  Cenário: CT068 - Bloquear troca com senha vazia
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e senha <senha-teste-A>
    E a janela "Alterar senha" dele está aberta com o campo vazio
    Quando o administrador clica em "Alterar"
    Então a janela continua aberta
    E o login com <senha-teste-A> continua funcionando

  # Área funcional: Menu de ações e senha
  # Origem: RN29
  # Prioridade: Crítica
  # Automação: Repetitivo
  # A confirmar: Política de senha na troca
  # CT negativo
  Cenário: CT069 - Recusar senha fraca na troca
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e senha <senha-teste-A>
    E a janela "Alterar senha" dele contém <senha-fraca>
    Quando o administrador clica em "Alterar"
    Então o login com <senha-teste-A> continua funcionando

  # Área funcional: Emular usuário
  # Origem: RN30
  # Prioridade: Crítica
  # Automação: Não
  # CT positivo
  Cenário: CT070 - Emular um usuário de teste
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" ativo
    Quando o administrador clica em "Emular usuário" na linha dele
    Então o perfil exibido na plataforma é o do usuário emulado

  # Área funcional: Emular usuário
  # Origem: RN31
  # Prioridade: Crítica
  # Automação: Não
  # A confirmar: Como sair da emulação
  # CT positivo
  Cenário: CT071 - Retornar da emulação
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E o administrador está emulando esse usuário
    Quando ele executa a opção de sair da emulação
    Então a plataforma volta a exibir o perfil do administrador

  # Área funcional: Emular usuário
  # Origem: RN31
  # Prioridade: Crítica
  # Automação: Não
  # A confirmar: Permissões durante a emulação
  # CT negativo
  Cenário: CT072 - Restringir o menu ao perfil emulado
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" sem perfis
    E o administrador está emulando esse usuário
    Quando ele abre o menu principal
    Então a opção "Usuários" não é exibida

  # Área funcional: Emular usuário
  # Origem: RN31
  # Prioridade: Alta
  # Automação: Não
  # A confirmar: Regra para usuário inativo
  # CT negativo
  Cenário: CT073 - Bloquear emulação de usuário inativo
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" e Status desligado
    Quando o administrador clica em "Emular usuário"
    Então a plataforma continua no perfil do administrador

  # Área funcional: Permissão
  # Origem: RN32
  # Prioridade: Média
  # Automação: Não
  # CT positivo
  Cenário: CT074 - Listar os perfis disponíveis
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    Quando o administrador abre a aba "Permissão" em "Editar"
    Então são exibidos os nove perfis da regra RN32, cada um com um botão de ligar

  # Área funcional: Permissão
  # Origem: RN33
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Se o salvamento é imediato
  # CT positivo
  Cenário: CT075 - Conceder perfil e persistir
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" sem perfis
    Quando o administrador liga o perfil "Instrutor"
    Então após recarregar, "Instrutor" continua ligado

  # Área funcional: Permissão
  # Origem: AC06
  # Prioridade: Baixa
  # Automação: Não
  # A confirmar: Quais nomes são os oficiais
  # Achado: Nomes "Gestor de" e "Administrador de"
  # CT positivo
  Cenário: CT076 - Usar o mesmo nome de perfil nas duas telas
    Dado que o administrador está na listagem de usuários
    Quando ele compara os perfis da aba "Gestores" com os da aba "Permissão"
    Então cada perfil tem o mesmo nome nas duas telas

  # Área funcional: Permissão
  # Origem: RN33
  # Prioridade: Crítica
  # Automação: E2E
  # A confirmar: Efeito ao desligar perfil
  # CT negativo
  Cenário: CT077 - Remover perfil e retirar o acesso
    Dado que um usuário criado neste CT recebeu o perfil "Administrador de Usuários"
    E o administrador desligou esse perfil
    Quando o usuário entra na plataforma
    Então a opção "Usuários" não é exibida no menu dele

  # Área funcional: Turmas, Elegibilidade e Histórico
  # Origem: RN34
  # Prioridade: Baixa
  # Automação: Não
  # CT positivo
  Cenário: CT078 - Exibir Turmas vazia
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com" sem turmas
    Quando o administrador abre a aba "Turmas"
    Então é exibido "Nenhum dado encontrado"

  # Área funcional: Turmas, Elegibilidade e Histórico
  # Origem: RN35
  # Prioridade: Média
  # Automação: Não
  # CT positivo
  Cenário: CT079 - Adicionar turma com datas
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E existe uma turma de teste disponível
    E a janela "Adicionar Turma" tem início "01/03/2027" e limite "31/03/2027"
    Quando o administrador confirma a inclusão
    Então a turma aparece na lista do usuário

  # Área funcional: Turmas, Elegibilidade e Histórico
  # Origem: RN36
  # Prioridade: Baixa
  # Automação: Não
  # CT positivo
  Cenário: CT080 - Exibir a lista de elegibilidade
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    Quando o administrador abre a aba "Elegibilidade"
    Então é exibida a lista com a coluna "Título"

  # Área funcional: Turmas, Elegibilidade e Histórico
  # Origem: RN37
  # Prioridade: Baixa
  # Automação: Não
  # CT positivo
  Cenário: CT081 - Exibir o histórico de cursos
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    Quando o administrador abre a aba "Histórico de cursos"
    Então são exibidas as abas "Trilhas" e "Cursos Presenciais"
    E a opção "Mostrar apenas trilhas elegíveis" está disponível

  # Área funcional: Turmas, Elegibilidade e Histórico
  # Origem: RN35
  # Prioridade: Média
  # Automação: Não
  # A confirmar: Regra de datas da turma
  # CT negativo
  Cenário: CT082 - Recusar data limite antes do início
    Dado que existe um usuário criado para este CT com e-mail "qa.<data-hora>@example.com"
    E a janela "Adicionar Turma" dele tem início "31/03/2027" e limite "01/03/2027"
    Quando o administrador confirma a inclusão
    Então a turma não aparece na lista do usuário

  # Área funcional: Criação de usuário
  # Origem: Sem regra documentada
  # Prioridade: Alta
  # Automação: Não
  # A confirmar: O documento não define se o usuário é criado ativo ou inativo
  # CT positivo
  Cenário: CT083 - Exibir o Status inicial do novo usuário
    Dado que o administrador criou um usuário neste CT com e-mail "qa.<data-hora>@example.com"
    E o administrador está na listagem de usuários
    Quando ele pesquisa o e-mail desse usuário
    Então o Status desse usuário está ligado

  # Área funcional: Criação de usuário
  # Origem: Sem regra documentada
  # Prioridade: Média
  # Automação: Não
  # A confirmar: O documento não define se a matrícula é única por usuário
  # CT negativo
  Cenário: CT084 - Recusar matrícula repetida
    Dado que existe um usuário criado neste CT com a matrícula "<data-hora>"
    E o formulário de novo usuário usa essa matrícula e outro e-mail, com senha <senha-teste-A>
    Quando o administrador clica em "Salvar"
    Então o segundo usuário não aparece na busca pelo e-mail dele

  # Área funcional: Criação de usuário
  # Origem: Sem regra documentada
  # Prioridade: Média
  # Automação: Não
  # A confirmar: O documento não define se a matrícula do gestor precisa existir no sistema
  # CT negativo
  Cenário: CT085 - Recusar matrícula de gestor inexistente
    Dado que o administrador está no formulário de novo usuário com nome, e-mail "qa.<data-hora>@example.com" e senha <senha-teste-A>
    E o campo "É gestor?" está como "NAO"
    E a matrícula do gestor é "9999999999", que não pertence a nenhum usuário
    Quando o administrador clica em "Salvar"
    Então o usuário não é criado
    E a busca pelo e-mail informado mostra "Nenhum dado encontrado"
