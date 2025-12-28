local numero_s = {}
numero_s.__index = numero_s
math.randomseed(os.time())
--- iniciar numero secreto
--- @param min integer | nil
--- @param max integer | nil
--- @return table
function numero_s:new(min,max)
    local obj = setmetatable({}, self)
    obj.min = min or 1
    obj.max = max or 100

    if obj.min >= obj.max then
        error("O valor mínimo deve ser menor que o valor máximo.")
    end
    
    obj.valor = math.random(obj.min, obj.max)
    return obj
end
--- verificar se o chute está correto
---@param chute integer
---@return boolean
function numero_s:verificar(chute)
    return chute == self.valor
end
--- calcular a penalidade com base no chute
--- @param chute integer
--- @return integer
function numero_s:penalidade(chute)
    return math.abs(self.valor - chute)
    
end

--- comparar o chute com o valor
--- @param chute integer
--- @return  "menor" | "maior" 
--- chute is greater than valor
function numero_s:comparar(chute)
    if chute < self.valor then
        return "menor"
    else
        return "maior"
        
    end

end

return numero_s