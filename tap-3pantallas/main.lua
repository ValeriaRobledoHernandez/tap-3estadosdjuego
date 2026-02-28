display.setStatusBar(display.HiddenStatusBar)

local estado = "inicio" -- inicio / jugando / terminado
local puntuacion = 0
local velocidad = 2
local direccionX = 1
local direccionY = 1

-- Fondo
local fondo = display.newImageRect("fondo.jpg", display.contentWidth, display.contentHeight)
fondo.x = display.contentCenterX
fondo.y = display.contentCenterY

-- Pantalla de inicio
local titulo = display.newText("TapBallon", display.contentCenterX, display.contentCenterY - 50, native.systemFont, 50)
titulo:setFillColor(1,1,0)

local botonInicio = display.newText("INICIAR JUEGO", display.contentCenterX, display.contentCenterY + 50, native.systemFont, 30)
botonInicio:setFillColor(0,1,0)

-- HUD
local marcador = display.newText("Puntos: 0", display.contentCenterX, 40, native.systemFont, 30)
marcador:setFillColor(1,1,1)
marcador.isVisible = false

-- Objeto principal
local circulo = display.newImageRect("circulo.png", 80, 80)
circulo.x = display.contentCenterX
circulo.y = display.contentCenterY
circulo.isVisible = false

-- Pantalla de juego terminado
local juegoTerminado = display.newText("JUEGO TERMINADO", display.contentCenterX, display.contentCenterY, native.systemFont, 30)
juegoTerminado:setFillColor(1,0,0)
juegoTerminado.isVisible = false

local botonReinicio = display.newText("REINICIAR", display.contentCenterX, display.contentCenterY + 80, native.systemFont, 30)
botonReinicio:setFillColor(1,1,1)
botonReinicio.isVisible = false

-- Funciones
local function moverCirculo(event)
    if estado == "jugando" then
        circulo.x = circulo.x + (velocidad * direccionX)
        circulo.y = circulo.y + (velocidad * direccionY)
        if circulo.x >= display.contentWidth - 40 or circulo.x <= 40 then
            direccionX = -direccionX
        end
        if circulo.y >= display.contentHeight - 40 or circulo.y <= 40 then
            direccionY = -direccionY
        end
    end
end

local function tocarCirculo(event)
    if event.phase == "began" and estado == "jugando" then
        puntuacion = puntuacion + 1
        marcador.text = "Puntos: " .. puntuacion
        circulo.x = math.random(80, display.contentWidth - 80)
        circulo.y = math.random(80, display.contentHeight - 80)

        if puntuacion % 10 == 0 then
            velocidad = velocidad + 1
        end

        -- Terminar el juego al llegar a 20 puntos
        if puntuacion >= 20 then
            estado = "terminado"
            circulo.isVisible = false
            marcador.isVisible = false
            juegoTerminado.isVisible = true
            botonReinicio.isVisible = true
        end
    end
end

local function iniciarJuego(event)
    if event.phase == "began" and estado == "inicio" then
        estado = "jugando"
        titulo.isVisible = false
        botonInicio.isVisible = false
        marcador.isVisible = true
        circulo.isVisible = true
        puntuacion = 0
        velocidad = 2
        marcador.text = "Puntos: 0"
    end
end

local function reiniciarJuego(event)
    if event.phase == "began" and estado == "terminado" then
        estado = "jugando"
        juegoTerminado.isVisible = false
        botonReinicio.isVisible = false
        marcador.isVisible = true
        circulo.isVisible = true
        puntuacion = 0
        velocidad = 2
        marcador.text = "Puntos: 0"
        circulo.x = display.contentCenterX
        circulo.y = display.contentCenterY
    end
end

-- Listeners
Runtime:addEventListener("enterFrame", moverCirculo)
circulo:addEventListener("touch", tocarCirculo)
botonInicio:addEventListener("touch", iniciarJuego)
botonReinicio:addEventListener("touch", reiniciarJuego)
