local Opcion = {
    Piedra = 1,
    Papel = 2,
    Tijeras = 3
}

local Estados = {
    Eligiendo = 1,
    Win = 2,
    Draw = 3,
    Lose = 4
}

local OpcionJugador = nil
local OpcionMaquina = nil
local estado = Estados.Eligiendo

function randomOpcion()
    return love.math.random(1, 3)
end

function battle(jugador, maquina)
    if jugador == maquina then
        return Estados.Draw
    end

    if jugador == Opcion.Papel and maquina == Opcion.Piedra then
        return Estados.Win
    elseif jugador == Opcion.Piedra and maquina == Opcion.Tijeras then
        return Estados.Win
    elseif jugador == Opcion.Tijeras and maquina == Opcion.Papel then
        return Estados.Win
    end

    return Estados.Lose
end

function love.draw()
    if estado == Estados.Eligiendo then
        love.graphics.print("Eligiendo", 400, 300)
    elseif estado == Estados.Draw then
        love.graphics.print("Draw", 400, 300)
    elseif estado == Estados.Win then
        love.graphics.print("Win", 400, 300)
    elseif estado == Estados.Lose then
        love.graphics.print("Lose", 400, 300)
    end

    if OpcionJugador ~= nil then
        love.graphics.print("opcion jugador: " .. OpcionJugador, 0, 0)
    end

    if OpcionMaquina ~= nil then
        love.graphics.print("opcion maquina: " .. OpcionMaquina, 0, 50)
    end
end

function playOption(jugador)
    OpcionJugador = jugador
    OpcionMaquina = randomOpcion()
    estado = battle(OpcionJugador, OpcionMaquina)
end

function love.keypressed(key)
    if key == "q" then
        playOption(Opcion.Piedra)
    elseif key == "w" then
        playOption(Opcion.Papel)
    elseif key == "e" then
        playOption(Opcion.Tijeras)
    end
end