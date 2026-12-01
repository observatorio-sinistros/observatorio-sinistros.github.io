# Observatório de Experiências de Sinistros: site

Código-fonte do site do projeto de extensão **Observatório de Experiências de Sinistros** (PREAE 10044, ICSA, UNIFAL-MG), construído com [Quarto](https://quarto.org) e publicado pelo GitHub Pages.

Endereço: <https://observatorio-sinistros.github.io>

## Estrutura

```
_quarto.yml            configuração geral: menu, rodapé, tema
index.qmd              página inicial
biblioteca/            um material por pasta (apostilas, vídeos, bases, scripts)
seguro-simples/        conceitos de seguro em linguagem do dia a dia
diario/posts/          notícias e bastidores (blog)
agenda.qmd             oficinas e eventos
sobre.qmd              o projeto, a equipe e os vínculos
contribuir.qmd         guia para discentes publicarem materiais
arquivos/              PDFs, CSVs e scripts para download
imagens/               logo, favicon, capa padrão
estilos/               cores e fontes (tema.scss)
docs/                  site gerado (NÃO editar à mão)
```

## Publicar pela primeira vez

1. Crie a organização `observatorio-sinistros` no GitHub (ou outro nome; nesse caso, troque o nome em `_quarto.yml` e neste arquivo).
2. Crie nela um repositório público chamado `observatorio-sinistros.github.io`.
3. Envie todos estes arquivos para o repositório.
4. No GitHub: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
5. A cada envio para a branch `main`, o arquivo `.github/workflows/publicar.yml` gera e publica o site sozinho (aba **Actions**). Não é preciso enviar a pasta `docs/`.

## Atualizar

```bash
quarto preview   # visualizar enquanto edita
quarto render    # gerar a versão final em docs/
git add . && git commit -m "descrição da mudança" && git push
```

## Pendências do esqueleto

- [ ] Trocar os links de YouTube e Instagram em `_quarto.yml`
- [ ] Trocar o e-mail de contato em `sobre.qmd`
- [ ] Substituir os materiais de exemplo em `biblioteca/` pelos materiais de 2026
- [ ] Rodar `arquivos/scripts/simula-carteira-auto.R` para gerar a base de exemplo definitiva
- [ ] Confirmar com os discentes a divulgação dos nomes em `sobre.qmd`
- [ ] Trocar o logo provisório em `imagens/logo.svg`
- [ ] Criar os formulários de inscrição e avaliação e colocar os links em `agenda.qmd`

## Licença

Conteúdo sob [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.pt_BR).
