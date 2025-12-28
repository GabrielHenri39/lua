--- jogo.lua

---carregar modulo numero_s
local numero_s = require("numero_s")

--- definir tabela jogo
local jogo = {}
jogo.__index = jogo

--- iniciar jogo
--- @return table
function jogo:new()
    local obj = setmetatable({}, self)
    obj.pontuacao = 1000
    obj.tentativas = 10
    obj.numero_secreto = numero_s:new()
    return obj
end

--- ler o chute do jogador
--- @return integer
function jogo:lerChute()
    io.write("Digite seu chute (1 a 100): ")
    local chute = io.read("*n")
    if chute and chute >= 1 and chute <= 100 then
        return chute
    else
        print("Chute inválido! Tente novamente.")
        return self:lerChute()
    end
end
--- executar o jogo
--- @return nil
function jogo:executar()
    print("Bem-vindo ao jogo de adivinhação!")
    print("Você tem " .. self.tentativas .. " tentativas para adivinhar o número secreto.")

    while self.tentativas > 0 do
        print("Tentativas restantes: " .. self.tentativas)
        local chute = self:lerChute()
        if self.numero_secreto:verificar(chute) then
            print("Parabéns! Você acertou o número secreto!")
            print("Sua pontuação final é: " .. self.pontuacao)
            return
        else
             local dica = self.numero_secreto:comparar(chute)
            print("Seu chute é " .. dica)
            self.pontuacao = self.pontuacao - self.numero_secreto:penalidade(chute)

        end
    end

    print("Game over! O número secreto era: " .. self.numero_secreto.valor)
end

return jogo