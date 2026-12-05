# Somas em acordeão

**Números figurados e demonstrações sem palavras**  
Coleção *Notas de Aula em Matemática Elementar*  
Osvaldo L. Santos-Pereira — Instituto de Física, Universidade Federal do Rio de Janeiro  
Edição da coleção: 3 de dezembro de 2026.

[Consultar a nota de aula em PDF](somas_em_acordeao.pdf) · [Código-fonte LaTeX](somas_em_acordeao.tex)

## 1. Sobre a nota de aula

A nota estuda a identidade que relaciona as somas simétricas de inteiros consecutivos aos números quadrados:

$$
S_n=\sum_{k=1}^{n}k+\sum_{k=1}^{n-1}k=n^2,\qquad n\geq 1.
$$

São apresentadas demonstrações por dupla contagem, números triangulares, indução matemática e produtos de polinômios. O texto inclui extensões para malhas retangulares, convolução discreta, um refinamento com parâmetro $q$, a soma dos cubos e exercícios com indicações para a resolução.

## 2. Estrutura e arquitetura do projeto

O projeto LaTeX foi organizado de forma modular para permitir a reutilização da identidade editorial em diferentes notas da coleção. A separação em arquivos não é uma exigência do LaTeX: é uma decisão de organização e manutenção do projeto.

O template concentra os elementos comuns às publicações, como capa, contracapa, identificação do autor, redes científicas e profissionais, cabeçalhos e rodapés. Os dados particulares de cada nota ficam em um arquivo independente, enquanto o documento principal reúne o conteúdo matemático e o preâmbulo.

Assim, uma alteração na identidade visual ou na biografia pode ser feita no template, sem reescrever as demonstrações. Para criar uma nova nota, basta adaptar os dados específicos e substituir o conteúdo matemático e a bibliografia. As notas já publicadas conservam suas próprias cópias do template, o que permite reproduzir cada edição de maneira independente.

| Arquivo | Função |
| :--- | :--- |
| [somas_em_acordeao.tex](somas_em_acordeao.tex) | Documento principal: preâmbulo, ambientes matemáticos, macros auxiliares, resumo, sumário, seções, figuras e exercícios. |
| [template_colecao.tex](template_colecao.tex) | Identidade editorial reutilizável: capa, contracapa, paleta, biografia, links, cabeçalhos e rodapés. |
| [dados_nota.tex](dados_nota.tex) | Título, subtítulo, data, fórmula, legenda e ilustração vetorial da capa em TikZ. |
| [referencias.bib](referencias.bib) | Base de referências bibliográficas no formato BibTeX. |
| [unsrtnat-pt.bst](unsrtnat-pt.bst) | Estilo bibliográfico numérico adaptado ao português, incluindo a conjunção entre autores. |
| [somas_em_acordeao.bbl](somas_em_acordeao.bbl) | Bibliografia processada da edição aprovada, fornecida para preservar as entradas, a ordem e a numeração publicadas. |
| [somas_em_acordeao.pdf](somas_em_acordeao.pdf) | Documento final compilado, pronto para leitura. |
| README.md | Documentação da estrutura, das macros e do processo de compilação. |

As figuras da nota e a ilustração da capa são construídas diretamente em TikZ. Não há dependência de arquivos PNG, JPEG ou de outras imagens externas para reproduzir o documento.

## 3. Template editorial e macros

### 3.1. Identidade comum à coleção

As seguintes macros estão definidas em [template_colecao.tex](template_colecao.tex).

| Macro | Função |
| :--- | :--- |
| &#92;NomeColecao | Nome da coleção. |
| &#92;AutorColecao | Nome do autor. |
| &#92;AfiliacaoColecao | Afiliação institucional. |
| &#92;EmailColecao | Endereço de e-mail com hyperlink. |
| &#92;OrcidColecao | Identificador ORCID com hyperlink. |
| &#92;BioColecao | Texto biográfico da página sobre o autor. |
| &#92;PerfilColecao{nome}{url}{texto} | Cria uma linha com hyperlink nas tabelas de perfis científicos e profissionais. |
| &#92;CabecalhoCapa | Insere o nome da coleção e o filete superior. |
| &#92;CapaColecao | Compõe a capa a partir dos dados da nota. |
| &#92;ContracapaColecao | Compõe a página sobre o autor. |
| &#92;EstiloCorpoColecao | Configura os cabeçalhos e rodapés do corpo da nota. |
| &#92;AberturaColecao | Executa, em sequência, a capa, a contracapa e a configuração do corpo. |

A paleta também é centralizada no template, por meio das cores ColecaoAzul, ColecaoTitulo, ColecaoCinza e ColecaoClaro.

O posicionamento da capa e da contracapa utiliza coordenadas absolutas em pontos PDF sobre páginas A4. Alterações no tamanho do papel, no comprimento do título, na extensão da biografia ou no número de perfis devem ser acompanhadas de uma inspeção visual e, quando necessário, de ajustes nessas coordenadas.

### 3.2. Dados específicos de uma nota

As macros seguintes estão definidas em [dados_nota.tex](dados_nota.tex) e devem ser adaptadas para cada novo tema.

| Macro | Função |
| :--- | :--- |
| &#92;TituloNota | Título da nota e texto do cabeçalho interno. |
| &#92;SubtituloNota | Subtítulo da capa. |
| &#92;DataNota | Data da edição. |
| &#92;FormulaCapa | Expressão matemática apresentada na capa. |
| &#92;LegendaCapa | Explicação da ilustração. |
| &#92;IlustracaoNota | Código TikZ da figura de capa. |

Exemplo de configuração para uma nota sobre a soma dos primeiros inteiros positivos. Este exemplo substitui o conteúdo de dados_nota.tex; não deve ser acrescentado às definições existentes com os mesmos nomes.

```latex
\newcommand{\TituloNota}{Somas finitas}
\newcommand{\SubtituloNota}{A soma dos primeiros inteiros positivos}
\newcommand{\DataNota}{Dezembro de 2026}
\newcommand{\FormulaCapa}{$\displaystyle
  \sum_{k=1}^{n}k=\frac{n(n+1)}{2}$}
\newcommand{\LegendaCapa}{Representação de um número triangular.}
\newcommand{\IlustracaoNota}{%
  \begin{tikzpicture}[x=.9cm,y=.9cm]
    \foreach \i in {1,...,5}{
      \foreach \j in {1,...,\i}{
        \fill[ColecaoTitulo] (\j,-\i) circle[radius=3pt];
      }
    }
  \end{tikzpicture}}
```

### 3.3. Ambientes e macros matemáticas

Além das macros editoriais, o preâmbulo de [somas_em_acordeao.tex](somas_em_acordeao.tex) contém recursos específicos para a exposição matemática.

| Recurso | Aplicação |
| :--- | :--- |
| teorema | Enunciados de teoremas, numerados por seção. |
| proposicao | Proposições, compartilhando a numeração dos teoremas. |
| definicao | Definições, compartilhando a mesma sequência de numeração. |
| proof | Ambiente de demonstração, com título em português. |
| &#92;N | Conjunto dos inteiros positivos. |
| &#92;card{A} | Cardinalidade do conjunto A. |
| &#92;qbinom{n}{k} | Coeficiente binomial gaussiano. |
| &#92;dotgrid{a}{b} | Malha retangular de pontos em um ambiente TikZ. |
| &#92;diaggrid{a}{b} | Malha de pontos com separadores tracejados entre diagonais. |
| &#92;parteA e &#92;parteB | Indicações dos níveis de leitura desta nota. |

Exemplo de utilização dos ambientes matemáticos:

```latex
\begin{teorema}\label{teo:exemplo}
Para todo inteiro $n\geq 1$, vale
\begin{equation}
  T_n+T_{n-1}=n^2.
\end{equation}
\end{teorema}

\begin{proof}
Pela fórmula dos números triangulares,
\[
  T_n+T_{n-1}
  =\frac{n(n+1)}2+\frac{n(n-1)}2=n^2.
\]
\end{proof}
```

O preâmbulo também configura a numeração das equações por seção, as legendas de figuras e tabelas, as referências cruzadas e a inclusão das subseções no sumário.

## 4. Compilação

### 4.1. Requisitos

- Uma distribuição LaTeX com pdfLaTeX, como TeX Live ou MiKTeX.
- Os pacotes utilizados no preâmbulo, incluindo babel (português brasileiro), Latin Modern, AMS-LaTeX, mathtools, microtype, geometry, TikZ/PGF, booktabs, caption, fancyhdr, xcolor, url, needspace, placeins, natbib, hyperref e tabularx.
- Todos os arquivos auxiliares do projeto na mesma pasta do documento principal.

### 4.2. Reproduzir a edição publicada

A partir da pasta nota_latex, execute:

```bash
pdflatex -interaction=nonstopmode -halt-on-error somas_em_acordeao.tex
pdflatex -interaction=nonstopmode -halt-on-error somas_em_acordeao.tex
```

Repita a compilação caso o LaTeX solicite outra passagem para estabilizar o sumário, os marcadores PDF ou as referências cruzadas.

O arquivo .bbl aprovado já está incluído no projeto. Para reproduzir a edição publicada, não é necessário executar BibTeX; preserve esse arquivo.

### 4.3. Atualizar a bibliografia

Se forem modificadas as citações, as entradas bibliográficas ou o estilo bibliográfico, será necessário regenerar o arquivo .bbl:

```bash
pdflatex -interaction=nonstopmode -halt-on-error somas_em_acordeao.tex
bibtex somas_em_acordeao
pdflatex -interaction=nonstopmode -halt-on-error somas_em_acordeao.tex
pdflatex -interaction=nonstopmode -halt-on-error somas_em_acordeao.tex
```

O arquivo .bbl regenerado deve ser conferido: a execução do BibTeX pode alterar a seleção, a ordem e a numeração das referências em relação à edição publicada.

Também é possível importar o projeto no Overleaf, mantendo os arquivos na mesma pasta e selecionando somas_em_acordeao.tex como documento principal e pdfLaTeX como compilador. Caso a plataforma regenere a bibliografia automaticamente, confira a numeração resultante.

## 5. Como criar uma nova nota de aula

1. Copie a pasta do projeto para um novo diretório.
2. Preserve template_colecao.tex e, se pertinente, unsrtnat-pt.bst. Adapte a identificação do autor e os perfis se a nota pertencer a outro autor.
3. Edite dados_nota.tex com o novo título, subtítulo, data, fórmula, legenda e desenho TikZ.
4. Renomeie o documento principal para o novo tema e adapte o conteúdo, os metadados PDF e as macros matemáticas específicas. Preserve os pacotes necessários ao template.
5. Mantenha as chamadas de inclusão do template e dos dados no preâmbulo, e a chamada de abertura logo após o início do documento.
6. Substitua referencias.bib pela bibliografia da nova nota e regenere o .bbl com o nome-base do novo documento principal. Não reutilize o .bbl de uma nota diferente.
7. Compile o documento e confira a capa, a contracapa, o sumário, as figuras, as referências cruzadas e a bibliografia antes de publicar.

A integração do template ao documento principal segue este esquema (trecho ilustrativo, não um documento autossuficiente):

```latex
% Depois dos pacotes e das macros do preâmbulo:
\input{template_colecao}
\input{dados_nota}
\setcounter{tocdepth}{2}

\begin{document}
\AberturaColecao

% Resumo ou prefácio, sumário e corpo da nova nota.

\bibliographystyle{unsrtnat-pt}
\bibliography{referencias}
\end{document}
```

## 6. Critérios editoriais

O padrão da coleção foi concebido para notas didáticas em formato A4, com tipografia acadêmica, ilustrações vetoriais, capa temática, página sobre o autor, texto de abertura e sumário com subseções. Os cabeçalhos e rodapés identificam a nota, o autor e a paginação.

Nesta edição, foi preservado o conteúdo matemático da versão definitiva de 3 de dezembro de 2026. A adequação do marcador PDF da Subseção 6.3 não modifica o texto impresso.

---

**Autor:** [Osvaldo L. Santos-Pereira](https://ozsp12.github.io/)  
**ORCID:** [0000-0003-2231-517X](https://orcid.org/0000-0003-2231-517X)  
**Canal educacional:** [@ozlsp12](https://www.youtube.com/@ozlsp12)
