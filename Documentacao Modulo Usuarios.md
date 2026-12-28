---
title: "Documentação funcional: Módulo de Usuários (Admin), HappLearning"
date: "23/12/2026"
---

# 1. Como ler este documento

Base: documento de escopo, briefing do teste e navegação no ambiente de homologação.

- **[OBSERVADO]** visto na tela.
- **[ESCOPO]** descrito pela empresa, ainda não executado.
- **[A CONFIRMAR]** regra não documentada. Não tratar como requisito sem confirmação.

Marcadores de automação: **CRÍTICO** (falha causa dano de acesso, segurança ou dados), **E2E** (atravessa várias telas), **REPETITIVO** (mesma sequência com dados diferentes).

Caminho: menu superior direito > Usuários > Lista (`/app/admin/usuarios/listagem`). Perfil: Administrador de Usuários. Fora do escopo: Turmas e Importar (menu de Usuários).

# 2. Mapa dos fluxos

| ID | Fluxo | Prioridade | Marcadores |
|---|---|---|---|
| FL01 | Acesso ao módulo | Média | REPETITIVO (pré-condição) |
| FL02 | Listagem, abas e filtros | Alta | REPETITIVO |
| FL03 | Busca | Alta | REPETITIVO |
| FL04 | Paginação | Média | REPETITIVO |
| FL05 | Criar usuário | Alta | CRÍTICO, E2E, REPETITIVO |
| FL06 | Visualizar usuário | Média | |
| FL07 | Editar usuário | Alta | CRÍTICO, E2E |
| FL08 | Ativar e inativar | Alta | CRÍTICO, E2E |
| FL09 | Alterar senha | Alta | CRÍTICO |
| FL10 | Emular usuário | Alta | CRÍTICO |
| FL11 | Permissão (bônus) | Alta | CRÍTICO |
| FL12 | Turmas, Elegibilidade, Histórico (bônus) | Baixa | |

# 3. Fluxos detalhados

## FL01. Acesso ao módulo

1. Informar login e senha e clicar em Entrar.
2. No primeiro acesso: aceitar os termos e definir nova senha.
3. Abrir o menu > Usuários > Lista.

- RN01 [OBSERVADO] A tela de login informa "Apenas números" no login e "Mínimo 8 caracteres" na senha.
- RN02 [OBSERVADO] A senha do primeiro acesso exige maiúscula, minúscula, número, caractere especial e 8 caracteres.
- RN03 [A CONFIRMAR] O login da conta de administrador é um e-mail, apesar do aviso "Apenas números".

## FL02. Listagem, abas e filtros

- RN04 [OBSERVADO] Abas Usuários e Gestores.
- RN05 [OBSERVADO] Aba Usuários: filtros Ativos e Inativos com contador (63 e 254; total 317 na paginação).
- RN06 [OBSERVADO] Colunas: Status, Nome, E-mail, Último acesso, Ações.
- RN07 [OBSERVADO] Aba Gestores: contadores por perfil (Analista, Aplicador de Matriz, Colaborador, Conteudista, Gestor de Acessos, Gestor de Elegibilidade, Gestor de Engajamento, Gestor de Matriz, Gestor de Usuários, Hautoria, Instrutor, Integrador).
- RN08 [A CONFIRMAR] Comportamento ao clicar em cada filtro e contador.

## FL03. Busca

1. Digitar no campo "Busque por nome, email ou login".
2. Pressionar Enter ou clicar na lupa.

- RN09 [OBSERVADO] Parte do e-mail encontra o usuário.
- RN10 [OBSERVADO] Sem resultado: "Nenhum dado encontrado", contadores zerados.
- RN11 [OBSERVADO] Os contadores Ativos e Inativos acompanham o resultado da busca.
- RN12 [A CONFIRMAR] Busca por nome, login, acentos, maiúsculas, espaços e caracteres especiais.

## FL04. Paginação

- RN13 [OBSERVADO] Controle "Itens por página" (padrão 10), contador "1 - 10 de 317", botões anterior e próxima.
- RN14 [A CONFIRMAR] Opções de itens por página e comportamento ao buscar estando em outra página.

## FL05. Criar usuário

1. Na listagem, clicar em Adicionar usuário.
2. Preencher o formulário.
3. Clicar em Salvar (ou Cancelar).

| Campo | Observação |
|---|---|
| Login | Aparece desabilitado |
| Nome, E-mail, Empresa | Texto |
| CPF | Com máscara |
| País, Cidade, Estado | Texto |
| Data de criação, nascimento, admissão | Com calendário |
| Matrícula, Matrícula do gestor, Cargo | Texto |
| É gestor? | Lista de seleção |
| Senha | Rótulo "Alterar senha", com asterisco |

- RN15 [OBSERVADO] Somente a senha está marcada como obrigatória.
- RN16 [A CONFIRMAR] Campos realmente obrigatórios e como o Login é preenchido.
- RN17 [A CONFIRMAR] CPF inválido ou repetido; e-mail inválido ou repetido.
- RN18 [A CONFIRMAR] Datas futuras, admissão antes do nascimento, limites de tamanho.
- RN19 [A CONFIRMAR] Se a política de senha do primeiro acesso vale aqui.
- RN20 [A CONFIRMAR] Mensagem de sucesso, destino após salvar e efeito de Cancelar.

## FL06. Visualizar usuário

1. Menu de ações (três pontos) > Visualizar.

- RN21 [OBSERVADO] Campos desabilitados e botão Voltar.
- RN22 [OBSERVADO] Abas: Usuário, Permissão, Turmas, Elegibilidade, Histórico de cursos.

## FL07. Editar usuárionpx

1. Menu de ações > Editar.
2. Alterar campos e clicar em Salvar (ou Cancelar).

- RN23 [OBSERVADO] Login desabilitado; demais campos editáveis.
- RN24 [A CONFIRMAR] Persistência após recarregar, validações e Cancelar sem gravar.

## FL08. Ativar e inativar

- RN25 [ESCOPO] O botão de Status ativa ou inativa o usuário.
- RN26 [A CONFIRMAR] Há confirmação? Os contadores atualizam? O usuário inativo consegue entrar?

## FL09. Alterar senha

1. Menu de ações > Alterar senha.
2. Digitar a senha ou clicar em gerar aleatória.
3. Clicar em Alterar.

- RN27 [OBSERVADO] Janela com campo obrigatório; botão Alterar aparenta estar desabilitado com o campo vazio.
- RN28 [OBSERVADO] A janela não mostra as regras de senha nem botão Cancelar.
- RN29 [A CONFIRMAR] Política de senha, senha gerada e login com a nova senha.

## FL10. Emular usuário

- RN30 [ESCOPO] Permite acessar a plataforma como o usuário escolhido.
- RN31 [A CONFIRMAR] Permissões durante a emulação, como sair, usuário inativo e registro de auditoria.

## FL11. Permissão (bônus)

- RN32 [OBSERVADO] Perfis: Analista, Aplicador de Matriz de Habilidades, Conteudista, Administrador de Elegibilidade, Administrador de Engajamento, Administrador de Matriz de Habilidades, Administrador de Usuários, Hautoria, Instrutor.
- RN33 [A CONFIRMAR] Efeito de ligar e desligar cada perfil.

## FL12. Turmas, Elegibilidade e Histórico (bônus)

- RN34 [OBSERVADO] Turmas vazia mostra "Nenhum dado encontrado".
- RN35 [ESCOPO] Adicionar Turma com Data de início e Data de limite (conferir no modo Editar).
- RN36 [OBSERVADO] Elegibilidade: lista por título.
- RN37 [OBSERVADO] Histórico: abas Trilhas e Cursos Presenciais, busca, "Mostrar apenas trilhas elegíveis", nota, conclusão, datas e processo.

# 4. Achados a confirmar

| ID | Achado |
|---|---|
| AC01 | Botão "Gerar aletória" com erro de escrita (correto: aleatória). |
| AC02 | Aviso "Apenas números" no login, mas há conta com login em e-mail. |
| AC03 | Último acesso preenchido na aba Usuários e vazio na aba Gestores para a mesma conta. |
| AC04 | Formulário de novo usuário usa o rótulo "Alterar senha". |
| AC05 | Título "adm" sem contexto nas telas de cadastro. |
| AC06 | Perfis com nomes diferentes: "Gestor de ..." na aba Gestores e "Administrador de ..." na aba Permissão. |

# 5. Sugestão de automação (Cypress)

1. **Criar usuário e conferir (E2E, CRÍTICO):** criar com e-mail e CPF únicos, buscar, visualizar e comparar os dados. Ao final, inativar o usuário criado.
2. **Validações da criação (REPETITIVO):** um mesmo teste alimentado por fixture (senha vazia, CPF inválido, e-mail inválido), conforme as regras forem confirmadas.

Candidatos seguintes: ativar e inativar, editar, busca e paginação. Emulação e alteração de senha são críticas, mas começar por teste manual.

Cuidados: ambiente compartilhado; usar somente usuários criados pelo próprio teste; credenciais em `cypress.env.json`, fora do repositório.
