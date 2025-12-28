# 🎯 Jogo de Adivinhação em Lua (POO)

Este projeto implementa a lógica de um **jogo de adivinhação de números** em **Lua**, utilizando **Programação Orientada a Objetos (POO)** com `metatables`.

O módulo principal (`numero_s`) é responsável por:
- Gerar um número secreto
- Verificar chutes
- Comparar valores
- Calcular penalidades de pontuação

O projeto foi pensado para ser **simples, didático e reutilizável**, podendo ser usado em:
- Jogos no terminal (CLI)
- Projetos com **Love2D**
- Estudos de POO em Lua
- Materiais educacionais

---

## 📂 Estrutura do Projeto

├── numero_s.lua # Módulo do número secreto (Model)
├── jogo.lua # Lógica principal do jogo (Controller)
└── main.lua # Ponto de entrada (opcional / Love2D ou CLI)


---

## 🧠 Conceitos Aplicados

- Programação Orientada a Objetos em Lua
- Metatables (`__index`)
- Encapsulamento
- Separação de responsabilidades (SRP)
- Boas práticas de código
- Documentação estilo EmmyLua

---

## 🔢 Módulo `numero_s`

Responsável por toda a lógica do número secreto.

### Criando um número secreto
```lua

local numero_s = require("numero_s")
local numero = numero_s:new()

local chute = 42

if numero:verificar(chute) then
    print("Você acertou!")
else
    print("Seu chute é", numero:comparar(chute))
    print("Penalidade:", numero:penalidade(chute))
end
```
---

# 🎯 Regras do Jogo

- O jogador tem um número limitado de tentativas

- Cada erro reduz a pontuação

- Quanto mais distante o chute, maior a penalidade

- O jogo termina ao acertar o número ou acabar as tentativas

---

# 🚀 Possíveis Evoluções

- Integração com Love2D

- Arquitetura MVC

- Testes automatizados

- Sistema de ranking

- Interface gráfica

---

# 📌 Requisitos

- Lua 5.1+ (recomendado Lua 5.4 ou 5.5)

- Terminal ou Love2D (opcional)

---

# 👨‍💻 Autor

Gabriel Henrique Alves Dias

Foco em ensino prático e projetos reais

---

Se quiser, posso:
- ajustar o README para **GitHub (badges, status, versão)**  
- criar uma versão **Love2D**  
- traduzir para **inglês**  
- padronizar como **projeto open-source**

Só dizer 🚀