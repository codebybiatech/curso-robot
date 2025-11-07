*** Settings ***
Resource         ../resources/main.robot
Test Setup       Dado que eu acesse o Organo
Test Teardown    Fechar navegador


*** Test Cases ***
Verificar se ao preencher o formulário um novo colaborador é adicionado

    Dado que preencha os campos do fomulário
    E clique no botão de criar card
    Então um novo card deve ser criado ao time escolhido

Verificar se é possível criar mais de um card

    Dado que preencha os campos do fomulário
    E clique no botão de criar card
    Então 3 cards devem ser criados 

Verificar se é possível criar cards para todos os times

    Dado que preencha os campos do fomulário
    Então criar e identificar 1 card em cada time disponível

