git submodule add <URL-do-repo-frontend> frontend
git submodule init; git submodule update
git init
git add .
git commit -m "Adicionar projeto de testes e frontend"
git branch -M main
git push -u origin main
# curso-robot — suíte de testes Robot Framework

Este repositório contém uma suíte de testes automatizados em Robot Framework para validar o fluxo de cadastro e preenchimento de formulários de um site.

Aviso: para executar os testes localmente é necessário que o site esteja rodando em uma pasta separada (o frontend não está incluído neste repositório). Apenas citei essa necessidade aqui — a pasta do site deve ser iniciada separadamente.

## O que os testes cobrem

- Preenchimento correto do formulário (teste: `tests/preenchimento_correto.robot`).
- Validação de preenchimento incorreto / mensagens de erro (teste: `tests/preenchimento_incorreto.robot`).
- Organização por páginas/recursos em `resources/pages/` (ex.: `cadastro.robot`).
- Reuso de setup/teardown e recursos compartilhados (`resources/shared/setup_teardown.robot`).
- Geração de relatórios e logs em `results/` (`log.html`, `report.html`, `output.xml`).

Esses testes foram organizados para ser legíveis e fáceis de estender com novos cenários.

## Como executar os testes

1. Garanta que o site esteja rodando localmente (em outra pasta do seu computador).

2. A partir da raiz do projeto execute (PowerShell):

```powershell
cd c:\curso-robot
robot --outputdir results tests
```

Se seus testes usam uma variável para a URL base (por exemplo, `BASE_URL`), passe-a assim:

```powershell
robot --variable BASE_URL:http://localhost:3000 --outputdir results tests
```

Ao final, os artefatos ficarão em `results/`.

## Estrutura importante do projeto

- `tests/` — casos de teste Robot (.robot)
- `resources/` — arquivos de page objects, keywords e setups reutilizáveis
- `results/` — resultados e relatórios gerados pelos testes

## Observações

- Este README foca no que a suíte de testes faz e nos tópicos cobertos. A pasta do frontend deve ser iniciada separadamente (não incluída aqui).
- Se quiser, posso adicionar instruções para integrar o frontend dentro deste repositório (copiar a pasta `frontend/` ou adicionar como submodule) e atualizar o README com os passos exatos.


