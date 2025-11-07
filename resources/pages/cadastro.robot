*** Settings ***
Resource         ../main.robot

*** Variables ***
${URL}                    http://localhost:3000/
${CAMPO_NOME}             id:form-nome
${CAMPO_CARGO}            id:form-cargo
${CAMPO_IMAGEM}           id:form-imagem
${CAMPO_TIME}             class:lista-suspensa
${BOTAO_CARD}             id:form-botao

@{selecionar_times}
...    //option[contains(.,'Programação')]
...    //option[contains(.,'Front-End')]
...    //option[contains(.,'Data Science')]
...    //option[contains(.,'Devops')] 
...    //option[contains(.,'UX e Design')]
...    //option[contains(.,'Mobile')]
...    //option[contains(.,'Inovação e Gestão')]

*** Keywords ***

Dado que preencha os campos do fomulário    
    ${FAKER_NOME}    FakerLibrary.First Name   
    Input Text       ${CAMPO_NOME}    ${FAKER_NOME}
    ${FAKER_CARGO}   FakerLibrary.Job
    Input Text       ${CAMPO_CARGO}   ${FAKER_CARGO} 
    ${FAKER_IMAGEM}  FakerLibrary.Image URL    width=100    height=100
    Input Text       ${CAMPO_IMAGEM}    ${FAKER_IMAGEM}
    Click Element    ${CAMPO_TIME}   
    Click Element    ${selecionar_times[0]}
    
    
E clique no botão de criar card
    Click Element    ${BOTAO_CARD} 

Então um novo card deve ser criado ao time escolhido
    Element Should Be Visible    class:colaborador
    

Então 3 cards devem ser criados
    FOR   ${index}    IN RANGE   1    3
        Dado que preencha os campos do fomulário
        E clique no botão de criar card
    END
    Sleep    5s

Então criar e identificar 1 card em cada time disponível
    FOR  ${indice}    ${time}    IN ENUMERATE   @{selecionar_times}
        Dado que preencha os campos do fomulário 
        Click Element    ${time}
        E clique no botão de criar card
    END
    Sleep    5s


Dado que eu clique no botão de criar card sem preencher os campos
    Click Element    ${BOTAO_CARD}

Então o sistema deve informar erro de campo obrigatório
    Element Should Be Visible    id:form-nome-erro
    Element Should Be Visible    id:form-cargo-erro
    Element Should Be Visible    id:form-times-erro