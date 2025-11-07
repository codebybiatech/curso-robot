*** Settings ***
Resource         ../resources/main.robot
Test Setup       Dado que eu acesse o Organo
Test Teardown    Fechar navegador

*** Variables ***
${BOTAO_CARD}             id:form-botao

*** Test Cases ***
Verificar se ao não preencher um campo obrigatório, o sistema informa o erro de campo obrigatório
    Dado que eu clique no botão de criar card sem preencher os campos
    Então o sistema deve informar erro de campo obrigatório


