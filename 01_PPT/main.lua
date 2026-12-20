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

local imagenes = {}
local escala = 0.18
local anchoImagen = 1024 * escala

local fuenteTitulo = nil
local fuenteTexto = nil

function love.load()
    love.graphics.setBackgroundColor(1, 1, 1)

    fuenteTitulo = love.graphics.newFont("fuentes/fuente.ttf", 40)
    fuenteTexto = love.graphics.newFont("fuentes/fuente.ttf", 24)

    imagenes[Opcion.Piedra] = love.graphics.newImage("imagenes/Piedra.png")
    imagenes[Opcion.Papel] = love.graphics.newImage("imagenes/Papel.png")
    imagenes[Opcion.Tijeras] = love.graphics.newImage("imagenes/Tijera.png")
end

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
    love.graphics.setColor(1, 1, 1)

    love.graphics.draw(imagenes[Opcion.Piedra], 100, 380, 0, escala, escala)
    love.graphics.draw(imagenes[Opcion.Papel], 300, 380, 0, escala, escala)
    love.graphics.draw(imagenes[Opcion.Tijeras], 500, 380, 0, escala, escala)

    if OpcionJugador ~= nil then
        love.graphics.draw(imagenes[OpcionJugador], 150, 100, 0, escala, escala)
    end

    if OpcionMaquina ~= nil then
        love.graphics.draw(imagenes[OpcionMaquina], 500, 100, 0, escala, escala)
    end

    love.graphics.setColor(0, 0, 0)

    love.graphics.setFont(fuenteTitulo)
    love.graphics.printf("Piedra, Papel o Tijeras", 0, 10, 800, "center")

    love.graphics.setFont(fuenteTexto)

    if OpcionJugador ~= nil then
        love.graphics.printf("Jugador", 150, 70, anchoImagen, "center")
    end

    if OpcionMaquina ~= nil then
        love.graphics.printf("Maquina", 500, 70, anchoImagen, "center")
    end

    love.graphics.setFont(fuenteTitulo)

    if estado == Estados.Eligiendo then
        love.graphics.printf("Eligiendo", 0, 300, 800, "center")
    elseif estado == Estados.Draw then
        love.graphics.printf("Draw", 0, 300, 800, "center")
    elseif estado == Estados.Win then
        love.graphics.printf("Win", 0, 300, 800, "center")
    elseif estado == Estados.Lose then
        love.graphics.printf("Lose", 0, 300, 800, "center")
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