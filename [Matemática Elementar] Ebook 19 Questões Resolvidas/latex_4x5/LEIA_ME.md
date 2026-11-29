# Matemática Elementar

Questões comentadas sobre álgebra, geometria e cálculo

Osvaldo L. Santos Pereira  
ORCID: https://orcid.org/0000-0003-2231-517X  
E-mail: olsp@if.ufrj.br

Edição em LaTeX e TikZ. Formato 160 × 200 mm (4:5), 32 páginas, com uma página para cada uma das dezenove questões.

## Compilar

Requer Python 3 e uma distribuição TeX com XeLaTeX, BibTeX, Latin Modern, AMS-LaTeX, PGF/TikZ, geometry, natbib, hyperref e xurl. O texto e as equações utilizam as fontes normais Latin Modern, da família Computer Modern, com a tipografia tradicional do LaTeX.

Execute na pasta do projeto:

```sh
python3 compilar.py
```

Ou use as etapas tradicionais:

```sh
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

## Editar

- `main.tex`: ordem do livro e chamada da bibliografia.
- `preambulo.tex`: dimensões, fonte, rodapé, cores e comandos de composição.
- `abertura.tex`: capa, folha de rosto e prefácio.
- `sumario.tex`: sumário com números de página e links calculados pelo LaTeX.
- `capitulos/`: apresentação das cinco seções, comentários e ordem das questões.
- `questoes/`: enunciados, contas e demonstrações das dezenove questões.
- `figs/`: figura geométrica e motivos gráficos em TikZ.
- `referencias.bib`: banco bibliográfico BibTeX.
- `elementar.bst`: estilo bibliográfico numérico por ordem de citação.
- `autor_contracapa.tex`: apresentação do autor e contracapa.

Todo o texto e todas as equações são editáveis. As figuras, as linhas do rodapé e os quadros de resultados são vetoriais. Não são utilizadas imagens rasterizadas das páginas da edição anterior.

A diagramação pode ser modificada sem gerar novas imagens. O sumário tem entradas explícitas para manter a estrutura da coletânea; seus números e destinos são atualizados na compilação. As fontes utilizadas acompanham a distribuição TeX, sem arquivos de fontes adicionais no projeto.
