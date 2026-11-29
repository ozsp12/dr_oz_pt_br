#!/usr/bin/env python3
"""Compila o livro com XeLaTeX e BibTeX, preservando os arquivos-fonte."""
from pathlib import Path
import argparse
import shutil
import subprocess

ROOT=Path(__file__).resolve().parent

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--saida',default=str(ROOT/'matematica_elementar_latex_4x5.pdf'))
    parser.add_argument('--formato',help='Formato XeLaTeX alternativo; normalmente desnecessário.')
    args=parser.parse_args()
    for program in ('xelatex','bibtex'):
        if shutil.which(program) is None:
            parser.error(f'{program} não encontrado. Instale uma distribuição TeX completa.')
    latex=['xelatex','-interaction=nonstopmode','-halt-on-error','-file-line-error']
    if args.formato:
        latex+=['-fmt='+args.formato]
    latex+=['main.tex']
    commands=[latex,['bibtex','main'],latex,latex]
    for i,command in enumerate(commands,1):
        log=ROOT/f'compilacao_{i}.log'
        with log.open('w',encoding='utf-8') as out:
            result=subprocess.run(command,cwd=ROOT,stdout=out,stderr=subprocess.STDOUT)
        if result.returncode:
            raise SystemExit(f'A compilação falhou. Consulte {log.name}.')
    destination=Path(args.saida).resolve()
    destination.parent.mkdir(parents=True,exist_ok=True)
    if destination!=ROOT/'main.pdf':
        shutil.copyfile(ROOT/'main.pdf',destination)
    print(destination)

if __name__=='__main__':
    main()
