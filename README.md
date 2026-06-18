# 🚀 Windows Cleaner & Optimizer CLI

Este repositório contém um script automatizado (`.bat`) e um guia de comandos para a Linha de Comandos (CMD) projetados para limpar ficheiros desnecessários, reparar erros de sistema e otimizar a performance do teu PC com Windows.

---

## 🛠️ Como usar o Script Automático

1. Faz o download do ficheiro `limpar_pc.bat` deste repositório.
2. Clica com o botão direito do rato sobre o ficheiro descarregado.
3. Seleciona **"Executar como Administrador"**.
4. Aguarda que o processo termine e reinicia o PC.

---

## 📖 Lista de Comandos Incluídos (E o que fazem)

Se preferires não correr o script e quiseres executar os comandos manualmente no CMD (como Administrador), aqui está a explicação de cada um:

### 1. Limpeza de Disco Avançada
```cmd
cleanmgr /sageset:1 && cleanmgr /sagerun:1
