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

local puntosJugador = 0
local puntosMaquina = 0
local puntosParaGanar = 5
local multiplicador = 1
local ganador = nil

local imagenes = {}
local escala = 0.15
local anchoImagen = 1024 * escala
local marco = 8
local tamPizarra = anchoImagen + marco * 2

local xJugador = 130
local xMaquina = 500
local yEleccion = 125

local botones = {
    { opcion = Opcion.Piedra, x = 86, y = 410 },
    { opcion = Opcion.Papel, x = 315, y = 410 },
    { opcion = Opcion.Tijeras, x = 545, y = 410 }
}

local botonRonda = { x = 310, y = 150, ancho = 180, alto = 50 }
local botonDoble = { x = 310, y = 215, ancho = 180, alto = 50 }

local fuenteTitulo = nil
local fuenteTexto = nil

function love.load()
    love.graphics.setBackgroundColor(0.93, 0.87, 0.7)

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

function dibujarFondo()
    love.graphics.setColor(0.5, 0.33, 0.18)
    love.graphics.rectangle("fill", 20, 15, 760, 375, 8, 8)

    love.graphics.setColor(0.15, 0.32, 0.27)
    love.graphics.rectangle("fill", 30, 25, 740, 355, 4, 4)

    love.graphics.setColor(0.6, 0.4, 0.22)
    love.graphics.rectangle("fill", 0, 400, 800, 200)

    love.graphics.setColor(0.45, 0.3, 0.15)
    love.graphics.rectangle("fill", 0, 400, 800, 10)
end

function dibujarPizarra(opcion, x, y)
    love.graphics.setColor(0.55, 0.55, 0.6)
    love.graphics.rectangle("fill", x, y, tamPizarra, tamPizarra, 10, 10)

    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("fill", x + marco, y + marco, anchoImagen, anchoImagen)
    love.graphics.draw(imagenes[opcion], x + marco, y + marco, 0, escala, escala)
end

function dibujarBoton(boton, texto, r, g, b)
    love.graphics.setColor(r, g, b)
    love.graphics.rectangle("fill", boton.x, boton.y, boton.ancho, boton.alto, 10, 10)

    love.graphics.setColor(0.12, 0.16, 0.3)
    love.graphics.setFont(fuenteTexto)
    love.graphics.printf(texto, boton.x, boton.y + (boton.alto - fuenteTexto:getHeight()) / 2, boton.ancho, "center")
end

function love.draw()
    dibujarFondo()

    for _, boton in ipairs(botones) do
        dibujarPizarra(boton.opcion, boton.x, boton.y)
    end

    if OpcionJugador ~= nil then
        dibujarPizarra(OpcionJugador, xJugador, yEleccion)
    end

    if OpcionMaquina ~= nil then
        dibujarPizarra(OpcionMaquina, xMaquina, yEleccion)
    end

    if estado ~= Estados.Eligiendo then
        if ganador ~= nil then
            dibujarBoton(botonRonda, "Nueva partida", 0.95, 0.8, 0.3)
        else
            dibujarBoton(botonRonda, "Nueva ronda", 0.95, 0.8, 0.3)
        end

        if estado == Estados.Draw and ganador == nil then
            dibujarBoton(botonDoble, "Double", 0.9, 0.5, 0.35)
        end
    end

    love.graphics.setColor(0.95, 0.95, 0.9)

    love.graphics.setFont(fuenteTitulo)
    love.graphics.printf("Piedra, Papel o Tijeras", 0, 35, 800, "center")

    love.graphics.setFont(fuenteTexto)
    love.graphics.printf("Jugador: " .. puntosJugador, xJugador, 92, tamPizarra, "center")
    love.graphics.printf("Maquina: " .. puntosMaquina, xMaquina, 92, tamPizarra, "center")

    if estado == Estados.Eligiendo and multiplicador == 2 then
        love.graphics.setColor(0.95, 0.8, 0.3)
        love.graphics.printf("RONDA x2", 300, 200, 200, "center")
        love.graphics.setColor(0.95, 0.95, 0.9)
    end

    love.graphics.setFont(fuenteTitulo)

    if ganador == "Jugador" then
        love.graphics.printf("Ganas la partida!", 0, 315, 800, "center")
    elseif ganador == "Maquina" then
        love.graphics.printf("Gana la maquina!", 0, 315, 800, "center")
    elseif estado == Estados.Eligiendo then
        love.graphics.printf("Eligiendo", 0, 315, 800, "center")
    elseif estado == Estados.Draw then
        love.graphics.printf("Draw", 0, 315, 800, "center")
    elseif estado == Estados.Win then
        love.graphics.printf("Win", 0, 315, 800, "center")
    elseif estado == Estados.Lose then
        love.graphics.printf("Lose", 0, 315, 800, "center")
    end
end

function playOption(jugador)
    OpcionJugador = jugador
    OpcionMaquina = randomOpcion()
    estado = battle(OpcionJugador, OpcionMaquina)

    if estado == Estados.Win then
        puntosJugador = puntosJugador + multiplicador
    elseif estado == Estados.Lose then
        puntosMaquina = puntosMaquina + multiplicador
    end

    multiplicador = 1

    if puntosJugador >= puntosParaGanar then
        ganador = "Jugador"
    elseif puntosMaquina >= puntosParaGanar then
        ganador = "Maquina"
    end
end

function nuevaRonda()
    OpcionJugador = nil
    OpcionMaquina = nil
    estado = Estados.Eligiendo
end

function nuevaPartida()
    puntosJugador = 0
    puntosMaquina = 0
    multiplicador = 1
    ganador = nil
    nuevaRonda()
end

function clicDentro(mx, my, x, y, ancho, alto)
    return mx >= x and mx <= x + ancho and my >= y and my <= y + alto
end

function love.mousepressed(mx, my, boton)
    if boton == 1 then
        if estado == Estados.Eligiendo then
            for _, b in ipairs(botones) do
                if clicDentro(mx, my, b.x, b.y, tamPizarra, tamPizarra) then
                    playOption(b.opcion)
                end
            end
        else
            if clicDentro(mx, my, botonRonda.x, botonRonda.y, botonRonda.ancho, botonRonda.alto) then
                if ganador ~= nil then
                    nuevaPartida()
                else
                    nuevaRonda()
                end
            elseif estado == Estados.Draw and ganador == nil then
                if clicDentro(mx, my, botonDoble.x, botonDoble.y, botonDoble.ancho, botonDoble.alto) then
                    multiplicador = 2
                    nuevaRonda()
                end
            end
        end
    end
end