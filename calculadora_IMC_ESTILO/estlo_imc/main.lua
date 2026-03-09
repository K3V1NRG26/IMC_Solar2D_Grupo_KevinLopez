-------------------------------------------------
-- CONFIGURACION
-------------------------------------------------
display.setStatusBar(display.HiddenStatusBar)
display.setDefault("background",0.08,0.08,0.08)

-------------------------------------------------
-- TITULO
-------------------------------------------------
local titulo = display.newText({
text="CALCULADORA IMC",
x=display.contentCenterX,
y=50,
font=native.systemFontBold,
fontSize=30
})

-------------------------------------------------
-- CAMPOS
-------------------------------------------------
local pesoField = native.newTextField(display.contentCenterX,110,220,40)
pesoField.placeholder="Peso (kg)"

local alturaField = native.newTextField(display.contentCenterX,160,220,40)
alturaField.placeholder="Altura (m)"

-------------------------------------------------
-- GRUPO DEL MEDIDOR
-------------------------------------------------
local gaugeGroup = display.newGroup()

local centerX = display.contentCenterX
local centerY = 340
local radius = 110

-------------------------------------------------
-- ANILLO BASE
-------------------------------------------------
local base = display.newCircle(gaugeGroup,centerX,centerY,radius)
base:setFillColor(0)
base.strokeWidth = 20
base:setStrokeColor(0.25)

-------------------------------------------------
-- SEGMENTOS DE COLOR (INICIAN OCULTOS)
-------------------------------------------------
local bajo = display.newCircle(gaugeGroup,centerX,centerY,radius)
bajo:setFillColor(0,0,0,0)
bajo.strokeWidth = 0
bajo:setStrokeColor(1,1,0)

local normal = display.newCircle(gaugeGroup,centerX,centerY,radius)
normal:setFillColor(0,0,0,0)
normal.strokeWidth = 0
normal:setStrokeColor(0,1,0)

local sobre = display.newCircle(gaugeGroup,centerX,centerY,radius)
sobre:setFillColor(0,0,0,0)
sobre.strokeWidth = 0
sobre:setStrokeColor(1,0.5,0)

local obeso = display.newCircle(gaugeGroup,centerX,centerY,radius)
obeso:setFillColor(0,0,0,0)
obeso.strokeWidth = 0
obeso:setStrokeColor(1,0,0)

-------------------------------------------------
-- TEXTO CENTRAL
-------------------------------------------------
local imcText = display.newText({
text="--",
x=centerX,
y=centerY-10,
font=native.systemFontBold,
fontSize=44
})

local categoriaText = display.newText({
text="IMC",
x=centerX,
y=centerY+30,
font=native.systemFont,
fontSize=20
})

-------------------------------------------------
-- HISTORIAL
-------------------------------------------------
local historial = display.newText({
text="Ultimo cálculo: --",
x=centerX,
y=480,
font=native.systemFont,
fontSize=16
})

-------------------------------------------------
-- VALIDACION
-------------------------------------------------
local function datosValidos(peso,altura)

if pesoField.text=="" or alturaField.text=="" then
native.showAlert("Error","Campos vacíos",{"OK"})
return false
end

if not peso or not altura then
native.showAlert("Error","Solo números",{"OK"})
return false
end

if peso<=0 or altura<=0 then
native.showAlert("Error","Valores inválidos",{"OK"})
return false
end

return true
end

-------------------------------------------------
-- CLASIFICACION
-------------------------------------------------
local function clasificar(imc)

if imc<18.5 then
return "Bajo peso",{1,1,0},bajo

elseif imc<25 then
return "Normal",{0,1,0},normal

elseif imc<30 then
return "Sobrepeso",{1,0.5,0},sobre

else
return "Obesidad",{1,0,0},obeso
end

end

-------------------------------------------------
-- ANIMACION DEL CIRCULO
-------------------------------------------------
local function animar(segmento)

transition.to(segmento,{
time=800,
strokeWidth=20
})

end

-------------------------------------------------
-- CALCULAR IMC
-------------------------------------------------
local function calcular()

local peso = tonumber(pesoField.text)
local altura = tonumber(alturaField.text)

if not datosValidos(peso,altura) then
return
end

local imc = peso/(altura*altura)

imc = math.floor(imc*10+0.5)/10

local categoria,color,segmento = clasificar(imc)

imcText.text = imc
categoriaText.text = categoria

imcText:setFillColor(unpack(color))
categoriaText:setFillColor(unpack(color))

historial.text = "Ultimo cálculo: "..imc.." - "..categoria

-- OCULTAR TODOS LOS COLORES
bajo.strokeWidth=0
normal.strokeWidth=0
sobre.strokeWidth=0
obeso.strokeWidth=0

-- MOSTRAR SOLO EL COLOR CORRECTO
animar(segmento)

end

-------------------------------------------------
-- LIMPIAR
-------------------------------------------------
local function limpiar()

pesoField.text=""
alturaField.text=""

imcText.text="--"
categoriaText.text="IMC"

historial.text="Ultimo cálculo: --"

bajo.strokeWidth=0
normal.strokeWidth=0
sobre.strokeWidth=0
obeso.strokeWidth=0

end

-------------------------------------------------
-- BOTONES
-------------------------------------------------
local btnCalcular = display.newText({
text="Calcular",
x=centerX,
y=540,
font=native.systemFontBold,
fontSize=24
})
btnCalcular:setFillColor(0,1,0)
btnCalcular:addEventListener("tap",calcular)

local btnLimpiar = display.newText({
text="Limpiar",
x=centerX,
y=580,
font=native.systemFontBold,
fontSize=22
})
btnLimpiar:setFillColor(1,1,0)
btnLimpiar:addEventListener("tap",limpiar)