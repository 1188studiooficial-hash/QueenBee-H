--[[
	QueenBee H  v4.0.0   (QBH)
	----------------------------------------------------------------------
	Hub de modulos con identidad propia: paleta negro y dorado (abejas, miel y colmenas), navegacion inferior,
	almacenamiento en PointSaveData/QueenBeeH con migracion automatica desde la carpeta heredada y administracion
	centralizada de conexiones.
	Incluye: capa de compatibilidad ODH (shared.CreateTab / tab:AddSection / section:AddXxx),
	administrador de modulos (Local + GitHub) y el modulo Murder Mystery 2.
	Motor visual: derivado del motor de YARHM 1.21 (Aetherion) y reescrito para QueenBee H.

	NOVEDADES v4.0.0:
	  D. Auri V2 (modulo "Auri Asistent"): 35 sprites PNG nuevos (repo Auri-QueenBee-H-V2, fijados a un commit); Loading siempre al
	     centro y Welcome cayendo desde arriba; movimiento de los sprites; notificaciones arriba con sprites propios (modulo on/off,
	     advertencia, error, exito, Custom) y ajuste de posicion, tamano, sprite y texto; Caricia (5 niveles) y Married (4 niveles);
	     Easter eggs (reina presumida, VIP, detective); posicion general o por tipo de sprite; "aburrida" por inactividad.
	  E. Correcciones de interfaz: (1) sin animaciones, al expandir el Hub los textos de las descripciones ya no se ven partidos ni
	     encimados (la lista se muestra con la ventana ya en su tamano y los textos se vuelven a medir); (2) el ajuste de los botones
	     flotantes (mantener pulsado) muestra el boton con las animaciones apagadas y, si algo falla, devuelve los botones a su sitio;
	     (3) borde dorado metalico animado en los botones flotantes (se detiene con "Detener la animacion de los botones flotantes");
	     (4) interruptor propio "Detener la animacion del borde del Hub".
	  F. Apariencia (v4.0.2): cada interruptor hace solo lo suyo y se activa y desactiva en tiempo real. Abrir/cerrar, arrastrar, borde del
	     Hub, borde de la esfera minimizada (interruptor nuevo) y borde de los botones flotantes son independientes; los textos de las
	     descripciones se vuelven a medir tambien al cambiar de modulo y el reajuste ya no toca los toggles ni los sliders.
	  A. Modulos oficiales: los 12 modulos del repositorio 1188studiooficial-hash/QueenBee-H-Oficial-Modules se descargan de GitHub y
	     se cargan solos al iniciar (copia en Modules/Official para usarlos sin conexion; se pueden desactivar en la pestana Modules).
	  B. Apariencia: estilo de los botones flotantes (Solido / Borde dorado), detener la animacion de los botones flotantes,
	     desactivar las animaciones de abrir y cerrar el Hub y las de arrastrarlo.
	  C. Murder Mystery 2: Cuchillo doble y Pistola doble reparados (brazos y animaciones) con ajuste de rotacion y posicion del modelo.

	NOVEDADES v3.2.0:
	  A. Murder Mystery 2: se quitan las funciones Copy murderer/sheriff username, Spawn knife throw near player, Send names into
	     chat, Fling sheriff/murderer, God mode, Kill everyone y Hold everyone hostage (y la seccion Fun); Disable coins reescrito
	     (borra las monedas en todo el workspace, tambien las que aparecen despues, y avisa cuantas borro).
	  B. Botones flotantes arrastrables (guardan su posicion), Speed Glitch (automatico y legit con boton SG) y Fling Me con
	     boton FLING y slider de potencia, integrado con el Anti-fling (se pausa solo durante el lanzamiento).
	  C. Shoot Flick nativo (plugin Shoot Murderer Detector + Flick): detecta el boton Shoot Murderer y apunta al Murderer;
	     FOV, FOV visible, Wall check, y la opcion Humanize (flick natural) con slider de duracion (1 = la mas corta).

	NOVEDADES v3.1.0:
	  A. Asistente Auri: modulo propio (QBH.Assistant) con pestana de ajustes (activar, tamano, posicion, bloqueo,
	     notificaciones, interacciones y reacciones), 23 sprites descargados de GitHub con cache en disco
	     (PointSaveData/QueenBeeH/Assistant/Cache), funcion Caricia, Welcome y Loading siempre visibles.
	  B. Cambios puntuales en el Hub (marcados "[QBH v3.1]"): notificaciones, toggles, sliders, cambio de pestana,
	     abrir/cerrar el Hub, activar/desactivar modulos, aviso de actualizaciones y cierre desde Ajustes.

	NOVEDADES v3.0.0:
	  1. Sistema de Perfiles (Default / Performance / Minimal / Custom, exportar e importar).
	  2. Personalizacion visual avanzada + Editor de temas (identidad negro y dorado conservada).
	  3. Centro de Diagnostico (comprobaciones, informe copiable y exportable).
	  4. Centro de Copias de Seguridad (manuales, automaticas, restauracion segura).
	  5. Atajos de teclado personalizables (solo PC; se pueden desactivar en moviles).
	  6. Sistema de Traducciones (Espanol / Ingles) con soporte de traducciones por modulo.
	  7. Murder Mystery 2: prediccion independiente para Knife, efecto de doble cuchillo,
	     Wallbang / Piercer Bullet para Gun y sistema de doble arma.

	ENTREGA POR PARTES: este archivo se arma concatenando las partes en orden.
	PARTE 1 (v3.0.0) = cabecera, version, formatos exportables, paleta de marca, deteccion de capacidades y de entrada,
	                   instancias y plantillas visuales (hasta el area de minimizar del menu; marcadas para traduccion).
]]

if not game:IsLoaded() then
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "QueenBee H",
		Text = "Esperando a que el juego termine de cargar...",
		Duration = 5
	})
	game.Loaded:Wait()
end

-- ============================================================
-- [QBH] Espacio de nombres global, capacidades y reinicio limpio
-- ============================================================
local QBH = {
	Name = "QueenBee H",
	Version = "4.0.0",
	Root = "QueenBeeH",              -- carpeta base nueva: PointSaveData/QueenBeeH (la crea el Storage Manager)
	LegacyRoot = "YARHM_Custom",     -- carpeta heredada: solo se LEE durante la migracion automatica, nunca se borra
	Capabilities = {},
	Missing = {},
	LogBuffer = {},
}

-- [QBH v3] Version de formato de cada archivo exportable (perfiles, temas, copias, atajos, traducciones).
-- Todo archivo exportado lleva su "formatVersion" para poder migrarlo en futuras actualizaciones.
QBH.Formats = {
	Profile = 1,
	Theme = 1,
	Backup = 1,
	Shortcuts = 1,
	Language = 1,
	Report = 1,
}

-- Paleta de marca: negro grafito + oro metalico (abejas, miel, colmenas). Todas las partes la leen de QBH.Palette
-- (asi no se gastan locals del chunk).
QBH.Palette = {
	Black = Color3.fromRGB(8, 8, 10),
	Graphite = Color3.fromRGB(20, 20, 24),
	Graphite2 = Color3.fromRGB(32, 32, 38),
	Graphite3 = Color3.fromRGB(46, 46, 54),
	Gold = Color3.fromRGB(255, 196, 48),
	GoldDeep = Color3.fromRGB(176, 124, 12),
	GoldPale = Color3.fromRGB(255, 236, 168),
	Text = Color3.fromRGB(246, 241, 226),
	TextDim = Color3.fromRGB(170, 164, 148),
	Danger = Color3.fromRGB(235, 70, 70),
	Ok = Color3.fromRGB(120, 220, 130),
}
-- Degradado dorado metalico (bordes y acentos) y degradado oscuro (fondos)
QBH.Palette.GoldMetal = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 78, 18)),
	ColorSequenceKeypoint.new(0.18, Color3.fromRGB(184, 134, 11)),
	ColorSequenceKeypoint.new(0.34, Color3.fromRGB(232, 190, 70)),
	ColorSequenceKeypoint.new(0.46, Color3.fromRGB(255, 243, 176)),
	ColorSequenceKeypoint.new(0.52, Color3.fromRGB(255, 252, 225)),
	ColorSequenceKeypoint.new(0.60, Color3.fromRGB(226, 178, 56)),
	ColorSequenceKeypoint.new(0.78, Color3.fromRGB(150, 105, 20)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 78, 18)),
})
QBH.Palette.DarkSeq = ColorSequence.new(Color3.fromRGB(14, 14, 17), Color3.fromRGB(34, 34, 40))

-- [QBH v3] Lista ordenada de los colores de marca editables (el Editor de temas y la Apariencia la recorren) y copia de
-- solo lectura de la paleta original: "restaurar apariencia original" siempre vuelve a estos valores.
QBH.PaletteKeys = {"Black", "Graphite", "Graphite2", "Graphite3", "Gold", "GoldDeep", "GoldPale", "Text", "TextDim", "Danger", "Ok"}
QBH.PaletteBase = {}
for _, key in ipairs(QBH.PaletteKeys) do QBH.PaletteBase[key] = QBH.Palette[key] end
QBH.PaletteBase.GoldMetal = QBH.Palette.GoldMetal
QBH.PaletteBase.DarkSeq = QBH.Palette.DarkSeq

QBH.Env = (getgenv and getgenv()) or _G

-- Si ya habia una instancia ejecutandose, se destruye antes de crear la nueva.
if QBH.Env.QueenBeeH and type(QBH.Env.QueenBeeH.Destroy) == "function" then
	pcall(QBH.Env.QueenBeeH.Destroy)
end
QBH.Env.QueenBeeH = QBH

-- Deteccion de funciones del executor. Si falta alguna se informa; NUNCA se simula el guardado.
do
	local fileApi = {
		isfolder = isfolder, makefolder = makefolder, isfile = isfile, writefile = writefile,
		readfile = readfile, delfile = delfile, listfiles = listfiles,
	}
	local caps = QBH.Capabilities
	caps.FileApi = fileApi
	caps.Persistent = true
	for _, name in ipairs({"isfolder", "makefolder", "isfile", "writefile", "readfile", "delfile", "listfiles"}) do
		if type(fileApi[name]) ~= "function" then -- (los nil no existen como clave, por eso se recorre una lista fija)
			caps.Persistent = false
			table.insert(QBH.Missing, name)
		end
	end
	caps.Http = (type(request) == "function" and request) or (type(http_request) == "function" and http_request)
		or (syn and type(syn.request) == "function" and syn.request) or nil
	caps.Loadstring = type(loadstring) == "function"
	caps.GetHui = type(gethui) == "function"
	caps.ProtectGui = (syn and type(syn.protect_gui) == "function" and syn.protect_gui)
		or (type(protect_gui) == "function" and protect_gui) or nil
	if not caps.Http then table.insert(QBH.Missing, "request/http_request") end
	if not caps.Loadstring then table.insert(QBH.Missing, "loadstring") end

	-- [QBH v3] Capacidades opcionales: el portapapeles (copiar informes) y la eliminacion de carpetas.
	caps.Clipboard = (type(setclipboard) == "function" and setclipboard) or (type(toclipboard) == "function" and toclipboard) or nil
	caps.DelFolder = type(delfolder) == "function"

	-- [QBH v3] Presencia de cada funcion que QueenBee H usa o puede usar. El Centro de Diagnostico (comprobacion
	-- "Compatibilidad") lee esta tabla para decir que falta en el entorno actual, sin volver a sondear nada.
	-- required = true: sin ella una funcion central deja de operar. need = quien la utiliza.
	local probes = {
		{"isfolder", isfolder, true, "Storage"}, {"makefolder", makefolder, true, "Storage"},
		{"isfile", isfile, true, "Storage"}, {"writefile", writefile, true, "Storage"},
		{"readfile", readfile, true, "Storage"}, {"delfile", delfile, true, "Storage"},
		{"listfiles", listfiles, true, "Storage"},
		{"delfolder", delfolder, false, "Storage (borrar carpetas)"},
		{"request", request or http_request or (syn and syn.request), true, "HTTP / GitHub"},
		{"loadstring", loadstring, true, "Modulos"},
		{"gethui", gethui, false, "Interfaz (padre seguro)"},
		{"getgenv", getgenv, false, "Reinicio limpio"},
		{"setclipboard", setclipboard or toclipboard, false, "Copiar informes"},
		{"firetouchinterest", firetouchinterest, false, "Murder Mystery 2 (grab gun)"},
		{"getconnections", getconnections, false, "Compatibilidad ODH"},
		{"hookmetamethod", hookmetamethod, false, "Compatibilidad ODH"},
		{"hookfunction", hookfunction, false, "Compatibilidad ODH"},
		{"getrawmetatable", getrawmetatable, false, "Compatibilidad ODH"},
		{"identifyexecutor", identifyexecutor, false, "Informes de diagnostico"},
	}
	caps.Present = {}
	caps.Spec = {}
	for _, p in ipairs(probes) do
		local present = type(p[2]) == "function"
		caps.Present[p[1]] = present
		table.insert(caps.Spec, {name = p[1], present = present, required = p[3], need = p[4]})
	end
	-- Nombre del ejecutor (solo para el informe; si no existe se omite).
	if type(identifyexecutor) == "function" then
		local okExec, execName, execVer = pcall(identifyexecutor)
		if okExec and execName then caps.Executor = tostring(execName) .. (execVer and (" " .. tostring(execVer)) or "") end
	end
end

-- [QBH v3] Mecanismos de entrada del dispositivo (teclado, mouse, tactil, mando). El sistema de atajos solo se activa si
-- hay teclado; en celulares el editor muestra un aviso y el usuario puede desactivar los atajos. Se puede volver a
-- llamar (por ejemplo si se conecta un teclado despues de arrancar).
function QBH.DetectInput()
	local okSvc, uis = pcall(game.GetService, game, "UserInputService")
	local function probe(prop)
		if not okSvc then return false end
		local ok, v = pcall(function() return uis[prop] end)
		return ok and v == true
	end
	local input = {
		Keyboard = probe("KeyboardEnabled"), Mouse = probe("MouseEnabled"),
		Touch = probe("TouchEnabled"), Gamepad = probe("GamepadEnabled"),
	}
	input.Mobile = input.Touch and not input.Keyboard
	input.SupportsShortcuts = input.Keyboard
	QBH.Capabilities.Input = input
	return input
end
QBH.DetectInput()

-- Aviso temprano (antes de que exista la UI) usando el sistema nativo de Roblox.
function QBH.EarlyNotify(title, text, duration)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {Title = title, Text = text, Duration = duration or 6})
	end)
end

if not QBH.Capabilities.Persistent then
	QBH.EarlyNotify("QueenBee H", "Guardado persistente NO disponible (faltan: " .. table.concat(QBH.Missing, ", ") .. "). Los cambios no se guardaran.", 10)
end

-- Padre seguro para la ScreenGui: gethui > CoreGui > PlayerGui.
local function QBH_ResolveGuiParent()
	if QBH.Capabilities.GetHui then
		local ok, hui = pcall(gethui)
		if ok and typeof(hui) == "Instance" then return hui end
	end
	local okCore = pcall(function() return game:GetService("CoreGui"):GetChildren() end)
	if okCore then return game:GetService("CoreGui") end
	return game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end

-- [QBH v3] Marca un texto traducible. El motor de traducciones (Parte 4) lee el atributo "QBHi18n" (propiedad Text) o
-- "QBHi18nPh" (PlaceholderText) y reescribe el texto al cambiar de idioma. Los atributos se clonan junto con la
-- instancia, asi que las plantillas ya salen marcadas. El texto que trae el objeto es el texto por defecto (respaldo
-- si falta la traduccion), de modo que un identificador sin traducir nunca deja un boton vacio.
function QBH.I18nMark(obj, id, placeholder)
	obj:SetAttribute(placeholder and "QBHi18nPh" or "QBHi18n", id)
	return obj
end

-- ============================================================
-- [QBH ENGINE] Instancias (plantillas visuales en negro y dorado)
-- Eliminados: LocalScript/ModuleScript embebidos (Flee the Facility, Universal, Forsaken, Init, FlyUtility...).
-- La logica de esos scripts se reescribe en las siguientes partes como modulos internos.
-- ============================================================

local Converted = {
	["_QBH"] = Instance.new("ScreenGui");
	["_DropdownFrameSample"] = Instance.new("Frame");
	["_UICorner1"] = Instance.new("UICorner");
	["_UIGradient"] = Instance.new("UIGradient");
	["_UIStroke"] = Instance.new("UIStroke");
	["_UIGradient1"] = Instance.new("UIGradient");
	["_ScrollingFrame"] = Instance.new("ScrollingFrame");
	["_UIListLayout"] = Instance.new("UIListLayout");
	["_Sample"] = Instance.new("TextButton");
	["_UIPadding1"] = Instance.new("UIPadding");
	["_UICorner2"] = Instance.new("UICorner");
	["_UIPadding2"] = Instance.new("UIPadding");
	["_themedColor"] = Instance.new("StringValue");
	["_ListButton"] = Instance.new("TextButton");
	["_UICorner3"] = Instance.new("UICorner");
	["_Notifications"] = Instance.new("Frame");
	["_UIListLayout1"] = Instance.new("UIListLayout");
	["_UIPadding3"] = Instance.new("UIPadding");
	["_Placeholder"] = Instance.new("Frame");
	["_UICorner4"] = Instance.new("UICorner");
	["_TextLabel"] = Instance.new("TextLabel");
	["_TextBoxPlaceholder"] = Instance.new("Frame");
	["_UIListLayout2"] = Instance.new("UIListLayout");
	["_TextButton"] = Instance.new("TextButton");
	["_UICorner5"] = Instance.new("UICorner");
	["_UIPadding4"] = Instance.new("UIPadding");
	["_TextBox"] = Instance.new("TextBox");
	["_UICorner6"] = Instance.new("UICorner");
	["_FloatingButton"] = Instance.new("TextButton");
	["_UIPadding5"] = Instance.new("UIPadding");
	["_UICorner7"] = Instance.new("UICorner");
	["_UIStroke1"] = Instance.new("UIStroke");
	["_Lock"] = Instance.new("TextLabel");
	["_UIScale"] = Instance.new("UIScale");
	["_Ripple"] = Instance.new("Frame");
	["_UICorner8"] = Instance.new("UICorner");
	["_UIScale1"] = Instance.new("UIScale");
	["_Dropdown"] = Instance.new("Frame");
	["_TextLabel1"] = Instance.new("TextLabel");
	["_UIListLayout3"] = Instance.new("UIListLayout");
	["_UIPadding6"] = Instance.new("UIPadding");
	["_Frame"] = Instance.new("TextButton");
	["_UIPadding7"] = Instance.new("UIPadding");
	["_UICorner9"] = Instance.new("UICorner");
	["_AddCustomModule"] = Instance.new("Frame");
	["_UICorner10"] = Instance.new("UICorner");
	["_UIStroke2"] = Instance.new("UIStroke");
	["_UIGradient2"] = Instance.new("UIGradient");
	["_UIGradient3"] = Instance.new("UIGradient");
	["_UIScale2"] = Instance.new("UIScale");
	["_TextLabel2"] = Instance.new("TextLabel");
	["_TextBox1"] = Instance.new("TextBox");
	["_UICorner11"] = Instance.new("UICorner");
	["_UIPadding8"] = Instance.new("UIPadding");
	["_TextLabel3"] = Instance.new("TextLabel");
	["_Add"] = Instance.new("TextButton");
	["_UICorner12"] = Instance.new("UICorner");
	["_UIPadding9"] = Instance.new("UIPadding");
	["_UIStroke3"] = Instance.new("UIStroke");
	["_Cancel"] = Instance.new("TextButton");
	["_UICorner13"] = Instance.new("UICorner");
	["_UIPadding10"] = Instance.new("UIPadding");
	["_UIStroke4"] = Instance.new("UIStroke");
	["_themedColor1"] = Instance.new("StringValue");
	["_Menu"] = Instance.new("Frame");
	["_UICorner14"] = Instance.new("UICorner");
	["_UIStroke5"] = Instance.new("UIStroke");
	["_UIGradient4"] = Instance.new("UIGradient");
	["_HubCredits"] = Instance.new("TextLabel");
	["_HubDesc"] = Instance.new("TextLabel");
	["_HubName"] = Instance.new("TextLabel");
	["_CanvasGroup"] = Instance.new("CanvasGroup");
	["_UICorner15"] = Instance.new("UICorner");
	["_ImageLabel"] = Instance.new("ImageLabel");
	["_Opener"] = Instance.new("TextButton");
	["_TextLabel4"] = Instance.new("TextLabel");
	["_CloseArea"] = Instance.new("TextButton");
	["_Frame1"] = Instance.new("Frame");
	["_UICorner16"] = Instance.new("UICorner");
	["_themedColor2"] = Instance.new("StringValue");
	["_TextLabel5"] = Instance.new("TextLabel");
	["_UICorner17"] = Instance.new("UICorner");
	["_AllowForSpring"] = Instance.new("BindableEvent");
	["_themedColor3"] = Instance.new("StringValue");
	["_UIGradient5"] = Instance.new("UIGradient");
	["_Area"] = Instance.new("CanvasGroup");
	["_Area1"] = Instance.new("ScrollingFrame");
	["_TextLabel6"] = Instance.new("TextLabel");
	["_TextLabel7"] = Instance.new("TextLabel");
	["_UICorner18"] = Instance.new("UICorner");
	["_List"] = Instance.new("CanvasGroup");
	["_UICorner19"] = Instance.new("UICorner");
	["_ScrollingFrame1"] = Instance.new("ScrollingFrame");
	["_UIListLayout4"] = Instance.new("UIListLayout");
	["_UIPadding11"] = Instance.new("UIPadding");
	["_UIPadding12"] = Instance.new("UIPadding");
	["_UIStroke6"] = Instance.new("UIStroke");
	["_UIGradient6"] = Instance.new("UIGradient");
	["_AddCustomModule1"] = Instance.new("TextButton");
	["_UICorner20"] = Instance.new("UICorner");
	["_UIPadding13"] = Instance.new("UIPadding");
	["_UIStroke7"] = Instance.new("UIStroke");
	["_themedColor4"] = Instance.new("StringValue");
	["_themedColor5"] = Instance.new("StringValue");
	["_themedColor6"] = Instance.new("StringValue");
	["_UIScale3"] = Instance.new("UIScale");
	["_Stub"] = Instance.new("Frame");
	["_themedColor7"] = Instance.new("StringValue");
	["_Stub1"] = Instance.new("Frame");
	["_themedColor8"] = Instance.new("StringValue");
	["_Toggle"] = Instance.new("Frame");
	["_TextLabel8"] = Instance.new("TextLabel");
	["_UIListLayout5"] = Instance.new("UIListLayout");
	["_Frame2"] = Instance.new("Frame");
	["_Frame3"] = Instance.new("Frame");
	["_UICorner21"] = Instance.new("UICorner");
	["_Toggler"] = Instance.new("TextButton");
	["_UICorner22"] = Instance.new("UICorner");
	["_ImageLabel1"] = Instance.new("ImageLabel");
	["_UIPadding14"] = Instance.new("UIPadding");
	["_Modules"] = Instance.new("Folder");
	["_NotificationSample"] = Instance.new("Frame");
	["_UICorner23"] = Instance.new("UICorner");
	["_UIStroke8"] = Instance.new("UIStroke");
	["_UIGradient7"] = Instance.new("UIGradient");
	["_ImageLabel2"] = Instance.new("ImageLabel");
	["_TextLabel9"] = Instance.new("TextLabel");
	["_UITextSizeConstraint"] = Instance.new("UITextSizeConstraint");
	["_Close"] = Instance.new("ImageButton");
	["_UICorner24"] = Instance.new("UICorner");
	["_UIStroke9"] = Instance.new("UIStroke");
	["_UIScale4"] = Instance.new("UIScale");
	["_themedColor9"] = Instance.new("StringValue");
	["_Dialog"] = Instance.new("Frame");
	["_UICorner25"] = Instance.new("UICorner");
	["_UIGradient8"] = Instance.new("UIGradient");
	["_UIPadding15"] = Instance.new("UIPadding");
	["_UIStroke10"] = Instance.new("UIStroke");
	["_UIGradient9"] = Instance.new("UIGradient");
	["_DialogTitle"] = Instance.new("TextLabel");
	["_UIListLayout6"] = Instance.new("UIListLayout");
	["_DialogDesc"] = Instance.new("TextLabel");
	["_UITextSizeConstraint1"] = Instance.new("UITextSizeConstraint");
	["_Options"] = Instance.new("Frame");
	["_UIListLayout7"] = Instance.new("UIListLayout");
	["_OptionPlaceholder"] = Instance.new("TextButton");
	["_UIPadding16"] = Instance.new("UIPadding");
	["_UICorner26"] = Instance.new("UICorner");
	["_UIStroke11"] = Instance.new("UIStroke");
	["_UIGradient10"] = Instance.new("UIGradient");
	["_themedColor10"] = Instance.new("StringValue");
	["_OnSelect"] = Instance.new("BindableEvent");
	["_UIScale5"] = Instance.new("UIScale");
	["_themedColor11"] = Instance.new("StringValue");
	["_Range"] = Instance.new("Frame");
	["_TextLabel10"] = Instance.new("TextLabel");
	["_UIListLayout8"] = Instance.new("UIListLayout");
	["_UIPadding17"] = Instance.new("UIPadding");
	["_Frame4"] = Instance.new("Frame");
	["_UIPadding18"] = Instance.new("UIPadding");
	["_UICorner27"] = Instance.new("UICorner");
	["_Track"] = Instance.new("Frame");
	["_UICorner28"] = Instance.new("UICorner");
	["_Ball"] = Instance.new("TextButton");
	["_BallProgress"] = Instance.new("TextLabel");
	["_UIPadding19"] = Instance.new("UIPadding");
	["_themedColor12"] = Instance.new("StringValue");
	["_UICorner29"] = Instance.new("UICorner");
	["_UIPadding20"] = Instance.new("UIPadding");
	["_TrackProgress"] = Instance.new("TextLabel");
	["_themedColor13"] = Instance.new("StringValue");
	["_UISizeConstraint"] = Instance.new("UISizeConstraint");
	["_FloatingButtonSetting"] = Instance.new("Frame");
	["_ControlBarContainer"] = Instance.new("Frame");
	["_ControlBar"] = Instance.new("Frame");
	["_UIListLayout9"] = Instance.new("UIListLayout");
	["_Visibility"] = Instance.new("TextButton");
	["_UICorner30"] = Instance.new("UICorner");
	["_UIPadding21"] = Instance.new("UIPadding");
	["_Event"] = Instance.new("BindableEvent");
	["_themedColor14"] = Instance.new("StringValue");
	["_Lock1"] = Instance.new("TextButton");
	["_UICorner31"] = Instance.new("UICorner");
	["_UIPadding22"] = Instance.new("UIPadding");
	["_Event1"] = Instance.new("BindableEvent");
	["_themedColor15"] = Instance.new("StringValue");
	["_Exit"] = Instance.new("TextButton");
	["_UICorner32"] = Instance.new("UICorner");
	["_UIPadding23"] = Instance.new("UIPadding");
	["_UIAspectRatioConstraint"] = Instance.new("UIAspectRatioConstraint");
	["_themedColor16"] = Instance.new("StringValue");
	["_UIListLayout10"] = Instance.new("UIListLayout");
	["_Tip"] = Instance.new("TextLabel");
	["_UIStroke12"] = Instance.new("UIStroke");
	["_UIScale6"] = Instance.new("UIScale");
	["_FloatingButtons"] = Instance.new("Frame");
	["_FloatingButtons1"] = Instance.new("Frame");
	-- [QBH v2] Indicador dorado de la navegacion inferior y emblema de la cabecera.
	-- (la barra inferior reutiliza _List; sus propiedades se asignan en la Parte 2)
	["_NavIndicator"] = Instance.new("Frame");
	["_NavIndicatorCorner"] = Instance.new("UICorner");
	["_HubEmblem"] = Instance.new("ImageLabel");
}

-- Properties:


Converted["_QBH"].DisplayOrder = 3
Converted["_QBH"].IgnoreGuiInset = true
Converted["_QBH"].ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
Converted["_QBH"].ResetOnSpawn = false
Converted["_QBH"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Converted["_QBH"].Name = "QueenBeeH"
if QBH.Capabilities.ProtectGui then pcall(QBH.Capabilities.ProtectGui, Converted["_QBH"]) end
Converted["_QBH"].Parent = QBH_ResolveGuiParent()

Converted["_DropdownFrameSample"].AnchorPoint = Vector2.new(0.5, 0)
Converted["_DropdownFrameSample"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_DropdownFrameSample"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_DropdownFrameSample"].BorderSizePixel = 0
Converted["_DropdownFrameSample"].Size = UDim2.new(0, 108, 0, 239)
Converted["_DropdownFrameSample"].Visible = false
Converted["_DropdownFrameSample"].Name = "DropdownFrameSample"
Converted["_DropdownFrameSample"].Parent = Converted["_QBH"]

Converted["_UICorner1"].Parent = Converted["_DropdownFrameSample"]

Converted["_UIGradient"].Color = QBH.Palette.DarkSeq
Converted["_UIGradient"].Rotation = 68
Converted["_UIGradient"].Parent = Converted["_DropdownFrameSample"]

Converted["_UIStroke"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke"].Thickness = 1.5
Converted["_UIStroke"].Parent = Converted["_DropdownFrameSample"]

Converted["_UIGradient1"].Color = QBH.Palette.GoldMetal
Converted["_UIGradient1"].Rotation = -107
Converted["_UIGradient1"].Parent = Converted["_UIStroke"]

Converted["_ScrollingFrame"].AutomaticCanvasSize = Enum.AutomaticSize.XY
Converted["_ScrollingFrame"].CanvasSize = UDim2.new(0, 0, 0, 0)
Converted["_ScrollingFrame"].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame"].ScrollBarThickness = 0
Converted["_ScrollingFrame"].Active = true
Converted["_ScrollingFrame"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ScrollingFrame"].BackgroundTransparency = 1
Converted["_ScrollingFrame"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame"].BorderSizePixel = 0
Converted["_ScrollingFrame"].Size = UDim2.new(1, 0, 1, 0)
Converted["_ScrollingFrame"].Parent = Converted["_DropdownFrameSample"]

Converted["_UIListLayout"].Padding = UDim.new(0, 5)
Converted["_UIListLayout"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout"].Parent = Converted["_ScrollingFrame"]

Converted["_Sample"].Font = Enum.Font.Unknown
Converted["_Sample"].Text = "This can fit a lot of text, probably."
Converted["_Sample"].TextColor3 = QBH.Palette.Text
Converted["_Sample"].TextScaled = true
Converted["_Sample"].TextSize = 14
Converted["_Sample"].TextWrapped = true
Converted["_Sample"].BackgroundColor3 = QBH.Palette.Graphite
Converted["_Sample"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Sample"].BorderSizePixel = 0
Converted["_Sample"].Size = UDim2.new(1, 0, 0, 35)
Converted["_Sample"].Visible = false
Converted["_Sample"].Name = "Sample"
Converted["_Sample"].Parent = Converted["_ScrollingFrame"]

Converted["_UIPadding1"].PaddingBottom = UDim.new(0, 7)
Converted["_UIPadding1"].PaddingLeft = UDim.new(0, 7)
Converted["_UIPadding1"].PaddingRight = UDim.new(0, 7)
Converted["_UIPadding1"].PaddingTop = UDim.new(0, 7)
Converted["_UIPadding1"].Parent = Converted["_Sample"]

Converted["_UICorner2"].Parent = Converted["_Sample"]

Converted["_UIPadding2"].PaddingBottom = UDim.new(0, 7)
Converted["_UIPadding2"].PaddingLeft = UDim.new(0, 7)
Converted["_UIPadding2"].PaddingRight = UDim.new(0, 7)
Converted["_UIPadding2"].PaddingTop = UDim.new(0, 7)
Converted["_UIPadding2"].Parent = Converted["_DropdownFrameSample"]

Converted["_themedColor"].Value = "backgroundColorCSQ"
Converted["_themedColor"].Name = "themedColor"
Converted["_themedColor"].Parent = Converted["_DropdownFrameSample"]

Converted["_ListButton"].Font = Enum.Font.Gotham
Converted["_ListButton"].Text = "Placeholder"
Converted["_ListButton"].TextColor3 = QBH.Palette.Text
Converted["_ListButton"].TextSize = 14
Converted["_ListButton"].TextWrapped = true
Converted["_ListButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ListButton"].BackgroundColor3 = QBH.Palette.Graphite3
Converted["_ListButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ListButton"].BorderSizePixel = 0
Converted["_ListButton"].Position = UDim2.new(0.0450000018, 0, 0.112000003, 0)
Converted["_ListButton"].Size = UDim2.new(1, 0, 0, 50)
Converted["_ListButton"].Visible = false
Converted["_ListButton"].Name = "ListButton"
Converted["_ListButton"].Parent = Converted["_QBH"]

Converted["_UICorner3"].Parent = Converted["_ListButton"]

Converted["_Notifications"].AnchorPoint = Vector2.new(1, 0.5)
Converted["_Notifications"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Notifications"].BackgroundTransparency = 1
Converted["_Notifications"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Notifications"].BorderSizePixel = 0
Converted["_Notifications"].Position = UDim2.new(0.99000001, 0, 0.5, 0)
Converted["_Notifications"].Size = UDim2.new(0, 242, 1, 0)
Converted["_Notifications"].Name = "Notifications"
Converted["_Notifications"].Parent = Converted["_QBH"]

Converted["_UIListLayout1"].Padding = UDim.new(0, 10)
Converted["_UIListLayout1"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout1"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout1"].VerticalAlignment = Enum.VerticalAlignment.Bottom
Converted["_UIListLayout1"].Parent = Converted["_Notifications"]

Converted["_UIPadding3"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding3"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding3"].Parent = Converted["_Notifications"]

Converted["_Placeholder"].AnchorPoint = Vector2.new(0.5, 0)
Converted["_Placeholder"].BackgroundColor3 = QBH.Palette.Graphite2
Converted["_Placeholder"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Placeholder"].BorderSizePixel = 0
Converted["_Placeholder"].Position = UDim2.new(0.0450000018, 0, 0.112000003, 0)
Converted["_Placeholder"].Visible = false
Converted["_Placeholder"].Name = "Placeholder"
Converted["_Placeholder"].Parent = Converted["_Notifications"]

Converted["_UICorner4"].Parent = Converted["_Placeholder"]

Converted["_TextLabel"].Font = Enum.Font.Gotham
Converted["_TextLabel"].TextColor3 = QBH.Palette.Text
Converted["_TextLabel"].TextScaled = true
Converted["_TextLabel"].TextSize = 14
Converted["_TextLabel"].TextWrapped = true
Converted["_TextLabel"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel"].BackgroundTransparency = 1
Converted["_TextLabel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel"].BorderSizePixel = 0
Converted["_TextLabel"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel"].Size = UDim2.new(0.899999976, 0, 0.800000012, 0)
Converted["_TextLabel"].Parent = Converted["_Placeholder"]

Converted["_TextBoxPlaceholder"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextBoxPlaceholder"].BackgroundTransparency = 1
Converted["_TextBoxPlaceholder"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextBoxPlaceholder"].BorderSizePixel = 0
Converted["_TextBoxPlaceholder"].Size = UDim2.new(1, 0, 0, 50)
Converted["_TextBoxPlaceholder"].Visible = false
Converted["_TextBoxPlaceholder"].Name = "TextBoxPlaceholder"
Converted["_TextBoxPlaceholder"].Parent = Converted["_QBH"]

Converted["_UIListLayout2"].Padding = UDim.new(0, 5)
Converted["_UIListLayout2"].FillDirection = Enum.FillDirection.Horizontal
Converted["_UIListLayout2"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout2"].Parent = Converted["_TextBoxPlaceholder"]

Converted["_TextButton"].Font = Enum.Font.Gotham
Converted["_TextButton"].TextColor3 = QBH.Palette.Text
Converted["_TextButton"].TextScaled = true
Converted["_TextButton"].TextSize = 14
Converted["_TextButton"].TextWrapped = true
Converted["_TextButton"].BackgroundColor3 = QBH.Palette.Graphite
Converted["_TextButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextButton"].BorderSizePixel = 0
Converted["_TextButton"].Position = UDim2.new(0.292333364, 0, 1.67999995, 0)
Converted["_TextButton"].Size = UDim2.new(0, 50, 0, 50)
Converted["_TextButton"].Parent = Converted["_TextBoxPlaceholder"]

Converted["_UICorner5"].Parent = Converted["_TextButton"]

Converted["_UIPadding4"].PaddingBottom = UDim.new(0, 5)
Converted["_UIPadding4"].PaddingLeft = UDim.new(0, 5)
Converted["_UIPadding4"].PaddingRight = UDim.new(0, 5)
Converted["_UIPadding4"].PaddingTop = UDim.new(0, 5)
Converted["_UIPadding4"].Parent = Converted["_TextButton"]

Converted["_TextBox"].Font = Enum.Font.Gotham
Converted["_TextBox"].PlaceholderText = "Placeholder"
Converted["_TextBox"].Text = ""
Converted["_TextBox"].TextColor3 = QBH.Palette.Text
Converted["_TextBox"].TextSize = 14
Converted["_TextBox"].TextWrapped = true
Converted["_TextBox"].BackgroundColor3 = QBH.Palette.Graphite
Converted["_TextBox"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextBox"].BorderSizePixel = 0
Converted["_TextBox"].Size = UDim2.new(0.800000012, 0, 0, 50)
Converted["_TextBox"].Parent = Converted["_TextBoxPlaceholder"]

Converted["_UICorner6"].Parent = Converted["_TextBox"]

Converted["_FloatingButton"].Font = Enum.Font.Unknown
Converted["_FloatingButton"].Text = "Floating action"
Converted["_FloatingButton"].TextColor3 = QBH.Palette.Text
Converted["_FloatingButton"].TextScaled = true
Converted["_FloatingButton"].TextSize = 14
Converted["_FloatingButton"].TextWrapped = true
Converted["_FloatingButton"].AutoButtonColor = false
Converted["_FloatingButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_FloatingButton"].BackgroundColor3 = QBH.Palette.Graphite2
Converted["_FloatingButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_FloatingButton"].BorderSizePixel = 0
Converted["_FloatingButton"].ClipsDescendants = true
Converted["_FloatingButton"].Position = UDim2.new(0, 125, 0, 40)
Converted["_FloatingButton"].Size = UDim2.new(0, 50, 0, 100)
Converted["_FloatingButton"].Visible = false
Converted["_FloatingButton"].Name = "FloatingButton"
Converted["_FloatingButton"].Parent = Converted["_QBH"]

Converted["_UIPadding5"].PaddingBottom = UDim.new(0, 5)
Converted["_UIPadding5"].PaddingLeft = UDim.new(0, 5)
Converted["_UIPadding5"].PaddingRight = UDim.new(0, 5)
Converted["_UIPadding5"].PaddingTop = UDim.new(0, 5)
Converted["_UIPadding5"].Parent = Converted["_FloatingButton"]

Converted["_UICorner7"].Parent = Converted["_FloatingButton"]

Converted["_UIStroke1"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke1"].Color = QBH.Palette.Gold
Converted["_UIStroke1"].Parent = Converted["_FloatingButton"]

Converted["_Lock"].Font = Enum.Font.Gotham
Converted["_Lock"].Text = "\u{1F512}"
Converted["_Lock"].TextColor3 = QBH.Palette.Text
Converted["_Lock"].TextScaled = true
Converted["_Lock"].TextSize = 14
Converted["_Lock"].TextWrapped = true
Converted["_Lock"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Lock"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Lock"].BackgroundTransparency = 1
Converted["_Lock"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Lock"].BorderSizePixel = 0
Converted["_Lock"].Position = UDim2.new(1, -10, 1, -10)
Converted["_Lock"].Size = UDim2.new(0, 20, 0, 20)
Converted["_Lock"].ZIndex = 999999999
Converted["_Lock"].Name = "Lock"
Converted["_Lock"].Parent = Converted["_FloatingButton"]

Converted["_UIScale"].Scale = 1.0000000116860974e-07
Converted["_UIScale"].Parent = Converted["_Lock"]

Converted["_Ripple"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Ripple"].BackgroundColor3 = QBH.Palette.GoldPale
Converted["_Ripple"].BackgroundTransparency = 1
Converted["_Ripple"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Ripple"].BorderSizePixel = 0
Converted["_Ripple"].Size = UDim2.new(0, 100, 0, 100)
Converted["_Ripple"].Name = "Ripple"
Converted["_Ripple"].Parent = Converted["_FloatingButton"]

Converted["_UICorner8"].CornerRadius = UDim.new(1, 0)
Converted["_UICorner8"].Parent = Converted["_Ripple"]

Converted["_UIScale1"].Parent = Converted["_FloatingButton"]

Converted["_Dropdown"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Dropdown"].BackgroundTransparency = 1
Converted["_Dropdown"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Dropdown"].BorderSizePixel = 0
Converted["_Dropdown"].Size = UDim2.new(1, 0, 0, 35)
Converted["_Dropdown"].Visible = false
Converted["_Dropdown"].Name = "Dropdown"
Converted["_Dropdown"].Parent = Converted["_QBH"]

Converted["_TextLabel1"].Font = Enum.Font.Unknown
Converted["_TextLabel1"].Text = "Dropdown"
Converted["_TextLabel1"].TextColor3 = QBH.Palette.Text
Converted["_TextLabel1"].TextScaled = true
Converted["_TextLabel1"].TextSize = 14
Converted["_TextLabel1"].TextWrapped = true
Converted["_TextLabel1"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel1"].BackgroundTransparency = 1
Converted["_TextLabel1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel1"].BorderSizePixel = 0
Converted["_TextLabel1"].Size = UDim2.new(0.699999988, 0, 1, 0)
Converted["_TextLabel1"].Parent = Converted["_Dropdown"]

Converted["_UIListLayout3"].Padding = UDim.new(0, 15)
Converted["_UIListLayout3"].FillDirection = Enum.FillDirection.Horizontal
Converted["_UIListLayout3"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout3"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout3"].Parent = Converted["_Dropdown"]

Converted["_UIPadding6"].PaddingLeft = UDim.new(0.0700000003, 0)
Converted["_UIPadding6"].PaddingRight = UDim.new(0.0700000003, 0)
Converted["_UIPadding6"].Parent = Converted["_Dropdown"]

Converted["_Frame"].Font = Enum.Font.Gotham
Converted["_Frame"].Text = "Select..."
Converted["_Frame"].TextColor3 = QBH.Palette.Text
Converted["_Frame"].TextScaled = true
Converted["_Frame"].TextWrapped = true
Converted["_Frame"].Active = false
Converted["_Frame"].BackgroundColor3 = QBH.Palette.Graphite2
Converted["_Frame"].BackgroundTransparency = -0.03999999910593033
Converted["_Frame"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Frame"].BorderSizePixel = 0
Converted["_Frame"].Selectable = false
Converted["_Frame"].Size = UDim2.new(0.400000006, 0, 1, 0)
Converted["_Frame"].Name = "Frame"
Converted["_Frame"].Parent = Converted["_Dropdown"]
QBH.I18nMark(Converted["_Frame"], "UI.Common.Select") -- [QBH v3]

Converted["_UIPadding7"].PaddingBottom = UDim.new(0, 7)
Converted["_UIPadding7"].PaddingLeft = UDim.new(0, 7)
Converted["_UIPadding7"].PaddingRight = UDim.new(0, 7)
Converted["_UIPadding7"].PaddingTop = UDim.new(0, 7)
Converted["_UIPadding7"].Parent = Converted["_Frame"]

Converted["_UICorner9"].Parent = Converted["_Frame"]

Converted["_AddCustomModule"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_AddCustomModule"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_AddCustomModule"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_AddCustomModule"].BorderSizePixel = 0
Converted["_AddCustomModule"].ClipsDescendants = true
Converted["_AddCustomModule"].Position = UDim2.new(0.5, 0, -0.5, 0)
Converted["_AddCustomModule"].Size = UDim2.new(0, 440, 0, 268)
Converted["_AddCustomModule"].ZIndex = 3
Converted["_AddCustomModule"].Name = "AddCustomModule"
Converted["_AddCustomModule"].Parent = Converted["_QBH"]

Converted["_UICorner10"].CornerRadius = UDim.new(0, 14)
Converted["_UICorner10"].Parent = Converted["_AddCustomModule"]

Converted["_UIStroke2"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke2"].Thickness = 1.5
Converted["_UIStroke2"].Parent = Converted["_AddCustomModule"]

Converted["_UIGradient2"].Color = QBH.Palette.GoldMetal
Converted["_UIGradient2"].Rotation = 62
Converted["_UIGradient2"].Parent = Converted["_UIStroke2"]

Converted["_UIGradient3"].Color = QBH.Palette.DarkSeq
Converted["_UIGradient3"].Rotation = 68
Converted["_UIGradient3"].Parent = Converted["_AddCustomModule"]

Converted["_UIScale2"].Parent = Converted["_AddCustomModule"]

Converted["_TextLabel2"].Font = Enum.Font.Gotham
Converted["_TextLabel2"].Text = "Add GitHub module"
Converted["_TextLabel2"].TextColor3 = QBH.Palette.Text
Converted["_TextLabel2"].TextScaled = true
Converted["_TextLabel2"].TextSize = 14
Converted["_TextLabel2"].TextWrapped = true
Converted["_TextLabel2"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel2"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel2"].BackgroundTransparency = 1
Converted["_TextLabel2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel2"].BorderSizePixel = 0
Converted["_TextLabel2"].Position = UDim2.new(0.352256238, 0, 0.133915231, 0)
Converted["_TextLabel2"].Size = UDim2.new(0.619047642, 0, 0.125920027, 0)
Converted["_TextLabel2"].Parent = Converted["_AddCustomModule"]
QBH.I18nMark(Converted["_TextLabel2"], "UI.GitHub.AddTitle") -- [QBH v3]

Converted["_TextBox1"].ClearTextOnFocus = false
Converted["_TextBox1"].Font = Enum.Font.Gotham
Converted["_TextBox1"].PlaceholderText = "github.com/user/repo  |  raw URL  |  .lua file  |  ...@commit"
Converted["_TextBox1"].Text = ""
Converted["_TextBox1"].TextColor3 = QBH.Palette.Text
Converted["_TextBox1"].TextScaled = true
Converted["_TextBox1"].TextSize = 14
Converted["_TextBox1"].TextWrapped = true
Converted["_TextBox1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextBox1"].BackgroundColor3 = QBH.Palette.Graphite
Converted["_TextBox1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextBox1"].BorderSizePixel = 0
Converted["_TextBox1"].Position = UDim2.new(0.499648541, 0, 0.500059664, 0)
Converted["_TextBox1"].Size = UDim2.new(0.804988742, 0, 0.544776142, 0)
Converted["_TextBox1"].Parent = Converted["_AddCustomModule"]
QBH.I18nMark(Converted["_TextBox1"], "UI.GitHub.AddPlaceholder", true) -- [QBH v3]

Converted["_UICorner11"].Parent = Converted["_TextBox1"]

Converted["_UIPadding8"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding8"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding8"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding8"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding8"].Parent = Converted["_TextBox1"]

Converted["_TextLabel3"].Font = Enum.Font.GothamBold
Converted["_TextLabel3"].Text = "INSPECT THE CODE. ONLY AUTHORIZE WHAT YOU TRUST!"
Converted["_TextLabel3"].TextColor3 = QBH.Palette.Danger
Converted["_TextLabel3"].TextScaled = true
Converted["_TextLabel3"].TextSize = 14
Converted["_TextLabel3"].TextWrapped = true
Converted["_TextLabel3"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel3"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel3"].BackgroundTransparency = 1
Converted["_TextLabel3"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel3"].BorderSizePixel = 0
Converted["_TextLabel3"].Position = UDim2.new(0.499648541, 0, 0.833542168, 0)
Converted["_TextLabel3"].Size = UDim2.new(0.619047642, 0, 0.0550245307, 0)
Converted["_TextLabel3"].Parent = Converted["_AddCustomModule"]
QBH.I18nMark(Converted["_TextLabel3"], "UI.GitHub.AddWarning") -- [QBH v3]

Converted["_Add"].Font = Enum.Font.Gotham
Converted["_Add"].Text = "Add"
Converted["_Add"].TextColor3 = QBH.Palette.Text
Converted["_Add"].TextScaled = true
Converted["_Add"].TextSize = 14
Converted["_Add"].TextWrapped = true
Converted["_Add"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Add"].BackgroundColor3 = QBH.Palette.Graphite3
Converted["_Add"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Add"].BorderSizePixel = 0
Converted["_Add"].Position = UDim2.new(0.108492024, 0, 0.927298486, 0)
Converted["_Add"].Size = UDim2.new(0.163265288, 0, 0.0858208984, 0)
Converted["_Add"].Name = "Add"
Converted["_Add"].Parent = Converted["_AddCustomModule"]
QBH.I18nMark(Converted["_Add"], "UI.Common.Add") -- [QBH v3]

Converted["_UICorner12"].Parent = Converted["_Add"]

Converted["_UIPadding9"].PaddingBottom = UDim.new(0, 5)
Converted["_UIPadding9"].PaddingLeft = UDim.new(0, 5)
Converted["_UIPadding9"].PaddingRight = UDim.new(0, 5)
Converted["_UIPadding9"].PaddingTop = UDim.new(0, 5)
Converted["_UIPadding9"].Parent = Converted["_Add"]

Converted["_UIStroke3"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke3"].Color = QBH.Palette.Gold
Converted["_UIStroke3"].Parent = Converted["_Add"]

Converted["_Cancel"].Font = Enum.Font.Gotham
Converted["_Cancel"].Text = "Cancel"
Converted["_Cancel"].TextColor3 = QBH.Palette.Danger
Converted["_Cancel"].TextScaled = true
Converted["_Cancel"].TextSize = 14
Converted["_Cancel"].TextWrapped = true
Converted["_Cancel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Cancel"].BackgroundColor3 = QBH.Palette.Graphite3
Converted["_Cancel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Cancel"].BorderSizePixel = 0
Converted["_Cancel"].Position = UDim2.new(0.899875283, 0, 0.931029797, 0)
Converted["_Cancel"].Size = UDim2.new(0.163265288, 0, 0.0858208984, 0)
Converted["_Cancel"].Name = "Cancel"
Converted["_Cancel"].Parent = Converted["_AddCustomModule"]
QBH.I18nMark(Converted["_Cancel"], "UI.Common.Cancel") -- [QBH v3]

Converted["_UICorner13"].Parent = Converted["_Cancel"]

Converted["_UIPadding10"].PaddingBottom = UDim.new(0, 5)
Converted["_UIPadding10"].PaddingLeft = UDim.new(0, 5)
Converted["_UIPadding10"].PaddingRight = UDim.new(0, 5)
Converted["_UIPadding10"].PaddingTop = UDim.new(0, 5)
Converted["_UIPadding10"].Parent = Converted["_Cancel"]

Converted["_UIStroke4"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke4"].Color = QBH.Palette.Danger
Converted["_UIStroke4"].Parent = Converted["_Cancel"]

Converted["_themedColor1"].Value = "backgroundColorCSQ"
Converted["_themedColor1"].Name = "themedColor"
Converted["_themedColor1"].Parent = Converted["_AddCustomModule"]

Converted["_Menu"].AnchorPoint = Vector2.new(0.5, 0)
Converted["_Menu"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Menu"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Menu"].BorderSizePixel = 0
Converted["_Menu"].Position = UDim2.new(0.5, 0, 0.0500000007, 0)
Converted["_Menu"].Size = UDim2.new(0, 441, 0, 268)
Converted["_Menu"].Name = "Menu"
Converted["_Menu"].Parent = Converted["_QBH"]

Converted["_UICorner14"].CornerRadius = UDim.new(0, 16)
Converted["_UICorner14"].Parent = Converted["_Menu"]

Converted["_UIStroke5"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke5"].Thickness = 1.5
Converted["_UIStroke5"].Parent = Converted["_Menu"]

Converted["_UIGradient4"].Color = QBH.Palette.GoldMetal
Converted["_UIGradient4"].Rotation = 180
Converted["_UIGradient4"].Parent = Converted["_UIStroke5"]

Converted["_HubCredits"].Font = Enum.Font.GothamBold
Converted["_HubCredits"].Text = "QueenBee H " .. QBH.Version
Converted["_HubCredits"].TextColor3 = QBH.Palette.Text
Converted["_HubCredits"].TextScaled = true
Converted["_HubCredits"].TextSize = 14
Converted["_HubCredits"].TextTransparency = 0.699999988079071
Converted["_HubCredits"].TextWrapped = true
Converted["_HubCredits"].TextXAlignment = Enum.TextXAlignment.Right
Converted["_HubCredits"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_HubCredits"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_HubCredits"].BackgroundTransparency = 1
Converted["_HubCredits"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_HubCredits"].BorderSizePixel = 0
Converted["_HubCredits"].Position = UDim2.new(0.785926819, 0, 0.160157606, 0)
Converted["_HubCredits"].Size = UDim2.new(0.316320807, 0, 0.0585099049, 0)
Converted["_HubCredits"].Visible = false
Converted["_HubCredits"].Name = "HubCredits"
Converted["_HubCredits"].Parent = Converted["_Menu"]

Converted["_HubDesc"].Font = Enum.Font.GothamBold
Converted["_HubDesc"].Text = "hive of modules"
Converted["_HubDesc"].TextColor3 = QBH.Palette.TextDim
Converted["_HubDesc"].TextSize = 14
Converted["_HubDesc"].TextWrapped = true
Converted["_HubDesc"].TextXAlignment = Enum.TextXAlignment.Right
Converted["_HubDesc"].AnchorPoint = Vector2.new(1, 0.5)
Converted["_HubDesc"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_HubDesc"].BackgroundTransparency = 1
Converted["_HubDesc"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_HubDesc"].BorderSizePixel = 0
Converted["_HubDesc"].Position = UDim2.new(1, -16, 0, 26)
Converted["_HubDesc"].Size = UDim2.new(0, 150, 0, 18)
Converted["_HubDesc"].Name = "HubDesc"
Converted["_HubDesc"].Parent = Converted["_Menu"]
QBH.I18nMark(Converted["_HubDesc"], "UI.Hub.Tagline") -- [QBH v3]

Converted["_HubName"].Font = Enum.Font.GothamBold
Converted["_HubName"].RichText = true
Converted["_HubName"].Text = "QueenBee H"
Converted["_HubName"].TextColor3 = QBH.Palette.Gold
Converted["_HubName"].TextScaled = true
Converted["_HubName"].TextSize = 14
Converted["_HubName"].TextWrapped = true
Converted["_HubName"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_HubName"].AnchorPoint = Vector2.new(0, 0.5)
Converted["_HubName"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_HubName"].BackgroundTransparency = 1
Converted["_HubName"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_HubName"].BorderSizePixel = 0
Converted["_HubName"].Position = UDim2.new(0, 52, 0, 26)
Converted["_HubName"].Size = UDim2.new(0, 170, 0, 24)
Converted["_HubName"].Name = "HubName"
Converted["_HubName"].Parent = Converted["_Menu"]

-- [QBH v2] Emblema propio de QueenBee H junto al nombre
Converted["_HubEmblem"].Image = "rbxassetid://111888999648239"
Converted["_HubEmblem"].BackgroundTransparency = 1
Converted["_HubEmblem"].BorderSizePixel = 0
Converted["_HubEmblem"].AnchorPoint = Vector2.new(0, 0.5)
Converted["_HubEmblem"].Position = UDim2.new(0, 14, 0, 26)
Converted["_HubEmblem"].Size = UDim2.new(0, 30, 0, 30)
Converted["_HubEmblem"].ScaleType = Enum.ScaleType.Fit
Converted["_HubEmblem"].Name = "HubEmblem"
Converted["_HubEmblem"].Parent = Converted["_Menu"]

Converted["_CanvasGroup"].GroupTransparency = 1
Converted["_CanvasGroup"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_CanvasGroup"].BackgroundColor3 = QBH.Palette.Black
Converted["_CanvasGroup"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CanvasGroup"].BorderSizePixel = 0
Converted["_CanvasGroup"].Interactable = false
Converted["_CanvasGroup"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_CanvasGroup"].Size = UDim2.new(1, 0, 1, 0)
Converted["_CanvasGroup"].Visible = false
Converted["_CanvasGroup"].ZIndex = 999999998
Converted["_CanvasGroup"].Parent = Converted["_Menu"]

Converted["_UICorner15"].CornerRadius = UDim.new(0, 16)
Converted["_UICorner15"].Parent = Converted["_CanvasGroup"]

Converted["_ImageLabel"].Image = "rbxassetid://111888999648239"
Converted["_ImageLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ImageLabel"].BackgroundTransparency = 1
Converted["_ImageLabel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ImageLabel"].BorderSizePixel = 0
Converted["_ImageLabel"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_ImageLabel"].ScaleType = Enum.ScaleType.Fit
Converted["_ImageLabel"].Size = UDim2.fromScale(1, 1)
Converted["_ImageLabel"].Visible = false
Converted["_ImageLabel"].ZIndex = 3
Converted["_ImageLabel"].Parent = Converted["_CanvasGroup"]

Converted["_Opener"].Font = Enum.Font.SourceSans
Converted["_Opener"].Text = ""
Converted["_Opener"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Opener"].TextSize = 14
Converted["_Opener"].AutoButtonColor = false
Converted["_Opener"].BackgroundColor3 = QBH.Palette.Black
Converted["_Opener"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Opener"].BorderSizePixel = 0
Converted["_Opener"].Size = UDim2.new(1, 0, 1, 0)
Converted["_Opener"].Name = "Opener"
Converted["_Opener"].Parent = Converted["_CanvasGroup"]

Converted["_TextLabel4"].Font = Enum.Font.GothamBold
Converted["_TextLabel4"].Text = "QueenBee H"
Converted["_TextLabel4"].TextColor3 = QBH.Palette.Gold
Converted["_TextLabel4"].TextScaled = true
Converted["_TextLabel4"].TextSize = 14
Converted["_TextLabel4"].TextWrapped = true
Converted["_TextLabel4"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel4"].BackgroundTransparency = 1
Converted["_TextLabel4"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel4"].BorderSizePixel = 0
Converted["_TextLabel4"].Position = UDim2.new(0.204081595, 0, 0.447761208, 0)
Converted["_TextLabel4"].Size = UDim2.new(0, 260, 0, 27)
Converted["_TextLabel4"].ZIndex = 3
Converted["_TextLabel4"].Parent = Converted["_CanvasGroup"]

Converted["_CloseArea"].Text = ""
Converted["_CloseArea"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_CloseArea"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CloseArea"].BackgroundTransparency = 1
Converted["_CloseArea"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CloseArea"].BorderSizePixel = 0
Converted["_CloseArea"].Position = UDim2.new(0.5, 0, 0.00295135868, 0)
Converted["_CloseArea"].Size = UDim2.new(0.326999992, 0, 0.184, 0)
Converted["_CloseArea"].Name = "CloseArea"
Converted["_CloseArea"].Parent = Converted["_Menu"]

Converted["_Frame1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Frame1"].BackgroundColor3 = QBH.Palette.Gold
Converted["_Frame1"].BackgroundTransparency = 0.6499999761581421
Converted["_Frame1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Frame1"].BorderSizePixel = 0
Converted["_Frame1"].Position = UDim2.new(0.5, 0, 0.699999988, 0)
Converted["_Frame1"].Size = UDim2.new(0.699999988, 0, 0.100000001, 0)
Converted["_Frame1"].Parent = Converted["_CloseArea"]

Converted["_UICorner16"].CornerRadius = UDim.new(0, 9999)
Converted["_UICorner16"].Parent = Converted["_Frame1"]

Converted["_themedColor2"].Value = "accentColor"
Converted["_themedColor2"].Name = "themedColor"
Converted["_themedColor2"].Parent = Converted["_Frame1"]

Converted["_TextLabel5"].Font = Enum.Font.Gotham
Converted["_TextLabel5"].Text = "Tap here to minimize."
Converted["_TextLabel5"].TextColor3 = QBH.Palette.Text
Converted["_TextLabel5"].TextSize = 15
Converted["_TextLabel5"].TextWrapped = true
Converted["_TextLabel5"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel5"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel5"].BackgroundTransparency = 0.4000000059604645
Converted["_TextLabel5"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel5"].BorderSizePixel = 0
Converted["_TextLabel5"].Position = UDim2.new(0.5, 0, 0.680000007, 0)
Converted["_TextLabel5"].Size = UDim2.new(1.39999998, 0, 0.740999997, 0)
Converted["_TextLabel5"].Parent = Converted["_CloseArea"]
QBH.I18nMark(Converted["_TextLabel5"], "UI.Hub.TapMinimize") -- [QBH v3]

Converted["_UICorner17"].Parent = Converted["_TextLabel5"]

Converted["_AllowForSpring"].Name = "AllowForSpring"
Converted["_AllowForSpring"].Parent = Converted["_CloseArea"]

Converted["_themedColor3"].Value = "backgroundColorCSQ"
Converted["_themedColor3"].Name = "themedColor"
Converted["_themedColor3"].Parent = Converted["_Menu"]

Converted["_UIGradient5"].Color = QBH.Palette.DarkSeq
Converted["_UIGradient5"].Offset = Vector2.new(0, 0.5)
Converted["_UIGradient5"].Rotation = 68
Converted["_UIGradient5"].Parent = Converted["_Menu"]

Converted["_Area"].AnchorPoint = Vector2.new(0.5, 0)
Converted["_Area"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Area"].BackgroundTransparency = 1
Converted["_Area"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Area"].BorderSizePixel = 0
Converted["_Area"].Position = UDim2.new(0.5, 0, 0, 52)
Converted["_Area"].Size = UDim2.new(1, -16, 1, -112)
Converted["_Area"].Name = "Area"
Converted["_Area"].Parent = Converted["_Menu"]

Converted["_Area1"].AutomaticCanvasSize = Enum.AutomaticSize.Y
Converted["_Area1"].CanvasSize = UDim2.new(0, 0, 0, 0)
Converted["_Area1"].ScrollBarThickness = 0
Converted["_Area1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Area1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Area1"].BackgroundTransparency = 1
Converted["_Area1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Area1"].BorderSizePixel = 0
Converted["_Area1"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_Area1"].Selectable = false
Converted["_Area1"].Size = UDim2.new(1, 0, 1, 0)
Converted["_Area1"].Name = "Area"
Converted["_Area1"].Parent = Converted["_Area"]

Converted["_TextLabel6"].Font = Enum.Font.GothamBold
Converted["_TextLabel6"].Text = "Select a module below"
Converted["_TextLabel6"].TextColor3 = QBH.Palette.Text
Converted["_TextLabel6"].TextSize = 14
Converted["_TextLabel6"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel6"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel6"].BackgroundTransparency = 1
Converted["_TextLabel6"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel6"].BorderSizePixel = 0
Converted["_TextLabel6"].Position = UDim2.new(0.4923051, 0, 0.46438089, 0)
Converted["_TextLabel6"].Size = UDim2.new(0, 200, 0, 50)
Converted["_TextLabel6"].Parent = Converted["_Area1"]
QBH.I18nMark(Converted["_TextLabel6"], "UI.Hub.SelectModule") -- [QBH v3]

Converted["_TextLabel7"].Font = Enum.Font.GothamBold
Converted["_TextLabel7"].Text = "QueenBee H"
Converted["_TextLabel7"].TextColor3 = QBH.Palette.Gold
Converted["_TextLabel7"].TextScaled = true
Converted["_TextLabel7"].TextSize = 14
Converted["_TextLabel7"].TextWrapped = true
Converted["_TextLabel7"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel7"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel7"].BackgroundTransparency = 1
Converted["_TextLabel7"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel7"].BorderSizePixel = 0
Converted["_TextLabel7"].Position = UDim2.new(0.491272807, 0, 0.363785654, 0)
Converted["_TextLabel7"].Size = UDim2.new(0, 135, 0, 33)
Converted["_TextLabel7"].Parent = Converted["_Area1"]

Converted["_UICorner18"].Parent = Converted["_Area"]

Converted["_List"].AnchorPoint = Vector2.new(0.5, 1)
Converted["_List"].BackgroundColor3 = QBH.Palette.Graphite
Converted["_List"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_List"].BorderSizePixel = 0
Converted["_List"].Position = UDim2.new(0.5, 0, 1, -8)
Converted["_List"].Size = UDim2.new(1, -16, 0, 46)
Converted["_List"].Name = "List"
Converted["_List"].Parent = Converted["_Menu"]

Converted["_UICorner19"].CornerRadius = UDim.new(0, 12)
Converted["_UICorner19"].Parent = Converted["_List"]

Converted["_ScrollingFrame1"].AutomaticCanvasSize = Enum.AutomaticSize.X
Converted["_ScrollingFrame1"].CanvasSize = UDim2.new(0, 0, 0, 0)
Converted["_ScrollingFrame1"].ScrollingDirection = Enum.ScrollingDirection.X
Converted["_ScrollingFrame1"].ScrollBarThickness = 0
Converted["_ScrollingFrame1"].ScrollBarImageColor3 = QBH.Palette.Gold
Converted["_ScrollingFrame1"].Active = true
Converted["_ScrollingFrame1"].AnchorPoint = Vector2.new(0, 0.5)
Converted["_ScrollingFrame1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ScrollingFrame1"].BackgroundTransparency = 1
Converted["_ScrollingFrame1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame1"].BorderSizePixel = 0
Converted["_ScrollingFrame1"].Position = UDim2.new(0, 0, 0.5, 0)
Converted["_ScrollingFrame1"].Size = UDim2.new(1, -44, 1, 0)
Converted["_ScrollingFrame1"].Parent = Converted["_List"]

Converted["_UIListLayout4"].Padding = UDim.new(0, 6)
Converted["_UIListLayout4"].FillDirection = Enum.FillDirection.Horizontal
Converted["_UIListLayout4"].HorizontalAlignment = Enum.HorizontalAlignment.Left
Converted["_UIListLayout4"].VerticalAlignment = Enum.VerticalAlignment.Center
Converted["_UIListLayout4"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout4"].Parent = Converted["_ScrollingFrame1"]

Converted["_UIPadding11"].PaddingLeft = UDim.new(0, 4)
Converted["_UIPadding11"].Parent = Converted["_ScrollingFrame1"]

Converted["_UIPadding12"].PaddingBottom = UDim.new(0, 4)
Converted["_UIPadding12"].PaddingLeft = UDim.new(0, 6)
Converted["_UIPadding12"].PaddingRight = UDim.new(0, 6)
Converted["_UIPadding12"].PaddingTop = UDim.new(0, 4)
Converted["_UIPadding12"].Parent = Converted["_List"]

Converted["_UIStroke6"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke6"].Thickness = 1
Converted["_UIStroke6"].Parent = Converted["_List"]

Converted["_UIGradient6"].Color = QBH.Palette.GoldMetal
Converted["_UIGradient6"].Rotation = -44
Converted["_UIGradient6"].Parent = Converted["_UIStroke6"]

Converted["_AddCustomModule1"].Font = Enum.Font.Gotham
Converted["_AddCustomModule1"].Text = "+"
Converted["_AddCustomModule1"].TextColor3 = QBH.Palette.Gold
Converted["_AddCustomModule1"].TextScaled = true
Converted["_AddCustomModule1"].TextSize = 14
Converted["_AddCustomModule1"].TextWrapped = true
Converted["_AddCustomModule1"].AnchorPoint = Vector2.new(1, 0.5)
Converted["_AddCustomModule1"].BackgroundColor3 = QBH.Palette.Graphite3
Converted["_AddCustomModule1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_AddCustomModule1"].BorderSizePixel = 0
Converted["_AddCustomModule1"].Position = UDim2.new(1, -4, 0.5, 0)
Converted["_AddCustomModule1"].Size = UDim2.new(0, 36, 0, 36)
Converted["_AddCustomModule1"].Visible = false
Converted["_AddCustomModule1"].Name = "AddCustomModule"
Converted["_AddCustomModule1"].Parent = Converted["_List"]

Converted["_UICorner20"].Parent = Converted["_AddCustomModule1"]

Converted["_UIPadding13"].PaddingLeft = UDim.new(0, 1)
Converted["_UIPadding13"].Parent = Converted["_AddCustomModule1"]

Converted["_UIStroke7"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke7"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke7"].Parent = Converted["_AddCustomModule1"]

Converted["_themedColor4"].Value = "secondaryColor"
Converted["_themedColor4"].Name = "themedColor"
Converted["_themedColor4"].Parent = Converted["_UIStroke7"]

Converted["_themedColor5"].Value = "primaryColor"
Converted["_themedColor5"].Name = "themedColor"
Converted["_themedColor5"].Parent = Converted["_AddCustomModule1"]

Converted["_themedColor6"].Value = "primaryColor"
Converted["_themedColor6"].Name = "themedColor"
Converted["_themedColor6"].Parent = Converted["_List"]

-- [QBH v2] Indicador dorado de la pestana activa (la Parte 7 lo mueve bajo la pestana seleccionada)
Converted["_NavIndicator"].BackgroundColor3 = QBH.Palette.Gold
Converted["_NavIndicator"].BorderSizePixel = 0
Converted["_NavIndicator"].AnchorPoint = Vector2.new(0, 1)
Converted["_NavIndicator"].Position = UDim2.new(0, 6, 1, -2)
Converted["_NavIndicator"].Size = UDim2.new(0, 0, 0, 2)
Converted["_NavIndicator"].ZIndex = 5
Converted["_NavIndicator"].Visible = false
Converted["_NavIndicator"].Name = "NavIndicator"
Converted["_NavIndicator"].Parent = Converted["_List"]

Converted["_NavIndicatorCorner"].CornerRadius = UDim.new(1, 0)
Converted["_NavIndicatorCorner"].Parent = Converted["_NavIndicator"]

Converted["_UIScale3"].Parent = Converted["_Menu"]

Converted["_Stub"].BackgroundColor3 = QBH.Palette.Graphite
Converted["_Stub"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Stub"].BorderSizePixel = 0
Converted["_Stub"].Position = UDim2.new(0, 0, 0.214000002, 0)
Converted["_Stub"].Size = UDim2.new(0.0340136066, 0, 0.055970151, 0)
Converted["_Stub"].ZIndex = -9999
Converted["_Stub"].Visible = false
Converted["_Stub"].Name = "Stub"
Converted["_Stub"].Parent = Converted["_Menu"]

Converted["_themedColor7"].Value = "primaryColor"
Converted["_themedColor7"].Name = "themedColor"
Converted["_themedColor7"].Parent = Converted["_Stub"]

Converted["_Stub1"].AnchorPoint = Vector2.new(1, 1)
Converted["_Stub1"].BackgroundColor3 = QBH.Palette.Graphite
Converted["_Stub1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Stub1"].BorderSizePixel = 0
Converted["_Stub1"].Position = UDim2.new(0.315192729, 0, 1, 0)
Converted["_Stub1"].Size = UDim2.new(0.0453514755, 0, 0.074626863, 0)
Converted["_Stub1"].ZIndex = -9999
Converted["_Stub1"].Visible = false
Converted["_Stub1"].Name = "Stub"
Converted["_Stub1"].Parent = Converted["_Menu"]

Converted["_themedColor8"].Value = "primaryColor"
Converted["_themedColor8"].Name = "themedColor"
Converted["_themedColor8"].Parent = Converted["_Stub1"]

Converted["_Toggle"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Toggle"].BackgroundTransparency = 1
Converted["_Toggle"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Toggle"].BorderSizePixel = 0
Converted["_Toggle"].Size = UDim2.new(1, 0, 0, 35)
Converted["_Toggle"].Visible = false
Converted["_Toggle"].Name = "Toggle"
Converted["_Toggle"].Parent = Converted["_QBH"]

Converted["_TextLabel8"].Font = Enum.Font.Unknown
Converted["_TextLabel8"].Text = "Toggle"
Converted["_TextLabel8"].TextColor3 = QBH.Palette.Text
Converted["_TextLabel8"].TextScaled = true
Converted["_TextLabel8"].TextSize = 14
Converted["_TextLabel8"].TextWrapped = true
Converted["_TextLabel8"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel8"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel8"].BackgroundTransparency = 1
Converted["_TextLabel8"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel8"].BorderSizePixel = 0
Converted["_TextLabel8"].Size = UDim2.new(0.699999988, 0, 0, 25)
Converted["_TextLabel8"].Parent = Converted["_Toggle"]

Converted["_UIListLayout5"].Padding = UDim.new(0, 25)
Converted["_UIListLayout5"].FillDirection = Enum.FillDirection.Horizontal
Converted["_UIListLayout5"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout5"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout5"].VerticalAlignment = Enum.VerticalAlignment.Center
Converted["_UIListLayout5"].Parent = Converted["_Toggle"]

Converted["_Frame2"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Frame2"].BackgroundTransparency = 1
Converted["_Frame2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Frame2"].BorderSizePixel = 0
Converted["_Frame2"].Size = UDim2.new(0.200000003, 0, 1, 0)
Converted["_Frame2"].Parent = Converted["_Toggle"]

Converted["_Frame3"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Frame3"].BackgroundColor3 = QBH.Palette.Graphite3
Converted["_Frame3"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Frame3"].BorderSizePixel = 0
Converted["_Frame3"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_Frame3"].Size = UDim2.new(0, 89, 1, 0)
Converted["_Frame3"].Parent = Converted["_Frame2"]

Converted["_UICorner21"].CornerRadius = UDim.new(1, 0)
Converted["_UICorner21"].Parent = Converted["_Frame3"]

Converted["_Toggler"].Font = Enum.Font.SourceSans
Converted["_Toggler"].Text = ""
Converted["_Toggler"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Toggler"].TextSize = 14
Converted["_Toggler"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Toggler"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Toggler"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Toggler"].BorderSizePixel = 0
Converted["_Toggler"].Position = UDim2.new(0.300000012, 0, 0.5, 0)
Converted["_Toggler"].Size = UDim2.new(0.449438214, 0, 0.800000012, 0)
Converted["_Toggler"].Name = "Toggler"
Converted["_Toggler"].Parent = Converted["_Frame3"]

Converted["_UICorner22"].CornerRadius = UDim.new(1, 0)
Converted["_UICorner22"].Parent = Converted["_Toggler"]

Converted["_ImageLabel1"].Image = "rbxassetid://10002373478"
Converted["_ImageLabel1"].ImageColor3 = Color3.fromRGB(255, 0, 4.000000236555934)
-- Converted["_ImageLabel1"].ImageContent = Content{SourceType=Uri, Uri=rbxassetid://10002373478}
Converted["_ImageLabel1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ImageLabel1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ImageLabel1"].BackgroundTransparency = 1
Converted["_ImageLabel1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ImageLabel1"].BorderSizePixel = 0
Converted["_ImageLabel1"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_ImageLabel1"].Size = UDim2.new(0, 20, 0, 20)
Converted["_ImageLabel1"].Parent = Converted["_Toggler"]

Converted["_UIPadding14"].PaddingRight = UDim.new(0.0700000003, 0)
Converted["_UIPadding14"].Parent = Converted["_Toggle"]

Converted["_Modules"].Name = "Modules"
Converted["_Modules"].Parent = Converted["_QBH"]

Converted["_NotificationSample"].AnchorPoint = Vector2.new(0.5, 0)
Converted["_NotificationSample"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_NotificationSample"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_NotificationSample"].BorderSizePixel = 0
Converted["_NotificationSample"].ClipsDescendants = true
Converted["_NotificationSample"].Position = UDim2.new(0.5, 0, 0, 10)
Converted["_NotificationSample"].Size = UDim2.new(0, 400, 0, 50)
Converted["_NotificationSample"].Visible = false
Converted["_NotificationSample"].ZIndex = 5
Converted["_NotificationSample"].Name = "NotificationSample"
Converted["_NotificationSample"].Parent = Converted["_QBH"]

Converted["_UICorner23"].CornerRadius = UDim.new(0, 10)
Converted["_UICorner23"].Parent = Converted["_NotificationSample"]

Converted["_UIStroke8"].Color = QBH.Palette.Gold
Converted["_UIStroke8"].Thickness = 1.5
Converted["_UIStroke8"].Parent = Converted["_NotificationSample"]

Converted["_UIGradient7"].Color = QBH.Palette.DarkSeq
Converted["_UIGradient7"].Parent = Converted["_NotificationSample"]

Converted["_ImageLabel2"].Image = "rbxassetid://11780939099"
-- Converted["_ImageLabel2"].ImageContent = Content{SourceType=Uri, Uri=rbxassetid://11780939099}
Converted["_ImageLabel2"].ScaleType = Enum.ScaleType.Fit
Converted["_ImageLabel2"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ImageLabel2"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ImageLabel2"].BackgroundTransparency = 1
Converted["_ImageLabel2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ImageLabel2"].BorderSizePixel = 0
Converted["_ImageLabel2"].Position = UDim2.new(0.100000001, 0, 0.5, 0)
Converted["_ImageLabel2"].Size = UDim2.new(0.0799999982, 0, 0.639999986, 0)
Converted["_ImageLabel2"].Parent = Converted["_NotificationSample"]

Converted["_TextLabel9"].Font = Enum.Font.Gotham
Converted["_TextLabel9"].TextColor3 = QBH.Palette.Text
Converted["_TextLabel9"].TextScaled = true
Converted["_TextLabel9"].TextSize = 14
Converted["_TextLabel9"].TextWrapped = true
Converted["_TextLabel9"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel9"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel9"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel9"].BackgroundTransparency = 1
Converted["_TextLabel9"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel9"].BorderSizePixel = 0
Converted["_TextLabel9"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel9"].Size = UDim2.new(0.600000024, 0, 0.600000024, 0)
Converted["_TextLabel9"].Parent = Converted["_NotificationSample"]

Converted["_UITextSizeConstraint"].MaxTextSize = 30
Converted["_UITextSizeConstraint"].Parent = Converted["_TextLabel9"]

Converted["_Close"].Image = "rbxassetid://10002373478"
-- Converted["_Close"].ImageContent = Content{SourceType=Uri, Uri=rbxassetid://10002373478}
Converted["_Close"].ScaleType = Enum.ScaleType.Fit
Converted["_Close"].Active = false
Converted["_Close"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Close"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Close"].BackgroundTransparency = 1
Converted["_Close"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Close"].BorderSizePixel = 0
Converted["_Close"].Position = UDim2.new(0.899999976, 0, 0.5, 0)
Converted["_Close"].Selectable = false
Converted["_Close"].Size = UDim2.new(0.0799999982, 0, 0.639999986, 0)
Converted["_Close"].Name = "Close"
Converted["_Close"].Parent = Converted["_NotificationSample"]

Converted["_UICorner24"].Parent = Converted["_Close"]

Converted["_UIStroke9"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke9"].Parent = Converted["_Close"]

Converted["_UIScale4"].Scale = 0.800000011920929
Converted["_UIScale4"].Parent = Converted["_NotificationSample"]

Converted["_themedColor9"].Value = "backgroundColorCSQ"
Converted["_themedColor9"].Name = "themedColor"
Converted["_themedColor9"].Parent = Converted["_NotificationSample"]

Converted["_Dialog"].AnchorPoint = Vector2.new(0.5, 1)
Converted["_Dialog"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Dialog"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Dialog"].BorderSizePixel = 0
Converted["_Dialog"].Position = UDim2.new(0.499000013, 0, 0.984000027, 0)
Converted["_Dialog"].Size = UDim2.new(0, 313, 0, 147)
Converted["_Dialog"].Visible = false
Converted["_Dialog"].ZIndex = 5
Converted["_Dialog"].Name = "Dialog"
Converted["_Dialog"].Parent = Converted["_QBH"]

Converted["_UICorner25"].Parent = Converted["_Dialog"]

Converted["_UIGradient8"].Color = QBH.Palette.DarkSeq
Converted["_UIGradient8"].Rotation = -133
Converted["_UIGradient8"].Parent = Converted["_Dialog"]

Converted["_UIPadding15"].PaddingBottom = UDim.new(0, 15)
Converted["_UIPadding15"].PaddingLeft = UDim.new(0, 15)
Converted["_UIPadding15"].PaddingRight = UDim.new(0, 15)
Converted["_UIPadding15"].PaddingTop = UDim.new(0, 15)
Converted["_UIPadding15"].Parent = Converted["_Dialog"]

Converted["_UIStroke10"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke10"].Thickness = 1.5
Converted["_UIStroke10"].Parent = Converted["_Dialog"]

Converted["_UIGradient9"].Color = QBH.Palette.GoldMetal
Converted["_UIGradient9"].Rotation = -107
Converted["_UIGradient9"].Parent = Converted["_UIStroke10"]

Converted["_DialogTitle"].Font = Enum.Font.Unknown
Converted["_DialogTitle"].TextColor3 = QBH.Palette.Text
Converted["_DialogTitle"].TextScaled = true
Converted["_DialogTitle"].TextSize = 14
Converted["_DialogTitle"].TextWrapped = true
Converted["_DialogTitle"].TextXAlignment = Enum.TextXAlignment.Right
Converted["_DialogTitle"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_DialogTitle"].BackgroundTransparency = 1
Converted["_DialogTitle"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_DialogTitle"].BorderSizePixel = 0
Converted["_DialogTitle"].Size = UDim2.new(0.997416437, 0, 0.16459392, 0)
Converted["_DialogTitle"].Name = "DialogTitle"
Converted["_DialogTitle"].Parent = Converted["_Dialog"]

Converted["_UIListLayout6"].Padding = UDim.new(0, 3)
Converted["_UIListLayout6"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout6"].Parent = Converted["_Dialog"]

Converted["_DialogDesc"].Font = Enum.Font.Unknown
Converted["_DialogDesc"].TextColor3 = QBH.Palette.Text
Converted["_DialogDesc"].TextScaled = true
Converted["_DialogDesc"].TextSize = 14
Converted["_DialogDesc"].TextWrapped = true
Converted["_DialogDesc"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_DialogDesc"].TextYAlignment = Enum.TextYAlignment.Top
Converted["_DialogDesc"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_DialogDesc"].BackgroundTransparency = 1
Converted["_DialogDesc"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_DialogDesc"].BorderSizePixel = 0
Converted["_DialogDesc"].Position = UDim2.new(0, 0, 0.187079012, 0)
Converted["_DialogDesc"].Size = UDim2.new(0.997416437, 0, 0.604575336, 0)
Converted["_DialogDesc"].Name = "DialogDesc"
Converted["_DialogDesc"].Parent = Converted["_Dialog"]

Converted["_UITextSizeConstraint1"].MaxTextSize = 20
Converted["_UITextSizeConstraint1"].MinTextSize = 5
Converted["_UITextSizeConstraint1"].Parent = Converted["_DialogDesc"]

Converted["_Options"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Options"].BackgroundTransparency = 1
Converted["_Options"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Options"].BorderSizePixel = 0
Converted["_Options"].Position = UDim2.new(0, 0, 0.82045126, 0)
Converted["_Options"].Size = UDim2.new(0.997436285, 0, 0.241758227, 0)
Converted["_Options"].Name = "Options"
Converted["_Options"].Parent = Converted["_Dialog"]

Converted["_UIListLayout7"].Padding = UDim.new(0, 10)
Converted["_UIListLayout7"].FillDirection = Enum.FillDirection.Horizontal
Converted["_UIListLayout7"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout7"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout7"].Parent = Converted["_Options"]

Converted["_OptionPlaceholder"].Font = Enum.Font.GothamBold
Converted["_OptionPlaceholder"].RichText = true
Converted["_OptionPlaceholder"].Text = "aaaaaaaaaaa"
Converted["_OptionPlaceholder"].TextColor3 = QBH.Palette.Text
Converted["_OptionPlaceholder"].TextScaled = true
Converted["_OptionPlaceholder"].TextSize = 100
Converted["_OptionPlaceholder"].TextWrapped = true
Converted["_OptionPlaceholder"].BackgroundColor3 = QBH.Palette.Graphite2
Converted["_OptionPlaceholder"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_OptionPlaceholder"].BorderSizePixel = 0
Converted["_OptionPlaceholder"].Size = UDim2.new(0.532000005, -5, 1.00899994, 0)
Converted["_OptionPlaceholder"].Visible = false
Converted["_OptionPlaceholder"].Name = "OptionPlaceholder"
Converted["_OptionPlaceholder"].Parent = Converted["_Options"]

Converted["_UIPadding16"].PaddingBottom = UDim.new(0, 1)
Converted["_UIPadding16"].PaddingLeft = UDim.new(0, 15)
Converted["_UIPadding16"].PaddingRight = UDim.new(0, 15)
Converted["_UIPadding16"].PaddingTop = UDim.new(0, 1)
Converted["_UIPadding16"].Parent = Converted["_OptionPlaceholder"]

Converted["_UICorner26"].Parent = Converted["_OptionPlaceholder"]

Converted["_UIStroke11"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke11"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke11"].Thickness = 1.5
Converted["_UIStroke11"].Parent = Converted["_OptionPlaceholder"]

Converted["_UIGradient10"].Color = QBH.Palette.GoldMetal
Converted["_UIGradient10"].Rotation = -107
Converted["_UIGradient10"].Parent = Converted["_UIStroke11"]

Converted["_themedColor10"].Value = "primaryColor"
Converted["_themedColor10"].Name = "themedColor"
Converted["_themedColor10"].Parent = Converted["_OptionPlaceholder"]

Converted["_OnSelect"].Name = "OnSelect"
Converted["_OnSelect"].Parent = Converted["_Dialog"]

Converted["_UIScale5"].Parent = Converted["_Dialog"]

Converted["_themedColor11"].Value = "backgroundColorCSQ"
Converted["_themedColor11"].Name = "themedColor"
Converted["_themedColor11"].Parent = Converted["_Dialog"]

Converted["_Range"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Range"].BackgroundTransparency = 1
Converted["_Range"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Range"].BorderSizePixel = 0
Converted["_Range"].Size = UDim2.new(1, 0, 0, 35)
Converted["_Range"].Visible = false
Converted["_Range"].Name = "Range"
Converted["_Range"].Parent = Converted["_QBH"]

Converted["_TextLabel10"].Font = Enum.Font.Unknown
Converted["_TextLabel10"].Text = "something something idk lol"
Converted["_TextLabel10"].TextColor3 = QBH.Palette.Text
Converted["_TextLabel10"].TextScaled = true
Converted["_TextLabel10"].TextSize = 58
Converted["_TextLabel10"].TextWrapped = true
Converted["_TextLabel10"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel10"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel10"].BackgroundTransparency = 1
Converted["_TextLabel10"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel10"].BorderSizePixel = 0
Converted["_TextLabel10"].Position = UDim2.new(-0.0633024424, 0, 0.685714304, 0)
Converted["_TextLabel10"].Size = UDim2.new(0, 125, 0, 25)
Converted["_TextLabel10"].Parent = Converted["_Range"]

Converted["_UIListLayout8"].HorizontalFlex = Enum.UIFlexAlignment.Fill
Converted["_UIListLayout8"].Padding = UDim.new(0, 15)
Converted["_UIListLayout8"].VerticalFlex = Enum.UIFlexAlignment.SpaceAround
Converted["_UIListLayout8"].FillDirection = Enum.FillDirection.Horizontal
Converted["_UIListLayout8"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout8"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout8"].VerticalAlignment = Enum.VerticalAlignment.Center
Converted["_UIListLayout8"].Parent = Converted["_Range"]

Converted["_UIPadding17"].Parent = Converted["_Range"]

Converted["_Frame4"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Frame4"].BackgroundTransparency = 1
Converted["_Frame4"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Frame4"].BorderSizePixel = 0
Converted["_Frame4"].Size = UDim2.new(0.400000006, 0, 1, 0)
Converted["_Frame4"].Parent = Converted["_Range"]

Converted["_UIPadding18"].PaddingBottom = UDim.new(0, 7)
Converted["_UIPadding18"].PaddingLeft = UDim.new(0, 7)
Converted["_UIPadding18"].PaddingRight = UDim.new(0, 7)
Converted["_UIPadding18"].PaddingTop = UDim.new(0, 7)
Converted["_UIPadding18"].Parent = Converted["_Frame4"]

Converted["_UICorner27"].Parent = Converted["_Frame4"]

Converted["_Track"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_Track"].BackgroundColor3 = QBH.Palette.Graphite
Converted["_Track"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Track"].BorderSizePixel = 0
Converted["_Track"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_Track"].Size = UDim2.new(1, 0, 1.20000005, 0)
Converted["_Track"].Name = "Track"
Converted["_Track"].Parent = Converted["_Frame4"]

Converted["_UICorner28"].CornerRadius = UDim.new(0, 6)
Converted["_UICorner28"].Parent = Converted["_Track"]

Converted["_Ball"].Font = Enum.Font.SourceSans
Converted["_Ball"].Text = ""
Converted["_Ball"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Ball"].TextSize = 14
Converted["_Ball"].AnchorPoint = Vector2.new(0, 0.5)
Converted["_Ball"].BackgroundColor3 = QBH.Palette.Gold
Converted["_Ball"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Ball"].BorderSizePixel = 0
Converted["_Ball"].Interactable = false
Converted["_Ball"].Position = UDim2.new(1.32920917e-07, 0, 0.5, 0)
Converted["_Ball"].Size = UDim2.new(0.0599999987, 0, 1, 0)
Converted["_Ball"].Name = "Ball"
Converted["_Ball"].Parent = Converted["_Track"]

Converted["_BallProgress"].Font = Enum.Font.GothamBold
Converted["_BallProgress"].Text = "0"
Converted["_BallProgress"].TextColor3 = QBH.Palette.Black
Converted["_BallProgress"].TextScaled = true
Converted["_BallProgress"].TextSize = 14
Converted["_BallProgress"].TextTransparency = 1
Converted["_BallProgress"].TextWrapped = true
Converted["_BallProgress"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_BallProgress"].BackgroundTransparency = 1
Converted["_BallProgress"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_BallProgress"].BorderSizePixel = 0
Converted["_BallProgress"].Size = UDim2.new(1, 0, 1, 0)
Converted["_BallProgress"].Name = "BallProgress"
Converted["_BallProgress"].Parent = Converted["_Ball"]

Converted["_UIPadding19"].PaddingBottom = UDim.new(0, 2)
Converted["_UIPadding19"].PaddingTop = UDim.new(0, 1)
Converted["_UIPadding19"].Parent = Converted["_Ball"]

Converted["_themedColor12"].Value = "accentColor"
Converted["_themedColor12"].Name = "themedColor"
Converted["_themedColor12"].Parent = Converted["_Ball"]

Converted["_UICorner29"].CornerRadius = UDim.new(1, 0)
Converted["_UICorner29"].Parent = Converted["_Ball"]

Converted["_UIPadding20"].PaddingBottom = UDim.new(0, 6)
Converted["_UIPadding20"].PaddingLeft = UDim.new(0, 6)
Converted["_UIPadding20"].PaddingRight = UDim.new(0, 6)
Converted["_UIPadding20"].PaddingTop = UDim.new(0, 6)
Converted["_UIPadding20"].Parent = Converted["_Track"]

Converted["_TrackProgress"].Font = Enum.Font.GothamBold
Converted["_TrackProgress"].Text = "0"
Converted["_TrackProgress"].TextColor3 = QBH.Palette.Text
Converted["_TrackProgress"].TextScaled = true
Converted["_TrackProgress"].TextSize = 14
Converted["_TrackProgress"].TextTransparency = 1
Converted["_TrackProgress"].TextWrapped = true
Converted["_TrackProgress"].TextXAlignment = Enum.TextXAlignment.Right
Converted["_TrackProgress"].AnchorPoint = Vector2.new(1, 0.5)
Converted["_TrackProgress"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TrackProgress"].BackgroundTransparency = 1
Converted["_TrackProgress"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TrackProgress"].BorderSizePixel = 0
Converted["_TrackProgress"].Position = UDim2.new(1, 0, 0.5, 0)
Converted["_TrackProgress"].Size = UDim2.new(0, 35, 1, 0)
Converted["_TrackProgress"].Name = "TrackProgress"
Converted["_TrackProgress"].Parent = Converted["_Track"]

Converted["_themedColor13"].Value = "primaryColor"
Converted["_themedColor13"].Name = "themedColor"
Converted["_themedColor13"].Parent = Converted["_Track"]

Converted["_UISizeConstraint"].Parent = Converted["_Frame4"]

Converted["_FloatingButtonSetting"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_FloatingButtonSetting"].BackgroundColor3 = QBH.Palette.Black
Converted["_FloatingButtonSetting"].BackgroundTransparency = 0.5
Converted["_FloatingButtonSetting"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_FloatingButtonSetting"].BorderSizePixel = 0
Converted["_FloatingButtonSetting"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_FloatingButtonSetting"].Size = UDim2.new(1, 0, 1, 0)
Converted["_FloatingButtonSetting"].Visible = false
Converted["_FloatingButtonSetting"].ZIndex = 10
Converted["_FloatingButtonSetting"].Name = "FloatingButtonSetting"
Converted["_FloatingButtonSetting"].Parent = Converted["_QBH"]

Converted["_ControlBarContainer"].AnchorPoint = Vector2.new(0.5, 1)
Converted["_ControlBarContainer"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ControlBarContainer"].BackgroundTransparency = 1
Converted["_ControlBarContainer"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ControlBarContainer"].BorderSizePixel = 0
Converted["_ControlBarContainer"].Position = UDim2.new(0.5, 0, 1, -50)
Converted["_ControlBarContainer"].Size = UDim2.new(1, 0, 0, 40)
Converted["_ControlBarContainer"].Name = "ControlBarContainer"
Converted["_ControlBarContainer"].Parent = Converted["_FloatingButtonSetting"]

Converted["_ControlBar"].AnchorPoint = Vector2.new(0.5, 1)
Converted["_ControlBar"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ControlBar"].BackgroundTransparency = 1
Converted["_ControlBar"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ControlBar"].BorderSizePixel = 0
Converted["_ControlBar"].Position = UDim2.new(0.5, 0, 1, -30)
Converted["_ControlBar"].Size = UDim2.new(1, 0, 0, 40)
Converted["_ControlBar"].Name = "ControlBar"
Converted["_ControlBar"].Parent = Converted["_ControlBarContainer"]

Converted["_UIListLayout9"].Padding = UDim.new(0, 5)
Converted["_UIListLayout9"].FillDirection = Enum.FillDirection.Horizontal
Converted["_UIListLayout9"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout9"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout9"].Parent = Converted["_ControlBar"]

Converted["_Visibility"].Font = Enum.Font.Gotham
Converted["_Visibility"].Text = "Toggle visibility"
Converted["_Visibility"].TextColor3 = QBH.Palette.Text
Converted["_Visibility"].TextScaled = true
Converted["_Visibility"].TextSize = 14
Converted["_Visibility"].TextWrapped = true
Converted["_Visibility"].BackgroundColor3 = QBH.Palette.Graphite3
Converted["_Visibility"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Visibility"].BorderSizePixel = 0
Converted["_Visibility"].Size = UDim2.new(0, 200, 1, 0)
Converted["_Visibility"].Name = "Visibility"
Converted["_Visibility"].Parent = Converted["_ControlBar"]
QBH.I18nMark(Converted["_Visibility"], "UI.Floating.ToggleVisibility") -- [QBH v3]

Converted["_UICorner30"].CornerRadius = UDim.new(0, 16)
Converted["_UICorner30"].Parent = Converted["_Visibility"]

Converted["_UIPadding21"].PaddingBottom = UDim.new(0, 7)
Converted["_UIPadding21"].PaddingLeft = UDim.new(0, 7)
Converted["_UIPadding21"].PaddingRight = UDim.new(0, 7)
Converted["_UIPadding21"].PaddingTop = UDim.new(0, 7)
Converted["_UIPadding21"].Parent = Converted["_Visibility"]

Converted["_Event"].Parent = Converted["_Visibility"]

Converted["_themedColor14"].Value = "primaryColor"
Converted["_themedColor14"].Name = "themedColor"
Converted["_themedColor14"].Parent = Converted["_Visibility"]

Converted["_Lock1"].Font = Enum.Font.Gotham
Converted["_Lock1"].Text = "Toggle lock"
Converted["_Lock1"].TextColor3 = QBH.Palette.Text
Converted["_Lock1"].TextScaled = true
Converted["_Lock1"].TextSize = 14
Converted["_Lock1"].TextWrapped = true
Converted["_Lock1"].BackgroundColor3 = QBH.Palette.Graphite3
Converted["_Lock1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Lock1"].BorderSizePixel = 0
Converted["_Lock1"].Size = UDim2.new(0, 200, 1, 0)
Converted["_Lock1"].Name = "Lock"
Converted["_Lock1"].Parent = Converted["_ControlBar"]
QBH.I18nMark(Converted["_Lock1"], "UI.Floating.ToggleLock") -- [QBH v3]

Converted["_UICorner31"].CornerRadius = UDim.new(0, 16)
Converted["_UICorner31"].Parent = Converted["_Lock1"]

Converted["_UIPadding22"].PaddingBottom = UDim.new(0, 7)
Converted["_UIPadding22"].PaddingLeft = UDim.new(0, 7)
Converted["_UIPadding22"].PaddingRight = UDim.new(0, 7)
Converted["_UIPadding22"].PaddingTop = UDim.new(0, 7)
Converted["_UIPadding22"].Parent = Converted["_Lock1"]

Converted["_Event1"].Parent = Converted["_Lock1"]

Converted["_themedColor15"].Value = "primaryColor"
Converted["_themedColor15"].Name = "themedColor"
Converted["_themedColor15"].Parent = Converted["_Lock1"]

Converted["_Exit"].Font = Enum.Font.GothamBold
Converted["_Exit"].Text = "X"
Converted["_Exit"].TextColor3 = QBH.Palette.Text
Converted["_Exit"].TextScaled = true
Converted["_Exit"].TextSize = 14
Converted["_Exit"].TextWrapped = true
Converted["_Exit"].BackgroundColor3 = Color3.fromRGB(46.000001057982445, 0, 0)
Converted["_Exit"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Exit"].BorderSizePixel = 0
Converted["_Exit"].Size = UDim2.new(1, 0, 1, 0)
Converted["_Exit"].Name = "Exit"
Converted["_Exit"].Parent = Converted["_ControlBar"]

Converted["_UICorner32"].CornerRadius = UDim.new(0, 16)
Converted["_UICorner32"].Parent = Converted["_Exit"]

Converted["_UIPadding23"].PaddingBottom = UDim.new(0, 7)
Converted["_UIPadding23"].PaddingLeft = UDim.new(0, 7)
Converted["_UIPadding23"].PaddingRight = UDim.new(0, 7)
Converted["_UIPadding23"].PaddingTop = UDim.new(0, 7)
Converted["_UIPadding23"].Parent = Converted["_Exit"]

Converted["_UIAspectRatioConstraint"].Parent = Converted["_Exit"]

Converted["_themedColor16"].Value = "secondaryColor"
Converted["_themedColor16"].Name = "themedColor"
Converted["_themedColor16"].Parent = Converted["_Exit"]

Converted["_UIListLayout10"].Padding = UDim.new(0, 5)
Converted["_UIListLayout10"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout10"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout10"].Parent = Converted["_ControlBarContainer"]

Converted["_Tip"].Font = Enum.Font.GothamBold
Converted["_Tip"].Text = "Drag the button around to resize!"
Converted["_Tip"].TextColor3 = QBH.Palette.Text
Converted["_Tip"].TextScaled = true
Converted["_Tip"].TextSize = 14
Converted["_Tip"].TextWrapped = true
Converted["_Tip"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Tip"].BackgroundTransparency = 1
Converted["_Tip"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Tip"].BorderSizePixel = 0
Converted["_Tip"].Size = UDim2.new(1, 0, 0, 10)
Converted["_Tip"].Name = "Tip"
Converted["_Tip"].Parent = Converted["_ControlBarContainer"]
QBH.I18nMark(Converted["_Tip"], "UI.Floating.ResizeTip") -- [QBH v3]

Converted["_UIStroke12"].Parent = Converted["_Tip"]

Converted["_UIScale6"].Parent = Converted["_ControlBarContainer"]

Converted["_FloatingButtons"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_FloatingButtons"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_FloatingButtons"].BackgroundTransparency = 1
Converted["_FloatingButtons"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_FloatingButtons"].BorderSizePixel = 0
Converted["_FloatingButtons"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_FloatingButtons"].Size = UDim2.new(1, 0, 1, 0)
Converted["_FloatingButtons"].ZIndex = 3
Converted["_FloatingButtons"].Name = "FloatingButtons"
Converted["_FloatingButtons"].Parent = Converted["_FloatingButtonSetting"]

Converted["_FloatingButtons1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_FloatingButtons1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_FloatingButtons1"].BackgroundTransparency = 1
Converted["_FloatingButtons1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_FloatingButtons1"].BorderSizePixel = 0
Converted["_FloatingButtons1"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_FloatingButtons1"].Size = UDim2.new(1, 0, 1, 0)
Converted["_FloatingButtons1"].ZIndex = 3
Converted["_FloatingButtons1"].Name = "FloatingButtons"
Converted["_FloatingButtons1"].Parent = Converted["_QBH"]

-- ============================================================
-- [QBH ENGINE] Modulos internos conservados del original (ya no son ModuleScripts; son funciones locales)
--   DraggableObject  : arrastre con mouse/tactil (lo usan los botones flotantes de modulos, el menu y la esfera)
--   ClickAndHold     : deteccion de pulsacion larga (ajustes de botones flotantes)
--   (El modulo SBT/Spring original se elimino: era codigo muerto; la ventana usa su propio resorte en la Parte 9)
-- ============================================================

local DraggableObject = (function()
			local function a(b,c)local d=c.AbsoluteSize;local e=c.AbsolutePosition;local f=b.X.Scale*d.X+b.X.Offset;local g=b.Y.Scale*d.Y+b.Y.Offset;local h=math.clamp(f,0,d.X)local i=math.clamp(g,0,d.Y)local j=UDim2.new(b.X.Scale,h-b.X.Scale*d.X,b.Y.Scale,i-b.Y.Scale*d.Y)return j end;local k=UDim2.new;local l=game:GetService("UserInputService")local m=game:GetService("TweenService")local n={}n.__index=n;function n.new(o,p,q,r)local self={}self.Object=o;self.ToMove=p;self.Smooth=q;self.CallbackOnly=r;self.CanBeDragged=false;self.DragStarted=nil;self.DragEnded=nil;self.Dragged=nil;self.Dragging=false;self.LastPosition=nil;self.Velocity=Vector2.new(0,0)setmetatable(self,n)return self end;function n:Enable()self.CanBeDragged=true;local s=self.Object;local t=self.ToMove;local u=nil;local v=nil;local w=nil;local x=false;local function y(z)local A=z.Position-v;local B=UDim2.new(w.X.Scale,w.X.Offset+A.X,w.Y.Scale,w.Y.Offset+A.Y)if self.CallbackOnly then else B=a(B,self.Object:FindFirstAncestorWhichIsA("ScreenGui"))if(self.Smooth==nil or self.Smooth==true)and self.Smooth~=false then m:Create(t and t or s,TweenInfo.new(0.5,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out),{Position=B}):Play()else local C=t and t or s;C.Position=B end end;return B end;self.InputBegan=s.InputBegan:Connect(function(z)if z.UserInputType==Enum.UserInputType.MouseButton1 or z.UserInputType==Enum.UserInputType.Touch then x=true;local D;D=z.Changed:Connect(function()if z.UserInputState==Enum.UserInputState.End and(self.Dragging or x)then self.Dragging=false;D:Disconnect()if self.DragEnded and not x then self.DragEnded(self.Velocity)end;x=false end end)end end)self.InputChanged=s.InputChanged:Connect(function(z)if z.UserInputType==Enum.UserInputType.MouseMovement or z.UserInputType==Enum.UserInputType.Touch then u=z end end)self.InputChanged2=l.InputChanged:Connect(function(z)if s.Parent==nil then self:Disable()return end;if x then x=false;if self.DragStarted then self.DragStarted()end;self.Dragging=true;v=z.Position;if t then w=t.Position else w=s.Position end;self.LastPosition=z.Position end;if z==u and self.Dragging then local B=y(z)self.Velocity=z.Position-self.LastPosition;self.LastPosition=z.Position;if self.Dragged then self.Dragged(B)end end end)end;function n:Disable()self.CanBeDragged=false;self.InputBegan:Disconnect()self.InputChanged:Disconnect()self.InputChanged2:Disconnect()if self.Dragging then self.Dragging=false;if self.DragEnded then self.DragEnded(self.Velocity)end end end;return n	
end)()

-- [QBH v3] ClickAndHold reescrito en forma legible (mismo comportamiento: al mantener pulsado el boton durante
-- 'holdTime' segundos se dispara Holded; si el puntero se mueve mas de 10 px o se suelta, se cancela).
-- Mejora: sus 3 conexiones se registran en QBH.Track (se sueltan al cerrar el hub) y se liberan solas cuando el
-- boton se destruye; antes cada control flotante dejaba 3 conexiones vivas para siempre. :Destroy() es idempotente.
local ClickAndHold = (function()
	local UIS = game:GetService("UserInputService")
	local Hold = {}
	Hold.__index = Hold

	-- QBH.Track / QBH.Untrack se definen en la Parte 4; aqui solo se usan en tiempo de ejecucion (ya existen).
	local function track(conn)
		if QBH.Track then return QBH.Track(conn) end
		return conn
	end

	local function release(conn)
		if QBH.Untrack then
			QBH.Untrack(conn)
		else
			pcall(function() conn:Disconnect() end)
		end
	end

	local function distance(a, b)
		return math.sqrt((b.X - a.X) ^ 2 + (b.Y - a.Y) ^ 2)
	end

	function Hold.new(button, holdTime)
		local self = setmetatable({}, Hold)
		self.textButton = button
		self.holdTime = holdTime or 0.5
		self.holdTask = nil
		self.initialPosition = nil
		self.Holded = Instance.new("BindableEvent")
		self.Conns = {}
		self.Dead = false

		local function cancel()
			if self.holdTask then
				pcall(coroutine.close, self.holdTask)
				self.holdTask = nil
			end
		end

		table.insert(self.Conns, track(button.MouseButton1Down:Connect(function(x, y)
			self.initialPosition = Vector2.new(x, y)
			cancel()
			self.holdTask = task.spawn(function()
				task.wait(self.holdTime)
				if self.holdTask and not self.Dead then self.Holded:Fire() end
			end)
		end)))

		table.insert(self.Conns, track(UIS.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				if self.holdTask and self.initialPosition then
					if distance(self.initialPosition, input.Position) > 10 then cancel() end
				end
			end
		end)))

		table.insert(self.Conns, track(UIS.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				cancel()
				self.initialPosition = nil
			end
		end)))

		-- el boton se destruyo: se sueltan las conexiones (evita fugas con controles creados y destruidos muchas veces)
		table.insert(self.Conns, track(button.Destroying:Connect(function() self:Destroy() end)))
		return self
	end

	function Hold:Destroy()
		if self.Dead then return end
		self.Dead = true
		if self.holdTask then
			pcall(coroutine.close, self.holdTask)
			self.holdTask = nil
		end
		for _, conn in ipairs(self.Conns) do release(conn) end
		self.Conns = {}
		pcall(function() self.Holded:Destroy() end)
	end

	return Hold
end)()

-- ============================================================================
-- [QBH v2] PARTE 4: Servicios, Util, Logger, Performance Manager, Storage Manager (QueenBeeH + migracion), Config y Theme
-- Almacenamiento: PointSaveData/QueenBeeH/{Config, Modules/{Local,Imported,BuiltIn,Data}, Settings, Themes, Cache, Logs}
-- Migracion automatica y NO destructiva desde PointSaveData/YARHM_Custom (la carpeta vieja solo se lee).
-- [QBH v3] Carpetas nuevas: Profiles/{Export,Import}, Themes/{Custom,Export,Import}, Backups/{Export,Import}, Shortcuts,
--          Language/{Custom,Modules}, Diagnostics/Reports, MM2.  Registro de acciones (QBH.Actions), registro estructurado
--          del Logger, control de animaciones en el Performance Manager y autoprueba del almacenamiento.
-- ============================================================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local ts, https = TweenService, HttpService -- alias cortos usados por las partes siguientes

-- Conexiones y limpieza (Connection Manager) ----------------------------------
-- Toda conexion de larga vida se registra aqui: QBH.Destroy las desconecta todas. Con "group" se pueden soltar por grupo
-- (por ejemplo las de un modulo) sin esperar al cierre del hub.
QBH.Connections = {}
QBH.ConnGroups = {}
QBH.FlushHooks = {}

function QBH.Track(conn, group)
	if not conn then return conn end
	table.insert(QBH.Connections, conn)
	if group then
		local g = QBH.ConnGroups[group]
		if not g then
			g = {}
			QBH.ConnGroups[group] = g
		end
		table.insert(g, conn)
	end
	return conn
end

-- Desconecta una conexion registrada y la retira de las listas.
function QBH.Untrack(conn)
	if not conn then return end
	pcall(function() conn:Disconnect() end)
	for i = #QBH.Connections, 1, -1 do
		if QBH.Connections[i] == conn then
			table.remove(QBH.Connections, i)
			break
		end
	end
end

-- Desconecta todas las conexiones de un grupo.
function QBH.DisconnectGroup(group)
	local g = QBH.ConnGroups[group]
	if not g then return end
	QBH.ConnGroups[group] = nil
	for _, conn in ipairs(g) do QBH.Untrack(conn) end
end

local function debounce(delay, fn)
	local pending = false
	return function()
		if pending then return end
		pending = true
		task.delay(delay, function()
			pending = false
			fn()
		end)
	end
end

-- Util -----------------------------------------------------------------------
local Util = {}
QBH.Util = Util

function Util.round(num, decimals)
	return tonumber(string.format("%." .. (decimals or 0) .. "f", num))
end
local roundNumber = Util.round

function Util.lerp(a, b, t)
	return a + (b - a) * t
end
local lrp = Util.lerp

function Util.calculateWidth(n)
	if n <= 3 then
		return 30
	end
	return 30 + math.floor((n - 3) / 3) * 30
end
local calculateWidth = Util.calculateWidth

function Util.udim2Serializer(value)
	if typeof(value) == "UDim2" then
		return string.format("%g,%g,%g,%g", value.X.Scale, value.X.Offset, value.Y.Scale, value.Y.Offset)
	elseif typeof(value) == "string" then
		local xScale, xOffset, yScale, yOffset = string.match(value, "([^,]+),([^,]+),([^,]+),([^,]+)")
		assert(xScale and xOffset and yScale and yOffset, "Invalid UDim2 string format")
		return UDim2.new(tonumber(xScale), tonumber(xOffset), tonumber(yScale), tonumber(yOffset))
	end
end
local udim2Serializer = Util.udim2Serializer

local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

function Util.to_base64(data)
	local b = B64
	return ((data:gsub(".", function(x)
		local r, v = "", x:byte()
		for i = 8, 1, -1 do r = r .. (v % 2 ^ i - v % 2 ^ (i - 1) > 0 and "1" or "0") end
		return r
	end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
		if #x < 6 then return "" end
		local c = 0
		for i = 1, 6 do c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0) end
		return b:sub(c + 1, c + 1)
	end) .. ({ "", "==", "=" })[#data % 3 + 1])
end

function Util.from_base64(data)
	local b = B64
	data = string.gsub(data, "[^" .. b .. "=]", "")
	return (data:gsub(".", function(x)
		if x == "=" then return "" end
		local r, f = "", (b:find(x, 1, true) - 1)
		for i = 6, 1, -1 do r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0") end
		return r
	end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
		if #x ~= 8 then return "" end
		local c = 0
		for i = 1, 8 do c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0) end
		return string.char(c)
	end))
end

-- Serializacion JSON-segura (Color3, UDim2, Vector2, EnumItem, ColorSequence, tablas).
local function c255(n)
	return math.floor(n * 255 + 0.5)
end

function Util.encode(v, skip)
	local t = typeof(v)
	if t == "number" or t == "string" or t == "boolean" then
		return v
	elseif t == "Color3" then
		return {__type = "Color3", r = c255(v.R), g = c255(v.G), b = c255(v.B)}
	elseif t == "UDim2" then
		return {__type = "UDim2", xs = v.X.Scale, xo = v.X.Offset, ys = v.Y.Scale, yo = v.Y.Offset}
	elseif t == "Vector2" then
		return {__type = "Vector2", x = v.X, y = v.Y}
	elseif t == "EnumItem" then
		return {__type = "EnumItem", enumType = tostring(v.EnumType), name = v.Name}
	elseif t == "ColorSequence" then
		local kp = {}
		for _, k in ipairs(v.Keypoints) do
			table.insert(kp, {t = k.Time, v = {r = c255(k.Value.R), g = c255(k.Value.G), b = c255(k.Value.B)}})
		end
		return {__type = "ColorSequence", keypoints = kp}
	elseif t == "table" then
		local n, count = #v, 0
		for _ in pairs(v) do count = count + 1 end
		local out = {}
		if n > 0 and n == count then -- arreglo
			for i, val in ipairs(v) do out[i] = Util.encode(val, skip) end
		else
			for k, val in pairs(v) do
				if not (skip and skip[k]) then out[tostring(k)] = Util.encode(val, skip) end
			end
		end
		return out
	end
	error("Unsupported type: " .. t)
end

function Util.decode(v)
	if type(v) ~= "table" then return v end
	local ty = v.__type
	if ty == "Color3" then
		return Color3.fromRGB(v.r, v.g, v.b)
	elseif ty == "UDim2" then
		return UDim2.new(v.xs, v.xo, v.ys, v.yo)
	elseif ty == "Vector2" then
		return Vector2.new(v.x, v.y)
	elseif ty == "EnumItem" then
		local ok, e = pcall(function() return Enum[v.enumType][v.name] end)
		return ok and e or nil
	elseif ty == "ColorSequence" then
		local kps = {}
		for _, k in ipairs(v.keypoints) do
			table.insert(kps, ColorSequenceKeypoint.new(k.t, Color3.fromRGB(k.v.r, k.v.g, k.v.b)))
		end
		return ColorSequence.new(kps)
	end
	local out = {}
	for k, val in pairs(v) do out[k] = Util.decode(val) end
	return out
end

-- [QBH v3] Utilidades para Perfiles, Temas y Copias de seguridad ---------------------------------------------------
-- Copia profunda de datos (tablas, numeros, textos, booleanos). Los valores de otros tipos se copian tal cual.
function Util.deepCopy(v, depth)
	if type(v) ~= "table" then return v end
	depth = depth or 0
	if depth > 32 then return nil end
	local out = {}
	for k, val in pairs(v) do out[k] = Util.deepCopy(val, depth + 1) end
	return out
end

function Util.countKeys(t)
	local n = 0
	if type(t) == "table" then
		for _ in pairs(t) do n = n + 1 end
	end
	return n
end

-- Tamano legible: 512 B / 3.4 KB / 1.20 MB.
function Util.formatBytes(n)
	n = tonumber(n) or 0
	if n < 1024 then return string.format("%d B", n) end
	if n < 1048576 then return string.format("%.1f KB", n / 1024) end
	return string.format("%.2f MB", n / 1048576)
end

-- true si el valor es SOLO datos: textos, numeros finitos, booleanos y tablas con claves de texto o numero.
-- Rechaza funciones, hilos, instancias y tablas demasiado profundas. Los perfiles, temas y copias importados
-- se validan con esto antes de aplicarse: un archivo importado guarda configuracion, nunca codigo.
function Util.isPlainData(v, depth)
	depth = depth or 0
	if depth > 24 then return false end
	local t = type(v)
	if t == "string" or t == "boolean" then return true end
	if t == "number" then return v == v and v ~= math.huge and v ~= -math.huge end
	if t ~= "table" then return false end
	for k, val in pairs(v) do
		local tk = type(k)
		if tk ~= "string" and tk ~= "number" then return false end
		if not Util.isPlainData(val, depth + 1) then return false end
	end
	return true
end

-- Logger ---------------------------------------------------------------------
local Log = {Entries = QBH.LogBuffer, Pending = {}, Max = 200, Records = {}, Counter = 0}
QBH.Log = Log

local function pushLog(level, msg)
	msg = tostring(msg)
	local stamp = os.date("%Y-%m-%d %H:%M:%S")
	local line = string.format("[%s][%s] %s", stamp, level, msg)
	table.insert(Log.Entries, line)
	if #Log.Entries > Log.Max then table.remove(Log.Entries, 1) end
	if level ~= "INFO" then table.insert(Log.Pending, line) end
	-- [QBH v3] Registro estructurado para el Centro de Diagnostico: orden de aparicion, fecha, nivel, categoria y mensaje.
	-- La categoria es el texto antes de los primeros ": " (por ejemplo "MM2 delayed shoot: ..."); sin prefijo corto = "General".
	local category, text = msg:match("^([^:]+): (.*)$")
	if not category or #category > 40 then category, text = "General", msg end
	Log.Counter = Log.Counter + 1
	table.insert(Log.Records, {order = Log.Counter, time = stamp, level = level, category = category, message = text})
	if #Log.Records > Log.Max then table.remove(Log.Records, 1) end
end

function Log.info(msg) pushLog("INFO", msg) end
function Log.warn(msg) pushLog("WARN", msg) warn("[QBH] " .. tostring(msg)) end
function Log.error(msg) pushLog("ERROR", msg) warn("[QBH][ERROR] " .. tostring(msg)) end

-- Registros recientes, del mas nuevo al mas viejo. minLevel: "WARN" (avisos y errores) | "ERROR" | nil (todo).
function Log.Recent(limit, minLevel)
	limit = limit or 20
	local out = {}
	for i = #Log.Records, 1, -1 do
		local rec = Log.Records[i]
		local pass = minLevel == nil or (minLevel == "WARN" and rec.level ~= "INFO") or (minLevel == "ERROR" and rec.level == "ERROR")
		if pass then
			table.insert(out, rec)
			if #out >= limit then break end
		end
	end
	return out
end

-- Ejecuta fn protegido: los errores van al log y NUNCA tumban la UI.
function QBH.Safe(label, fn, ...)
	local ok, res = pcall(fn, ...)
	if not ok then Log.error(tostring(label) .. ": " .. tostring(res)) end
	return ok, res
end

-- [QBH v3] Registro de acciones ------------------------------------------------------------------------------------
-- UNA sola implementacion por funcion: el boton de la interfaz y el atajo de teclado ejecutan la misma accion
-- (QBH.Actions.Run). El sistema de atajos (Parte 5 nueva) lee esta lista para el editor.
--   def.Name     = texto o identificador de traduccion para mostrar          def.Category = agrupacion en el editor
--   def.Run      = funcion que ejecuta la accion                              def.Default  = {Key = "K", Ctrl = true} (opcional)
--   def.Hidden   = true para no mostrarla en el editor
QBH.Actions = {Items = {}, Order = {}}

function QBH.Actions.Register(id, def)
	assert(type(id) == "string" and id ~= "", "action id required")
	assert(type(def) == "table" and type(def.Run) == "function", "action '" .. tostring(id) .. "' needs a Run function")
	if not QBH.Actions.Items[id] then table.insert(QBH.Actions.Order, id) end
	def.Id = id
	QBH.Actions.Items[id] = def
	return def
end

function QBH.Actions.Unregister(id)
	if not QBH.Actions.Items[id] then return false end
	QBH.Actions.Items[id] = nil
	local i = table.find(QBH.Actions.Order, id)
	if i then table.remove(QBH.Actions.Order, i) end
	return true
end

function QBH.Actions.Get(id) return QBH.Actions.Items[id] end

-- Ejecuta la accion de forma protegida. Devuelve (ok, resultado).
function QBH.Actions.Run(id, ...)
	local def = QBH.Actions.Items[id]
	if not def then return false, "unknown action: " .. tostring(id) end
	return QBH.Safe("Action " .. tostring(id), def.Run, ...)
end

-- Lista ordenada de definiciones registradas.
function QBH.Actions.List()
	local out = {}
	for _, id in ipairs(QBH.Actions.Order) do
		local def = QBH.Actions.Items[id]
		if def then table.insert(out, def) end
	end
	return out
end

-- Performance Manager ----------------------------------------------------------
-- (1) Tareas por frame: como maximo UNA conexion por evento (Heartbeat / RenderStepped) y solo mientras haya tareas activas.
-- (2) Efectos de UI (ui = true) se suspenden solos cuando el panel esta cerrado: Perf.SetUiActive(false).
-- (3) Perf.Tween limita los tweens simultaneos y reemplaza el anterior sobre las mismas propiedades del mismo objeto.
-- (4) Cache de iconos en memoria y Perf.Clear() para liberar todo al destruir el hub.
-- (5) [QBH v3] Perf.Anim: velocidad global de animaciones (lenta / normal / rapida / desactivada) y categorias
--     independientes (tabs, window, buttons, effects). Perf.Tween las respeta; el codigo que use TweenService directo
--     debe consultar Perf.AnimAllowed(categoria) y Perf.AnimTime(segundos).
do
	local Perf = {Tasks = {}, Dispatch = {}, UiActive = true, UiListeners = {}, ActiveTweens = 0, MaxTweens = 8, Icons = {},
		Anim = {Mode = "normal", TimeScale = 1, Categories = {tabs = true, window = true, buttons = true, effects = true}}}
	-- [QBH v4.0.2] Los interruptores "Detener / Desactivar ..." de Apariencia (abrir/cerrar el Hub, arrastrarlo, borde del Hub, borde del boton
	-- minimizado, borde de los botones flotantes) YA NO tienen una categoria copiada aqui: cada animacion lee su interruptor directamente
	-- de QBH.Appearance en el momento de usarse, asi un interruptor nunca puede quedar "pegado" ni afectar a otra animacion.
	QBH.Perf = Perf
	local tweenOf = setmetatable({}, {__mode = "k"})

	local function compact(d)
		for i = #d.list, 1, -1 do
			if d.list[i].dead then table.remove(d.list, i) end
		end
	end

	local function refresh(eventName)
		local d = Perf.Dispatch[eventName]
		if not d then return end
		if not d.running then compact(d) end
		local active = 0
		for _, t in ipairs(d.list) do
			if not t.dead and not t.suspended then active = active + 1 end
		end
		if active > 0 and not d.conn then
			d.conn = RunService[eventName]:Connect(function(dt)
				d.running = true
				local list = d.list
				for i = 1, #list do
					local t = list[i]
					if not t.dead and not t.suspended then
						t.acc = t.acc + dt
						if t.acc >= t.interval then
							local elapsed = t.acc
							t.acc = 0
							local ok, err = pcall(t.fn, elapsed)
							if not ok then
								t.errors = t.errors + 1
								Log.error("Perf task '" .. t.name .. "': " .. tostring(err))
								if t.errors >= 3 then
									t.dead = true
									Log.warn("Perf task '" .. t.name .. "' disabled after repeated errors")
								end
							end
						end
					end
				end
				d.running = false
				refresh(eventName)
			end)
		elseif active == 0 and d.conn then
			d.conn:Disconnect()
			d.conn = nil
		end
	end

	-- opts: event = "Heartbeat" (por defecto) | "RenderStepped", interval = segundos entre ejecuciones (0 = cada frame),
	--       ui = true si es un efecto visual del panel (se suspende con el panel cerrado), suspended = empezar en pausa.
	function Perf.Add(name, fn, opts)
		opts = opts or {}
		Perf.Remove(name)
		local eventName = opts.event == "RenderStepped" and "RenderStepped" or "Heartbeat"
		local d = Perf.Dispatch[eventName]
		if not d then
			d = {list = {}, conn = nil, running = false}
			Perf.Dispatch[eventName] = d
		end
		local rec = {name = name, fn = fn, event = eventName, interval = opts.interval or 0, ui = opts.ui == true,
			acc = 0, errors = 0, dead = false}
		rec.suspended = opts.suspended == true or (rec.ui and not Perf.UiActive)
		table.insert(d.list, rec)
		Perf.Tasks[name] = rec
		refresh(eventName)
		return rec
	end

	function Perf.Remove(name)
		local rec = Perf.Tasks[name]
		if not rec then return false end
		rec.dead = true
		Perf.Tasks[name] = nil
		refresh(rec.event)
		return true
	end

	function Perf.Has(name) return Perf.Tasks[name] ~= nil end

	function Perf.Suspend(name)
		local rec = Perf.Tasks[name]
		if rec then
			rec.suspended = true
			refresh(rec.event)
		end
	end

	function Perf.Resume(name)
		local rec = Perf.Tasks[name]
		if rec then
			rec.suspended = rec.ui and not Perf.UiActive
			rec.acc = 0
			refresh(rec.event)
		end
	end

	-- La Parte 9 llama a Perf.SetUiActive(true/false) al abrir/cerrar el panel (la esfera minimizada no cuenta como panel).
	function Perf.SetUiActive(active)
		active = active and true or false
		if Perf.UiActive == active then return end
		Perf.UiActive = active
		for _, rec in pairs(Perf.Tasks) do
			if rec.ui then
				rec.suspended = not active
				rec.acc = 0
			end
		end
		for eventName in pairs(Perf.Dispatch) do refresh(eventName) end
		for _, fn in ipairs(Perf.UiListeners) do QBH.Safe("Perf ui listener", fn, active) end
	end

	function Perf.OnUiState(fn)
		table.insert(Perf.UiListeners, fn)
		return fn
	end

	-- [QBH v3] Control de animaciones -------------------------------------------------------------------------------
	local ANIM_SCALE = {slow = 1.8, normal = 1, fast = 0.5, off = 0}

	-- Modos: "slow" (x1.8 de duracion), "normal", "fast" (x0.5) y "off" (todo cambio es instantaneo).
	function Perf.SetAnimMode(mode)
		if ANIM_SCALE[mode] == nil then return false end
		Perf.Anim.Mode = mode
		Perf.Anim.TimeScale = ANIM_SCALE[mode]
		return true
	end

	-- Categorias independientes: "tabs" (transicion entre pestanas), "window" (abrir / cerrar), "buttons" (efectos de
	-- botones y controles), "effects" (decorativos que no son esenciales).
	function Perf.SetAnimCategory(category, enabled)
		if Perf.Anim.Categories[category] == nil then return false end
		Perf.Anim.Categories[category] = enabled and true or false
		return true
	end

	-- true si esa categoria debe animarse ahora (para codigo que usa TweenService directamente).
	function Perf.AnimAllowed(category)
		if Perf.Anim.TimeScale <= 0 then return false end
		if category ~= nil and Perf.Anim.Categories[category] == false then return false end
		return true
	end

	-- Duracion ajustada a la velocidad elegida.
	function Perf.AnimTime(seconds) return (seconds or 0) * Perf.Anim.TimeScale end

	-- Devuelve el Tween, o nil si la propiedad se aplico al instante (panel cerrado, animacion desactivada o demasiados
	-- tweens a la vez). 'category' (opcional) = "tabs" | "window" | "buttons" | "effects".
	function Perf.Tween(obj, info, goal, category)
		local anim = Perf.Anim
		local instant = anim.TimeScale <= 0 or (category ~= nil and anim.Categories[category] == false)
		if not instant and anim.TimeScale ~= 1 then
			info = TweenInfo.new(info.Time * anim.TimeScale, info.EasingStyle, info.EasingDirection, info.RepeatCount, info.Reverses,
				info.DelayTime * anim.TimeScale)
		end
		local keys = {}
		for k in pairs(goal) do table.insert(keys, k) end
		table.sort(keys)
		local key = table.concat(keys, ",")
		local slots = tweenOf[obj]
		if not slots then
			slots = {}
			tweenOf[obj] = slots
		end
		local prev = slots[key]
		if prev then
			slots[key] = nil
			pcall(function() prev:Cancel() end)
		end
		if instant or not Perf.UiActive or Perf.ActiveTweens >= Perf.MaxTweens then
			for k, v in pairs(goal) do pcall(function() obj[k] = v end) end
			return nil
		end
		local tw = TweenService:Create(obj, info, goal)
		slots[key] = tw
		if (info.RepeatCount or 0) ~= 0 then -- bucles: no cuentan para el limite
			tw:Play()
			return tw
		end
		Perf.ActiveTweens = Perf.ActiveTweens + 1
		local released = false
		local conn
		local function release()
			if released then return end
			released = true
			if conn then conn:Disconnect() end
			Perf.ActiveTweens = math.max(0, Perf.ActiveTweens - 1)
			if slots[key] == tw then slots[key] = nil end
		end
		conn = tw.Completed:Connect(release)
		task.delay((info.Time or 0) + (info.DelayTime or 0) + 0.5, release) -- por si el objeto se destruye a medias
		tw:Play()
		return tw
	end

	function Perf.IconGet(key) return Perf.Icons[key] end
	function Perf.IconSet(key, asset)
		Perf.Icons[key] = asset
		return asset
	end

	function Perf.Stats()
		local tasks, frames = 0, 0
		for _ in pairs(Perf.Tasks) do tasks = tasks + 1 end
		for _, d in pairs(Perf.Dispatch) do
			if d.conn then frames = frames + 1 end
		end
		return {
			connections = #QBH.Connections, tasks = tasks, frameConnections = frames,
			activeTweens = Perf.ActiveTweens, uiActive = Perf.UiActive, animMode = Perf.Anim.Mode,
		}
	end

	-- [QBH v3] Tareas administradas por el hub (Centro de Diagnostico). Solo datos que el hub conoce de verdad:
	-- nombre, evento, intervalo configurado, estado y errores contados; no se estiman tiempos de CPU.
	function Perf.List()
		local out = {}
		for name, rec in pairs(Perf.Tasks) do
			local state = rec.dead and "dead" or (rec.suspended and "suspended" or "running")
			table.insert(out, {name = name, event = rec.event, interval = rec.interval, state = state, errors = rec.errors, ui = rec.ui})
		end
		table.sort(out, function(a, b) return a.name < b.name end)
		return out
	end

	function Perf.Clear()
		for _, d in pairs(Perf.Dispatch) do
			if d.conn then
				pcall(function() d.conn:Disconnect() end)
				d.conn = nil
			end
			d.list = {}
		end
		Perf.Tasks = {}
		Perf.UiListeners = {}
		Perf.Icons = {}
		Perf.ActiveTweens = 0
	end
end

-- Storage Manager --------------------------------------------------------------
-- Base = carpeta por defecto de PointSave ("PointSaveData"); todo vive dentro de QueenBeeH/ (la carpeta heredada
-- YARHM_Custom/ solo se lee durante la migracion).
local Storage = {
	Base = "PointSaveData",
	Available = QBH.Capabilities.Persistent,
	Ready = false,
	KnownDirs = {}, -- carpetas ya verificadas: evita llamar isfolder/makefolder en cada escritura
}
Storage.Root = Storage.Base .. "/" .. QBH.Root
Storage.LegacyRoot = Storage.Base .. "/" .. QBH.LegacyRoot
QBH.Root = Storage.Root
QBH.Storage = Storage

-- Rutas relativas a Root que usan las demas partes (una sola fuente de verdad).
Storage.Paths = {
	Controls = "Settings/Controls.json",        -- posiciones y tamanos de botones flotantes
	General = "Settings/General.json",
	ModulesState = "Settings/Modules.json",     -- modulos activados
	GitHubSources = "Settings/GitHubSources.json",
	Theme = "Themes/Active.json",
	Migration = "Settings/Migration.json",
	Errors = "Logs/Errors.txt",
	Cache = "Cache",                            -- iconos y datos descargados

	-- [QBH v3] Una carpeta propia por sistema. Los archivos exportados llevan su version de formato (QBH.Formats).
	Profiles = "Profiles",                      -- perfiles guardados: Profiles/<Nombre>.json
	ProfilesActive = "Profiles/Active.json",    -- perfil activo
	ProfilesExport = "Profiles/Export",         -- aqui se escriben los perfiles exportados
	ProfilesImport = "Profiles/Import",         -- deja aqui un perfil exportado y QueenBee H lo carga como perfil
	ThemesCustom = "Themes/Custom",             -- temas guardados con nombre
	ThemesExport = "Themes/Export",
	ThemesImport = "Themes/Import",
	Appearance = "Themes/Appearance.json",      -- intensidad del dorado, transparencia, escala, animaciones, botones...
	Backups = "Backups",                        -- copias de seguridad: Backups/<fecha>_<nombre>.json
	BackupsExport = "Backups/Export",
	BackupsImport = "Backups/Import",
	BackupsSettings = "Backups/Settings.json",  -- copias automaticas y contenido excluido
	Shortcuts = "Shortcuts/Shortcuts.json",     -- atajos de teclado personalizados
	Language = "Language/Language.json",        -- idioma elegido
	LanguageCustom = "Language/Custom",         -- traducciones propias del usuario (JSON)
	LanguageModules = "Language/Modules",       -- traducciones aportadas por modulos
	Reports = "Diagnostics/Reports",            -- informes de diagnostico exportados
	MM2 = "MM2",                                -- datos de Murder Mystery 2 (prediccion de Knife, etc.)
}

local F = QBH.Capabilities.FileApi

local function unavailable()
	return false, "persistent storage unavailable (missing: " .. table.concat(QBH.Missing, ", ") .. ")"
end

-- Convierte una ruta relativa a absoluta dentro de Root. Rechaza ".." para no salir de la carpeta.
function Storage.Path(rel)
	rel = tostring(rel or "")
	rel = (rel:gsub("\\", "/"))
	rel = (rel:gsub("^/+", ""))
	rel = (rel:gsub("/+$", ""))
	if rel:find("..", 1, true) then return nil end
	if rel == "" then return Storage.Root end
	return Storage.Root .. "/" .. rel
end

local function ensureAbs(abs)
	local known = Storage.KnownDirs
	if known[abs] then return true end
	local current
	for segment in abs:gmatch("[^/]+") do
		current = current and (current .. "/" .. segment) or segment
		if not known[current] then
			local okExists, exists = pcall(F.isfolder, current)
			if not (okExists and exists) then
				local okMake, err = pcall(F.makefolder, current)
				if not okMake then return false, err end
			end
			known[current] = true
		end
	end
	return true
end

function Storage.CreateFolder(rel)
	if not Storage.Available then return unavailable() end
	local path = Storage.Path(rel)
	if not path then return false, "invalid path" end
	return ensureAbs(path)
end

function Storage.FolderExists(rel)
	if not Storage.Available then return false end
	local path = Storage.Path(rel)
	if not path then return false end
	local ok, res = pcall(F.isfolder, path)
	return ok and res == true
end

function Storage.FileExists(rel)
	if not Storage.Available then return false end
	local path = Storage.Path(rel)
	if not path then return false end
	local ok, res = pcall(F.isfile, path)
	return ok and res == true
end

function Storage.Read(rel)
	if not Storage.Available then return unavailable() end
	local path = Storage.Path(rel)
	if not path then return false, "invalid path" end
	if not Storage.FileExists(rel) then return false, "file not found" end
	local ok, res = pcall(F.readfile, path)
	if not ok then
		Log.error("Read failed: " .. path .. " :: " .. tostring(res))
		return false, res
	end
	return true, res
end

function Storage.Write(rel, content)
	if not Storage.Available then return unavailable() end
	local path = Storage.Path(rel)
	if not path then return false, "invalid path" end
	local parent = path:match("^(.*)/[^/]+$")
	if parent then
		local okDir, errDir = ensureAbs(parent)
		if not okDir then return false, errDir end
	end
	local ok, err = pcall(F.writefile, path, tostring(content))
	if not ok and parent then
		-- la carpeta pudo borrarse desde fuera: se revalida la cache y se reintenta una sola vez
		Storage.KnownDirs = {}
		if ensureAbs(parent) then ok, err = pcall(F.writefile, path, tostring(content)) end
	end
	if not ok then
		Log.error("Write failed: " .. path .. " :: " .. tostring(err))
		return false, err
	end
	return true
end

-- Elimina un archivo (o una carpeta si el executor expone delfolder).
function Storage.Delete(rel)
	if not Storage.Available then return unavailable() end
	local path = Storage.Path(rel)
	if not path then return false, "invalid path" end
	if Storage.FileExists(rel) then
		local ok, err = pcall(F.delfile, path)
		if not ok then Log.error("Delete failed: " .. path .. " :: " .. tostring(err)) end
		return ok, err
	end
	if Storage.FolderExists(rel) then
		if type(delfolder) == "function" then
			local ok, err = pcall(delfolder, path)
			Storage.KnownDirs = {}
			return ok, err
		end
		return false, "this executor has no delfolder; remove the folder manually"
	end
	return false, "not found"
end

-- Lista el contenido: arreglo de {Name, Path, IsFolder}, ordenado por nombre.
function Storage.List(rel)
	if not Storage.Available then return {} end
	local path = Storage.Path(rel)
	if not path then return {} end
	local ok, res = pcall(F.listfiles, path)
	if not ok or type(res) ~= "table" then return {} end
	local out = {}
	for _, p in ipairs(res) do
		p = tostring(p):gsub("\\", "/")
		local name = p:match("([^/]+)/?$")
		if name then
			local okF, isF = pcall(F.isfolder, p)
			table.insert(out, {Name = name, Path = p, IsFolder = okF and isF == true})
		end
	end
	table.sort(out, function(a, b) return a.Name:lower() < b.Name:lower() end)
	return out
end

function Storage.ReadJSON(rel, default)
	local ok, content = Storage.Read(rel)
	if not ok or content == "" then return default end
	local okJ, data = pcall(HttpService.JSONDecode, HttpService, content)
	if not okJ then
		Log.warn("Invalid JSON in " .. tostring(rel) .. " (using default)")
		return default
	end
	return data
end

function Storage.WriteJSON(rel, data)
	local okJ, json = pcall(HttpService.JSONEncode, HttpService, data)
	if not okJ then return false, json end
	return Storage.Write(rel, json)
end

-- Configuraciones nombradas: Config/<Nombre>.json (Default / Custom / Backup ...).
local function cleanName(name)
	return (tostring(name):gsub("[^%w_%-]", "_"))
end
Util.cleanName = cleanName -- [QBH v3] nombre de archivo seguro (letras, numeros, _ y -)

function Storage.SaveConfig(name, data)
	name = cleanName(name)
	if name == "Custom" and Storage.FileExists("Config/Custom.json") then
		local okOld, old = Storage.Read("Config/Custom.json")
		if okOld and old ~= "" then Storage.Write("Config/Backup.json", old) end -- respaldo antes de sobrescribir
	end
	return Storage.WriteJSON("Config/" .. name .. ".json", data)
end

function Storage.GetConfig(name, default)
	return Storage.ReadJSON("Config/" .. cleanName(name) .. ".json", default)
end

-- [QBH v3] Ayudantes para Perfiles, Temas y Copias de seguridad ------------------------------------------------------
-- Solo archivos (sin carpetas) de una carpeta; ext opcional, por ejemplo ".json".
function Storage.ListFiles(rel, ext)
	local out = {}
	ext = ext and ext:lower() or nil
	for _, item in ipairs(Storage.List(rel)) do
		if not item.IsFolder then
			if not ext or item.Name:lower():sub(-#ext) == ext then table.insert(out, item) end
		end
	end
	return out
end

-- Tamano aproximado en bytes (nil si no se pudo leer).
function Storage.Size(rel)
	local ok, content = Storage.Read(rel)
	if ok and type(content) == "string" then return #content end
	return nil
end

-- Copia un archivo y comprueba la copia leyendola de vuelta. Nunca modifica el origen.
function Storage.Copy(srcRel, destRel)
	local okR, content = Storage.Read(srcRel)
	if not okR then return false, content end
	local okW, errW = Storage.Write(destRel, content)
	if not okW then return false, errW end
	local okB, back = Storage.Read(destRel)
	if not (okB and back == content) then return false, "copy verification failed" end
	return true
end

-- Marca de tiempo para nombres de archivo: 20261207-153045.
function Storage.Stamp()
	return os.date("%Y%m%d-%H%M%S")
end

-- Nombre libre dentro de una carpeta: base.ext, base-2.ext, base-3.ext... (nunca pisa un archivo existente).
function Storage.UniqueName(folderRel, base, ext)
	base = cleanName(base)
	if base == "" then base = "file" end
	ext = ext or ".json"
	local name = base .. ext
	local n = 2
	while Storage.FileExists(folderRel .. "/" .. name) do
		name = base .. "-" .. n .. ext
		n = n + 1
		if n > 999 then break end
	end
	return name
end

-- Autoprueba controlada del almacenamiento (Centro de Diagnostico). Usa SOLO datos temporales identificables:
-- Cache/_selftest/probe_<id>.tmp. Borra unicamente el archivo que esta prueba creo (y la carpeta solo si tambien la creo
-- la prueba y el ejecutor tiene delfolder). Devuelve {Ok = bool, Steps = {{name, ok, detail}...}}.
function Storage.SelfTest()
	local result = {Ok = true, Steps = {}}
	local function step(name, ok, detail)
		ok = ok and true or false
		table.insert(result.Steps, {name = name, ok = ok, detail = detail})
		if not ok then result.Ok = false end
		return ok
	end
	if not Storage.Available then
		step("available", false, "missing: " .. table.concat(QBH.Missing, ", "))
		return result
	end
	local id = tostring(os.time()) .. tostring(math.random(1000, 9999))
	local dirRel = "Cache/_selftest"
	local fileRel = dirRel .. "/probe_" .. id .. ".tmp"
	local payload = "QBH-SELFTEST-" .. id
	local createdFolder = not Storage.FolderExists(dirRel)
	local okDir, errDir = Storage.CreateFolder(dirRel)
	step("makefolder", okDir, (not okDir) and tostring(errDir) or nil)
	if not okDir then return result end
	step("isfolder", Storage.FolderExists(dirRel))
	local okW, errW = Storage.Write(fileRel, payload)
	step("writefile", okW, (not okW) and tostring(errW) or nil)
	if okW then
		step("isfile", Storage.FileExists(fileRel))
		local okRd, back = Storage.Read(fileRel)
		step("readfile", okRd and back == payload, (not okRd) and tostring(back) or nil)
		local found = false
		for _, item in ipairs(Storage.List(dirRel)) do
			if item.Name == "probe_" .. id .. ".tmp" then found = true end
		end
		step("listfiles", found)
		local okDel, errDel = Storage.Delete(fileRel)
		step("delfile", okDel and not Storage.FileExists(fileRel), (not okDel) and tostring(errDel) or nil)
	end
	if createdFolder and type(delfolder) == "function" then
		Storage.Delete(dirRel) -- solo la carpeta que la propia prueba creo, y vacia
	end
	return result
end

Storage.Folders = {
	"", "Config", "Modules", "Modules/Local", "Modules/Imported", "Modules/BuiltIn", "Modules/Data", "Modules/Official", -- [QBH v4.0.0] Modules/Official
	"Settings", "Themes", "Cache", "Logs",
	-- [QBH v3]
	"Profiles", "Profiles/Export", "Profiles/Import",
	"Themes/Custom", "Themes/Export", "Themes/Import",
	"Backups", "Backups/Export", "Backups/Import",
	"Shortcuts",
	"Language", "Language/Custom", "Language/Modules",
	"Diagnostics", "Diagnostics/Reports",
	"MM2",
}
Storage.DefaultFiles = {
	["Config/Default.json"] = {version = 1, controls = {}},
	["Config/Custom.json"] = {version = 1, controls = {}},
	["Config/Backup.json"] = {version = 1, controls = {}},
	["Settings/General.json"] = {version = 1},
	["Themes/Active.json"] = {version = 1},
	["Settings/Controls.json"] = {},
	["Settings/GitHubSources.json"] = {version = 1, sources = {}, favorites = {}, trusted = {}},
}

-- Migracion automatica desde PointSaveData/YARHM_Custom -------------------------------------------------------------
-- REGLAS: (1) la carpeta heredada SOLO SE LEE: nunca se borra ni se modifica; (2) un archivo que ya existe en QueenBeeH
-- nunca se sobrescribe (puede ser mas nuevo); (3) cada copia se verifica leyendola de vuelta; (4) un marcador
-- (Settings/Migration.json) se escribe solo si todo salio bien, asi no se vuelve a importar en cada arranque.
-- Storage.Migrate(true) fuerza una nueva pasada (sigue sin pisar nada).
do
	local LEGACY_MAP = { -- {patron de la ruta heredada, reemplazo}; lo que no coincide conserva la misma ruta relativa
		{"^Configs/", "Config/"},
		{"^GitHub/Cache/", "Cache/"},
		{"^GitHub/Repositories/", "Cache/Repositories/"},
		{"^GitHub/Sources%.json$", "Settings/GitHubSources.json"},
		{"^Settings/Theme%.json$", "Themes/Active.json"},
	}

	local function mapLegacy(rel)
		for _, rule in ipairs(LEGACY_MAP) do
			local out, n = rel:gsub(rule[1], rule[2])
			if n > 0 then return out end
		end
		return rel
	end

	local function walkLegacy(absFolder, rel, out, depth)
		if depth > 8 then return end
		local ok, list = pcall(F.listfiles, absFolder)
		if not ok or type(list) ~= "table" then return end
		for _, p in ipairs(list) do
			p = tostring(p):gsub("\\", "/")
			local name = p:match("([^/]+)/?$")
			if name then
				local childRel = (rel == "") and name or (rel .. "/" .. name)
				local okF, isF = pcall(F.isfolder, p)
				if okF and isF == true then
					walkLegacy(p, childRel, out, depth + 1)
				else
					table.insert(out, {abs = p, rel = childRel})
				end
			end
		end
	end

	function Storage.Migrate(force)
		local report = {Found = false, Already = false, Total = 0, Copied = 0, Skipped = 0, Failed = 0, Verified = true,
			Source = Storage.LegacyRoot}
		Storage.Migration = report
		if not Storage.Available then return report end
		if not force and Storage.FileExists(Storage.Paths.Migration) then
			report.Already = true
			return report
		end
		local okL, legacyExists = pcall(F.isfolder, Storage.LegacyRoot)
		report.Found = okL and legacyExists == true
		if report.Found then
			local files = {}
			walkLegacy(Storage.LegacyRoot, "", files, 0)
			report.Total = #files
			for _, item in ipairs(files) do
				local destRel = mapLegacy(item.rel)
				if Storage.FileExists(destRel) then
					report.Skipped = report.Skipped + 1 -- ya existe en QueenBeeH: no se pisa
				else
					local okR, content = pcall(F.readfile, item.abs)
					local verified = false
					if okR and type(content) == "string" then
						if Storage.Write(destRel, content) then
							local okB, back = Storage.Read(destRel)
							verified = okB and back == content
						end
					end
					if verified then
						report.Copied = report.Copied + 1
					else
						report.Failed = report.Failed + 1
						report.Verified = false
						Log.warn("Migration: could not copy '" .. item.rel .. "'")
					end
				end
			end
			Log.info(string.format("Migration from %s: %d found, %d copied, %d kept, %d failed",
				Storage.LegacyRoot, report.Total, report.Copied, report.Skipped, report.Failed))
		end
		if report.Failed == 0 then
			Storage.WriteJSON(Storage.Paths.Migration, {
				version = 1, from = QBH.LegacyRoot, at = os.time(), found = report.Found,
				copied = report.Copied, skipped = report.Skipped,
			})
		end
		return report
	end
end

-- Crea la estructura completa (sin pisar archivos existentes), migra lo heredado y escribe los archivos por defecto.
-- Si no hay API de archivos, lo informa.
function Storage.Init()
	if not Storage.Available then
		Log.warn("Persistent storage unavailable; settings will NOT be saved. Missing: " .. table.concat(QBH.Missing, ", "))
		return false
	end
	for _, folder in ipairs(Storage.Folders) do
		local ok, err = Storage.CreateFolder(folder)
		if not ok then
			Storage.Available = false
			Log.error("Could not create folder '" .. folder .. "': " .. tostring(err))
			return false
		end
	end
	Storage.Ready = true -- Read/Write ya pueden usarse (la migracion los necesita)
	QBH.Safe("migration", Storage.Migrate) -- un fallo de migracion nunca bloquea el arranque
	for rel, default in pairs(Storage.DefaultFiles) do
		if not Storage.FileExists(rel) then Storage.WriteJSON(rel, default) end
	end
	if not Storage.FileExists(Storage.Paths.Errors) then Storage.Write(Storage.Paths.Errors, "") end
	Log.flush()
	return true
end

-- Vuelca los errores pendientes a Logs/Errors.txt (maximo ~60 KB).
function Log.flush()
	if not Storage.Ready or #Log.Pending == 0 then return end
	local okOld, old = Storage.Read(Storage.Paths.Errors)
	local text = (okOld and old or "") .. table.concat(Log.Pending, "\n") .. "\n"
	if #text > 60000 then text = text:sub(-60000) end
	if Storage.Write(Storage.Paths.Errors, text) then Log.Pending = {} end
end

-- KV: almacen clave/valor persistente (JSON). Mantiene la API de PointSave: get / set / remove / clear.
-- Sin API de archivos sigue funcionando en memoria, pero set() devuelve false (no se guardo).
function Storage.KV(rel)
	local kv = {Path = rel, Data = nil, Dirty = false}
	local function load()
		if kv.Data ~= nil then return end
		local data = Storage.ReadJSON(rel, nil)
		kv.Data = type(data) == "table" and data or {}
	end
	local queueSave = debounce(0.6, function() kv:Flush() end)
	function kv:Flush()
		if not self.Dirty then return true end
		local ok, err = Storage.WriteJSON(rel, self.Data)
		if ok then self.Dirty = false end
		return ok, err
	end
	function kv:get(key)
		load()
		return self.Data[key]
	end
	function kv:set(key, value)
		load()
		self.Data[key] = value
		self.Dirty = true
		queueSave()
		return Storage.Available
	end
	function kv:remove(key)
		load()
		self.Data[key] = nil
		self.Dirty = true
		queueSave()
	end
	function kv:clear()
		self.Data = {}
		self.Dirty = true
		queueSave()
	end
	function kv:keys()
		load()
		local out = {}
		for k in pairs(self.Data) do table.insert(out, k) end
		table.sort(out)
		return out
	end
	table.insert(QBH.FlushHooks, function() kv:Flush() end)
	return kv
end

-- Compatibilidad con modulos escritos para PointSave: PointSave.new(namespace) -> Settings/<namespace>.json
local PointSave = {}
function PointSave.new(namespace)
	return Storage.KV("Settings/" .. cleanName(namespace) .. ".json")
end
QBH.PointSave = PointSave

local FloatingStore = Storage.KV(Storage.Paths.Controls) -- posiciones/tamanos de botones flotantes
QBH.Settings = Storage.KV(Storage.Paths.General)

-- Config: persistencia de controles ------------------------------------------------
-- Cada control tiene un id unico (modulo + pestana + seccion + nombre + indice) para que dos modulos
-- distintos nunca compartan estado. Se guarda en Config/Custom.json (respaldo en Backup.json).
local Config = {Data = {version = 1, controls = {}}, Defaults = {}, Loaded = false, BackedUp = false, DefaultsDirty = false}
QBH.Config = Config

function Config.MakeId(...)
	local parts = {}
	for i = 1, select("#", ...) do
		table.insert(parts, (tostring((select(i, ...))):gsub("::", ":")))
	end
	return table.concat(parts, "::")
end

function Config.Load()
	local data = Storage.GetConfig("Custom", nil)
	if type(data) == "table" and type(data.controls) == "table" then
		Config.Data = data
	else
		Config.Data = {version = 1, controls = {}}
	end
	Config.Loaded = true
	return Config.Data
end

function Config.Has(id)
	return Config.Data.controls[id] ~= nil
end

function Config.Get(id, default)
	local raw = Config.Data.controls[id]
	if raw == nil then return default end
	local ok, value = pcall(Util.decode, raw)
	if ok and value ~= nil then return value end
	return default
end

function Config.Save()
	if not Storage.Available then return false, "persistent storage unavailable" end
	if not Config.BackedUp then -- un respaldo por sesion antes de la primera escritura
		Config.BackedUp = true
		local okOld, old = Storage.Read("Config/Custom.json")
		if okOld and old ~= "" then Storage.Write("Config/Backup.json", old) end
	end
	Config.Data.savedAt = os.time()
	local ok, err = Storage.WriteJSON("Config/Custom.json", Config.Data)
	if Config.DefaultsDirty then
		if Storage.WriteJSON("Config/Default.json", {version = 1, controls = Config.Defaults}) then
			Config.DefaultsDirty = false
		end
	end
	return ok, err
end

local queueConfigSave = debounce(1, function() Config.Save() end)
function Config.QueueSave() queueConfigSave() end
table.insert(QBH.FlushHooks, function() Config.Save() end)

function Config.Set(id, value)
	if value == nil then
		Config.Data.controls[id] = nil
	else
		local ok, encoded = pcall(Util.encode, value)
		if not ok then
			Log.warn("Config.Set(" .. tostring(id) .. "): " .. tostring(encoded))
			return false
		end
		Config.Data.controls[id] = encoded
	end
	Config.QueueSave()
	return Storage.Available
end

function Config.Remove(id)
	Config.Data.controls[id] = nil
	Config.QueueSave()
end

-- Borra todos los valores de un modulo (ids que empiezan por "<moduleId>::").
function Config.RemoveModule(moduleId)
	local prefix = tostring(moduleId) .. "::"
	for id in pairs(Config.Data.controls) do
		if id:sub(1, #prefix) == prefix then Config.Data.controls[id] = nil end
	end
	Config.QueueSave()
end

function Config.RegisterDefault(id, value)
	if Config.Defaults[id] ~= nil then return end
	local ok, encoded = pcall(Util.encode, value)
	if ok then
		Config.Defaults[id] = encoded
		Config.DefaultsDirty = true
		Config.QueueSave()
	end
end

function Config.ResetToDefault(id)
	local raw = Config.Defaults[id]
	Config.Data.controls[id] = raw
	Config.QueueSave()
	if raw == nil then return nil end
	local ok, value = pcall(Util.decode, raw)
	if ok then return value end -- [QBH v4.0.2] un valor false ya no se confunde con "sin valor"
	return nil
end

-- [QBH v3] Instantaneas de configuracion (base de Perfiles y Copias de seguridad) --------------------------------------
-- Config.Live: controles vivos por id (el Component Renderer los registra al crearlos y los retira al destruirlos).
-- Referencias debiles: un control destruido que no se retiro a tiempo no se queda en memoria.
Config.Live = setmetatable({}, {__mode = "v"})

function Config.RegisterLive(ctrl)
	if ctrl and ctrl.Id then Config.Live[ctrl.Id] = ctrl end
end

function Config.UnregisterLive(ctrl)
	if ctrl and ctrl.Id and Config.Live[ctrl.Id] == ctrl then Config.Live[ctrl.Id] = nil end
end

-- Copia profunda de los valores guardados (ya codificados como JSON). filterFn(id, raw) -> true para incluir.
function Config.Snapshot(filterFn)
	local out = {}
	for id, raw in pairs(Config.Data.controls) do
		if not filterFn or filterFn(id, raw) then out[id] = Util.deepCopy(raw) end
	end
	return out
end

-- Aplica una instantanea de forma ordenada y segura. NUNCA interrumpe el proceso completo:
--   * valor ilegible -> se omite (Failed)
--   * control vivo   -> se escribe en Config y el control recibe el valor con SetValue (ejecuta su callback)
--   * sin control vivo (modulo no cargado u opcion que ya no existe) -> el valor se guarda en Config por si el modulo se
--     carga despues (Pending) y se informa
-- Devuelve {Total, Applied, Pending, Failed, Skipped = {ids omitidos}}. No borra nada que la instantanea no mencione.
function Config.ApplySnapshot(snapshot)
	local report = {Total = 0, Applied = 0, Pending = 0, Failed = 0, Skipped = {}}
	if type(snapshot) ~= "table" then return report end
	local ids = {}
	for id in pairs(snapshot) do
		if type(id) == "string" then table.insert(ids, id) end
	end
	table.sort(ids)
	report.Total = #ids
	for _, id in ipairs(ids) do
		local raw = snapshot[id]
		local okDecode, value = pcall(Util.decode, raw)
		if not okDecode or value == nil then
			report.Failed = report.Failed + 1
			table.insert(report.Skipped, id)
		else
			Config.Data.controls[id] = Util.deepCopy(raw)
			local ctrl = Config.Live[id]
			if ctrl and ctrl.Alive then
				local okSet = pcall(function() ctrl:SetValue(value) end)
				if okSet then
					report.Applied = report.Applied + 1
				else
					report.Failed = report.Failed + 1
					table.insert(report.Skipped, id)
				end
			else
				report.Pending = report.Pending + 1
				table.insert(report.Skipped, id)
			end
		end
	end
	Config.QueueSave()
	return report
end

-- Theme ----------------------------------------------------------------------------
local Theme = {Listeners = {}}
QBH.Theme = Theme

-- Tema por defecto de QueenBee H: negro grafito + oro metalico (los valores vienen de QBH.Palette, Parte 1).
Theme.Default = {
	font = Enum.Font.Montserrat,
	textColor = QBH.Palette.Text,
	accentColor = QBH.Palette.Gold,
	primaryColor = QBH.Palette.Graphite2,
	secondaryColor = QBH.Palette.Graphite,

	backgroundColorCSQ = QBH.Palette.DarkSeq,
	strokeColorCSQ = QBH.Palette.GoldMetal,
}

-- [QBH v3] Colores de rol derivados de la paleta VIVA (QBH.Palette): si el usuario cambio la paleta, el tema base la sigue.
local function derivedColors()
	local P = QBH.Palette
	return {
		font = Theme.Default.font,
		textColor = P.Text,
		accentColor = P.Gold,
		primaryColor = P.Graphite2,
		secondaryColor = P.Graphite,
		backgroundColorCSQ = P.DarkSeq,
		strokeColorCSQ = P.GoldMetal,
	}
end

local function mergeTheme(t)
	local out = derivedColors()
	if type(t) == "table" then
		for k, v in pairs(t) do
			if v ~= nil then out[k] = v end
		end
	end
	return out
end

Theme.colors = mergeTheme(nil)
QBH.Env.QBH_THEME = Theme.colors
Theme.Store = Storage.KV(Storage.Paths.Theme)

function Theme.get() return Theme.colors end
function Theme.set(t)
	Theme.colors = mergeTheme(t)
	QBH.Env.QBH_THEME = Theme.colors
end
function Theme.onChanged(fn) table.insert(Theme.Listeners, fn) end

-- Theme Manager: aplica los colores a todo objeto marcado con un StringValue "themedColor".
local themeLists = {}
for _, key in ipairs({"textColor", "accentColor", "primaryColor", "secondaryColor", "backgroundColorCSQ", "strokeColorCSQ"}) do
	themeLists[key] = {arr = {}, set = {}}
end

local function themeAdd(key, obj, added)
	local list = themeLists[key]
	if obj and not list.set[obj] then
		list.set[obj] = true
		table.insert(list.arr, obj)
		if added then
			local bucket = added[key]
			if not bucket then
				bucket = {}
				added[key] = bucket
			end
			table.insert(bucket, obj)
		end
	end
end

local function paintObject(obj, color)
	if obj:IsA("UIStroke") then
		obj.Color = color
	else
		obj.BackgroundColor3 = color
	end
end

-- Pinta UN objeto segun el tipo de color (lo usan updateColor y el registro incremental de objetos nuevos).
local function paintOne(colorType, obj, color)
	if colorType == "textColor" then
		obj.TextColor3 = color
	elseif colorType == "backgroundColorCSQ" or colorType == "strokeColorCSQ" then
		obj.Color = color
	else
		paintObject(obj, color)
	end
end

local ThemeManager = {colors = Theme.colors}
Theme.Manager = ThemeManager

-- Registra los objetos tematizados de "gui". Devuelve los que eran nuevos, agrupados por tipo de color.
-- [QBH v3] En el mismo recorrido se enlazan las traducciones (atributos QBHi18n / QBHi18nPh) y, si la paleta fue
-- modificada, se remapean los colores fijos de la paleta (Theme.RemapObject): un solo GetDescendants para todo.
function ThemeManager:sortObjects(gui)
	local added = {}
	for _, obj in ipairs(gui:GetDescendants()) do
		local tag = obj:FindFirstChild("themedColor")
		if tag and tag:IsA("StringValue") then
			local kind = tag.Value
			if kind == "primaryColor" or kind == "secondaryColor" or kind == "accentColor" then
				themeAdd(kind, obj, added)
			elseif kind == "backgroundColorCSQ" then
				local gradient = obj:FindFirstChildWhichIsA("UIGradient")
				if gradient then themeAdd("backgroundColorCSQ", gradient, added) end
			else
				Log.warn("Unknown themedColor '" .. tostring(kind) .. "' on " .. obj.Name)
			end
		end
		-- Solo se re-colorea el texto que ya es blanco o del color de texto de la marca (base o actual): asi se conservan
		-- los rojos de advertencia, el dorado de los titulos y los acentos.
		if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
			local tc = obj.TextColor3
			if tc == Color3.new(1, 1, 1) or tc == QBH.PaletteBase.Text or tc == QBH.Palette.Text then themeAdd("textColor", obj, added) end
		end
		if obj:IsA("UIStroke") then
			local gradient = obj:FindFirstChildWhichIsA("UIGradient")
			if gradient then themeAdd("strokeColorCSQ", gradient, added) end
		end
		-- [QBH v3]
		local i18n = QBH.I18n
		if i18n then i18n.BindAttrs(obj) end
		if Theme.RemapActive then Theme.RemapObject(obj, tag ~= nil) end
	end
	return added
end

function ThemeManager:updateColor(colorType, newColor)
	if colorType == "font" then
		return -- desactivado: cambiar la fuente rompe los tamanos de texto
	end
	local list = themeLists[colorType]
	if not list then return end
	for i = #list.arr, 1, -1 do
		local obj = list.arr[i]
		if not obj.Parent then -- objeto destruido: se retira de la lista
			list.set[obj] = nil
			table.remove(list.arr, i)
		else
			paintOne(colorType, obj, newColor)
		end
	end
end

function ThemeManager:setColorTable(t)
	Theme.set(t)
	ThemeManager.colors = Theme.colors
end

function ThemeManager:init(gui)
	ThemeManager:sortObjects(gui)
	for colorKey, color in pairs(Theme.colors) do
		local ok, err = pcall(function() ThemeManager:updateColor(colorKey, color) end)
		if not ok then Log.warn("Theme update '" .. tostring(colorKey) .. "': " .. tostring(err)) end
	end
end

-- Registra y colorea un objeto creado despues del arranque (controles nuevos, notificaciones...).
-- Solo pinta lo nuevo: antes se repintaban TODAS las listas por cada control creado.
function Theme.register(gui)
	local added = ThemeManager:sortObjects(gui)
	for colorKey, objs in pairs(added) do
		local color = Theme.colors[colorKey]
		if color ~= nil then
			for _, obj in ipairs(objs) do
				local ok, err = pcall(paintOne, colorKey, obj, color)
				if not ok then Log.warn("Theme register '" .. tostring(colorKey) .. "': " .. tostring(err)) end
			end
		end
	end
end

function Theme.apply(t)
	ThemeManager:setColorTable(t)
	ThemeManager:init(Converted["_QBH"])
	for _, fn in ipairs(Theme.Listeners) do QBH.Safe("Theme listener", fn, Theme.colors) end
end

-- Codigo de tema = base64(JSON). Mantiene el formato "Theme code" de siempre, asi que los codigos guardados siguen valiendo.
function Theme.Export()
	return Util.to_base64(https:JSONEncode(Util.encode(Theme.colors, {font = true})))
end

function Theme.Import(code)
	local ok, res = pcall(function()
		local data = Util.decode(https:JSONDecode(Util.from_base64(code)))
		assert(type(data) == "table", "the theme code is not a table")
		return data
	end)
	if not ok then return false, tostring(res) end
	Theme.apply(res)
	return true
end

function Theme.SaveCode(code) return Theme.Store:set("themeCode", code) end
function Theme.DeleteSavedCode() Theme.Store:remove("themeCode") end

-- [QBH v3] Carga primero la paleta guardada (editor de temas / apariencia) y despues, si existe, el codigo de tema heredado.
function Theme.LoadSaved()
	local usedPalette = Theme.LoadActivePalette and Theme.LoadActivePalette() or false
	local code = Theme.Store:get("themeCode")
	if not code then return usedPalette end
	local ok, err = Theme.Import(code)
	if not ok then Log.warn("Saved theme could not be applied: " .. tostring(err)) end
	return ok
end

-- [QBH v3] PALETA EDITABLE, TEMAS GUARDADOS Y PREVISUALIZACION -------------------------------------------------------
-- QBH.Palette es la paleta VIVA: todo el codigo que la lee en tiempo de ejecucion ya sigue los cambios. QBH.PaletteBase es la
-- original (solo lectura) y nunca cambia: "restaurar apariencia original" siempre vuelve a ella.
-- Los 11 roles editables (QBH.PaletteKeys): Black (fondo), Graphite (paneles), Graphite2 (superficies), Graphite3 (botones y
-- bordes), Gold / GoldDeep / GoldPale (dorado principal, profundo y palido), Text, TextDim, Danger y Ok.
-- El degradado dorado (bordes) y el oscuro (fondos) se derivan de esos roles; con la paleta original son EXACTAMENTE los de la marca.
-- Roles del motor de tema: textColor = Text, accentColor = Gold, primaryColor = Graphite2, secondaryColor = Graphite.
do
	local GOLD_KEYS = {Gold = true, GoldDeep = true, GoldPale = true}
	local PALETTE_SET = {}
	for _, key in ipairs(QBH.PaletteKeys) do PALETTE_SET[key] = true end
	local BLACK, WHITE = Color3.new(0, 0, 0), Color3.new(1, 1, 1)
	local MAX_TEXT = 65536 -- limite de tamano de un tema importado (texto)

	Theme.PaletteUser = {}      -- solo las diferencias respecto a la paleta original
	Theme.GoldIntensity = 1     -- 0.2 (apagado) .. 1 (original) .. 1.5 (intenso)
	Theme.RemapActive = false   -- true cuando la paleta se aparto de la original (activa el remapeo de colores fijos)
	Theme.Lookup = nil          -- color empaquetado -> rol de paleta

	local function clamp(v, lo, hi) return math.max(lo, math.min(hi, v)) end

	local function packColor(c)
		return math.floor(c.R * 255 + 0.5) * 65536 + math.floor(c.G * 255 + 0.5) * 256 + math.floor(c.B * 255 + 0.5)
	end

	-- Intensidad del dorado: < 1 lo apaga hacia el gris grafito (menos visible); > 1 lo satura y lo aviva.
	local function scaleGold(c, g)
		if g == 1 then return c end
		if g < 1 then return c:Lerp(QBH.PaletteBase.Graphite3, (1 - g) * 0.85) end
		local h, s, v = c:ToHSV()
		return Color3.fromHSV(h, math.min(1, s * (1 + (g - 1) * 0.6)), math.min(1, v * (1 + (g - 1) * 0.25)))
	end

	-- Degradado metalico con la misma estructura que el original, generado a partir de tres tonos.
	local function metal(deep, gold, pale)
		local dark = deep:Lerp(BLACK, 0.38)
		local shine = pale:Lerp(WHITE, 0.55)
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0, dark),
			ColorSequenceKeypoint.new(0.18, deep),
			ColorSequenceKeypoint.new(0.34, gold:Lerp(deep, 0.25)),
			ColorSequenceKeypoint.new(0.46, pale),
			ColorSequenceKeypoint.new(0.52, shine),
			ColorSequenceKeypoint.new(0.60, gold),
			ColorSequenceKeypoint.new(0.78, deep:Lerp(gold, 0.2)),
			ColorSequenceKeypoint.new(1, dark),
		})
	end

	-- Recalcula QBH.Palette (viva) a partir de la base + cambios del usuario + intensidad del dorado.
	local function recompute()
		local base, user, P = QBH.PaletteBase, Theme.PaletteUser, QBH.Palette
		local g = Theme.GoldIntensity
		local previous = {}
		for _, key in ipairs(QBH.PaletteKeys) do previous[key] = P[key] end
		for _, key in ipairs(QBH.PaletteKeys) do
			local c = user[key] or base[key]
			if GOLD_KEYS[key] and g ~= 1 then c = scaleGold(c, g) end
			P[key] = c
		end
		local goldTouched = g ~= 1 or user.Gold ~= nil or user.GoldDeep ~= nil or user.GoldPale ~= nil
		P.GoldMetal = goldTouched and metal(P.GoldDeep, P.Gold, P.GoldPale) or base.GoldMetal
		local darkTouched = user.Black ~= nil or user.Graphite ~= nil or user.Graphite2 ~= nil or user.Graphite3 ~= nil
		P.DarkSeq = darkTouched and ColorSequence.new(P.Black:Lerp(P.Graphite, 0.5), P.Graphite2:Lerp(P.Graphite3, 0.15)) or base.DarkSeq
		-- Tabla de busqueda para el remapeo: primero los colores originales, luego los de la paleta anterior y la actual.
		-- (un color que ya tiene rol no se pisa, asi los colores originales nunca se confunden con los editados)
		local lookup = {}
		local function add(source)
			for _, key in ipairs(QBH.PaletteKeys) do
				local pk = packColor(source[key])
				if lookup[pk] == nil then lookup[pk] = key end
			end
		end
		add(base)
		add(previous)
		add(P)
		Theme.Lookup = lookup
		if goldTouched or darkTouched or next(user) ~= nil then Theme.RemapActive = true end
	end
	Theme.Recompute = recompute

	-- Remapeo de colores fijos: cada propiedad que tiene un color de paleta se marca una vez con el atributo "QBHpal_<Prop>"
	-- (rol de paleta) y a partir de ahi sigue siempre al color actual de ese rol. No toca objetos que ya maneja el tema
	-- (themedColor) ni el texto del color Text (lo maneja la lista textColor), ni colores que no son de la paleta.
	local function remapProp(obj, prop, skipKey)
		local lookup = Theme.Lookup
		if not lookup then return end
		local okRead, cur = pcall(function() return obj[prop] end)
		if not okRead or typeof(cur) ~= "Color3" then return end
		local attr = "QBHpal_" .. prop
		local key = obj:GetAttribute(attr)
		if not key then
			key = lookup[packColor(cur)]
			if not key or key == skipKey then return end
			obj:SetAttribute(attr, key)
		end
		local target = QBH.Palette[key]
		if typeof(target) == "Color3" and cur ~= target then pcall(function() obj[prop] = target end) end
	end

	function Theme.RemapObject(obj, tagged)
		if obj:IsA("GuiObject") then
			if not tagged then remapProp(obj, "BackgroundColor3") end
			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then remapProp(obj, "TextColor3", "Text") end
			if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then remapProp(obj, "ImageColor3") end
			if obj:IsA("ScrollingFrame") then remapProp(obj, "ScrollBarImageColor3") end
		elseif obj:IsA("UIStroke") then
			if not tagged then remapProp(obj, "Color") end
		end
	end

	-- Repintado diferido: arrastrar un selector de color no relanza el recorrido completo en cada paso.
	local queueRefresh = debounce(0.06, function() Theme.apply(nil) end)
	function Theme.Refresh() queueRefresh() end
	function Theme.RefreshNow() Theme.apply(nil) end

	local function colorFrom(raw)
		if type(raw) ~= "table" then return nil end
		local r, g, b = tonumber(raw.r), tonumber(raw.g), tonumber(raw.b)
		if not (r and g and b) then return nil end
		if r ~= r or g ~= g or b ~= b then return nil end
		return Color3.fromRGB(clamp(math.floor(r), 0, 255), clamp(math.floor(g), 0, 255), clamp(math.floor(b), 0, 255))
	end

	local function rgbOf(c) return {r = c255(c.R), g = c255(c.G), b = c255(c.B)} end

	-- Paleta actual: copia de los 11 roles (tal como se ven, con la intensidad del dorado aplicada).
	function Theme.GetPalette()
		local out = {}
		for _, key in ipairs(QBH.PaletteKeys) do out[key] = QBH.Palette[key] end
		return out
	end

	-- Color elegido por el usuario para un rol (sin la intensidad del dorado): lo que muestra el selector de color.
	function Theme.GetRoleColor(key)
		return Theme.PaletteUser[key] or QBH.PaletteBase[key]
	end

	-- Reemplaza TODA la paleta del usuario (overrides: rol -> Color3). Solo se guardan las diferencias con la original.
	-- goldIntensity (opcional) 0.2..1.5. persist = true la guarda en Themes/Active.json. La vista previa es inmediata
	-- (sin reiniciar el hub); el repintado completo se agrupa en un solo recorrido.
	function Theme.SetPalette(overrides, goldIntensity, persist)
		if type(overrides) == "table" then
			Theme.PaletteUser = {}
			for key, color in pairs(overrides) do
				if PALETTE_SET[key] and typeof(color) == "Color3" and color ~= QBH.PaletteBase[key] then
					Theme.PaletteUser[key] = color
				end
			end
		end
		if goldIntensity ~= nil then
			local gi = tonumber(goldIntensity)
			if gi and gi == gi then Theme.GoldIntensity = clamp(gi, 0.2, 1.5) end
		end
		recompute()
		if persist then Theme.SaveActivePalette() end
		queueRefresh()
		return true
	end

	-- Cambia un solo rol (selector de colores). color = nil restaura el original de ese rol.
	function Theme.SetColor(key, color, persist)
		if not PALETTE_SET[key] then return false, "unknown color role" end
		if color ~= nil and typeof(color) ~= "Color3" then return false, "not a Color3" end
		local nextUser = {}
		for k, v in pairs(Theme.PaletteUser) do nextUser[k] = v end
		nextUser[key] = color
		return Theme.SetPalette(nextUser, nil, persist)
	end

	function Theme.SetGoldIntensity(value, persist)
		return Theme.SetPalette(nil, value, persist)
	end

	-- Restaura la apariencia original de QueenBee H (paleta + intensidad del dorado). Es la salida de emergencia cuando una
	-- combinacion de colores dificulta la lectura.
	function Theme.ResetPalette(persist)
		return Theme.SetPalette({}, 1, persist)
	end

	function Theme.SaveActivePalette()
		local encoded = {}
		for key, c in pairs(Theme.PaletteUser) do encoded[key] = rgbOf(c) end
		Theme.Store:set("palette", encoded)
		Theme.Store:set("goldIntensity", Theme.GoldIntensity)
		Theme.Store:remove("themeCode") -- el codigo de tema heredado taparia la paleta al reiniciar
		return true
	end

	-- Carga la paleta guardada. Tambien sirve para DESCARTAR una vista previa (vuelve a lo ultimo guardado).
	function Theme.LoadActivePalette()
		local raw = Theme.Store:get("palette")
		local gold = tonumber(Theme.Store:get("goldIntensity"))
		local overrides, any = {}, false
		if type(raw) == "table" then
			for key, v in pairs(raw) do
				if type(key) == "string" and PALETTE_SET[key] then
					local c = colorFrom(v)
					if c then
						overrides[key] = c
						any = true
					end
				end
			end
		end
		if any or (gold ~= nil and gold ~= 1) or next(Theme.PaletteUser) ~= nil or Theme.GoldIntensity ~= 1 then
			Theme.SetPalette(overrides, gold or 1, false)
		end
		return any or (gold ~= nil and gold ~= 1)
	end

	-- ---- Validacion y datos de tema (archivos importados: SOLO propiedades visuales permitidas, jamas codigo) ----
	local function cleanText(v, maxLen, default)
		if type(v) ~= "string" then return default end
		v = v:gsub("[%c]", " "):gsub("^%s+", ""):gsub("%s+$", "")
		if v == "" then return default end
		return v:sub(1, maxLen)
	end

	-- Devuelve (datosLimpios) o (nil, motivo). Solo conserva: formatVersion, kind, name, description, palette (11 roles RGB 0-255),
	-- goldIntensity y savedAt. Todo lo demas se descarta.
	function Theme.Validate(data)
		if type(data) ~= "table" then return nil, "the theme is not a table" end
		if not Util.isPlainData(data) then return nil, "the theme contains non-data values" end
		local fv = tonumber(data.formatVersion)
		if not fv then return nil, "missing formatVersion" end
		if fv > QBH.Formats.Theme then
			return nil, "theme format v" .. tostring(fv) .. " is newer than this version supports (v" .. QBH.Formats.Theme .. ")"
		end
		-- (aqui iran las migraciones de formatos antiguos; el formato 1 es el primero)
		if data.kind ~= nil and data.kind ~= "theme" then return nil, "not a theme file" end
		if type(data.palette) ~= "table" then return nil, "missing palette" end
		local clean = {formatVersion = QBH.Formats.Theme, kind = "theme", palette = {}}
		clean.name = cleanText(data.name, 40, "Theme")
		clean.description = cleanText(data.description, 200, "")
		local count = 0
		for key, v in pairs(data.palette) do
			if type(key) == "string" and PALETTE_SET[key] then
				local c = colorFrom(v)
				if not c then return nil, "invalid color for '" .. key .. "'" end
				clean.palette[key] = rgbOf(c)
				count = count + 1
			end
		end
		if count == 0 then return nil, "the palette has no valid colors" end
		local gi = tonumber(data.goldIntensity)
		if gi and gi == gi then clean.goldIntensity = clamp(gi, 0.2, 1.5) end
		clean.savedAt = tonumber(data.savedAt)
		return clean
	end

	-- Datos del tema ACTUAL (paleta completa) listos para guardar o exportar.
	function Theme.Data(name, description)
		local palette = {}
		for _, key in ipairs(QBH.PaletteKeys) do palette[key] = rgbOf(Theme.PaletteUser[key] or QBH.PaletteBase[key]) end
		return {
			formatVersion = QBH.Formats.Theme, kind = "theme",
			name = cleanText(name, 40, "Theme"), description = cleanText(description, 200, ""),
			palette = palette, goldIntensity = Theme.GoldIntensity, savedAt = os.time(),
		}
	end

	-- Aplica datos ya validados (Theme.Validate). persist = true los guarda como tema activo.
	function Theme.ApplyData(clean, persist)
		local overrides = {}
		for key, raw in pairs(clean.palette) do
			local c = colorFrom(raw)
			if c then overrides[key] = c end
		end
		return Theme.SetPalette(overrides, clean.goldIntensity or 1, persist)
	end

	-- ---- Biblioteca de temas: Themes/Custom/<Nombre>.json (exportar a Themes/Export, importar desde Themes/Import) ----
	local Lib = {}
	Theme.Lib = Lib

	local function customPath(stem) return Storage.Paths.ThemesCustom .. "/" .. stem .. ".json" end
	local function stemOf(fileName) return (fileName:gsub("%.[Jj][Ss][Oo][Nn]$", "")) end

	local function sameTheme(a, b)
		if a.name ~= b.name or (a.goldIntensity or 1) ~= (b.goldIntensity or 1) then return false end
		for key in pairs(PALETTE_SET) do
			local ca, cb = a.palette[key], b.palette[key]
			if (ca == nil) ~= (cb == nil) then return false end
			if ca and (ca.r ~= cb.r or ca.g ~= cb.g or ca.b ~= cb.b) then return false end
		end
		return true
	end

	-- Lee y valida un tema guardado. id "Default" = la paleta original de QueenBee H.
	function Lib.Get(id)
		if id == "Default" then
			local palette = {}
			for _, key in ipairs(QBH.PaletteKeys) do palette[key] = rgbOf(QBH.PaletteBase[key]) end
			return {formatVersion = QBH.Formats.Theme, kind = "theme", name = "Default", description = "", palette = palette, goldIntensity = 1}
		end
		local data = Storage.ReadJSON(customPath(cleanName(id)), nil)
		if data == nil then return nil, "theme not found" end
		return Theme.Validate(data)
	end

	-- Lista: {id, name, nameId, description, builtin, savedAt}. El primero es siempre el tema original.
	function Lib.List()
		local out = {{id = "Default", name = "Default", nameId = "UI.Themes.Default", description = "", builtin = true}}
		for _, file in ipairs(Storage.ListFiles(Storage.Paths.ThemesCustom, ".json")) do
			local stem = stemOf(file.Name)
			local clean = Lib.Get(stem)
			if clean then
				table.insert(out, {id = stem, name = clean.name, description = clean.description, savedAt = clean.savedAt})
			end
		end
		return out
	end

	-- Guarda el tema actual con nombre y descripcion. Devuelve (true, id) o (false, motivo).
	function Lib.Save(name, description)
		name = cleanText(name, 40, nil)
		if not name then return false, "invalid name" end
		local stem = cleanName(name)
		if stem == "" or stem:lower() == "default" or stem:gsub("_", "") == "" then return false, "invalid name" end
		local ok, err = Storage.WriteJSON(customPath(stem), Theme.Data(name, description))
		if not ok then return false, err end
		Theme.Store:set("themeName", name)
		return true, stem
	end

	function Lib.Load(id, persist)
		local clean, err = Lib.Get(id)
		if not clean then return false, err end
		Theme.ApplyData(clean, persist)
		if persist then Theme.Store:set("themeName", clean.name) end
		return true
	end

	function Lib.Delete(id)
		if id == "Default" then return false, "the default theme cannot be deleted" end
		return Storage.Delete(customPath(cleanName(id)))
	end

	-- Duplica un tema (incluido el original) con otro nombre.
	function Lib.Duplicate(id, newName)
		local clean, err = Lib.Get(id)
		if not clean then return false, err end
		newName = cleanText(newName, 40, nil)
		if not newName then return false, "invalid name" end
		local stem = cleanName(newName)
		if stem == "" or stem:lower() == "default" then return false, "invalid name" end
		clean.name = newName
		clean.savedAt = os.time()
		local ok, werr = Storage.WriteJSON(customPath(stem), clean)
		if not ok then return false, werr end
		return true, stem
	end

	-- Texto JSON de un tema (para copiar y compartir).
	function Lib.ExportText(id)
		local clean, err = Lib.Get(id)
		if not clean then return nil, err end
		local ok, json = pcall(HttpService.JSONEncode, HttpService, clean)
		if not ok then return nil, json end
		return json
	end

	-- Escribe el tema en Themes/Export/<Nombre>.json (sin pisar exportaciones anteriores). Devuelve (true, rutaRelativa).
	function Lib.Export(id)
		local json, err = Lib.ExportText(id)
		if not json then return false, err end
		local clean = Lib.Get(id)
		local file = Storage.UniqueName(Storage.Paths.ThemesExport, clean and clean.name or "theme", ".json")
		local rel = Storage.Paths.ThemesExport .. "/" .. file
		local ok, werr = Storage.Write(rel, json)
		if not ok then return false, werr end
		return true, rel
	end

	-- Importa un tema desde texto JSON: se valida y se guarda en Themes/Custom. Si ya existe uno IGUAL no se duplica.
	-- Devuelve (true, id, "new"|"exists") o (false, motivo).
	function Lib.ImportText(text)
		if type(text) ~= "string" or text == "" then return false, "empty text" end
		if #text > MAX_TEXT then return false, "the theme is too large" end
		local okJ, data = pcall(HttpService.JSONDecode, HttpService, text)
		if not okJ then return false, "invalid JSON" end
		local clean, err = Theme.Validate(data)
		if not clean then return false, err end
		local stem = cleanName(clean.name)
		if stem == "" or stem:lower() == "default" then stem = "Imported" end
		local existing = Storage.FileExists(customPath(stem)) and Lib.Get(stem) or nil
		if existing then
			if sameTheme(existing, clean) then return true, stem, "exists" end
			stem = stemOf(Storage.UniqueName(Storage.Paths.ThemesCustom, stem, ".json"))
			clean.name = cleanText(clean.name .. " (imported)", 40, "Imported")
		end
		clean.savedAt = os.time()
		local ok, werr = Storage.WriteJSON(customPath(stem), clean)
		if not ok then return false, werr end
		return true, stem, "new"
	end

	-- Importa todos los .json de Themes/Import (los archivos de origen NO se tocan; los repetidos se omiten).
	-- Devuelve {Imported, Skipped, Failed, Errors = {{file, reason}}}.
	function Lib.ScanImport()
		local report = {Imported = 0, Skipped = 0, Failed = 0, Errors = {}}
		for _, file in ipairs(Storage.ListFiles(Storage.Paths.ThemesImport, ".json")) do
			local okR, text = Storage.Read(Storage.Paths.ThemesImport .. "/" .. file.Name)
			if okR then
				local ok, _, state = Lib.ImportText(text)
				if ok and state == "new" then
					report.Imported = report.Imported + 1
				elseif ok then
					report.Skipped = report.Skipped + 1
				else
					report.Failed = report.Failed + 1
					table.insert(report.Errors, {file = file.Name, reason = tostring(_)})
				end
			else
				report.Failed = report.Failed + 1
				table.insert(report.Errors, {file = file.Name, reason = tostring(text)})
			end
		end
		return report
	end
end

-- Estado de la UI (equivale a los locals del FUNCTIONS original; lo usan las partes 5+) ----------
local States = {}
local toggleStates = {}
local rangeValueStates = {}
local AREA = Converted["_Area1"]          -- ScrollingFrame de contenido  (original: Menu.Area.Area)
local AREACONTAINER = Converted["_Area"]  -- contenedor del area         (original: Menu.Area)
local AREAModuleSelected = nil
local fBSF = Converted["_FloatingButtonSetting"]

local floatingButtonObjects = {}
local floatingButtonInvisibility = {}
local floatingButtonDraggers = {}
local floatingButtonKeybinds = {}
local floatingButtonConnections = {}
-- (original: getgenv().fBSFButton / fBSFRealButton / fBSF_ButtonDragger y el local fBSFResizeDragger)
local fBS = {ResizeDragger = nil, Button = nil, RealButton = nil, ButtonDragger = nil}

local selected = Instance.new("ObjectValue")
selected.Name = "Selected"
selected.Parent = Converted["_QBH"]

local icons = {
	info = "rbxassetid://11780939099",
	x = "rbxassetid://10002373478",
	cross = "rbxassetid://10002373478",
	check = "rbxassetid://11604833061"
}

local incomingNotif = false

-- [QBH v3] Ganchos de cierre: cada sistema nuevo (traducciones, atajos, copias automaticas, diagnostico...) registra aqui
-- su limpieza (QBH.DestroyHooks) y QBH.Destroy la ejecuta al cerrar o reiniciar el hub.
QBH.DestroyHooks = {}

-- Cierre limpio: guarda todo, desconecta eventos, libera memoria y destruye la UI (Parte 1 lo invoca al re-ejecutar).
-- (los ayudantes wipe/disconnectAny viven dentro de la funcion para no gastar locals del chunk principal)
function QBH.Destroy()
	local function wipe(t)
		if type(t) == "table" then
			for k in pairs(t) do t[k] = nil end
		end
	end
	local function disconnectAny(v)
		if typeof(v) == "RBXScriptConnection" then
			pcall(function() v:Disconnect() end)
		elseif type(v) == "table" then
			for _, inner in pairs(v) do
				if typeof(inner) == "RBXScriptConnection" then pcall(function() inner:Disconnect() end) end
			end
		end
	end
	for _, hook in ipairs(QBH.FlushHooks) do QBH.Safe("flush", hook) end
	Log.flush()
	for _, hook in ipairs(QBH.DestroyHooks) do QBH.Safe("destroy hook", hook) end -- [QBH v3]
	QBH.DestroyHooks = {}
	QBH.Perf.Clear()
	for _, conn in ipairs(QBH.Connections) do
		pcall(function() conn:Disconnect() end)
	end
	QBH.Connections = {}
	QBH.ConnGroups = {}
	for _, dragger in pairs(floatingButtonDraggers) do
		if type(dragger) == "table" and dragger.Disable then pcall(dragger.Disable, dragger) end
	end
	if type(fBS.ResizeDragger) == "table" and fBS.ResizeDragger.Disable then pcall(fBS.ResizeDragger.Disable, fBS.ResizeDragger) end
	for _, c in pairs(floatingButtonConnections) do disconnectAny(c) end
	if Converted["_QBH"] then pcall(function() Converted["_QBH"]:Destroy() end) end
	-- liberar memoria: tablas de estado, listas del tema y oyentes
	wipe(States) wipe(toggleStates) wipe(rangeValueStates)
	wipe(floatingButtonObjects) wipe(floatingButtonInvisibility) wipe(floatingButtonDraggers)
	wipe(floatingButtonKeybinds) wipe(floatingButtonConnections)
	for _, list in pairs(themeLists) do
		list.arr = {}
		list.set = {}
	end
	Theme.Listeners = {}
	wipe(Config.Live) -- [QBH v3]
	Storage.KnownDirs = {}
	if QBH.Env.QBH_THEME == Theme.colors then QBH.Env.QBH_THEME = nil end
	if QBH.Env.QueenBeeH == QBH then QBH.Env.QueenBeeH = nil end
end

-- [QBH] Arranque del almacenamiento: DEBE ejecutarse antes de crear cualquier control (las partes 5-8 restauran
-- valores guardados al construirse). Sin esto Config.Data estaria vacio y Config.Save sobrescribiria Config/Custom.json.
-- Aqui tambien se ejecuta la migracion automatica desde YARHM_Custom.
Storage.Init()
Config.Load()
-- ============================================================
-- [QBH v3] PARTE 4b (NUEVA): Traducciones (I18n), Apariencia y Perfiles
-- Se inserta justo despues de Config.Load() y antes de "UI Engine I" (linea 2955 del original v2.0.0).
-- Todo vive dentro de bloques do ... end y se expone como QBH.I18n / QBH.Appearance / QBH.Profiles
-- (el chunk principal esta cerca del limite de 200 variables locales).
-- Los archivos de texto deben guardarse en UTF-8 (el espanol lleva acentos y signos de apertura).
-- ============================================================

-- ------------------------------------------------------------
-- [QBH v3] 1) TRADUCCIONES ES / EN
-- IDs con forma "UI.Seccion.Nombre". Orden de busqueda de un texto de interfaz:
--   idioma actual -> ingles -> texto por defecto del propio elemento (o del modulo) -> parte final del ID.
-- Un texto traducido NUNCA queda vacio: si falta la traduccion se muestra el texto por defecto.
-- Los modulos aportan sus textos con QBH.I18n.RegisterModule(idModulo, {default = "en", languages = {es = {...}, en = {...}}}).
-- ------------------------------------------------------------
do
	local I18n = {
		Languages = {es = "Español", en = "English"},
		Order = {"es", "en"},
		Dict = {es = {}, en = {}},
		Modules = {},        -- traducciones integradas de cada modulo: [idModulo] = {default, version, languages}
		UserModules = {},    -- traducciones del usuario (Language/Modules): [idModulo][idioma] = {id = texto}; tienen prioridad
		Current = "en",
		Fallback = "en",
		Pending = nil,       -- idioma guardado que aun no existe (se resuelve al cargar archivos de idioma)
		Bound = setmetatable({}, {__mode = "k"}), -- objeto -> {propiedad -> {key, owner, default}}
		Listeners = {},
		Store = Storage.KV(Storage.Paths.Language),
	}
	QBH.I18n = I18n

	local MAX_ENTRIES, MAX_TEXT, MAX_FILE = 3000, 400, 262144

	local function validLang(code)
		return type(code) == "string" and #code >= 2 and #code <= 8 and code:match("^%a[%a%-]*$") ~= nil
	end

	-- Solo conserva pares id(texto) -> texto(texto). Devuelve (limpio, aceptados, descartados).
	local function cleanStrings(tbl)
		local out, count, dropped = {}, 0, 0
		if type(tbl) ~= "table" then return out, 0, 0 end
		for id, text in pairs(tbl) do
			if type(id) == "string" and #id > 0 and #id <= 120 and type(text) == "string" and text ~= "" and count < MAX_ENTRIES then
				out[id] = text:sub(1, MAX_TEXT)
				count = count + 1
			else
				dropped = dropped + 1
			end
		end
		return out, count, dropped
	end

	-- "UI.Settings.TitleText" -> "Title Text" (ultimo recurso, para que jamas quede un texto vacio)
	local function prettify(id)
		local last = tostring(id):match("([^%.]+)$") or tostring(id)
		last = last:gsub("(%l)(%u)", "%1 %2"):gsub("_", " ")
		return last
	end

	local function lookup(lang, id, owner)
		if owner then
			local user = I18n.UserModules[owner]
			local s = user and user[lang] and user[lang][id]
			if s then return s end
			local m = I18n.Modules[owner]
			s = m and m.languages[lang] and m.languages[lang][id]
			if s then return s end
		end
		local d = I18n.Dict[lang]
		return d and d[id] or nil
	end

	local function resolve(id, owner)
		local text = lookup(I18n.Current, id, owner)
		if text == nil and I18n.Fallback ~= I18n.Current then text = lookup(I18n.Fallback, id, owner) end
		return text
	end

	-- Anade o reemplaza textos de un idioma. Devuelve la cantidad aceptada.
	function I18n.Add(lang, tbl)
		if not validLang(lang) then return 0 end
		lang = lang:lower()
		local clean, count = cleanStrings(tbl)
		if not I18n.Dict[lang] then I18n.Dict[lang] = {} end
		for id, text in pairs(clean) do I18n.Dict[lang][id] = text end
		return count
	end

	function I18n.Raw(id, lang)
		return lookup(lang or I18n.Current, id, nil)
	end

	-- Texto traducido por ID. default = texto de respaldo; los argumentos extra se aplican con string.format.
	function I18n.T(id, default, ...)
		local text = resolve(id, nil)
		if text == nil then text = default end
		if text == nil or text == "" then text = prettify(id) end
		if select("#", ...) > 0 then
			local ok, res = pcall(string.format, text, ...)
			if ok then text = res end
		end
		return text
	end

	-- Traduce un texto "literal o ID" (por ejemplo el nombre de un control de modulo). Si no hay traduccion, devuelve el
	-- mismo texto: los nombres originales se siguen usando para los ids de configuracion y NUNCA se alteran.
	function I18n.Tr(text, ownerId)
		if type(text) ~= "string" or text == "" then return text end
		local found = resolve(text, ownerId)
		if found then return found end
		if text:match("^%u[%w_]*%.[%w_]+%.[%w_%.]+$") then return prettify(text) end -- parece un ID sin traducir
		return text
	end

	local function applyBinding(obj, prop, b)
		local text = resolve(b.key, b.owner)
		if text == nil then text = b.default end
		if text == nil or text == "" then text = (prop == "PlaceholderText") and "" or prettify(b.key) end
		local ok, cur = pcall(function() return obj[prop] end)
		if ok and cur ~= text then pcall(function() obj[prop] = text end) end
	end

	-- Vincula una propiedad de texto de un objeto a un ID. Se actualiza solo al cambiar de idioma.
	function I18n.Bind(obj, prop, key, ownerId, default)
		if typeof(obj) ~= "Instance" or type(key) ~= "string" or key == "" then return false end
		prop = prop or "Text"
		local map = I18n.Bound[obj]
		if not map then
			map = {}
			I18n.Bound[obj] = map
		end
		if default == nil then
			local ok, cur = pcall(function() return obj[prop] end)
			if ok and type(cur) == "string" and cur ~= "" then default = cur end
		end
		map[prop] = {key = key, owner = ownerId, default = default}
		applyBinding(obj, prop, map[prop])
		return true
	end

	-- Plantillas marcadas con QBH.I18nMark: el texto que traen es el texto por defecto y se guarda en QBHdef_*.
	local function bindAttr(obj, prop, id, defAttr)
		local default = obj:GetAttribute(defAttr)
		if type(default) ~= "string" then
			local ok, cur = pcall(function() return obj[prop] end)
			if ok and type(cur) == "string" then
				default = cur
				obj:SetAttribute(defAttr, cur)
			end
		end
		I18n.Bind(obj, prop, id, nil, default)
	end

	function I18n.BindAttrs(obj)
		local okA, id = pcall(obj.GetAttribute, obj, "QBHi18n")
		if okA and type(id) == "string" then bindAttr(obj, "Text", id, "QBHdef_Text") end
		local okP, pid = pcall(obj.GetAttribute, obj, "QBHi18nPh")
		if okP and type(pid) == "string" then bindAttr(obj, "PlaceholderText", pid, "QBHdef_PlaceholderText") end
	end

	function I18n.Refresh()
		for obj, map in pairs(I18n.Bound) do
			for prop, b in pairs(map) do applyBinding(obj, prop, b) end
		end
		for _, fn in ipairs(I18n.Listeners) do task.spawn(pcall, fn, I18n.Current) end
	end

	-- Cambia el idioma sin reiniciar. silent = true no lo guarda (vista previa).
	function I18n.SetLanguage(code, silent)
		code = type(code) == "string" and code:lower() or nil
		if not code or not I18n.Languages[code] then return false, "unknown language" end
		I18n.Current = code
		I18n.Pending = nil
		if not silent then I18n.Store:set("language", code) end
		I18n.Refresh()
		return true
	end

	-- Escucha cambios de idioma. Devuelve una funcion para dejar de escuchar. El codigo que arma textos por Lua (listas,
	-- titulos de pestana) debe reconstruirlos aqui.
	function I18n.OnChanged(fn)
		table.insert(I18n.Listeners, fn)
		return function()
			local i = table.find(I18n.Listeners, fn)
			if i then table.remove(I18n.Listeners, i) end
		end
	end

	-- Traducciones aportadas por un modulo (integradas en su codigo).
	function I18n.RegisterModule(ownerId, def)
		if type(ownerId) ~= "string" or ownerId == "" or #ownerId > 60 or type(def) ~= "table" then
			return false, "invalid module translation"
		end
		local entry = {default = "en", version = tonumber(def.version) or 1, languages = {}}
		if validLang(def.default) then entry.default = def.default:lower() end
		local total = 0
		if type(def.languages) == "table" then
			for lang, strings in pairs(def.languages) do
				if validLang(lang) then
					local clean, n = cleanStrings(strings)
					if n > 0 then
						entry.languages[lang:lower()] = clean
						total = total + n
					end
				end
			end
		end
		I18n.Modules[ownerId] = entry
		I18n.Refresh()
		return true, total
	end

	-- Lee Language/Custom (idiomas del usuario) y Language/Modules (traducciones de modulos). Archivos que empiezan con "_"
	-- (plantillas exportadas) se ignoran. Todo se valida: solo texto, nunca codigo.
	function I18n.LoadFiles()
		local report = {Loaded = 0, Failed = 0, Errors = {}}
		local function fail(file, why)
			report.Failed = report.Failed + 1
			table.insert(report.Errors, {file = file, reason = why})
		end
		local function readData(folder, file)
			if file.Name:sub(1, 1) == "_" then return nil end
			local ok, text = Storage.Read(folder .. "/" .. file.Name)
			if not ok or type(text) ~= "string" then
				fail(file.Name, "unreadable")
				return nil
			end
			if #text > MAX_FILE then
				fail(file.Name, "file too large")
				return nil
			end
			local okJ, data = pcall(HttpService.JSONDecode, HttpService, text)
			if not okJ or type(data) ~= "table" then
				fail(file.Name, "invalid JSON")
				return nil
			end
			local fv = tonumber(data.formatVersion)
			if not fv or fv > QBH.Formats.Language then
				fail(file.Name, "unsupported formatVersion")
				return nil
			end
			return data
		end
		for _, file in ipairs(Storage.ListFiles(Storage.Paths.LanguageCustom, ".json")) do
			local data = readData(Storage.Paths.LanguageCustom, file)
			if data then
				local lang = type(data.language) == "string" and data.language:lower() or nil
				local strings, count = cleanStrings(data.strings)
				if not validLang(lang) or count == 0 then
					fail(file.Name, "no valid language or strings")
				else
					I18n.Add(lang, strings)
					if not I18n.Languages[lang] then
						local name = type(data.name) == "string" and data.name:gsub("%c", " "):sub(1, 30) or ""
						I18n.Languages[lang] = name ~= "" and name or lang:upper()
						table.insert(I18n.Order, lang)
					end
					report.Loaded = report.Loaded + 1
				end
			end
		end
		for _, file in ipairs(Storage.ListFiles(Storage.Paths.LanguageModules, ".json")) do
			local data = readData(Storage.Paths.LanguageModules, file)
			if data then
				local owner = type(data.module) == "string" and data.module or nil
				local lang = type(data.language) == "string" and data.language:lower() or nil
				local strings, count = cleanStrings(data.strings)
				if not owner or owner == "" or #owner > 60 or not validLang(lang) or count == 0 then
					fail(file.Name, "no valid module, language or strings")
				else
					I18n.UserModules[owner] = I18n.UserModules[owner] or {}
					local dst = I18n.UserModules[owner][lang] or {}
					for id, text in pairs(strings) do dst[id] = text end
					I18n.UserModules[owner][lang] = dst
					report.Loaded = report.Loaded + 1
				end
			end
		end
		if I18n.Pending and I18n.Languages[I18n.Pending] then
			I18n.SetLanguage(I18n.Pending, true)
		elseif report.Loaded > 0 then
			I18n.Refresh()
		end
		return report
	end

	-- Escribe Language/Custom/_template_<idioma>.json con TODOS los textos para traducir (el prefijo "_" evita que se cargue
	-- como idioma). Copia el archivo sin el "_", traduce los valores y QueenBee H lo carga al iniciar.
	function I18n.ExportTemplate(lang)
		lang = type(lang) == "string" and lang:lower() or I18n.Current
		if not validLang(lang) then return false, "invalid language" end
		local strings = {}
		for id, text in pairs(I18n.Dict[I18n.Fallback]) do
			strings[id] = (I18n.Dict[lang] and I18n.Dict[lang][id]) or text
		end
		local data = {formatVersion = QBH.Formats.Language, kind = "language", language = lang, name = I18n.Languages[lang] or lang, strings = strings}
		local rel = Storage.Paths.LanguageCustom .. "/_template_" .. lang .. ".json"
		local ok, err = Storage.WriteJSON(rel, data)
		if not ok then return false, err end
		return true, rel
	end

	-- {Total, Translated, Missing = {ids (maximo 100)}} respecto al ingles.
	function I18n.Coverage(lang)
		lang = lang or I18n.Current
		local report = {Total = 0, Translated = 0, Missing = {}}
		for id in pairs(I18n.Dict[I18n.Fallback]) do
			report.Total = report.Total + 1
			if I18n.Dict[lang] and I18n.Dict[lang][id] then
				report.Translated = report.Translated + 1
			else
				table.insert(report.Missing, id)
			end
		end
		table.sort(report.Missing)
		while #report.Missing > 100 do table.remove(report.Missing) end
		return report
	end

	-- Lista para el selector: {code, name, current}.
	function I18n.List()
		local out = {}
		for _, code in ipairs(I18n.Order) do
			table.insert(out, {code = code, name = I18n.Languages[code] or code, current = code == I18n.Current})
		end
		return out
	end

	-- Elige el idioma (guardado > idioma de Roblox > ingles) y vincula las plantillas marcadas.
	function I18n.Init()
		local saved = I18n.Store:get("language")
		local code
		if type(saved) == "string" and I18n.Languages[saved] then
			code = saved
		else
			if type(saved) == "string" then I18n.Pending = saved end
			local locale = ""
			pcall(function() locale = game:GetService("LocalizationService").RobloxLocaleId or "" end)
			if locale == "" then pcall(function() locale = Players.LocalPlayer.LocaleId or "" end) end
			code = tostring(locale):lower():sub(1, 2) == "es" and "es" or "en"
		end
		I18n.Current = code
		pcall(function()
			local root = Converted["_QBH"]
			if root then
				for _, d in ipairs(root:GetDescendants()) do I18n.BindAttrs(d) end
			end
		end)
		I18n.Refresh()
	end

	table.insert(QBH.DestroyHooks, function()
		I18n.Listeners = {}
		I18n.Modules = {}
		I18n.UserModules = {}
		I18n.Bound = setmetatable({}, {__mode = "k"})
	end)

	-- ---- Diccionario base. Cada parte de la interfaz anade sus propios IDs con QBH.I18n.Add("es"/"en", {...}) ----
	I18n.Add("en", {
		["UI.Common.Select"] = "Select...", ["UI.Common.Add"] = "Add", ["UI.Common.Cancel"] = "Cancel",
		["UI.Common.Yes"] = "Yes", ["UI.Common.No"] = "No", ["UI.Common.Accept"] = "Accept", ["UI.Common.Close"] = "Close",
		["UI.Common.Save"] = "Save", ["UI.Common.Delete"] = "Delete", ["UI.Common.Rename"] = "Rename",
		["UI.Common.Duplicate"] = "Duplicate", ["UI.Common.Reset"] = "Reset", ["UI.Common.Import"] = "Import",
		["UI.Common.Export"] = "Export", ["UI.Common.Apply"] = "Apply", ["UI.Common.Create"] = "Create",
		["UI.Common.Copy"] = "Copy", ["UI.Common.Confirm"] = "Confirm", ["UI.Common.Back"] = "Back",
		["UI.Common.Enabled"] = "Enabled", ["UI.Common.Disabled"] = "Disabled", ["UI.Common.None"] = "None",
		["UI.Common.Name"] = "Name", ["UI.Common.Description"] = "Description", ["UI.Common.Search"] = "Search",
		["UI.Common.Error"] = "Error", ["UI.Common.Warning"] = "Warning", ["UI.Common.Success"] = "Success",
		["UI.Common.Unavailable"] = "Unavailable", ["UI.Common.Refresh"] = "Refresh", ["UI.Common.Restore"] = "Restore",
		["UI.Common.Edit"] = "Edit", ["UI.Common.Load"] = "Load", ["UI.Common.Active"] = "Active",
		["UI.Common.Default"] = "Default", ["UI.Common.Preview"] = "Preview", ["UI.Common.Retry"] = "Retry",
		["UI.Common.Open"] = "Open", ["UI.Common.Remove"] = "Remove", ["UI.Common.Continue"] = "Continue",
		["UI.GitHub.AddTitle"] = "Add GitHub module",
		["UI.GitHub.AddPlaceholder"] = "github.com/user/repo  |  raw URL  |  .lua file  |  ...@commit",
		["UI.GitHub.AddWarning"] = "INSPECT THE CODE. ONLY AUTHORIZE WHAT YOU TRUST!",
		["UI.Hub.Tagline"] = "hive of modules", ["UI.Hub.TapMinimize"] = "Tap here to minimize.",
		["UI.Hub.SelectModule"] = "Select a module below",
		["UI.Floating.ToggleVisibility"] = "Toggle visibility", ["UI.Floating.ToggleLock"] = "Toggle lock",
		["UI.Floating.ResizeTip"] = "Drag the button around to resize!",
		["UI.Themes.Default"] = "Default",
		["UI.Profiles.Default"] = "Default", ["UI.Profiles.Performance"] = "Performance",
		["UI.Profiles.Minimal"] = "Minimal", ["UI.Profiles.Custom"] = "Custom",
		["UI.Profiles.DefaultDesc"] = "Balanced settings. Restores the standard QueenBee H experience.",
		["UI.Profiles.PerformanceDesc"] = "Smoother gameplay: fewer animations and no decorative effects. No features are disabled.",
		["UI.Profiles.MinimalDesc"] = "Simplified interface with essentials only. No modules or settings are removed.",
		["UI.Profiles.CustomDesc"] = "Your own combination of settings.",
		["UI.Profiles.Applied"] = "Profile applied: %s",
		["UI.Actions.CategoryProfiles"] = "Profiles",
		["UI.Actions.ProfileDefault"] = "Profile: Default", ["UI.Actions.ProfilePerformance"] = "Profile: Performance",
		["UI.Actions.ProfileMinimal"] = "Profile: Minimal",
	})
	I18n.Add("es", {
		["UI.Common.Select"] = "Seleccionar...", ["UI.Common.Add"] = "Añadir", ["UI.Common.Cancel"] = "Cancelar",
		["UI.Common.Yes"] = "Sí", ["UI.Common.No"] = "No", ["UI.Common.Accept"] = "Aceptar", ["UI.Common.Close"] = "Cerrar",
		["UI.Common.Save"] = "Guardar", ["UI.Common.Delete"] = "Eliminar", ["UI.Common.Rename"] = "Renombrar",
		["UI.Common.Duplicate"] = "Duplicar", ["UI.Common.Reset"] = "Restablecer", ["UI.Common.Import"] = "Importar",
		["UI.Common.Export"] = "Exportar", ["UI.Common.Apply"] = "Aplicar", ["UI.Common.Create"] = "Crear",
		["UI.Common.Copy"] = "Copiar", ["UI.Common.Confirm"] = "Confirmar", ["UI.Common.Back"] = "Volver",
		["UI.Common.Enabled"] = "Activado", ["UI.Common.Disabled"] = "Desactivado", ["UI.Common.None"] = "Ninguno",
		["UI.Common.Name"] = "Nombre", ["UI.Common.Description"] = "Descripción", ["UI.Common.Search"] = "Buscar",
		["UI.Common.Error"] = "Error", ["UI.Common.Warning"] = "Advertencia", ["UI.Common.Success"] = "Correcto",
		["UI.Common.Unavailable"] = "No disponible", ["UI.Common.Refresh"] = "Actualizar", ["UI.Common.Restore"] = "Restaurar",
		["UI.Common.Edit"] = "Editar", ["UI.Common.Load"] = "Cargar", ["UI.Common.Active"] = "Activo",
		["UI.Common.Default"] = "Predeterminado", ["UI.Common.Preview"] = "Vista previa", ["UI.Common.Retry"] = "Reintentar",
		["UI.Common.Open"] = "Abrir", ["UI.Common.Remove"] = "Quitar", ["UI.Common.Continue"] = "Continuar",
		["UI.GitHub.AddTitle"] = "Añadir módulo de GitHub",
		["UI.GitHub.AddPlaceholder"] = "github.com/usuario/repo  |  URL raw  |  archivo .lua  |  ...@commit",
		["UI.GitHub.AddWarning"] = "¡REVISA EL CÓDIGO! AUTORIZA SOLO LO QUE CONFÍES.",
		["UI.Hub.Tagline"] = "colmena de módulos", ["UI.Hub.TapMinimize"] = "Toca aquí para minimizar.",
		["UI.Hub.SelectModule"] = "Selecciona un módulo abajo",
		["UI.Floating.ToggleVisibility"] = "Alternar visibilidad", ["UI.Floating.ToggleLock"] = "Alternar bloqueo",
		["UI.Floating.ResizeTip"] = "¡Arrastra el botón para cambiar el tamaño!",
		["UI.Themes.Default"] = "Original",
		["UI.Profiles.Default"] = "Predeterminado", ["UI.Profiles.Performance"] = "Rendimiento",
		["UI.Profiles.Minimal"] = "Mínimo", ["UI.Profiles.Custom"] = "Personalizado",
		["UI.Profiles.DefaultDesc"] = "Ajustes equilibrados. Restaura la experiencia estándar de QueenBee H.",
		["UI.Profiles.PerformanceDesc"] = "Juego más fluido: menos animaciones y sin efectos decorativos. No se desactiva ninguna función.",
		["UI.Profiles.MinimalDesc"] = "Interfaz simplificada con lo esencial. No se elimina ningún módulo ni ajuste.",
		["UI.Profiles.CustomDesc"] = "Tu propia combinación de ajustes.",
		["UI.Profiles.Applied"] = "Perfil aplicado: %s",
		["UI.Actions.CategoryProfiles"] = "Perfiles",
		["UI.Actions.ProfileDefault"] = "Perfil: Predeterminado", ["UI.Actions.ProfilePerformance"] = "Perfil: Rendimiento",
		["UI.Actions.ProfileMinimal"] = "Perfil: Mínimo",
	})
end

-- ------------------------------------------------------------
-- [QBH v3] 2) APARIENCIA AVANZADA
-- Ajustes visuales independientes de los colores (los colores y la intensidad del dorado los guarda Theme).
-- Las partes de interfaz registran aqui sus "appliers" (uiScale, windowTransparency, buttonStyle, minimalUI,
-- performanceMode) con QBH.Appearance.RegisterApplier(clave, funcion): se ejecutan al registrar y en cada cambio.
-- ------------------------------------------------------------
do
	local Perf = QBH.Perf
	local Theme = QBH.Theme
	local A = {
		Defaults = {
			animSpeed = "normal", animTabs = true, animWindow = true, animButtons = true, effects = true,
			uiScale = 1, windowTransparency = 0, buttonStyle = "default", minimalUI = false, performanceMode = false,
			-- [QBH v4.0.0] estilo de los botones flotantes y animaciones que se pueden desactivar
			floatStyle = "solid", noFloatAnim = false, noHubOpenAnim = false, noHubDragAnim = false, noHubBorderAnim = false,
			noOrbBorderAnim = false, -- [QBH v4.0.2] borde del boton minimizado (esfera), independiente del borde del Hub
		},
		Ranges = {uiScale = {0.7, 1.4}, windowTransparency = {0, 0.6}, goldIntensity = {0.2, 1.5}},
		ButtonStyles = {"default", "compact", "rounded", "minimal", "outline"},
		FloatStyles = {"solid", "outline"}, -- [QBH v4.0.0] solid = relleno del tema, outline = solo borde dorado y letras
		AnimSpeeds = {"slow", "normal", "fast", "off"},
		Values = {},
		Appliers = {},
		Listeners = {},
		Store = Storage.KV(Storage.Paths.Appearance),
	}
	QBH.Appearance = A
	for k, v in pairs(A.Defaults) do A.Values[k] = v end

	local BOOLS = {animTabs = true, animWindow = true, animButtons = true, effects = true, minimalUI = true, performanceMode = true,
		noFloatAnim = true, noHubOpenAnim = true, noHubDragAnim = true, noHubBorderAnim = true, noOrbBorderAnim = true} -- [QBH v4.0.0]

	-- Devuelve el valor valido o nil (valor invalido: se ignora, nunca se aplica a medias).
	function A.Normalize(key, value)
		if key == "animSpeed" then
			return table.find(A.AnimSpeeds, value) and value or nil
		elseif key == "buttonStyle" then
			return table.find(A.ButtonStyles, value) and value or nil
		elseif key == "floatStyle" then -- [QBH v4.0.0]
			return table.find(A.FloatStyles, value) and value or nil
		elseif BOOLS[key] then
			-- [QBH v4.0.2] Antes: "type(value) == 'boolean' and value or nil" devolvia nil cuando value era false, y A.Set rechazaba SIEMPRE el
			-- valor "apagado" como invalido (por eso un toggle activado no se podia desactivar ni se guardaba el apagado).
			if type(value) == "boolean" then return value end
			return nil
		elseif A.Ranges[key] then
			local n = tonumber(value)
			if not n or n ~= n then return nil end
			local r = A.Ranges[key]
			return Util.round(math.clamp(n, r[1], r[2]), 2)
		end
		return nil
	end

	function A.Get(key)
		if key == "goldIntensity" then return Theme.GoldIntensity end
		return A.Values[key]
	end

	function A.GetAll()
		local out = Util.deepCopy(A.Values)
		out.goldIntensity = Theme.GoldIntensity
		return out
	end

	local function runAppliers(key)
		local list = A.Appliers[key]
		if not list then return end
		for _, fn in ipairs(list) do QBH.Safe("Appearance applier " .. key, fn, A.Values[key]) end
	end

	local function fire(key, value)
		for _, fn in ipairs(A.Listeners) do task.spawn(pcall, fn, key, value) end
	end

	local function persist()
		A.Store:set("settings", Util.deepCopy(A.Values))
	end

	-- Cambia un ajuste. noPersist = true (vista previa / aplicando un perfil): no escribe en disco.
	function A.Set(key, value, noPersist)
		local v = A.Normalize(key, value)
		if v == nil then return false, "invalid value for '" .. tostring(key) .. "'" end
		if key == "goldIntensity" then
			Theme.SetGoldIntensity(v, not noPersist)
		else
			A.Values[key] = v
			runAppliers(key)
			if not noPersist then persist() end
		end
		fire(key, v)
		return true
	end

	function A.Snapshot()
		return A.GetAll()
	end

	-- Devuelve (limpio, ignorados). Las claves que faltan quedan sin cambios al aplicar.
	function A.NormalizeSnapshot(raw)
		local clean, ignored = {}, {}
		if type(raw) ~= "table" then return clean, ignored end
		for key, value in pairs(raw) do
			local v = type(key) == "string" and A.Normalize(key, value) or nil
			if v ~= nil then clean[key] = v else table.insert(ignored, tostring(key)) end
		end
		table.sort(ignored)
		return clean, ignored
	end

	-- Aplica varios ajustes de una vez (perfiles, copias). Devuelve {Applied, Ignored = {claves}}.
	function A.ApplySnapshot(raw, noPersist)
		local clean, ignored = A.NormalizeSnapshot(raw)
		local applied = 0
		for key, v in pairs(clean) do
			if A.Set(key, v, true) then applied = applied + 1 end
		end
		if not noPersist then persist() end
		return {Applied = applied, Ignored = ignored}
	end

	-- Restablece los ajustes de apariencia (no toca los colores personalizados).
	function A.Reset()
		A.ApplySnapshot(A.Defaults, true)
		Theme.SetGoldIntensity(1, true)
		persist()
		return true
	end

	-- Salida de emergencia: vuelve a la apariencia ORIGINAL de QueenBee H (ajustes + paleta + dorado).
	function A.RestoreOriginal()
		A.ApplySnapshot(A.Defaults, true)
		Theme.ResetPalette(true)
		persist()
		return true
	end

	-- Registra una funcion que aplica un ajuste a la interfaz. Se llama de inmediato con el valor actual.
	-- Devuelve una funcion para retirarla.
	function A.RegisterApplier(key, fn)
		if type(key) ~= "string" or type(fn) ~= "function" then return function() end end
		A.Appliers[key] = A.Appliers[key] or {}
		table.insert(A.Appliers[key], fn)
		QBH.Safe("Appearance applier " .. key, fn, A.Values[key])
		return function()
			local list = A.Appliers[key]
			local i = list and table.find(list, fn)
			if i then table.remove(list, i) end
		end
	end

	function A.ApplyAll()
		for key in pairs(A.Defaults) do runAppliers(key) end
	end

	function A.OnChanged(fn)
		table.insert(A.Listeners, fn)
		return function()
			local i = table.find(A.Listeners, fn)
			if i then table.remove(A.Listeners, i) end
		end
	end

	-- Aplicadores integrados: animaciones (Performance Manager).
	A.RegisterApplier("animSpeed", function(v) Perf.SetAnimMode(v) end)
	A.RegisterApplier("animTabs", function(v) Perf.SetAnimCategory("tabs", v) end)
	A.RegisterApplier("animWindow", function(v) Perf.SetAnimCategory("window", v) end)
	A.RegisterApplier("animButtons", function(v) Perf.SetAnimCategory("buttons", v) end)
	A.RegisterApplier("effects", function(v) Perf.SetAnimCategory("effects", v) end)
	-- [QBH v4.0.2] noHubOpenAnim / noHubDragAnim / noHubBorderAnim / noOrbBorderAnim / noFloatAnim no se copian a Perf: cada animacion
	-- los lee de A.Get(...) al usarse y sus propios aplicadores (Hub y botones flotantes) solo refrescan lo suyo.

	-- Carga lo guardado (valores invalidos se descartan y quedan en su valor por defecto).
	function A.Load()
		local raw = A.Store:get("settings")
		local clean = A.NormalizeSnapshot(raw)
		for key, v in pairs(clean) do A.Values[key] = v end
		A.ApplyAll()
		A.Loaded = true
		return true
	end

	table.insert(QBH.DestroyHooks, function() A.Listeners = {} end)
end

-- ------------------------------------------------------------
-- [QBH v3] 3) PERFILES
-- Un perfil es una instantanea de DATOS (nunca codigo) dividida en secciones. Cada seccion la aporta un "provider":
--   language, theme, appearance, controls (valores de todos los modulos)  -> definidos aqui
--   modules, floating, shortcuts                                         -> los registran las partes siguientes
-- Aplicar un perfil omite con aviso lo que no exista (modulo no cargado, opcion eliminada). Nunca borra datos.
-- Presets: Default / Performance / Minimal (integrados, de solo lectura) y Custom (archivo del usuario).
-- Archivo: Profiles/<Nombre>.json = {formatVersion, kind="profile", name, description, createdAt, updatedAt, preset, data}.
-- ------------------------------------------------------------
do
	local A = QBH.Appearance
	local I18n = QBH.I18n
	local Theme = QBH.Theme
	local P = {
		Providers = {}, Order = {}, Busy = false, Listeners = {},
		Store = Storage.KV(Storage.Paths.ProfilesActive),
		MaxBytes = 524288,
	}
	QBH.Profiles = P

	local SECTION_ORDER = {"language", "theme", "appearance", "modules", "controls", "floating", "shortcuts"}
	local BUILTIN = {
		Default = {nameId = "UI.Profiles.Default", descId = "UI.Profiles.DefaultDesc"},
		Performance = {nameId = "UI.Profiles.Performance", descId = "UI.Profiles.PerformanceDesc"},
		Minimal = {nameId = "UI.Profiles.Minimal", descId = "UI.Profiles.MinimalDesc"},
	}
	local BUILTIN_ORDER = {"Default", "Performance", "Minimal"}
	local RESERVED = {default = true, performance = true, minimal = true, active = true}
	local PRESET_NAMES = {default = true, performance = true, minimal = true, custom = true}
	local SENSITIVE = {"token", "password", "secret", "apikey", "api_key", "webhook", "authorization", "credential"}

	local function cleanText(v, maxLen, default)
		if type(v) ~= "string" then return default end
		v = v:gsub("%c", " "):gsub("^%s+", ""):gsub("%s+$", "")
		if v == "" then return default end
		return v:sub(1, maxLen)
	end

	local function builtinId(id)
		if type(id) ~= "string" then return nil end
		for _, b in ipairs(BUILTIN_ORDER) do
			if b:lower() == id:lower() then return b end
		end
		return nil
	end

	local function filePath(stem) return Storage.Paths.Profiles .. "/" .. stem .. ".json" end
	local function stemOf(fileName) return (fileName:gsub("%.[Jj][Ss][Oo][Nn]$", "")) end

	local function fire(kind, id)
		for _, fn in ipairs(P.Listeners) do task.spawn(pcall, fn, kind, id) end
	end

	-- Texto canonico (claves ordenadas) para comparar dos perfiles sin depender del orden de JSON.
	local function canon(v)
		if type(v) == "table" then
			local keys = {}
			for k in pairs(v) do table.insert(keys, k) end
			table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
			local parts = {}
			for _, k in ipairs(keys) do table.insert(parts, tostring(k) .. "=" .. canon(v[k])) end
			return "{" .. table.concat(parts, ",") .. "}"
		end
		return type(v) .. ":" .. tostring(v)
	end

	-- ---- Proveedores de secciones ----
	function P.RegisterProvider(name, def)
		if type(name) ~= "string" or name == "" or type(def) ~= "table" or type(def.Capture) ~= "function" or type(def.Apply) ~= "function" then
			return false, "invalid provider"
		end
		if not P.Providers[name] then table.insert(P.Order, name) end
		P.Providers[name] = def
		return true
	end

	local function orderedNames(include)
		local out, seen = {}, {}
		for _, name in ipairs(SECTION_ORDER) do
			if P.Providers[name] or (include and include[name]) then
				table.insert(out, name)
				seen[name] = true
			end
		end
		local extra = {}
		for _, name in ipairs(P.Order) do
			if not seen[name] then table.insert(extra, name) end
		end
		if include then
			for name in pairs(include) do
				if not seen[name] and not table.find(extra, name) then table.insert(extra, name) end
			end
		end
		table.sort(extra)
		for _, name in ipairs(extra) do table.insert(out, name) end
		return out
	end

	-- Instantanea del estado actual. opts.exclude = {seccion = true} omite secciones.
	function P.Snapshot(opts)
		opts = opts or {}
		local data = {}
		for _, name in ipairs(orderedNames()) do
			if not (opts.exclude and opts.exclude[name]) then
				local ok, res = pcall(P.Providers[name].Capture)
				if ok and type(res) == "table" then
					data[name] = res
				elseif not ok then
					Log.warn("Profiles: capture failed for '" .. name .. "': " .. tostring(res))
				end
			end
		end
		return data
	end

	-- Warnings estandar: {reason, count, detail}
	P.Providers = {}
	P.RegisterProvider("language", {
		Capture = function() return {code = I18n.Current} end,
		Apply = function(data)
			local code = type(data.code) == "string" and data.code:lower() or nil
			if not code or not I18n.Languages[code] then
				return true, {{reason = "unavailable", count = 1, detail = "language " .. tostring(data.code)}}
			end
			I18n.SetLanguage(code)
			return true
		end,
	})
	P.RegisterProvider("theme", {
		Capture = function()
			local d = Theme.Data("Profile", "")
			return {palette = d.palette, goldIntensity = d.goldIntensity}
		end,
		Apply = function(data)
			local clean, err = Theme.Validate({formatVersion = QBH.Formats.Theme, kind = "theme", name = "Profile", palette = data.palette, goldIntensity = data.goldIntensity})
			if not clean then return false, tostring(err) end
			Theme.ApplyData(clean, true)
			return true
		end,
	})
	P.RegisterProvider("appearance", {
		Capture = function() return A.Snapshot() end,
		Apply = function(data)
			local report = A.ApplySnapshot(data, false)
			if #report.Ignored > 0 then
				return true, {{reason = "ignored", count = #report.Ignored, detail = table.concat(report.Ignored, ", ")}}
			end
			return true
		end,
	})
	P.RegisterProvider("controls", {
		Capture = function() return Config.Snapshot() end,
		Apply = function(data)
			local report = Config.ApplySnapshot(data)
			local warnings = {}
			if report.Pending > 0 then
				table.insert(warnings, {reason = "pending", count = report.Pending, detail = "options without a loaded module (saved, applied when the module loads)"})
			end
			if report.Failed > 0 then
				table.insert(warnings, {reason = "failed", count = report.Failed, detail = "unreadable or rejected values"})
			end
			return true, warnings
		end,
	})

	-- ---- Presets integrados ----
	local function themeSection(clean)
		return {palette = clean.palette, goldIntensity = clean.goldIntensity or 1}
	end

	local function presetData(id)
		if id == "Default" then
			local app = Util.deepCopy(A.Defaults)
			app.goldIntensity = 1
			return {theme = themeSection(Theme.Lib.Get("Default")), appearance = app}
		elseif id == "Performance" then
			return {appearance = {animSpeed = "fast", animTabs = false, animButtons = false, animWindow = true, effects = false,
				windowTransparency = 0, performanceMode = true}}
		end
		return {appearance = {animSpeed = "fast", animTabs = false, animButtons = false, animWindow = false, effects = false,
			buttonStyle = "minimal", windowTransparency = 0, minimalUI = true}}
	end

	local function builtinProfile(id)
		local b = BUILTIN[id]
		return {formatVersion = QBH.Formats.Profile, kind = "profile", id = id, name = I18n.T(b.nameId), description = I18n.T(b.descId),
			preset = id:lower(), createdAt = 0, updatedAt = 0, data = presetData(id), builtin = true}
	end

	-- ---- Validacion ----
	-- Devuelve (perfilLimpio) o (nil, motivo). Solo datos planos; secciones desconocidas se conservan (se avisan al aplicar).
	function P.Validate(raw)
		if type(raw) ~= "table" then return nil, "the profile is not a table" end
		if not Util.isPlainData(raw) then return nil, "the profile contains non-data values" end
		local fv = tonumber(raw.formatVersion)
		if not fv or fv < 1 then return nil, "missing or invalid formatVersion" end
		if fv > QBH.Formats.Profile then
			return nil, "profile format v" .. tostring(fv) .. " is newer than this version supports (v" .. QBH.Formats.Profile .. ")"
		end
		-- (aqui iran las migraciones de formatos antiguos; el formato 1 es el primero)
		if raw.kind ~= nil and raw.kind ~= "profile" then return nil, "not a profile file" end
		if type(raw.data) ~= "table" then return nil, "missing data" end
		local clean = {formatVersion = QBH.Formats.Profile, kind = "profile", data = {}}
		clean.name = cleanText(raw.name, 40, nil)
		if not clean.name then return nil, "missing name" end
		clean.description = cleanText(raw.description, 200, "")
		if type(raw.preset) == "string" and PRESET_NAMES[raw.preset:lower()] then clean.preset = raw.preset:lower() end
		clean.createdAt = tonumber(raw.createdAt) or os.time()
		clean.updatedAt = tonumber(raw.updatedAt) or clean.createdAt
		local sections = 0
		for name, section in pairs(raw.data) do
			if type(name) == "string" and #name <= 32 and type(section) == "table" then
				clean.data[name] = section
				sections = sections + 1
			end
		end
		if sections == 0 then return nil, "the profile has no sections" end
		local controls = clean.data.controls
		if controls then
			local n = 0
			for id in pairs(controls) do
				n = n + 1
				if type(id) ~= "string" or #id > 200 or n > 5000 then return nil, "invalid controls section" end
			end
		end
		return clean
	end

	-- ---- Biblioteca ----
	function P.Get(id)
		local b = builtinId(id)
		if b then return builtinProfile(b) end
		local stem = Util.cleanName(id or "")
		if stem == "" then return nil, "profile not found" end
		local raw = Storage.ReadJSON(filePath(stem), nil)
		if raw == nil then return nil, "profile not found" end
		local clean, err = P.Validate(raw)
		if not clean then return nil, err end
		clean.id = stem
		return clean
	end

	function P.GetActive()
		local id = P.Store:get("active")
		if type(id) ~= "string" then return "Default" end
		local b = builtinId(id)
		if b then return b end
		if Storage.FileExists(filePath(Util.cleanName(id))) then return Util.cleanName(id) end
		return "Default"
	end

	function P.GetAutoSave()
		local v = P.Store:get("autoSave")
		if v == nil then return true end
		return v == true
	end

	function P.SetAutoSave(enabled)
		P.Store:set("autoSave", enabled == true)
		return true
	end

	-- Lista: {id, name, nameId, description, builtin, preset, active, updatedAt}. Primero los presets integrados.
	function P.List()
		local active = P.GetActive()
		local out = {}
		for _, id in ipairs(BUILTIN_ORDER) do
			local b = BUILTIN[id]
			table.insert(out, {id = id, name = I18n.T(b.nameId), nameId = b.nameId, description = I18n.T(b.descId), builtin = true, preset = id:lower(), active = active == id})
		end
		for _, file in ipairs(Storage.ListFiles(Storage.Paths.Profiles, ".json")) do
			local stem = stemOf(file.Name)
			if not RESERVED[stem:lower()] then
				local clean = P.Get(stem)
				if clean then
					table.insert(out, {id = stem, name = clean.name, description = clean.description, builtin = false, preset = clean.preset, active = active == stem, updatedAt = clean.updatedAt})
				end
			end
		end
		return out
	end

	local function writeProfile(stem, clean)
		local out = Util.deepCopy(clean)
		out.id = nil
		out.builtin = nil
		return Storage.WriteJSON(filePath(stem), out)
	end

	local function newStem(name, overwrite)
		name = cleanText(name, 40, nil)
		if not name then return nil, "invalid name" end
		local stem = Util.cleanName(name)
		if stem:gsub("_", "") == "" then return nil, "invalid name" end
		if RESERVED[stem:lower()] then return nil, "reserved name" end
		if not overwrite and Storage.FileExists(filePath(stem)) then return nil, "a profile with that name already exists" end
		return stem, name
	end

	-- Crea un perfil con el estado actual. opts = {overwrite, exclude, data}. Devuelve (true, id) o (false, motivo).
	function P.Create(name, description, opts)
		opts = opts or {}
		local stem, cleanName = newStem(name, opts.overwrite)
		if not stem then return false, cleanName end
		local now = os.time()
		local profile = {formatVersion = QBH.Formats.Profile, kind = "profile", name = cleanName, description = cleanText(description, 200, ""),
			createdAt = now, updatedAt = now, preset = stem:lower() == "custom" and "custom" or nil, data = opts.data or P.Snapshot(opts)}
		local ok, err = writeProfile(stem, profile)
		if not ok then return false, err end
		fire("created", stem)
		return true, stem
	end

	-- Guarda el estado actual dentro de un perfil de usuario (por defecto el activo). Conserva secciones de modulos ausentes.
	function P.SaveCurrent(id)
		id = id or P.GetActive()
		if builtinId(id) then return false, "built-in profiles are read-only" end
		local stem = Util.cleanName(id)
		local clean = P.Get(stem)
		if not clean then return false, "profile not found" end
		local data = P.Snapshot()
		for name, section in pairs(clean.data) do
			if data[name] == nil and not P.Providers[name] then data[name] = section end
		end
		clean.data = data
		clean.updatedAt = os.time()
		local ok, err = writeProfile(stem, clean)
		if not ok then return false, err end
		fire("saved", stem)
		return true
	end

	function P.Duplicate(id, newName)
		local clean, err = P.Get(id)
		if not clean then return false, err end
		local stem, name = newStem(newName, false)
		if not stem then return false, name end
		local now = os.time()
		local copy = {formatVersion = QBH.Formats.Profile, kind = "profile", name = name, description = clean.description,
			createdAt = now, updatedAt = now, preset = stem:lower() == "custom" and "custom" or nil, data = Util.deepCopy(clean.data)}
		local ok, werr = writeProfile(stem, copy)
		if not ok then return false, werr end
		fire("created", stem)
		return true, stem
	end

	-- Edita nombre, descripcion o datos de un perfil de usuario. changes = {name, description, data}.
	function P.Edit(id, changes)
		if builtinId(id) then return false, "built-in profiles are read-only" end
		local oldStem = Util.cleanName(id or "")
		local clean, err = P.Get(oldStem)
		if not clean then return false, err end
		changes = changes or {}
		local stem = oldStem
		if changes.name ~= nil then
			local nextStem, nextName = newStem(changes.name, true)
			if not nextStem then return false, nextName end
			if nextStem:lower() ~= oldStem:lower() and Storage.FileExists(filePath(nextStem)) then
				return false, "a profile with that name already exists"
			end
			stem, clean.name = nextStem, nextName
		end
		if changes.description ~= nil then clean.description = cleanText(changes.description, 200, "") end
		if type(changes.data) == "table" then clean.data = changes.data end
		clean.updatedAt = os.time()
		local ok, werr = writeProfile(stem, clean)
		if not ok then return false, werr end
		if stem ~= oldStem then
			Storage.Delete(filePath(oldStem))
			if P.Store:get("active") == oldStem then P.Store:set("active", stem) end
		end
		fire("edited", stem)
		return true, stem
	end

	-- Elimina un perfil de usuario (la interfaz debe pedir confirmacion antes). Si era el activo, el activo pasa a Default
	-- sin cambiar ningun ajuste.
	function P.Delete(id)
		if builtinId(id) then return false, "built-in profiles cannot be deleted" end
		local stem = Util.cleanName(id or "")
		if RESERVED[stem:lower()] or not Storage.FileExists(filePath(stem)) then return false, "profile not found" end
		local ok, err = Storage.Delete(filePath(stem))
		if not ok then return false, err end
		if P.Store:get("active") == stem then P.Store:set("active", "Default") end
		fire("deleted", stem)
		return true
	end

	-- Restablece el CONTENIDO de un perfil de usuario a los valores por defecto (tema original + apariencia por defecto).
	function P.ResetProfile(id)
		if builtinId(id) then return true end
		local clean, err = P.Get(id)
		if not clean then return false, err end
		clean.data = presetData("Default")
		clean.updatedAt = os.time()
		local ok, werr = writeProfile(clean.id, clean)
		if not ok then return false, werr end
		fire("reset", clean.id)
		return true
	end

	-- Aplica un perfil. Devuelve el informe {ok, id, name, Sections, Warnings = {{section, reason, count, detail}}, Created}
	-- o (false, motivo). Antes de cambiar de perfil, si hay guardado automatico, se guarda el perfil activo de usuario.
	function P.Apply(id)
		if P.Busy then return false, "busy" end
		local clean, err = P.Get(id)
		if not clean then
			if type(id) == "string" and id:lower() == "custom" then
				-- "Custom" aun no existe: se crea con el estado actual
				local ok, newId = P.Create("Custom", I18n.T("UI.Profiles.CustomDesc"), {})
				if not ok then return false, newId end
				P.Store:set("active", newId)
				fire("applied", newId)
				return {ok = true, id = newId, name = "Custom", Sections = {}, Warnings = {}, Created = true}
			end
			return false, err
		end
		P.Busy = true
		local report = {ok = true, id = clean.id, name = clean.name, Sections = {}, Warnings = {}}
		local okRun, runErr = pcall(function()
			local previous = P.GetActive()
			if P.GetAutoSave() and previous ~= clean.id and not builtinId(previous) then pcall(P.SaveCurrent, previous) end
			for _, name in ipairs(orderedNames(clean.data)) do
				local section = clean.data[name]
				if type(section) == "table" then
					local def = P.Providers[name]
					if not def then
						table.insert(report.Warnings, {section = name, reason = "no_provider", count = 1, detail = "section not available in this version"})
					else
						local okP, a, b = pcall(def.Apply, section)
						if not okP then
							table.insert(report.Warnings, {section = name, reason = "error", count = 1, detail = tostring(a)})
							Log.warn("Profiles: section '" .. name .. "' failed: " .. tostring(a))
						elseif a == false then
							table.insert(report.Warnings, {section = name, reason = "rejected", count = 1, detail = tostring(b)})
						else
							table.insert(report.Sections, name)
							if type(b) == "table" then
								for _, w in ipairs(b) do
									w.section = name
									table.insert(report.Warnings, w)
								end
							end
						end
					end
				end
			end
			P.Store:set("active", clean.id)
		end)
		P.Busy = false
		if not okRun then
			Log.error("Profiles: apply failed: " .. tostring(runErr))
			return false, tostring(runErr)
		end
		fire("applied", clean.id)
		return report
	end

	-- ---- Exportar / importar ----
	local function sanitize(clean)
		local out = Util.deepCopy(clean)
		out.id, out.builtin = nil, nil
		local controls = out.data and out.data.controls
		if controls then
			for cid in pairs(controls) do
				local lower = tostring(cid):lower()
				for _, word in ipairs(SENSITIVE) do
					if lower:find(word, 1, true) then
						controls[cid] = nil
						break
					end
				end
			end
		end
		return out
	end

	-- Texto JSON del perfil (sin ajustes que parezcan credenciales), para copiar y compartir.
	function P.ExportText(id)
		local clean, err = P.Get(id)
		if not clean then return nil, err end
		local ok, json = pcall(HttpService.JSONEncode, HttpService, sanitize(clean))
		if not ok then return nil, json end
		return json
	end

	-- Escribe Profiles/Export/<Nombre>.json sin pisar exportaciones anteriores. Devuelve (true, rutaRelativa).
	function P.Export(id)
		local json, err = P.ExportText(id)
		if not json then return false, err end
		local clean = P.Get(id)
		local file = Storage.UniqueName(Storage.Paths.ProfilesExport, clean and clean.name or "profile", ".json")
		local rel = Storage.Paths.ProfilesExport .. "/" .. file
		local ok, werr = Storage.Write(rel, json)
		if not ok then return false, werr end
		return true, rel
	end

	-- Importa desde texto JSON como perfil de usuario. Idéntico a uno existente = no se duplica.
	-- Devuelve (true, id, "new"|"exists") o (false, motivo).
	function P.ImportText(text)
		if type(text) ~= "string" or text == "" then return false, "empty text" end
		if #text > P.MaxBytes then return false, "the profile is too large" end
		local okJ, raw = pcall(HttpService.JSONDecode, HttpService, text)
		if not okJ then return false, "invalid JSON" end
		local clean, err = P.Validate(raw)
		if not clean then return false, err end
		local stem = Util.cleanName(clean.name)
		if stem:gsub("_", "") == "" or RESERVED[stem:lower()] then
			clean.name = cleanText(clean.name .. " (imported)", 40, "Imported")
			stem = Util.cleanName(clean.name)
		end
		if Storage.FileExists(filePath(stem)) then
			local existing = P.Get(stem)
			if existing and existing.name == clean.name and canon(existing.data) == canon(clean.data) then return true, stem, "exists" end
			stem = stemOf(Storage.UniqueName(Storage.Paths.Profiles, stem, ".json"))
			clean.name = cleanText(clean.name .. " (imported)", 40, "Imported")
		end
		clean.updatedAt = os.time()
		local ok, werr = writeProfile(stem, clean)
		if not ok then return false, werr end
		fire("created", stem)
		return true, stem, "new"
	end

	-- Importa todos los .json de Profiles/Import. Los archivos de origen NO se tocan y los repetidos se omiten.
	-- Devuelve {Imported, Skipped, Failed, Errors = {{file, reason}}}.
	function P.ScanImport()
		local report = {Imported = 0, Skipped = 0, Failed = 0, Errors = {}}
		for _, file in ipairs(Storage.ListFiles(Storage.Paths.ProfilesImport, ".json")) do
			if file.Name:sub(1, 1) ~= "_" then
				local okR, text = Storage.Read(Storage.Paths.ProfilesImport .. "/" .. file.Name)
				if okR then
					local ok, why, state = P.ImportText(text)
					if ok and state == "new" then
						report.Imported = report.Imported + 1
					elseif ok then
						report.Skipped = report.Skipped + 1
					else
						report.Failed = report.Failed + 1
						table.insert(report.Errors, {file = file.Name, reason = tostring(why)})
					end
				else
					report.Failed = report.Failed + 1
					table.insert(report.Errors, {file = file.Name, reason = "unreadable"})
				end
			end
		end
		if report.Imported > 0 then Log.info("Profiles: imported " .. report.Imported .. " profile(s) from Profiles/Import") end
		return report
	end

	function P.OnChanged(fn)
		table.insert(P.Listeners, fn)
		return function()
			local i = table.find(P.Listeners, fn)
			if i then table.remove(P.Listeners, i) end
		end
	end

	-- Guardado automatico: tras un cambio de apariencia o idioma, el perfil de usuario activo se actualiza solo.
	-- (Los colores en vista previa NO se guardan solos; los valores de modulos se guardan al cambiar de perfil o con SaveCurrent.)
	local function hookAutoSave()
		if P.HooksReady then return end
		P.HooksReady = true
		local token = 0
		local function schedule()
			if P.Busy or not P.GetAutoSave() then return end
			local id = P.GetActive()
			if builtinId(id) then return end
			token = token + 1
			local mine = token
			task.delay(1.5, function()
				if mine == token and not P.Busy then pcall(P.SaveCurrent, id) end
			end)
		end
		local offA = A.OnChanged(schedule)
		local offI = I18n.OnChanged(schedule)
		table.insert(QBH.DestroyHooks, function()
			token = token + 1
			offA()
			offI()
			P.Listeners = {}
		end)
	end

	-- Se llama en el arranque (Parte 10c), cuando YA estan registrados todos los providers de las demas partes.
	function P.Init()
		P.Store:get("active")
		hookAutoSave()
		return P.ScanImport()
	end

	-- Cambio rapido (tambien disponible como atajo de teclado desde el editor de atajos).
	for _, id in ipairs(BUILTIN_ORDER) do
		QBH.Actions.Register("profile." .. id:lower(), {
			Name = "UI.Actions.Profile" .. id, Category = "UI.Actions.CategoryProfiles",
			Run = function()
				local notify = QBH.Notify or QBH.EarlyNotify
				local report, err = P.Apply(id)
				if report then
					pcall(notify, "QueenBee H", I18n.T("UI.Profiles.Applied", nil, I18n.T(BUILTIN[id].nameId)), 3)
				else
					pcall(notify, "QueenBee H", tostring(err), 4)
				end
			end,
		})
	end
end

-- Arranque de los nucleos nuevos. Profiles.Init() y Theme.Lib.ScanImport() esperan al paso de arranque (Parte 10c).
QBH.I18n.Init()
QBH.Appearance.Load()
QBH.Theme.LoadActivePalette()
-- ============================================================
-- [QBH v3] PARTE 4c (NUEVA): Copias de seguridad, Atajos y Centro de Diagnostico
-- Se inserta justo despues de la Parte 4b y antes de "UI Engine I" (linea 2955 del original v2.0.0).
-- Son NUCLEOS sin interfaz: las pantallas se construyen en las partes de interfaz (Settings / pestañas nuevas).
-- ============================================================

-- ------------------------------------------------------------
-- [QBH v3] 0) Ayudantes de privacidad: nada de credenciales en copias, perfiles ni informes
-- ------------------------------------------------------------
do
	local SENSITIVE = {"token", "password", "secret", "apikey", "api_key", "webhook", "authorization", "credential", "cookie"}

	function Util.isSensitiveKey(key)
		local lower = tostring(key):lower()
		for _, word in ipairs(SENSITIVE) do
			if lower:find(word, 1, true) then return true end
		end
		return false
	end

	-- Copia profunda SIN las claves que parecen credenciales (token, password, secret, cookie...). Profundidad maxima 24.
	function Util.stripSecrets(value, depth)
		depth = depth or 0
		if type(value) ~= "table" then return value end
		if depth > 24 then return nil end
		local out = {}
		for k, v in pairs(value) do
			if not (type(k) == "string" and Util.isSensitiveKey(k)) then
				local clean = Util.stripSecrets(v, depth + 1)
				if clean ~= nil then out[k] = clean end
			end
		end
		return out
	end

	-- Enmascara en un texto: tokens de GitHub, "Bearer ...", cookie de Roblox, credenciales dentro de URLs, parametros
	-- token=... y (opcional) el nombre del jugador y las URL completas.
	function Util.redactText(text, opts)
		opts = opts or {}
		text = tostring(text or "")
		text = text:gsub("github_pat_[%w_]+", "[redacted]")
		text = text:gsub("gh[pousr]_[%w]+", "[redacted]")
		text = text:gsub("Bearer%s+[%w%-%._~%+/]+=*", "Bearer [redacted]")
		text = text:gsub("_|WARNING:[^%s]+", "[redacted-cookie]")
		text = text:gsub("(https?://)[^/%s:@]+:[^@%s]+@", "%1[redacted]@")
		text = text:gsub("([%?&][%w_]*[Tt][Oo][Kk][Ee][Nn][%w_]*=)[^&%s]+", "%1[redacted]")
		if opts.maskUrls then text = text:gsub("https?://[^%s\"')]+", "[url]") end
		if opts.hidePlayer ~= false then
			local lp = Players.LocalPlayer
			if lp and #lp.Name >= 3 then
				local escaped = lp.Name:gsub("(%W)", "%%%1")
				text = text:gsub(escaped, "<player>")
			end
		end
		return text
	end
end

-- ------------------------------------------------------------
-- [QBH v3] 1) CENTRO DE COPIAS DE SEGURIDAD
-- Archivo: Backups/<fecha>_<nombre>.json = {formatVersion, kind="backup", name, reason, createdAt, qbhVersion, contents}
--   reason: "manual" | "auto" | "pre-restore".  contents = secciones registradas (B.RegisterSection).
-- Restaurar: valida -> (la interfaz muestra el contenido con Inspect y pide confirmacion) -> copia previa automatica de lo que
-- se va a reemplazar -> aplica seccion por seccion -> informe. Si no se puede crear la copia previa, NO se restaura.
-- Nunca se guardan credenciales (Util.stripSecrets). Exportar escribe en Backups/Export; importar lee Backups/Import.
-- ------------------------------------------------------------
do
	local Profiles = QBH.Profiles
	local I18n = QBH.I18n
	local B = {
		Sections = {}, Order = {}, Cache = {}, Listeners = {}, Busy = false,
		Store = Storage.KV(Storage.Paths.BackupsSettings), MaxBytes = 4194304, AutoToken = nil,
	}
	QBH.Backups = B

	local STATE_ORDER = {"language", "theme", "appearance", "modules", "controls", "floating", "shortcuts"}

	local function cleanText(v, maxLen, default)
		if type(v) ~= "string" then return default end
		v = v:gsub("%c", " "):gsub("^%s+", ""):gsub("%s+$", "")
		if v == "" then return default end
		return v:sub(1, maxLen)
	end
	local function stemOf(fileName) return (fileName:gsub("%.[Jj][Ss][Oo][Nn]$", "")) end
	local function filePath(stem) return Storage.Paths.Backups .. "/" .. stem .. ".json" end
	local function fire(kind, id)
		for _, fn in ipairs(B.Listeners) do task.spawn(pcall, fn, kind, id) end
	end

	-- ---- Secciones ----
	-- def = {Capture = fn() -> tabla, Apply = fn(tabla) -> (ok, warnings?), Count = fn(tabla) -> numero (opcional)}
	function B.RegisterSection(name, def)
		if type(name) ~= "string" or name == "" or type(def) ~= "table" or type(def.Capture) ~= "function" or type(def.Apply) ~= "function" then
			return false, "invalid section"
		end
		if not B.Sections[name] then table.insert(B.Order, name) end
		B.Sections[name] = def
		return true
	end

	function B.SectionLabel(name)
		return I18n.T("UI.Backups.Section." .. name, name)
	end

	-- Seccion de archivos .json de una carpeta ({nombre.json = contenido}). skip = {["Active.json"] = true}.
	local function fileSection(folder, skip)
		return {
			Capture = function()
				local out = {}
				for _, file in ipairs(Storage.ListFiles(folder, ".json")) do
					if file.Name:sub(1, 1) ~= "_" and not (skip and skip[file.Name]) then
						local rel = folder .. "/" .. file.Name
						local size = Storage.Size(rel)
						if size and size <= 262144 then
							local data = Storage.ReadJSON(rel, nil)
							if type(data) == "table" then out[file.Name] = data end
						end
					end
				end
				return out
			end,
			Apply = function(data)
				local written, failed = 0, 0
				for name, content in pairs(data) do
					if type(name) == "string" and name:match("^[%w_%- %.]+%.[Jj][Ss][Oo][Nn]$") and not name:find("..", 1, true)
						and not (skip and skip[name]) and type(content) == "table" then
						if Storage.WriteJSON(folder .. "/" .. name, content) then written = written + 1 else failed = failed + 1 end
					else
						failed = failed + 1
					end
				end
				if failed > 0 then return true, {{reason = "failed", count = failed, detail = "files that could not be restored"}} end
				return true
			end,
		}
	end

	local function applyState(data)
		local warnings, names, seen = {}, {}, {}
		for _, n in ipairs(STATE_ORDER) do
			if data[n] ~= nil then
				table.insert(names, n)
				seen[n] = true
			end
		end
		local extra = {}
		for n in pairs(data) do
			if not seen[n] then table.insert(extra, n) end
		end
		table.sort(extra)
		for _, n in ipairs(extra) do table.insert(names, n) end
		for _, name in ipairs(names) do
			local section, def = data[name], Profiles.Providers[name]
			if type(section) == "table" then
				if not def then
					table.insert(warnings, {section = name, reason = "no_provider", count = 1, detail = "section not available in this version"})
				else
					local ok, a, b = pcall(def.Apply, section)
					if not ok then
						table.insert(warnings, {section = name, reason = "error", count = 1, detail = tostring(a)})
					elseif a == false then
						table.insert(warnings, {section = name, reason = "rejected", count = 1, detail = tostring(b)})
					elseif type(b) == "table" then
						for _, w in ipairs(b) do
							w.section = name
							table.insert(warnings, w)
						end
					end
				end
			end
		end
		return true, warnings
	end

	B.RegisterSection("state", {
		Capture = function() return Profiles.Snapshot() end,
		Apply = applyState,
		Count = function(d)
			return Util.countKeys(d.controls or {}) + Util.countKeys(d) - (d.controls and 1 or 0)
		end,
	})
	B.RegisterSection("profiles", fileSection(Storage.Paths.Profiles, {["Active.json"] = true}))
	B.RegisterSection("themes", fileSection(Storage.Paths.ThemesCustom))
	B.RegisterSection("github", {
		Capture = function()
			local data = Storage.ReadJSON(Storage.Paths.GitHubSources, nil)
			return type(data) == "table" and data or {}
		end,
		Apply = function(data)
			local ok, err = Storage.WriteJSON(Storage.Paths.GitHubSources, data)
			if not ok then return false, tostring(err) end
			return true, {{reason = "restart", count = 1, detail = "GitHub sources are read again when the hub restarts"}}
		end,
	})
	B.RegisterSection("languageCustom", fileSection(Storage.Paths.LanguageCustom))
	B.RegisterSection("languageModules", fileSection(Storage.Paths.LanguageModules))
	B.RegisterSection("mm2", fileSection(Storage.Paths.MM2))

	-- ---- Ajustes (copias automaticas y exclusiones) ----
	function B.GetSettings()
		local exclude = B.Store:get("exclude")
		return {
			auto = B.Store:get("autoEnabled") == true,
			intervalMin = tonumber(B.Store:get("intervalMin")) or 30,
			keep = tonumber(B.Store:get("keep")) or 5,
			lastAuto = tonumber(B.Store:get("lastAuto")),
			exclude = type(exclude) == "table" and Util.deepCopy(exclude) or {},
		}
	end

	function B.SetInterval(minutes)
		local n = tonumber(minutes)
		if not n or n ~= n then return false, "invalid number" end
		B.Store:set("intervalMin", math.floor(math.clamp(n, 5, 720)))
		return true
	end

	function B.SetKeep(count)
		local n = tonumber(count)
		if not n or n ~= n then return false, "invalid number" end
		B.Store:set("keep", math.floor(math.clamp(n, 1, 30)))
		return true
	end

	function B.SetExclude(section, excluded)
		if not B.Sections[section] then return false, "unknown section" end
		local current = B.GetSettings().exclude
		current[section] = excluded == true or nil
		B.Store:set("exclude", current)
		return true
	end

	-- ---- Validacion y conversion ----
	-- Devuelve (copiaLimpia) o (nil, motivo). Formatos: 1 = actual; sin formatVersion con "controls" = copia de Config de v2.x
	-- (se convierte); formato mas nuevo o desconocido = "no compatible" (el archivo NO se toca).
	function B.Validate(raw)
		if type(raw) ~= "table" then return nil, "not a table" end
		if not Util.isPlainData(raw) then return nil, "contains non-data values" end
		local clean = {formatVersion = QBH.Formats.Backup, kind = "backup", contents = {}, Unknown = {}}
		local fv = tonumber(raw.formatVersion)
		if fv == nil then
			if type(raw.controls) == "table" then
				clean.name, clean.reason, clean.createdAt, clean.qbhVersion, clean.converted = "Legacy v2 config", "legacy", tonumber(raw.savedAt) or 0, "2.x", true
				clean.contents.state = {controls = raw.controls}
			else
				return nil, "not compatible: unknown or very old backup format"
			end
		else
			if fv > QBH.Formats.Backup then
				return nil, "not compatible: created by a newer version (format v" .. tostring(fv) .. ")"
			end
			if fv < 1 then return nil, "not compatible: invalid format version" end
			-- (aqui iran las migraciones de formatos antiguos; el formato 1 es el primero)
			if raw.kind ~= nil and raw.kind ~= "backup" then return nil, "not a backup file" end
			if type(raw.contents) ~= "table" then return nil, "missing contents" end
			clean.name = cleanText(raw.name, 40, "backup")
			clean.reason = (raw.reason == "auto" or raw.reason == "pre-restore") and raw.reason or "manual"
			clean.createdAt = tonumber(raw.createdAt) or 0
			clean.qbhVersion = cleanText(raw.qbhVersion, 20, "?")
			for name, content in pairs(raw.contents) do
				if type(name) == "string" and type(content) == "table" then
					if B.Sections[name] then clean.contents[name] = content else table.insert(clean.Unknown, name) end
				end
			end
			table.sort(clean.Unknown)
		end
		if next(clean.contents) == nil then return nil, "the backup has no recognized sections" end
		local controls = clean.contents.state and clean.contents.state.controls
		if controls then
			local n = 0
			for id in pairs(controls) do
				n = n + 1
				if type(id) ~= "string" or #id > 200 or n > 20000 then return nil, "invalid controls data" end
			end
		end
		return clean
	end

	local function countOf(name, data)
		local def = B.Sections[name]
		if def and def.Count then
			local ok, n = pcall(def.Count, data)
			if ok and tonumber(n) then return n end
		end
		return Util.countKeys(data)
	end

	local function summarize(stem, clean, bytes)
		local sections = {}
		for name, data in pairs(clean.contents) do sections[name] = countOf(name, data) end
		return {id = stem, name = clean.name, reason = clean.reason, createdAt = clean.createdAt, qbhVersion = clean.qbhVersion,
			sections = sections, bytes = bytes, compatible = true, converted = clean.converted == true}
	end

	function B.Get(id)
		local stem = Util.cleanName(id or "")
		if stem == "" then return nil, "backup not found" end
		local raw = Storage.ReadJSON(filePath(stem), nil)
		if raw == nil then return nil, "backup not found" end
		return B.Validate(raw)
	end

	-- Lista (mas nueva primero). Los archivos que no se pueden usar aparecen con compatible = false y la razon en note.
	-- Se guarda en cache por nombre; refresh = true vuelve a leer todo (por ejemplo tras copiar archivos a mano).
	function B.List(refresh)
		if refresh then B.Cache = {} end
		local out = {}
		for _, file in ipairs(Storage.ListFiles(Storage.Paths.Backups, ".json")) do
			if file.Name ~= "Settings.json" then
				local stem = stemOf(file.Name)
				local entry = B.Cache[stem]
				if not entry then
					local ok, text = Storage.Read(filePath(stem))
					if not ok then
						entry = {id = stem, name = stem, compatible = false, note = "unreadable", createdAt = 0, sections = {}}
					else
						local okJ, raw = pcall(HttpService.JSONDecode, HttpService, text)
						if not okJ then
							entry = {id = stem, name = stem, compatible = false, note = "invalid JSON", createdAt = 0, sections = {}}
						else
							local clean, err = B.Validate(raw)
							if clean then
								entry = summarize(stem, clean, #text)
							else
								entry = {id = stem, name = stem, compatible = false, note = tostring(err), createdAt = 0, sections = {}, bytes = #text}
							end
						end
					end
					B.Cache[stem] = entry
				end
				table.insert(out, entry)
			end
		end
		table.sort(out, function(a, b)
			if a.createdAt ~= b.createdAt then return a.createdAt > b.createdAt end
			return a.id > b.id
		end)
		return out
	end

	-- Contenido de una copia, para mostrarlo ANTES de restaurar.
	function B.Inspect(id)
		local clean, err = B.Get(id)
		if not clean then return nil, err end
		local sections = {}
		for _, name in ipairs(B.Order) do
			if clean.contents[name] then
				table.insert(sections, {name = name, label = B.SectionLabel(name), count = countOf(name, clean.contents[name])})
			end
		end
		return {id = Util.cleanName(id), name = clean.name, reason = clean.reason, createdAt = clean.createdAt, qbhVersion = clean.qbhVersion,
			converted = clean.converted == true, Sections = sections, Unknown = clean.Unknown}
	end

	-- ---- Crear ----
	local function prune(reason, keep)
		local n = 0
		for _, e in ipairs(B.List()) do
			if e.reason == reason then
				n = n + 1
				if n > keep then
					Storage.Delete(filePath(e.id))
					B.Cache[e.id] = nil
				end
			end
		end
	end

	local function createInternal(name, opts)
		local reason = opts.reason or "manual"
		name = cleanText(name, 40, nil) or (reason == "manual" and "backup" or reason)
		local exclude = opts.exclude or B.GetSettings().exclude
		local contents, counts = {}, {}
		for _, sname in ipairs(B.Order) do
			if not exclude[sname] and not (opts.only and not opts.only[sname]) then
				local ok, res = pcall(B.Sections[sname].Capture)
				if ok and type(res) == "table" then
					res = Util.stripSecrets(res)
					if res and next(res) ~= nil then
						contents[sname] = res
						counts[sname] = countOf(sname, res)
					end
				elseif not ok then
					Log.warn("Backups: capture failed for '" .. sname .. "': " .. tostring(res))
				end
			end
		end
		if next(contents) == nil then return false, "nothing to back up" end
		local data = {formatVersion = QBH.Formats.Backup, kind = "backup", name = name, reason = reason, createdAt = os.time(),
			qbhVersion = QBH.Version, contents = contents}
		local okJ, json = pcall(HttpService.JSONEncode, HttpService, data)
		if not okJ then return false, json end
		if #json > B.MaxBytes then return false, "the backup is too large" end
		local file = Storage.UniqueName(Storage.Paths.Backups, Storage.Stamp() .. "_" .. name, ".json")
		local rel = Storage.Paths.Backups .. "/" .. file
		local ok, err = Storage.Write(rel, json)
		if not ok then return false, err end
		if not Storage.FileExists(rel) then return false, "the backup file was not created" end
		local stem = stemOf(file)
		B.Cache[stem] = nil
		return true, stem, {sections = counts, bytes = #json}
	end

	-- Crea una copia. opts = {reason, exclude = {seccion = true}, only = {seccion = true}}.
	-- Devuelve (true, id, {sections, bytes}) o (false, motivo).
	function B.Create(name, opts)
		opts = opts or {}
		if B.Busy then return false, "busy" end
		B.Busy = true
		local ok, a, b, c = pcall(createInternal, name, opts)
		B.Busy = false
		if not ok then
			Log.error("Backups: create failed: " .. tostring(a))
			return false, tostring(a)
		end
		if a then
			if opts.reason == "auto" then
				prune("auto", B.GetSettings().keep)
			elseif opts.reason == "pre-restore" then
				prune("pre-restore", 5)
			end
			fire("created", b)
		end
		return a, b, c
	end

	-- ---- Restaurar ----
	-- opts = {sections = {seccion = true}, dryRun = true}. Devuelve el informe
	-- {ok, id, name, PreRestore, Restored = {secciones}, Warnings = {{section, reason, count, detail}}, Unknown} o (false, motivo).
	function B.Restore(id, opts)
		opts = opts or {}
		if B.Busy or Profiles.Busy then return false, "busy" end
		local clean, err = B.Get(id)
		if not clean then return false, err end
		local chosen = {}
		for _, sname in ipairs(B.Order) do
			if clean.contents[sname] and (not opts.sections or opts.sections[sname]) then table.insert(chosen, sname) end
		end
		if #chosen == 0 then return false, "no sections to restore" end
		if opts.dryRun then return {ok = true, dryRun = true, id = id, Restored = chosen, Unknown = clean.Unknown} end
		local only = {}
		for _, s in ipairs(chosen) do only[s] = true end
		local okPre, preId = B.Create("pre-restore", {reason = "pre-restore", only = only, exclude = {}})
		if not okPre then return false, "could not create the pre-restore backup: " .. tostring(preId) end
		local report = {ok = true, id = Util.cleanName(id), name = clean.name, PreRestore = preId, Restored = {}, Warnings = {}, Unknown = clean.Unknown}
		B.Busy, Profiles.Busy = true, true
		local okRun, runErr = pcall(function()
			for _, sname in ipairs(chosen) do
				local okS, a, b = pcall(B.Sections[sname].Apply, clean.contents[sname])
				if not okS then
					table.insert(report.Warnings, {section = sname, reason = "error", count = 1, detail = tostring(a)})
				elseif a == false then
					table.insert(report.Warnings, {section = sname, reason = "rejected", count = 1, detail = tostring(b)})
				else
					table.insert(report.Restored, sname)
					if type(b) == "table" then
						for _, w in ipairs(b) do
							w.section = sname
							table.insert(report.Warnings, w)
						end
					end
				end
			end
		end)
		B.Busy, Profiles.Busy = false, false
		B.Cache = {}
		if not okRun then
			Log.error("Backups: restore failed: " .. tostring(runErr))
			return false, tostring(runErr)
		end
		if #clean.Unknown > 0 then
			table.insert(report.Warnings, {section = "*", reason = "unknown_sections", count = #clean.Unknown, detail = table.concat(clean.Unknown, ", ")})
		end
		fire("restored", report.id)
		return report
	end

	function B.Delete(id)
		local stem = Util.cleanName(id or "")
		if stem == "" or stem == "Settings" or not Storage.FileExists(filePath(stem)) then return false, "backup not found" end
		local ok, err = Storage.Delete(filePath(stem))
		if not ok then return false, err end
		B.Cache[stem] = nil
		fire("deleted", stem)
		return true
	end

	-- ---- Exportar / importar ----
	function B.ExportText(id)
		local stem = Util.cleanName(id or "")
		local ok, text = Storage.Read(filePath(stem))
		if not ok then return nil, "backup not found" end
		return text
	end

	-- Copia el archivo a Backups/Export (sin pisar exportaciones anteriores). Devuelve (true, rutaRelativa).
	function B.Export(id)
		local stem = Util.cleanName(id or "")
		if not Storage.FileExists(filePath(stem)) then return false, "backup not found" end
		local file = Storage.UniqueName(Storage.Paths.BackupsExport, stem, ".json")
		local rel = Storage.Paths.BackupsExport .. "/" .. file
		local ok, err = Storage.Copy(filePath(stem), rel)
		if not ok then return false, err end
		return true, rel
	end

	-- Importa una copia desde texto JSON (queda en Backups; NO se restaura sola). Devuelve (true, id, "new"|"exists") o (false, motivo).
	function B.ImportText(text)
		if type(text) ~= "string" or text == "" then return false, "empty text" end
		if #text > B.MaxBytes then return false, "the backup is too large" end
		local okJ, raw = pcall(HttpService.JSONDecode, HttpService, text)
		if not okJ then return false, "invalid JSON" end
		local clean, err = B.Validate(raw)
		if not clean then return false, err end
		for _, e in ipairs(B.List()) do
			if e.compatible and e.name == clean.name and e.createdAt == clean.createdAt and e.createdAt ~= 0 then return true, e.id, "exists" end
		end
		local out = {formatVersion = QBH.Formats.Backup, kind = "backup", name = clean.name, reason = clean.reason, createdAt = clean.createdAt,
			qbhVersion = clean.qbhVersion, contents = Util.stripSecrets(clean.contents)}
		local okE, json = pcall(HttpService.JSONEncode, HttpService, out)
		if not okE then return false, json end
		local file = Storage.UniqueName(Storage.Paths.Backups, Storage.Stamp() .. "_imported-" .. clean.name, ".json")
		local ok, werr = Storage.Write(Storage.Paths.Backups .. "/" .. file, json)
		if not ok then return false, werr end
		B.Cache[stemOf(file)] = nil
		fire("created", stemOf(file))
		return true, stemOf(file), "new"
	end

	-- Importa todos los .json de Backups/Import. Los archivos de origen NO se tocan y los repetidos se omiten.
	function B.ScanImport()
		local report = {Imported = 0, Skipped = 0, Failed = 0, Errors = {}}
		for _, file in ipairs(Storage.ListFiles(Storage.Paths.BackupsImport, ".json")) do
			if file.Name:sub(1, 1) ~= "_" then
				local okR, text = Storage.Read(Storage.Paths.BackupsImport .. "/" .. file.Name)
				if okR then
					local ok, why, state = B.ImportText(text)
					if ok and state == "new" then
						report.Imported = report.Imported + 1
					elseif ok then
						report.Skipped = report.Skipped + 1
					else
						report.Failed = report.Failed + 1
						table.insert(report.Errors, {file = file.Name, reason = tostring(why)})
					end
				else
					report.Failed = report.Failed + 1
					table.insert(report.Errors, {file = file.Name, reason = "unreadable"})
				end
			end
		end
		return report
	end

	-- ---- Copias automaticas (hilo ligero; nunca bloquea la interfaz) ----
	function B.StopAuto() B.AutoToken = nil end

	function B.StartAuto()
		if B.AutoToken then return end
		local mine = {}
		B.AutoToken = mine
		task.spawn(function()
			task.wait(20) -- no compite con el arranque
			while B.AutoToken == mine do
				local s = B.GetSettings()
				if not s.auto then break end
				if not s.lastAuto then
					B.Store:set("lastAuto", os.time())
				elseif os.time() - s.lastAuto >= s.intervalMin * 60 and not B.Busy and not Profiles.Busy then
					local ok = B.Create("auto", {reason = "auto"})
					if ok then B.Store:set("lastAuto", os.time()) end
				end
				task.wait(30)
			end
			if B.AutoToken == mine then B.AutoToken = nil end
		end)
	end

	function B.SetAuto(enabled)
		B.Store:set("autoEnabled", enabled == true)
		if enabled then B.StartAuto() else B.StopAuto() end
		return true
	end

	function B.OnChanged(fn)
		table.insert(B.Listeners, fn)
		return function()
			local i = table.find(B.Listeners, fn)
			if i then table.remove(B.Listeners, i) end
		end
	end

	-- Se llama en el arranque (Parte 10c), cuando YA estan registradas todas las secciones.
	function B.Init()
		if B.GetSettings().auto then B.StartAuto() end
		return B.ScanImport()
	end

	table.insert(QBH.DestroyHooks, function()
		B.StopAuto()
		B.Listeners = {}
	end)
end

-- ------------------------------------------------------------
-- [QBH v3] 2) ATAJOS DE TECLADO PERSONALIZABLES (solo PC)
-- Un atajo es {Key = "K", Ctrl = true, Shift = false, Alt = false}. Ejecuta la MISMA accion que el control de la interfaz
-- (QBH.Actions.Run). Valores por defecto: RightShift muestra/oculta el hub, Ctrl+K busqueda, Ctrl+P perfiles, Ctrl+R recarga.
-- Las acciones las registra cada parte con QBH.Actions.Register(id, {Name, Category, Run, Default}).
-- Reglas: sin teclado no se activan; no se disparan al escribir en un cuadro de texto; las letras y numeros necesitan un
-- modificador (Ctrl/Alt/Shift) para no chocar con el movimiento; Escape, Tab y "/" estan reservadas por Roblox.
-- ------------------------------------------------------------
do
	local Profiles = QBH.Profiles
	local S = {
		Reserved = {Escape = true, Slash = true, Tab = true},
		Bindings = {},       -- [accion] = false (sin atajo) | {Key, Ctrl, Shift, Alt}; nil = atajo por defecto
		Enabled = true, MobileDisabled = false, Capturing = false, IndexDirty = true, Index = {}, IndexCount = -1,
		Defaults = {
			["hub.toggle"] = {Key = "RightShift"},
			["search.open"] = {Key = "K", Ctrl = true},
			["profiles.open"] = {Key = "P", Ctrl = true},
			["modules.reload"] = {Key = "R", Ctrl = true},
		},
		Store = Storage.KV(Storage.Paths.Shortcuts), Listeners = {}, NewerFormat = false,
	}
	QBH.Shortcuts = S

	local MOD_OF = {LeftShift = "Shift", RightShift = "Shift", LeftControl = "Ctrl", RightControl = "Ctrl", LeftAlt = "Alt", RightAlt = "Alt"}
	local FREE_KEYS = {Insert = true, Delete = true, Home = true, End = true, PageUp = true, PageDown = true, Pause = true, ScrollLock = true}
	for i = 1, 12 do FREE_KEYS["F" .. i] = true end

	local function fire()
		for _, fn in ipairs(S.Listeners) do task.spawn(pcall, fn) end
	end

	-- Devuelve el atajo limpio o (nil, motivo).
	local function normalize(c)
		if type(c) ~= "table" or type(c.Key) ~= "string" then return nil, "invalid shortcut" end
		local okE, kc = pcall(function() return Enum.KeyCode[c.Key] end)
		if not okE or not kc or kc == Enum.KeyCode.Unknown then return nil, "unknown key" end
		if S.Reserved[c.Key] then return nil, "reserved by Roblox" end
		local out = {Key = c.Key, Ctrl = c.Ctrl == true, Shift = c.Shift == true, Alt = c.Alt == true}
		if MOD_OF[c.Key] then
			out.Ctrl, out.Shift, out.Alt = false, false, false -- una tecla modificadora va sola (por ejemplo RightShift)
		elseif not (out.Ctrl or out.Alt or out.Shift) and not FREE_KEYS[c.Key] then
			return nil, "needs a modifier (Ctrl, Alt or Shift)"
		end
		return out
	end

	local function comboId(c)
		return (c.Ctrl and "C" or "") .. (c.Shift and "S" or "") .. (c.Alt and "A" or "") .. "+" .. c.Key
	end

	-- Texto para mostrar: "Ctrl+Shift+K".
	function S.Format(c)
		if type(c) ~= "table" or not c.Key then return "-" end
		local parts = {}
		if c.Ctrl then table.insert(parts, "Ctrl") end
		if c.Shift then table.insert(parts, "Shift") end
		if c.Alt then table.insert(parts, "Alt") end
		table.insert(parts, c.Key)
		return table.concat(parts, "+")
	end

	function S.DefaultFor(id)
		local d = S.Defaults[id]
		if not d then
			local action = QBH.Actions.Get(id)
			d = action and action.Default
		end
		return d and normalize(d) or nil
	end

	-- Atajo efectivo de una accion (nil = sin atajo).
	function S.Get(id)
		local b = S.Bindings[id]
		if b == false then return nil end
		if b then return b end
		return S.DefaultFor(id)
	end

	local function allIds()
		local out, seen = {}, {}
		for _, id in ipairs(QBH.Actions.Order) do
			out[#out + 1] = id
			seen[id] = true
		end
		for id in pairs(S.Bindings) do
			if not seen[id] then out[#out + 1] = id end
		end
		for id in pairs(S.Defaults) do
			if not seen[id] and S.Bindings[id] == nil then out[#out + 1] = id end
		end
		return out
	end

	-- Accion que ya usa ese atajo (o nil). exceptId = la accion que se esta editando.
	function S.FindConflict(combo, exceptId)
		local c = normalize(combo)
		if not c then return nil end
		local cid = comboId(c)
		for _, id in ipairs(allIds()) do
			if id ~= exceptId then
				local other = S.Get(id)
				if other and comboId(other) == cid then return id end
			end
		end
		return nil
	end

	local function save()
		S.IndexDirty = true
		if not S.NewerFormat then -- si el archivo viene de una version mas nueva no se pisa
			S.Store:set("formatVersion", QBH.Formats.Shortcuts)
			S.Store:set("bindings", Util.deepCopy(S.Bindings))
			S.Store:set("enabled", S.Enabled)
			S.Store:set("mobileDisabled", S.MobileDisabled)
		end
		fire()
	end

	-- Asigna un atajo. Devuelve (true, nil, idLiberado) | (false, "conflict", idEnConflicto) | (false, motivo).
	-- opts.force = true quita el atajo a la accion en conflicto.
	function S.Set(id, combo, opts)
		opts = opts or {}
		if type(id) ~= "string" or id == "" then return false, "invalid action" end
		local c, err = normalize(combo)
		if not c then return false, err end
		local other = S.FindConflict(c, id)
		if other then
			if not opts.force then return false, "conflict", other end
			S.Bindings[other] = false
		end
		S.Bindings[id] = c
		save()
		return true, nil, other
	end

	function S.Clear(id)
		S.Bindings[id] = false
		save()
		return true
	end

	function S.Reset(id)
		S.Bindings[id] = nil
		save()
		return true
	end

	function S.ResetAll()
		S.Bindings = {}
		save()
		return true
	end

	function S.SetEnabled(enabled)
		S.Enabled = enabled == true
		save()
		return true
	end

	-- "Desactivar en movil": apaga los atajos en dispositivos con pantalla tactil.
	function S.SetMobileDisabled(disabled)
		S.MobileDisabled = disabled == true
		save()
		return true
	end

	-- {Active, Reason = nil | "disabled" | "no_keyboard" | "mobile_disabled"}
	function S.Status()
		if not S.Enabled then return {Active = false, Reason = "disabled"} end
		local input = QBH.DetectInput()
		if not input.SupportsShortcuts then return {Active = false, Reason = "no_keyboard"} end
		if S.MobileDisabled and input.Touch then return {Active = false, Reason = "mobile_disabled"} end
		return {Active = true}
	end

	function S.IsActive() return S.Status().Active end

	-- Filas para el editor: {id, name, category, combo, text, default, isDefault, conflictWith}.
	function S.List()
		local rows = {}
		for _, def in ipairs(QBH.Actions.List()) do
			if not def.Hidden then
				local combo = S.Get(def.Id)
				local default = S.DefaultFor(def.Id)
				local row = {
					id = def.Id, name = QBH.I18n.Tr(def.Name or def.Id), category = QBH.I18n.Tr(def.Category or "UI.Actions.CategoryGeneral"),
					combo = combo, text = combo and S.Format(combo) or "-", default = default, isDefault = S.Bindings[def.Id] == nil,
				}
				if combo then row.conflictWith = S.FindConflict(combo, def.Id) end
				table.insert(rows, row)
			end
		end
		return rows
	end

	-- ---- Entrada ----
	local function held(a, b)
		return UserInputService:IsKeyDown(a) or UserInputService:IsKeyDown(b)
	end

	local function currentMods(pressedKey)
		local own = MOD_OF[pressedKey]
		return {
			Ctrl = own ~= "Ctrl" and held(Enum.KeyCode.LeftControl, Enum.KeyCode.RightControl) or false,
			Shift = own ~= "Shift" and held(Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift) or false,
			Alt = own ~= "Alt" and held(Enum.KeyCode.LeftAlt, Enum.KeyCode.RightAlt) or false,
		}
	end

	local function getIndex()
		if S.IndexDirty or S.IndexCount ~= #QBH.Actions.Order then
			local idx = {}
			for _, id in ipairs(allIds()) do
				local c = S.Get(id)
				if c then
					local cid = comboId(c)
					if not idx[cid] then idx[cid] = id end -- si hay conflicto manda la primera accion registrada
				end
			end
			S.Index, S.IndexCount, S.IndexDirty = idx, #QBH.Actions.Order, false
		end
		return S.Index
	end

	local function onInput(input, processed)
		if processed or S.Capturing then return end
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if UserInputService:GetFocusedTextBox() then return end
		local key = input.KeyCode.Name
		local mods = currentMods(key)
		local id = getIndex()[comboId({Key = key, Ctrl = mods.Ctrl, Shift = mods.Shift, Alt = mods.Alt})]
		if not id or not S.IsActive() then return end
		task.spawn(QBH.Actions.Run, id)
	end

	-- Captura la proxima tecla pulsada (editor de atajos). callback(combo) o callback(nil, "cancelled" | "timeout").
	-- Escape cancela. Una tecla modificadora sola (RightShift) se acepta al soltarla. Devuelve una funcion para cancelar.
	function S.Capture(callback, timeout)
		if S.CaptureCancel then S.CaptureCancel("cancelled") end
		S.Capturing = true
		local conns, finished, pendingMod = {}, false, nil
		local function finish(combo, reason)
			if finished then return end
			finished = true
			S.CaptureCancel = nil
			for _, c in ipairs(conns) do QBH.Untrack(c) end
			task.delay(0.25, function() S.Capturing = false end) -- evita que la misma pulsacion dispare una accion
			task.defer(callback, combo, reason)
		end
		S.CaptureCancel = function(reason) finish(nil, reason or "cancelled") end
		table.insert(conns, QBH.Track(UserInputService.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
			local key = input.KeyCode.Name
			if key == "Escape" then
				finish(nil, "cancelled")
			elseif MOD_OF[key] then
				pendingMod = key
			else
				local mods = currentMods(key)
				finish({Key = key, Ctrl = mods.Ctrl, Shift = mods.Shift, Alt = mods.Alt})
			end
		end), "shortcuts-capture"))
		table.insert(conns, QBH.Track(UserInputService.InputEnded:Connect(function(input)
			if pendingMod and input.KeyCode.Name == pendingMod then finish({Key = pendingMod}) end
		end), "shortcuts-capture"))
		task.delay(tonumber(timeout) or 10, function() finish(nil, "timeout") end)
		return S.CaptureCancel
	end

	function S.OnChanged(fn)
		table.insert(S.Listeners, fn)
		return function()
			local i = table.find(S.Listeners, fn)
			if i then table.remove(S.Listeners, i) end
		end
	end

	function S.Load()
		local fv = tonumber(S.Store:get("formatVersion"))
		if fv and fv > QBH.Formats.Shortcuts then
			S.NewerFormat = true
			Log.warn("Shortcuts: file format v" .. fv .. " is newer than supported; using defaults and leaving the file untouched")
			return
		end
		S.Enabled = S.Store:get("enabled") ~= false
		S.MobileDisabled = S.Store:get("mobileDisabled") == true
		local raw, bindings = S.Store:get("bindings"), {}
		if type(raw) == "table" then
			for id, v in pairs(raw) do
				if type(id) == "string" and #id <= 80 then
					if v == false then
						bindings[id] = false
					else
						local c = normalize(v)
						if c then bindings[id] = c end
					end
				end
			end
		end
		S.Bindings = bindings
		S.IndexDirty = true
	end

	function S.Init()
		S.Load()
		if not S.Connected then
			S.Connected = true
			QBH.Track(UserInputService.InputBegan:Connect(onInput), "shortcuts")
		end
	end

	-- Seccion "shortcuts" de los perfiles. Los atajos repetidos o invalidos se descartan con aviso.
	Profiles.RegisterProvider("shortcuts", {
		Capture = function()
			return {enabled = S.Enabled, mobileDisabled = S.MobileDisabled, bindings = Util.deepCopy(S.Bindings)}
		end,
		Apply = function(data)
			local fresh, used, dropped = {}, {}, 0
			if type(data.bindings) == "table" then
				local ids = {}
				for id in pairs(data.bindings) do
					if type(id) == "string" then table.insert(ids, id) end
				end
				table.sort(ids)
				for _, id in ipairs(ids) do
					local v = data.bindings[id]
					if v == false then
						fresh[id] = false
					else
						local c = normalize(v)
						if c and not used[comboId(c)] then
							used[comboId(c)] = true
							fresh[id] = c
						else
							dropped = dropped + 1
						end
					end
				end
			end
			for _, id in ipairs(allIds()) do -- los atajos por defecto que chocan con uno personalizado se quitan
				if fresh[id] == nil then
					local d = S.DefaultFor(id)
					if d and used[comboId(d)] then
						fresh[id] = false
						dropped = dropped + 1
					elseif d then
						used[comboId(d)] = true
					end
				end
			end
			S.Bindings = fresh
			if type(data.enabled) == "boolean" then S.Enabled = data.enabled end
			if type(data.mobileDisabled) == "boolean" then S.MobileDisabled = data.mobileDisabled end
			save()
			if dropped > 0 then return true, {{reason = "ignored", count = dropped, detail = "invalid or duplicated shortcuts"}} end
			return true
		end,
	})

	table.insert(QBH.DestroyHooks, function()
		if S.CaptureCancel then S.CaptureCancel("cancelled") end
		QBH.DisconnectGroup("shortcuts")
		QBH.DisconnectGroup("shortcuts-capture")
		S.Listeners = {}
		S.Connected = false
	end)
end

-- ------------------------------------------------------------
-- [QBH v3] 3) CENTRO DE DIAGNOSTICO
-- Cada comprobacion devuelve un estado: "ok" (Correcto) | "warn" (Advertencia) | "error" (Error) | "na" (No disponible).
-- Es de SOLO LECTURA salvo las pruebas de escritura (opts.writeTests = true), que usan datos temporales identificables
-- (Cache/_selftest/probe_*.tmp) y borran unicamente lo que crearon. La prueba de red (opts.network = true) hace una unica
-- peticion GET sin datos personales. Las partes siguientes enchufan datos reales con D.Sources.Modules y D.RegisterCheck.
-- El informe es TEXTO: sin credenciales, sin nombre de jugador y sin URL; la interfaz lo muestra para revisarlo antes de
-- copiarlo (D.Copy) o exportarlo (D.Export).
-- ------------------------------------------------------------
do
	local I18n = QBH.I18n
	local D = {
		Checks = {}, Order = {}, Sources = {}, Running = false, Last = nil, Timeout = 10,
		State = {Ok = "ok", Warn = "warn", Error = "error", NA = "na"},
	}
	QBH.Diagnostics = D

	local VALID = {ok = true, warn = true, error = true, na = true}
	local LABEL_EN = {ok = "OK", warn = "WARNING", error = "ERROR", na = "UNAVAILABLE"}

	-- def = {id, nameId, Run = fn(opts) -> state, detail, data?, Write = true (solo con opts.writeTests)}
	function D.RegisterCheck(def)
		if type(def) ~= "table" or type(def.id) ~= "string" or def.id == "" or type(def.Run) ~= "function" then return false, "invalid check" end
		if not D.Checks[def.id] then table.insert(D.Order, def.id) end
		D.Checks[def.id] = def
		return true
	end

	function D.StateLabel(state)
		local key = ({ok = "Ok", warn = "Warn", error = "Error", na = "NA"})[state] or "NA"
		return I18n.T("UI.Diagnostics.State." .. key, LABEL_EN[state] or state)
	end

	local function shortList(items, max)
		local out = {}
		for i = 1, math.min(#items, max) do out[i] = items[i] end
		local text = table.concat(out, ", ")
		if #items > max then text = text .. " (+" .. (#items - max) .. ")" end
		return text
	end

	-- ---- Comprobaciones integradas ----
	D.RegisterCheck({id = "storage", nameId = "UI.Diagnostics.Check.storage", Run = function()
		if not Storage.Available then
			return "na", "Persistent storage unavailable (missing: " .. table.concat(QBH.Missing, ", ") .. ")"
		end
		local missing, total = {}, 0
		for _, rel in pairs(Storage.Paths) do
			if not rel:match("%.%w+$") then
				total = total + 1
				if not Storage.FolderExists(rel) then table.insert(missing, rel) end
			end
		end
		table.sort(missing)
		if #missing > 0 then return "warn", #missing .. " of " .. total .. " folders missing: " .. shortList(missing, 4), {missing = missing} end
		return "ok", total .. " folders present in " .. tostring(Storage.Root), {folders = total}
	end})

	D.RegisterCheck({id = "storage_write", nameId = "UI.Diagnostics.Check.storage_write", Write = true, Run = function()
		local result = Storage.SelfTest()
		local failed = {}
		for _, step in ipairs(result.Steps) do
			if not step.ok then table.insert(failed, step.name .. (step.detail and (" (" .. tostring(step.detail) .. ")") or "")) end
		end
		if result.Ok then return "ok", #result.Steps .. " write/read/delete steps passed", {steps = #result.Steps} end
		return "error", "failed: " .. shortList(failed, 4), {failed = failed}
	end})

	D.RegisterCheck({id = "http", nameId = "UI.Diagnostics.Check.http", Run = function(opts)
		local request = QBH.Capabilities.Http
		if not request then return "na", "no request function in this executor (request / http_request)" end
		local enabled
		pcall(function() enabled = game:GetService("HttpService").HttpEnabled end)
		if not opts.network then
			return "ok", "request function available; connectivity not tested (enable the network test to verify)", {tested = false, httpEnabled = enabled}
		end
		local started = os.clock()
		local ok, res = pcall(request, {Url = "https://raw.githubusercontent.com/", Method = "GET"})
		local ms = math.floor((os.clock() - started) * 1000)
		if not ok then return "error", "request failed: " .. tostring(res), {tested = true} end
		local code = type(res) == "table" and tonumber(res.StatusCode) or nil
		if not code then return "warn", "no valid response (" .. ms .. " ms)", {tested = true, ms = ms} end
		if code >= 500 then return "warn", "server answered " .. code .. " (" .. ms .. " ms)", {tested = true, status = code, ms = ms} end
		return "ok", "reached GitHub raw servers (HTTP " .. code .. ", " .. ms .. " ms)", {tested = true, status = code, ms = ms}
	end})

	D.RegisterCheck({id = "modules", nameId = "UI.Diagnostics.Check.modules", Run = function()
		local source = D.Sources.Modules
		if not source then return "na", "module manager not ready" end
		local info = source()
		if type(info) ~= "table" then return "na", "module manager returned no data" end
		return "ok", string.format("%d modules known, %d enabled, %d loaded", info.Total or 0, info.Enabled or 0, info.Loaded or 0), info
	end})

	D.RegisterCheck({id = "failed_modules", nameId = "UI.Diagnostics.Check.failed_modules", Run = function()
		local source = D.Sources.Modules
		if not source then return "na", "module manager not ready" end
		local info = source()
		local failed = type(info) == "table" and info.Failed or nil
		if type(failed) ~= "table" then return "na", "module manager returned no failure data" end
		if #failed == 0 then return "ok", "no module failed to load" end
		local names = {}
		for _, f in ipairs(failed) do table.insert(names, tostring(f.name or f.id)) end
		local state = (info.Total and #failed >= info.Total) and "error" or "warn"
		return state, #failed .. " module(s) failed: " .. shortList(names, 4), {failed = failed}
	end})

	D.RegisterCheck({id = "errors", nameId = "UI.Diagnostics.Check.errors", Run = function()
		local recent = Log.Recent(20, "ERROR")
		if #recent == 0 then return "ok", "no recent errors" end
		local lines = {}
		for i = 1, math.min(#recent, 3) do lines[i] = recent[i].category .. ": " .. recent[i].message end
		local state = #recent > 5 and "error" or "warn"
		return state, #recent .. " recent error(s). Latest: " .. Util.redactText(table.concat(lines, " | "), {maskUrls = true}), {count = #recent}
	end})

	D.RegisterCheck({id = "connections", nameId = "UI.Diagnostics.Check.connections", Run = function()
		local stats = QBH.Perf.Stats()
		local groups = 0
		for _ in pairs(QBH.ConnGroups) do groups = groups + 1 end
		local detail = string.format("%d tracked connections in %d groups, %d frame connections", stats.connections, groups, stats.frameConnections)
		if stats.connections > 300 then return "warn", detail .. " (high: possible leak)", stats end
		return "ok", detail, stats
	end})

	D.RegisterCheck({id = "text_layout", nameId = "UI.Diagnostics.Check.text_layout", Run = function()
		local history = QBH.TextLayout and QBH.TextLayout.History or {}
		if #history == 0 then return "ok", "no module page measured yet" end
		local lines, still = {}, false
		for i, e in ipairs(history) do
			lines[i] = e.text
			if e.still then still = true end
		end
		return still and "warn" or "ok", table.concat(lines, " | ")
	end})

	D.RegisterCheck({id = "perf_tasks", nameId = "UI.Diagnostics.Check.perf_tasks", Run = function()
		local list = QBH.Perf.List()
		if #list == 0 then return "ok", "no managed tasks running" end
		local bad, running = {}, 0
		for _, t in ipairs(list) do
			if t.state == "running" then running = running + 1 end
			if t.state == "dead" or (t.errors and t.errors > 0) then table.insert(bad, t.name) end
		end
		local detail = string.format("%d tasks (%d running)", #list, running)
		if #bad > 0 then return "warn", detail .. "; with errors or stopped: " .. shortList(bad, 4), {tasks = list} end
		return "ok", detail, {tasks = list}
	end})

	D.RegisterCheck({id = "compat", nameId = "UI.Diagnostics.Check.compat", Run = function()
		local missingRequired, missingOptional = {}, {}
		for _, p in ipairs(QBH.Capabilities.Spec) do
			if not p.present then table.insert(p.required and missingRequired or missingOptional, p.name) end
		end
		if #missingRequired > 0 then
			return "error", "required functions missing: " .. shortList(missingRequired, 6), {required = missingRequired, optional = missingOptional}
		end
		if #missingOptional > 0 then
			return "warn", "optional functions missing (some features limited): " .. shortList(missingOptional, 6), {optional = missingOptional}
		end
		return "ok", "all functions used by QueenBee H are available", {}
	end})

	-- ---- Ejecucion ----
	local function runOne(def, opts)
		local res = {id = def.id, nameId = def.nameId, name = def.id, state = "na", detail = ""}
		if def.Write and not opts.writeTests then
			res.detail = "not run: write tests were not requested"
			res.ms = 0
			return res
		end
		local done, started = false, os.clock()
		task.spawn(function()
			local ok, state, detail, data = pcall(def.Run, opts)
			if res.timedOut then return end
			if ok then
				res.state = VALID[state] and state or "na"
				res.detail = tostring(detail or "")
				res.data = data
			else
				res.state, res.detail = "error", "check failed: " .. tostring(state)
			end
			done = true
		end)
		while not done and os.clock() - started < D.Timeout do task.wait(0.05) end
		if not done then
			res.timedOut = true
			res.state, res.detail = "warn", "timed out after " .. D.Timeout .. " s"
		end
		res.ms = math.floor((os.clock() - started) * 1000)
		return res
	end

	local function overall(results)
		local state, anyKnown = "ok", false
		for _, r in ipairs(results) do
			if r.state == "error" then return "error" end
			if r.state == "warn" then state = "warn" end
			if r.state ~= "na" then anyKnown = true end
		end
		return anyKnown and state or "na"
	end

	-- Ejecuta las comprobaciones sin bloquear (hilo aparte) y llama onDone(informe).
	-- opts = {writeTests, network, only = {id = true}}. Devuelve (true) o (false, "busy").
	function D.Run(opts, onDone)
		if D.Running then return false, "busy" end
		opts = opts or {}
		D.Running = true
		task.spawn(function()
			local results, counts = {}, {ok = 0, warn = 0, error = 0, na = 0}
			for _, id in ipairs(D.Order) do
				if not opts.only or opts.only[id] then
					local r = runOne(D.Checks[id], opts)
					r.name = I18n.T(r.nameId or "", r.id)
					counts[r.state] = counts[r.state] + 1
					table.insert(results, r)
				end
			end
			local report = {
				formatVersion = QBH.Formats.Report, generatedAt = os.time(), qbhVersion = QBH.Version, executor = QBH.Capabilities.Executor,
				overall = overall(results), Results = results, Counts = counts, Options = {writeTests = opts.writeTests == true, network = opts.network == true},
			}
			D.Last = report
			D.Running = false
			if onDone then QBH.Safe("Diagnostics callback", onDone, report) end
		end)
		return true
	end

	-- ---- Informe de texto (revisable antes de compartir) ----
	function D.ReportText(report)
		report = report or D.Last
		if not report then return nil, "no report yet; run the diagnostics first" end
		local lines = {}
		local function add(s) table.insert(lines, Util.redactText(s, {maskUrls = true})) end
		add("QueenBee H - Diagnostic report (format v" .. tostring(report.formatVersion) .. ")")
		add("Version: " .. tostring(report.qbhVersion) .. " | Executor: " .. tostring(report.executor or "unknown"))
		add("Generated: " .. os.date("%Y-%m-%d %H:%M:%S", report.generatedAt))
		add("Overall: " .. (LABEL_EN[report.overall] or "?") .. string.format("  (ok %d, warnings %d, errors %d, unavailable %d)",
			report.Counts.ok, report.Counts.warn, report.Counts.error, report.Counts.na))
		add("Tests: storage write " .. (report.Options.writeTests and "yes" or "no") .. ", network " .. (report.Options.network and "yes" or "no"))
		add("This report contains no credentials, player name or URLs.")
		add("")
		add("== Checks ==")
		for _, r in ipairs(report.Results) do
			add(string.format("[%s] %s (%d ms): %s", LABEL_EN[r.state] or r.state, r.id, r.ms or 0, r.detail))
		end
		local input = QBH.Capabilities.Input or {}
		add("")
		add("== Environment ==")
		add(string.format("Input: keyboard=%s mouse=%s touch=%s gamepad=%s", tostring(input.Keyboard), tostring(input.Mouse), tostring(input.Touch), tostring(input.Gamepad)))
		add("Language: " .. tostring(I18n.Current) .. " | Active profile: " .. tostring(QBH.Profiles.GetActive()))
		local app = QBH.Appearance.GetAll()
		add(string.format("Appearance: animSpeed=%s effects=%s uiScale=%s buttons=%s gold=%s", tostring(app.animSpeed), tostring(app.effects), tostring(app.uiScale), tostring(app.buttonStyle), tostring(app.goldIntensity)))
		local sc = QBH.Shortcuts.Status()
		add("Shortcuts: " .. (sc.Active and "active" or ("inactive (" .. tostring(sc.Reason) .. ")")))
		local source = D.Sources.Modules
		local info = source and source()
		if type(info) == "table" and type(info.Failed) == "table" and #info.Failed > 0 then
			add("")
			add("== Failed modules ==")
			for _, f in ipairs(info.Failed) do add("- " .. tostring(f.name or f.id) .. ": " .. tostring(f.reason or "unknown reason")) end
		end
		local recent = Log.Recent(15, "WARN")
		if #recent > 0 then
			add("")
			add("== Recent warnings and errors (newest first) ==")
			for _, rec in ipairs(recent) do add(string.format("%s [%s] %s: %s", rec.time, rec.level, rec.category, rec.message)) end
		end
		local missing = {}
		for _, p in ipairs(QBH.Capabilities.Spec) do
			if not p.present then table.insert(missing, p.name .. (p.required and " (required)" or "")) end
		end
		add("")
		add("== Missing executor functions ==")
		add(#missing > 0 and table.concat(missing, ", ") or "none")
		return table.concat(lines, "\n")
	end

	-- Copia el informe al portapapeles. Devuelve (true) o (false, motivo).
	function D.Copy(report)
		local text, err = D.ReportText(report)
		if not text then return false, err end
		local clip = QBH.Capabilities.Clipboard
		if not clip then return false, "this executor cannot copy to the clipboard" end
		local ok, cerr = pcall(clip, text)
		if not ok then return false, tostring(cerr) end
		return true
	end

	-- Escribe Diagnostics/Reports/report_<fecha>.txt. Devuelve (true, rutaRelativa) o (false, motivo).
	function D.Export(report)
		local text, err = D.ReportText(report)
		if not text then return false, err end
		local rel = Storage.Paths.Reports .. "/" .. Storage.UniqueName(Storage.Paths.Reports, "report_" .. Storage.Stamp(), ".txt")
		local ok, werr = Storage.Write(rel, text)
		if not ok then return false, werr end
		return true, rel
	end

	table.insert(QBH.DestroyHooks, function() D.Running = false end)
end

-- Textos de los tres nucleos (las pantallas añaden los suyos con QBH.I18n.Add en las partes de interfaz).
QBH.I18n.Add("en", {
	["UI.Diagnostics.State.Ok"] = "OK", ["UI.Diagnostics.State.Warn"] = "Warning", ["UI.Diagnostics.State.Error"] = "Error",
	["UI.Diagnostics.State.NA"] = "Unavailable",
	["UI.Diagnostics.Check.storage"] = "Storage", ["UI.Diagnostics.Check.storage_write"] = "Storage write test",
	["UI.Diagnostics.Check.http"] = "HTTP / network", ["UI.Diagnostics.Check.modules"] = "Module manager",
	["UI.Diagnostics.Check.failed_modules"] = "Failed modules", ["UI.Diagnostics.Check.errors"] = "Recent errors",
	["UI.Diagnostics.Check.connections"] = "Active connections", ["UI.Diagnostics.Check.text_layout"] = "Text layout", ["UI.Diagnostics.Check.perf_tasks"] = "Performance tasks",
	["UI.Diagnostics.Check.compat"] = "Compatibility",
	["UI.Backups.Section.state"] = "Settings and module values", ["UI.Backups.Section.profiles"] = "Profiles",
	["UI.Backups.Section.themes"] = "Custom themes", ["UI.Backups.Section.github"] = "GitHub sources",
	["UI.Backups.Section.languageCustom"] = "Custom languages", ["UI.Backups.Section.languageModules"] = "Module translations",
	["UI.Backups.Section.mm2"] = "MM2 data",
	["UI.Actions.CategoryGeneral"] = "General", ["UI.Actions.HubToggle"] = "Show / hide the hub",
	["UI.Actions.SearchOpen"] = "Open search", ["UI.Actions.ProfilesOpen"] = "Open profiles",
	["UI.Actions.ModulesReload"] = "Reload modules",
})
QBH.I18n.Add("es", {
	["UI.Diagnostics.State.Ok"] = "Correcto", ["UI.Diagnostics.State.Warn"] = "Advertencia", ["UI.Diagnostics.State.Error"] = "Error",
	["UI.Diagnostics.State.NA"] = "No disponible",
	["UI.Diagnostics.Check.storage"] = "Almacenamiento", ["UI.Diagnostics.Check.storage_write"] = "Prueba de escritura",
	["UI.Diagnostics.Check.http"] = "HTTP / red", ["UI.Diagnostics.Check.modules"] = "Gestor de módulos",
	["UI.Diagnostics.Check.failed_modules"] = "Módulos con fallos", ["UI.Diagnostics.Check.errors"] = "Errores recientes",
	["UI.Diagnostics.Check.connections"] = "Conexiones activas", ["UI.Diagnostics.Check.text_layout"] = "Medidas del texto", ["UI.Diagnostics.Check.perf_tasks"] = "Tareas de rendimiento",
	["UI.Diagnostics.Check.compat"] = "Compatibilidad",
	["UI.Backups.Section.state"] = "Ajustes y valores de módulos", ["UI.Backups.Section.profiles"] = "Perfiles",
	["UI.Backups.Section.themes"] = "Temas personalizados", ["UI.Backups.Section.github"] = "Fuentes de GitHub",
	["UI.Backups.Section.languageCustom"] = "Idiomas personalizados", ["UI.Backups.Section.languageModules"] = "Traducciones de módulos",
	["UI.Backups.Section.mm2"] = "Datos de MM2",
	["UI.Actions.CategoryGeneral"] = "General", ["UI.Actions.HubToggle"] = "Mostrar / ocultar el hub",
	["UI.Actions.SearchOpen"] = "Abrir búsqueda", ["UI.Actions.ProfilesOpen"] = "Abrir perfiles",
	["UI.Actions.ModulesReload"] = "Recargar módulos",
})

-- Arranque del nucleo de atajos (Backups.Init() y Profiles.Init() esperan al paso de arranque, Parte 10c).
QBH.Shortcuts.Init()
-- ============================================================
-- [QBH v3.1] PARTE 4d (NUEVA, 1/2): Asistente Auri - catalogo de sprites, ajustes propios y cache en disco
-- Se inserta justo ANTES de "PARTE 5: UI Engine I" (despues de la Parte 4c). Expone QBH.Assistant.
-- Carpeta propia: PointSaveData/QueenBeeH/Assistant/{Settings.json, Progress.json, Cache/{index.json, <Sprite>.png}}
--   * Catalogo: 35 sprites PNG alojados en GitHub (repo Auri-QueenBee-H-V2, todos fijados a un commit, asi la URL nunca cambia
--     de contenido). v4.0.0: sprites nuevos, niveles de Caricia y Married, Easter eggs y notificacion Custom.
--   * Cache en 2 niveles: memoria (QBH.Assistant ya tiene el asset listo) y disco (Cache/index.json recuerda url, formato,
--     tamano y bytes). Un sprite cacheado NO se vuelve a descargar ni se vuelve a leer: solo se muestra con getcustomasset.
--     Si la URL del catalogo cambia en una version futura, solo ese sprite se descarga otra vez. Los sprites de versiones
--     anteriores que ya no estan en el catalogo se borran solos del disco.
--   * El ancho y el alto se leen de la cabecera del JPG/PNG (sin dibujar nada), por eso el tamano se ajusta solo.
--   * Descargas: maximo 2 a la vez, dos URL por sprite (raw.githubusercontent.com y github.com/raw), reintento tras 60 s.
--   * Sin API de archivos o sin getcustomasset no hay imagenes: la asistente sigue funcionando con globos de texto.
-- Los ajustes (activar, tamano, posiciones, bloqueo, movimiento, notificaciones, interacciones, reacciones, caricias, Easter eggs)
-- viven en Assistant/Settings.json y entran en las copias de seguridad como la seccion "assistant" (el cache NO entra: se vuelve
-- a descargar solo). El progreso de Caricia y Married vive aparte en Assistant/Progress.json.
-- La parte 2/2 (pantalla, cola, notificaciones, interacciones y reacciones) va justo despues.
-- ============================================================
do
	-- [QBH v3.1] Va dentro de su propia funcion para no sumar locales al chunk principal (limite de 200).
	local function buildAssistantCore()
	local A = {Settings = {}, Listeners = {}, Destroyed = false, Ready = false, Booted = false}
	QBH.Assistant = A

	Storage.Paths.Assistant = "Assistant"
	Storage.Paths.AssistantSettings = "Assistant/Settings.json"
	Storage.Paths.AssistantCache = "Assistant/Cache"
	local CACHE_DIR = Storage.Paths.AssistantCache
	Storage.Paths.AssistantProgress = "Assistant/Progress.json"

	-- Progreso de Caricia y Married: cuantas veces se pulso cada una (se guarda aparte de los ajustes y no entra en las copias).
	local ProgressStore = Storage.KV(Storage.Paths.AssistantProgress)
	function A.GetProgress(key)
		return math.max(0, math.floor(tonumber(ProgressStore:get(key)) or 0))
	end
	function A.SetProgress(key, value)
		ProgressStore:set(key, math.max(0, math.floor(tonumber(value) or 0)))
	end
	function A.ResetProgress()
		ProgressStore:clear()
		if A.OnProgress then pcall(A.OnProgress) end -- la pestana actualiza su estado
	end

	-- ------------------------------------------------------------------------
	-- Catalogo de sprites
	-- {id, grupo, commit, archivo (ya codificado para URL), prioridad, texto ES, texto EN}
	-- El texto solo se usa como respaldo (globo de texto) si el sprite no se pudo descargar o mostrar.
	-- Prioridad: mayor = mas importante (una reaccion menor no interrumpe a una mayor).
	-- ------------------------------------------------------------------------
	local REPO = "1188studiooficial-hash/Auri-QueenBee-H-V2"
	local SHA = "23cde2d8c4e3c56696826dbad3673cc38cd22497"
	local ROWS = {
		-- base (se descargan primero)
		{"Loading", "core", SHA, "Auri%20Loading.png", 9, "Cargando QueenBee H...", "Loading QueenBee H..."},
		{"Welcome", "core", SHA, "Auri%20welcome.png", 6, "¡Bienvenido a QueenBee H!", "Welcome to QueenBee H!"},
		{"Idle", "core", SHA, "Auri%20Indle.png", 2, "...", "..."},
		-- interacciones (mientras usas el Hub)
		{"ToggleOn", "interaction", SHA, "Interactions%20Activar%20Toggle.png", 1, "¡Activando!", "Turning it on!"},
		{"ToggleOff", "interaction", SHA, "Interactions%20Desactivar%20Toggle.png", 1, "Desactivando...", "Turning it off..."},
		{"Slider", "interaction", SHA, "Interactions%20Ajustar%20Slider.png", 1, "¡Ajustando!", "Adjusting!"},
		{"ModuleA", "interaction", SHA, "Interactions%20M%C3%B3dulo%20A.png", 1, "¡Listo!", "Done!"},
		{"ModuleB", "interaction", SHA, "Interactions%20M%C3%B3dulo%20B.png", 1, "¡A ver qué hay aquí!", "Let's see what's here!"},
		{"ModuleC", "interaction", SHA, "interactions%20M%C3%B3dulo%20C.png", 1, "¡Otro módulo!", "Another module!"},
		{"Bored", "interaction", SHA, "Interactions%20Aburrida.png", 1, "Qué aburrido...", "How boring..."},
		-- reacciones del juego (como espectadora)
		{"Death", "reaction", SHA, "Reactions%20Morir.png", 4, "¡Oh no!", "Oh no!"},
		{"Elimination", "reaction", SHA, "Reactions%20Eliminaci%C3%B3n.png", 3, "¡Alguien fue eliminado!", "Someone was eliminated!"},
		{"Danger", "reaction", SHA, "Reactions%20Peligro.png", 3, "¡Peligro! El asesino está cerca", "Danger! The murderer is close"},
		{"RoundStart", "reaction", SHA, "Reactions%20Partida%20iniciada.png", 2, "¡Comenzó la partida!", "The round has started!"},
		{"RoundEnd", "reaction", SHA, "Reactions%20Partida%20terminada.png", 2, "¡Terminó la partida!", "The round is over!"},
		-- notificaciones (salen arriba, con su propio ajuste de sprite y texto)
		{"NotifyModOn", "notify", SHA, "activar%20modulo.png", 3, "Activando módulo...", "Turning the module on..."},
		{"NotifyModOff", "notify", SHA, "Auri%20desactivar%20m%C3%B3dulo.png", 3, "Desactivando módulo...", "Turning the module off..."},
		{"NotifyWarn", "notify", SHA, "Auri%20advertencia.png", 3, "¡Advertencia!", "Warning!"},
		{"NotifyError", "notify", SHA, "Auri%20Error.png", 3, "¡Ocurrió un error!", "An error happened!"},
		{"NotifySuccess", "notify", SHA, "Auri%20operacion%20exitosa.png", 3, "¡Operación exitosa!", "Success!"},
		{"NotifyCustom", "notify", SHA, "Auri%20custom.png", 3, "...", "..."},
		-- Caricia (base + 5 niveles)
		{"Pet", "pet", SHA, "Auri%20Caricia.png", 4, "¡Hihi!", "Hehe!"},
		{"PetN1", "pet", SHA, "Auri%20caricia%20N1.png", 4, "¡Qué rico!", "That feels nice!"},
		{"PetN2", "pet", SHA, "Auri%20caricia%20N2.png", 4, "¡Sigue, sigue!", "Keep going!"},
		{"PetN3", "pet", SHA, "Auri%20Caricia%20N3.png", 4, "¡Me encanta!", "I love it!"},
		{"PetN4", "pet", SHA, "Auri%20caricia%20N4.png", 4, "¡Soy feliz!", "I'm so happy!"},
		{"PetN5", "pet", SHA, "Auri%20caricia%20N5.png", 4, "¡Muy feliz!", "Super happy!"},
		-- Married (base + 4 niveles)
		{"Married", "married", SHA, "Auri%20Married.png", 4, "¡Casados!", "Married!"},
		{"MarriedN1", "married", SHA, "Auri%20Married%20N1.png", 4, "¡Qué bonito!", "How lovely!"},
		{"MarriedN2", "married", SHA, "Auri%20Married%20N2.png", 4, "¡Te quiero!", "I love you!"},
		{"MarriedN3", "married", SHA, "Auri%20Married%20N3.png", 4, "¡Para siempre!", "Forever!"},
		{"MarriedN4", "married", SHA, "Auri%20Married%20N4.png", 4, "¡Juntos!", "Together!"},
		-- Easter eggs
		{"EggQueen", "egg", SHA, "Easter%20Egg%20Reina%20Presumida.png", 5, "¡Soy la reina!", "I'm the queen!"},
		{"EggDetective", "egg", SHA, "Easter%20Egg%20Auri%20detective.png", 5, "Detective Auri en acción", "Detective Auri on the case"},
		{"EggVip", "egg", SHA, "Easter%20Egg%20Auri%20VIP.png", 5, "¡Zona VIP!", "VIP zone!"},
	}
	A.Catalog, A.Order = {}, {}
	for _, row in ipairs(ROWS) do
		local id, group, sha, file, prio, es, en = table.unpack(row)
		A.Catalog[id] = {
			Id = id, Group = group, Sha = sha, File = file, Prio = prio, Es = es, En = en,
			Ver = sha .. "/" .. file, -- si cambia, el sprite cacheado se considera viejo y se descarga otra vez
			Urls = {
				"https://raw.githubusercontent.com/" .. REPO .. "/" .. sha .. "/" .. file,
				"https://github.com/" .. REPO .. "/raw/" .. sha .. "/" .. file,
			},
			Page = "https://github.com/" .. REPO .. "/blob/" .. sha .. "/" .. file,
		}
		table.insert(A.Order, id)
	end

	-- ------------------------------------------------------------------------
	-- Ajustes propios (Assistant/Settings.json)
	-- ------------------------------------------------------------------------
	local DEFAULTS = {
		Enabled = true,          -- asistente activada
		Size = 100,              -- tamano de los sprites (%)
		PosX = 0.12, PosY = 0.62, -- posicion general del centro (fraccion de la pantalla); no vale para Loading, Welcome ni notificaciones
		PosPerType = false,      -- [v4.0.0] cada tipo de sprite (interacciones, reacciones, caricias, Easter eggs) con su propia posicion
		Locked = false,          -- bloquea la posicion
		ClickThrough = true,     -- con la posicion bloqueada, los clics atraviesan a la asistente (ella los ignora)
		Opacity = 100,           -- opacidad de la asistente (%)
		Duration = 4,            -- segundos que se queda cada sprite
		Cooldown = 2,            -- segundos minimos entre interacciones (evita el spam al arrastrar controles)
		Motion = true,           -- [v4.0.0] los sprites se mueven (flotan, se balancean, entran con efecto)
		MotionAmount = 100,      -- [v4.0.0] intensidad del movimiento (%)
		-- notificaciones: salen arriba (como las del Hub) con su propio sprite y texto
		Notify = true,           -- la asistente muestra las notificaciones
		NotifyGeneric = true,    -- las demas notificaciones salen con el sprite Custom + texto
		NotifyModules = true,    -- activar / desactivar modulos
		NotifyAlerts = true,     -- advertencias y errores
		NotifySuccess = true,    -- operaciones exitosas
		NotifyPosX = 0.5, NotifyPosY = 0.16, -- posicion de la notificacion (fraccion de la pantalla)
		NotifySize = 100,        -- tamano del sprite de la notificacion (%)
		NotifySpriteX = 0, NotifySpriteY = 0, -- desplazamiento del sprite (px)
		NotifyTextX = 0, NotifyTextY = 0,     -- desplazamiento del texto (px)
		NotifyTextSize = 14,     -- tamano del texto de la notificacion
		-- interacciones del Hub
		IntToggles = true, IntSliders = true, IntModules = true, IntBored = true,
		-- reacciones del juego
		ReDeath = true, ReElim = true, ReDanger = true, ReStart = true, ReEnd = true,
		ElimRadius = 60,         -- studs: una muerte dentro de este radio cuenta como "eliminacion cercana"
		DangerRadius = 35,       -- studs: el asesino dentro de este radio cuenta como "peligro"
		-- caricias y Married
		ClickPet = true,         -- tocar a la asistente = caricia
		PetSprites = true,       -- los sprites de Caricia y Married se muestran
		PetStep = 5,             -- pulsaciones necesarias para pasar al siguiente nivel de Caricia
		MarryStep = 5,           -- pulsaciones necesarias para pasar al siguiente nivel de Married
		-- Easter eggs
		EggQueen = true, EggVip = true, EggDetective = true,
		Prefetch = true,         -- descargar el resto de sprites en segundo plano
	}
	local RANGE = {
		Size = {50, 200}, PosX = {0, 1}, PosY = {0, 1}, Duration = {2, 10}, Cooldown = {0, 10},
		ElimRadius = {20, 150}, DangerRadius = {10, 100}, Opacity = {20, 100}, MotionAmount = {25, 200},
		NotifyPosX = {0, 1}, NotifyPosY = {0, 1}, NotifySize = {50, 200}, NotifySpriteX = {-300, 300}, NotifySpriteY = {-300, 300},
		NotifyTextX = {-300, 300}, NotifyTextY = {-300, 300}, NotifyTextSize = {10, 24}, PetStep = {2, 20}, MarryStep = {2, 20},
	}
	local INTEGER = {
		Size = true, Opacity = true, Duration = true, Cooldown = true, ElimRadius = true, DangerRadius = true, MotionAmount = true,
		NotifySize = true, NotifySpriteX = true, NotifySpriteY = true, NotifyTextX = true, NotifyTextY = true, NotifyTextSize = true,
		PetStep = true, MarryStep = true,
	}
	-- [v4.0.0] Posicion propia por tipo de sprite (se usa con PosPerType): Int = interacciones, Rea = reacciones del juego,
	-- Pet = Caricia y Married, Egg = Easter eggs.
	A.PosGroups = {"Int", "Rea", "Pet", "Egg"}
	for _, g in ipairs(A.PosGroups) do
		DEFAULTS["PosX_" .. g], DEFAULTS["PosY_" .. g] = DEFAULTS.PosX, DEFAULTS.PosY
		RANGE["PosX_" .. g], RANGE["PosY_" .. g] = {0, 1}, {0, 1}
	end
	A.Defaults = DEFAULTS
	local S = A.Settings
	local Store = Storage.KV(Storage.Paths.AssistantSettings)
	A.Store = Store

	local function normalize(key, value)
		local def = DEFAULTS[key]
		if def == nil then return nil end
		if type(def) == "boolean" then
			if type(value) == "boolean" then return value end
			return def
		end
		local n = tonumber(value)
		if not n or n ~= n then return def end
		local r = RANGE[key]
		if r then n = math.clamp(n, r[1], r[2]) end
		if INTEGER[key] then n = math.floor(n + 0.5) end
		return n
	end

	for key in pairs(DEFAULTS) do S[key] = normalize(key, Store:get(key)) end

	function A.Get(key) return S[key] end

	-- Cambia un ajuste (valida el rango y lo guarda). noSave = true no escribe en disco.
	function A.Set(key, value, noSave)
		local v = normalize(key, value)
		if v == nil then return false end
		if S[key] == v then return true end
		S[key] = v
		if not noSave then Store:set(key, v) end
		for _, fn in ipairs(A.Listeners) do task.spawn(pcall, fn, key, v) end
		return true
	end

	-- Escucha cambios de ajustes: fn(clave, valor).
	function A.OnChanged(fn)
		table.insert(A.Listeners, fn)
		return fn
	end

	-- Posicion general y la de cada tipo de sprite (no toca la posicion de las notificaciones).
	function A.ResetPosition()
		A.Set("PosX", DEFAULTS.PosX)
		A.Set("PosY", DEFAULTS.PosY)
		for _, g in ipairs(A.PosGroups) do
			A.Set("PosX_" .. g, DEFAULTS["PosX_" .. g])
			A.Set("PosY_" .. g, DEFAULTS["PosY_" .. g])
		end
	end

	-- Posicion, tamano, sprite y texto de las notificaciones vuelven a lo de fabrica.
	function A.ResetNotifyLayout()
		for _, key in ipairs({"NotifyPosX", "NotifyPosY", "NotifySize", "NotifySpriteX", "NotifySpriteY", "NotifyTextX", "NotifyTextY", "NotifyTextSize"}) do
			A.Set(key, DEFAULTS[key])
		end
	end

	-- Vuelve todos los ajustes a su valor por defecto (la cache de sprites no se toca).
	function A.ResetSettings()
		for key, def in pairs(DEFAULTS) do A.Set(key, def) end
	end

	function A.Snapshot() return table.clone(S) end

	-- Aplica un diccionario de ajustes (copias de seguridad). Ignora claves desconocidas y valores no validos.
	function A.ApplySettings(data)
		local applied = 0
		if type(data) ~= "table" then return applied end
		for key, value in pairs(data) do
			if type(key) == "string" and DEFAULTS[key] ~= nil and A.Set(key, value) then applied += 1 end
		end
		return applied
	end

	-- ------------------------------------------------------------------------
	-- Cache de sprites
	-- ------------------------------------------------------------------------
	local getAsset = (type(getcustomasset) == "function" and getcustomasset) or (type(getsynasset) == "function" and getsynasset) or nil
	A.CanShowImages = getAsset ~= nil and Storage.Available == true
	local IndexStore = Storage.KV(CACHE_DIR .. "/index.json") -- id -> {ver, ext, w, h, bytes, at}
	local Mem, Pending, FailedAt, Reason = {}, {}, {}, {}
	local Stats = {Hits = 0, Downloads = 0, Failures = 0}
	local Active, MAX_ACTIVE, RETRY = 0, 2, 60

	-- Lee formato y tamano de la cabecera. Devuelve ext, ancho, alto (ext = nil si no es JPG ni PNG).
	local function imageInfo(body)
		if type(body) ~= "string" or #body < 64 then return nil end
		local b1, b2 = body:byte(1, 2)
		if b1 == 0xFF and b2 == 0xD8 then
			local i, n = 3, #body
			while i < n - 8 do
				if body:byte(i) == 0xFF then
					local m = body:byte(i + 1)
					if m == 0xFF then
						i += 1 -- relleno
					elseif m == 0 or m == 0xD8 or m == 0x01 or (m >= 0xD0 and m <= 0xD7) then
						i += 2 -- byte de datos o marcador sin longitud
					elseif m >= 0xC0 and m <= 0xCF and m ~= 0xC4 and m ~= 0xC8 and m ~= 0xCC then
						local h1, h2, w1, w2 = body:byte(i + 5, i + 8) -- SOFn: alto y ancho
						return "jpg", w1 * 256 + w2, h1 * 256 + h2
					else
						local l1, l2 = body:byte(i + 2, i + 3)
						i += 2 + l1 * 256 + l2
					end
				else
					i += 1
				end
			end
			return "jpg", nil, nil -- JPG valido pero sin tamano legible
		end
		if b1 == 0x89 and body:sub(2, 4) == "PNG" then
			local w1, w2, w3, w4, h1, h2, h3, h4 = body:byte(17, 24)
			return "png", ((w1 * 256 + w2) * 256 + w3) * 256 + w4, ((h1 * 256 + h2) * 256 + h3) * 256 + h4
		end
		return nil
	end

	local function download(def)
		local request = QBH.Capabilities.Http
		if not request then return nil, "http unavailable" end
		local lastErr = "download failed"
		for _, url in ipairs(def.Urls) do
			local ok, res = pcall(request, {Url = url, Method = "GET", Headers = {["User-Agent"] = "QueenBeeH/" .. QBH.Version}})
			if ok and type(res) == "table" then
				local code = tonumber(res.StatusCode or res.status_code) or 0
				if code >= 200 and code < 300 and type(res.Body) == "string" and #res.Body > 0 then return res.Body end
				lastErr = "HTTP " .. tostring(code)
			else
				lastErr = tostring(res)
			end
		end
		return nil, lastErr
	end

	-- Devuelve el registro {asset, w, h, from} o nil, motivo. Primero disco; solo si falta o esta vieja, descarga.
	local function loadSprite(id, def)
		local rel = CACHE_DIR .. "/" .. id
		local entry = IndexStore:get(id)
		if type(entry) == "table" and entry.ver == def.Ver and type(entry.ext) == "string" then
			local file = rel .. "." .. entry.ext
			if Storage.FileExists(file) then
				local ok, asset = pcall(getAsset, Storage.Path(file))
				if ok and asset then
					Stats.Hits += 1
					return {asset = asset, w = tonumber(entry.w), h = tonumber(entry.h), from = "cache"}
				end
			end
		end
		while Active >= MAX_ACTIVE and not A.Destroyed do task.wait(0.05) end
		if A.Destroyed then return nil, "destroyed" end
		Active += 1
		local body, err = download(def)
		Active -= 1
		if not body then return nil, err end
		local ext, w, h = imageInfo(body)
		if not ext then return nil, "not an image" end
		local file = rel .. "." .. ext
		local okW, errW = Storage.Write(file, body)
		if not okW then return nil, "could not save: " .. tostring(errW) end
		if type(entry) == "table" and type(entry.ext) == "string" and entry.ext ~= ext then Storage.Delete(rel .. "." .. entry.ext) end
		IndexStore:set(id, {ver = def.Ver, ext = ext, w = w, h = h, bytes = #body, at = os.time()})
		local okA, asset = pcall(getAsset, Storage.Path(file))
		if not okA or not asset then return nil, "getcustomasset failed" end
		Stats.Downloads += 1
		return {asset = asset, w = w, h = h, from = "download"}
	end

	-- Obtiene un sprite (puede esperar la descarga). Varias peticiones del mismo sprite comparten una sola descarga.
	function A.Load(id)
		local def = A.Catalog[id]
		if not def then return nil, "unknown sprite" end
		if Mem[id] then return Mem[id] end
		if not A.CanShowImages then return nil, "images unavailable" end
		if Pending[id] then
			local t0 = os.clock()
			while Pending[id] and os.clock() - t0 < 25 do task.wait(0.05) end
			return Mem[id], Reason[id]
		end
		local failed = FailedAt[id]
		if failed and os.clock() - failed < RETRY then return nil, Reason[id] or "failed recently" end
		Pending[id] = true
		local ok, rec, err = pcall(loadSprite, id, def)
		Pending[id] = nil
		if not ok then rec, err = nil, rec end
		if rec then
			Mem[id] = rec
			FailedAt[id], Reason[id] = nil, nil
			return rec
		end
		local first = FailedAt[id] == nil and Reason[id] == nil
		FailedAt[id], Reason[id] = os.clock(), tostring(err)
		Stats.Failures += 1
		if first then Log.warn("Assistant sprite '" .. id .. "': " .. tostring(err)) else Log.info("Assistant sprite '" .. id .. "': " .. tostring(err)) end
		return nil, Reason[id]
	end

	function A.IsLoaded(id) return Mem[id] ~= nil end
	function A.Record(id) return Mem[id] end -- consulta inmediata, sin esperar nada

	-- Descarga (o lee de disco) todos los sprites en segundo plano, de uno en uno. onDone(listos, total) al terminar.
	function A.Prefetch(onDone, spacing)
		if A.Prefetching or A.Destroyed or not A.CanShowImages then return false end
		A.Prefetching = true
		task.spawn(function()
			local got, total = 0, 0
			for _, id in ipairs(A.Order) do
				if A.Destroyed then break end
				total += 1
				local wasLoaded = Mem[id] ~= nil
				if A.Load(id) then got += 1 end
				if not wasLoaded then task.wait(spacing or 0.2) end
			end
			A.Prefetching = false
			if onDone then pcall(onDone, got, total) end
		end)
		return true
	end

	-- Olvida los fallos recientes para volver a intentar ya (boton "descargar todo").
	function A.ForgetFailures()
		for id in pairs(FailedAt) do FailedAt[id] = nil end
	end

	-- Estado de la cache: sprites guardados en disco con la version actual, bytes y contadores de la sesion.
	function A.CacheInfo()
		local cached, bytes = 0, 0
		for _, id in ipairs(A.Order) do
			local def, entry = A.Catalog[id], IndexStore:get(id)
			if type(entry) == "table" and entry.ver == def.Ver and Storage.FileExists(CACHE_DIR .. "/" .. id .. "." .. tostring(entry.ext)) then
				cached += 1
				bytes += tonumber(entry.bytes) or 0
			end
		end
		return {
			Total = #A.Order, Cached = cached, Bytes = bytes, Hits = Stats.Hits, Downloads = Stats.Downloads,
			Failures = Stats.Failures, Images = A.CanShowImages, Prefetching = A.Prefetching == true,
		}
	end

	-- Borra los sprites guardados (solo los de esta carpeta de cache). Devuelve cuantos archivos borro.
	function A.CacheClear()
		local removed = 0
		for _, id in ipairs(A.Order) do
			local entry = IndexStore:get(id)
			if type(entry) == "table" and type(entry.ext) == "string" then
				local rel = CACHE_DIR .. "/" .. id .. "." .. entry.ext
				if Storage.FileExists(rel) and Storage.Delete(rel) then removed += 1 end
			end
		end
		IndexStore:clear()
		for id in pairs(Mem) do Mem[id] = nil end
		for id in pairs(FailedAt) do FailedAt[id] = nil end
		return removed
	end

	-- ------------------------------------------------------------------------
	-- Copias de seguridad: los ajustes de la asistente entran como la seccion "assistant" (el cache no).
	-- ------------------------------------------------------------------------
	QBH.I18n.Add("en", {["UI.Backups.Section.assistant"] = "Assistant settings"})
	QBH.I18n.Add("es", {["UI.Backups.Section.assistant"] = "Ajustes de la asistente"})
	if QBH.Backups and QBH.Backups.RegisterSection then
		QBH.Backups.RegisterSection("assistant", {
			Capture = function() return A.Snapshot() end,
			Apply = function(data)
				if not Util.isPlainData(data) then return false, "invalid assistant settings" end
				A.ApplySettings(data)
				return true
			end,
			Count = function(data) return Util.countKeys(data) end,
		})
	end

	-- [v4.0.0] Borra del disco los sprites de versiones anteriores que ya no estan en el catalogo (solo dentro de la carpeta de cache).
	function A.CleanOrphans()
		local removed = 0
		for _, id in ipairs(IndexStore:keys()) do
			if not A.Catalog[id] then
				local entry = IndexStore:get(id)
				if type(entry) == "table" and type(entry.ext) == "string" then
					local rel = CACHE_DIR .. "/" .. tostring(id) .. "." .. entry.ext
					if Storage.FileExists(rel) and Storage.Delete(rel) then removed += 1 end
				end
				IndexStore:remove(id)
			end
		end
		return removed
	end
	if Storage.Available == true then task.defer(function() pcall(A.CleanOrphans) end) end

	table.insert(QBH.DestroyHooks, function() A.Destroyed = true end)
	-- fin de buildAssistantCore
	end
	buildAssistantCore()
end

-- ============================================================
-- [QBH v3.1 / v4.0.0] PARTE 4d (NUEVA, 2/2): Asistente Auri - pantalla, cola, notificaciones, interacciones, caricias y reacciones
-- Va justo despues de la parte 1/2 (QBH.Assistant ya tiene catalogo, ajustes y cache). Todo vive en su propia ScreenGui
-- ("QBHAssistant", DisplayOrder 7), asi que se ve tambien con el Hub cerrado o minimizado.
--   * Dos vistas, cada una con su tarjeta de borde dorado, su globo de texto, su cola y su prioridad:
--       - principal: interacciones, reacciones, Caricia, Married, Easter eggs, Loading (centro) y Welcome (cae desde arriba al centro).
--         Se arrastra si no esta bloqueada; tocarla sin arrastrar = caricia. La posicion es una sola para todos los sprites o una
--         por tipo (Int / Rea / Pet / Egg) segun el ajuste "PosPerType".
--       - notificaciones: salen arriba como las del Hub, con tamano, posicion, desplazamiento del sprite y del texto propios.
--   * Movimiento: los sprites entran con efecto (Welcome cae, las reacciones fuertes tiemblan, el resto salta) y despues flotan y
--     se balancean mientras estan en pantalla (ajustes Motion y MotionAmount; respeta la categoria "effects" de Apariencia).
--   * Cola con prioridades: una reaccion menor no pisa a una mayor; las notificaciones esperan su turno (maximo 4).
--   * Notificaciones: FUNCTIONS.notification pregunta primero a QBH.Assistant.OnNotify. Con sprite propio (error, advertencia,
--     exito, modulo activado / desactivado) se muestra ese sprite + el detalle en un globo; el resto sale con el sprite Custom +
--     texto. Si algo falla, la notificacion normal del Hub se muestra igual (nunca se pierde).
--   * Interacciones del Hub: toggles, sliders, cambio de modulo (sprite A / B / C al azar), aburrida (Hub abierto sin tocar nada).
--   * Caricia (5 niveles) y Married (4 niveles): cada pulsacion suma; cada N pulsaciones sube de nivel; tras el ultimo se reinicia.
--   * Easter eggs: Reina presumida y VIP (entrar y salir del Hub varias veces), Detective (cambiar de modulo demasiadas veces).
--   * Reacciones del juego (espectadora): muerte, eliminacion cercana, peligro (el asesino con Knife cerca) y ronda iniciada /
--     terminada (RoundTimerPart de Murder Mystery 2). Un solo Perf task (cada 0.5 s) que se suspende solo si no hace falta.
--   * Welcome y Loading se muestran SIEMPRE, este activada la asistente o no.
-- ============================================================
do
	-- [QBH v3.1] Va dentro de su propia funcion para no sumar locales al chunk principal (limite de 200).
	local function buildAssistantEngine()
	local A = QBH.Assistant
	local S = A.Settings
	local PAL = QBH.Palette
	local Perf = QBH.Perf
	local localPlayer = Players.LocalPlayer

	local function isEs() return ((QBH.I18n and QBH.I18n.Current) or "es") == "es" end

	QBH.I18n.Add("en", {
		["UI.Actions.AssistantToggle"] = "Turn the assistant on / off",
		["UI.Actions.AssistantPet"] = "Pet the assistant",
		["UI.Actions.AssistantMarry"] = "Married (assistant)",
	})
	QBH.I18n.Add("es", {
		["UI.Actions.AssistantToggle"] = "Activar / desactivar la asistente",
		["UI.Actions.AssistantPet"] = "Acariciar a la asistente",
		["UI.Actions.AssistantMarry"] = "Married (asistente)",
	})

	-- ------------------------------------------------------------------------
	-- Pantalla
	-- ------------------------------------------------------------------------
	local gui = Instance.new("ScreenGui")
	gui.Name = "QBHAssistant"
	gui.DisplayOrder = 7
	gui.IgnoreGuiInset = true
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	if QBH.Capabilities.ProtectGui then pcall(QBH.Capabilities.ProtectGui, gui) end
	gui.Parent = QBH_ResolveGuiParent()
	A.Gui = gui

	local function make(class, props, parent)
		local obj = Instance.new(class)
		for k, v in pairs(props) do obj[k] = v end
		obj.Parent = parent
		return obj
	end

	-- Una vista = un sprite en pantalla con su globo de texto, su cola y su estado.
	--   holder (UIScale "pop") > stage (desplazamiento del sprite) > card (movimiento) > image / fallback ; bubble (globo) cuelga del holder
	local function newView(name, isNotif)
		local V = {
			Name = name, Notif = isNotif, Queue = {},
			Cur = {Token = 0, Prio = 0, Active = false, Persist = false, Id = nil, Rec = nil, W = 0, H = 0, Center = false, PosGroup = nil},
		}
		V.holder = make("Frame", {
			Name = name .. "Holder", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1,
			Size = UDim2.fromOffset(200, 200), Position = UDim2.fromScale(0.5, 0.5), Visible = false,
		}, gui)
		V.pop = make("UIScale", {Scale = 1}, V.holder)
		V.stage = make("Frame", {Name = "Stage", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1}, V.holder)
		V.card = make("Frame", {
			Name = "Card", Size = UDim2.fromScale(1, 1), BackgroundColor3 = PAL.Black, BorderSizePixel = 0,
			ClipsDescendants = true, Active = not isNotif,
		}, V.stage)
		make("UICorner", {CornerRadius = UDim.new(0, 14)}, V.card)
		V.cardStroke = make("UIStroke", {Color = PAL.Gold, Thickness = 2, Transparency = 0.1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, V.card)
		V.image = make("ImageLabel", {
			Name = "Sprite", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Stretch, Visible = false,
		}, V.card)
		make("UICorner", {CornerRadius = UDim.new(0, 14)}, V.image) -- redondea el sprite aunque la tarjeta se balancee (sin recorte)
		V.fallback = make("TextLabel", {
			Name = "Fallback", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 17,
			TextColor3 = PAL.Gold, TextWrapped = true, Text = "", Visible = false,
		}, V.card)
		make("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, V.fallback)
		V.bubble = make("Frame", {
			Name = "Bubble", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 8), Size = UDim2.fromOffset(220, 0),
			AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = PAL.Graphite, BorderSizePixel = 0, Visible = false,
		}, V.holder)
		make("UICorner", {CornerRadius = UDim.new(0, 10)}, V.bubble)
		V.bubbleStroke = make("UIStroke", {Color = PAL.Gold, Thickness = 1.5, Transparency = 0.2}, V.bubble)
		make("UIPadding", {PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, V.bubble)
		V.bubbleText = make("TextLabel", {
			Name = "Text", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium, TextSize = 14, TextWrapped = true, TextColor3 = PAL.Text, Text = "",
		}, V.bubble)
		return V
	end

	local Main, Notif = newView("Main", false), newView("Notify", true)
	local views = {Main, Notif}
	local display -- display(V, job)

	-- Opacidad (ajuste "Opacidad", 20-100%): se aplica a la tarjeta, al sprite, al texto y al globo de las dos vistas.
	local function fade(base) return 1 - (1 - base) * (S.Opacity / 100) end
	local function applyOpacity()
		for _, V in ipairs(views) do
			V.card.BackgroundTransparency = fade(0)
			V.cardStroke.Transparency = fade(0.1)
			V.image.ImageTransparency = fade(0)
			V.fallback.TextTransparency = fade(0)
			V.bubble.BackgroundTransparency = fade(0)
			V.bubbleStroke.Transparency = fade(0.2)
			V.bubbleText.TextTransparency = fade(0)
		end
	end
	-- Clics: con la posicion bloqueada y "Clics atraviesan" activo, la tarjeta principal deja de capturar la entrada (Active = false) y lo
	-- que hay detras funciona como siempre. Con la posicion desbloqueada captura los clics para poder arrastrarla. La vista de
	-- notificaciones nunca captura la entrada.
	local function clickThrough() return S.Locked and S.ClickThrough end
	local function applyInput() Main.card.Active = not clickThrough() end
	applyOpacity()
	applyInput()

	local function viewport()
		local v = gui.AbsoluteSize
		if v.X < 50 or v.Y < 50 then
			local cam = workspace.CurrentCamera
			v = cam and cam.ViewportSize or Vector2.new(1280, 720)
		end
		return v
	end

	-- Ancho y alto de la tarjeta: el lado largo mide 200 px * tamano% (sin pasar del 70% de la pantalla); la proporcion sale de la
	-- cabecera de la imagen. Sin sprite (globo de texto) la tarjeta es 2:1.
	local function boxFor(rec, percent)
		local vp = viewport()
		local side = math.min(200 * percent / 100, math.min(vp.X, vp.Y) * 0.7)
		local w, h
		if rec and rec.w and rec.h and rec.w > 0 and rec.h > 0 then
			local aspect = rec.w / rec.h
			if aspect >= 1 then w, h = side, side / aspect else w, h = side * aspect, side end
		elseif rec then
			w, h = side, side
		else
			w, h = side, side * 0.5
		end
		return math.max(w, 60), math.max(h, 40)
	end

	-- Tipo de posicion de cada grupo del catalogo (Loading, Welcome, Idle y las notificaciones no tienen: usan la general o la suya).
	local GROUP_OF = {interaction = "Int", reaction = "Rea", pet = "Pet", married = "Pet", egg = "Egg"}
	-- Claves de ajuste de la posicion: una sola para todos, o la del tipo con "PosPerType".
	local function posKeys(group)
		if S.PosPerType and group then return "PosX_" .. group, "PosY_" .. group end
		return "PosX", "PosY"
	end

	-- Coloca la tarjeta con el centro en la posicion guardada (fraccion de pantalla), sin salirse de ella. El globo va debajo, o
	-- encima si la tarjeta esta en la parte baja de la pantalla. Devuelve el centro (cx, cy).
	local function place(V, w, h)
		local vp = viewport()
		local Cur = V.Cur
		local fx, fy
		if V.Notif then
			fx, fy = S.NotifyPosX, S.NotifyPosY
		elseif Cur.Center then
			fx, fy = 0.5, 0.5 -- Loading y Welcome: siempre en el centro
		else
			local kx, ky = posKeys(Cur.PosGroup)
			fx, fy = S[kx], S[ky]
		end
		local cx = math.clamp(fx * vp.X, w / 2, math.max(w / 2, vp.X - w / 2))
		local cy = math.clamp(fy * vp.Y, h / 2, math.max(h / 2, vp.Y - h / 2))
		V.holder.Size = UDim2.fromOffset(w, h)
		V.holder.Position = UDim2.fromOffset(cx, cy)
		local above = cy > vp.Y * 0.6
		V.bubble.AnchorPoint = Vector2.new(0.5, above and 1 or 0)
		local tx, ty = 0, 0
		if V.Notif then
			V.stage.Position = UDim2.fromOffset(S.NotifySpriteX, S.NotifySpriteY)
			tx, ty = S.NotifyTextX, S.NotifyTextY
			V.bubbleText.TextSize = S.NotifyTextSize
		else
			V.stage.Position = UDim2.new()
		end
		V.bubble.Position = UDim2.new(0.5, tx, above and 0 or 1, (above and -8 or 8) + ty)
		V.bubble.Size = UDim2.fromOffset(math.clamp(w * 1.25, 170, 300), 0)
		return cx, cy
	end

	-- Animacion de aparecer / desaparecer: respeta la velocidad y la categoria "effects" de Apariencia.
	local function tween(obj, seconds, goal, style, dir)
		if not Perf.AnimAllowed("effects") then
			for k, v in pairs(goal) do pcall(function() obj[k] = v end) end
			return nil
		end
		local tw = TweenService:Create(obj, TweenInfo.new(Perf.AnimTime(seconds), style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), goal)
		tw:Play()
		return tw
	end

	-- ------------------------------------------------------------------------
	-- Movimiento: flota y se balancea mientras el sprite esta en pantalla (dos tweens que se repiten, sin codigo por frame)
	-- ------------------------------------------------------------------------
	local function stopMotion(V)
		if V.Motion then
			for _, tw in ipairs(V.Motion) do pcall(function() tw:Cancel() end) end
			V.Motion = nil
		end
		V.card.Position, V.card.Rotation = UDim2.new(), 0
	end

	local function startMotion(V)
		stopMotion(V)
		if not (S.Motion and Perf.AnimAllowed("effects")) then return end
		local k = S.MotionAmount / 100
		local floatTime, swayTime = Perf.AnimTime(1.5), Perf.AnimTime(2.2)
		if floatTime < 0.2 or swayTime < 0.2 then return end -- velocidad "off": sin bucle
		V.card.Position, V.card.Rotation = UDim2.fromOffset(0, 3 * k), -1.6 * k
		local ease = Enum.EasingStyle.Sine
		local up = TweenService:Create(V.card, TweenInfo.new(floatTime, ease, Enum.EasingDirection.InOut, -1, true), {Position = UDim2.fromOffset(0, -3 * k)})
		local sway = TweenService:Create(V.card, TweenInfo.new(swayTime, ease, Enum.EasingDirection.InOut, -1, true), {Rotation = 1.6 * k})
		V.Motion = {up, sway}
		up:Play()
		sway:Play()
	end

	-- Temblor corto al entrar (reacciones fuertes: muerte, peligro, eliminacion). Mueve el escenario, no la tarjeta.
	local function shake(V, token)
		if not Perf.AnimAllowed("effects") then return end
		task.spawn(function()
			local k = S.MotionAmount / 100
			local base = V.stage.Position
			for i = 1, 8 do
				if token ~= V.Cur.Token or not V.Cur.Active then break end
				local dx = (i % 2 == 0 and -1 or 1) * 8 * k * (1 - i / 9)
				V.stage.Position = UDim2.new(base.X.Scale, base.X.Offset + dx, base.Y.Scale, base.Y.Offset)
				task.wait(0.045)
			end
			if token == V.Cur.Token then V.stage.Position = base end
		end)
	end

	-- ------------------------------------------------------------------------
	-- Cola con prioridades
	-- ------------------------------------------------------------------------
	local Drag = {Down = false, Moved = false}

	local function hide(V, token)
		local Cur = V.Cur
		if token ~= Cur.Token or not Cur.Active then return end
		if V == Main and Drag.Down then task.delay(0.8, hide, V, token) return end -- no desaparece mientras se arrastra
		Cur.Active = false
		local tw = tween(V.pop, 0.16, {Scale = 0.6}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local function finish()
			if token ~= Cur.Token or Cur.Active then return end
			V.holder.Visible = false
			stopMotion(V)
			while #V.Queue > 0 do
				local entry = table.remove(V.Queue, 1)
				if os.clock() - entry.at < 10 then display(V, entry.job) return end -- lo que espero mas de 10 s ya no vale
			end
		end
		if tw then tw.Completed:Once(finish) else finish() end
	end

	display = function(V, job)
		local Cur = V.Cur
		Cur.Token += 1
		local token = Cur.Token
		Cur.Active, Cur.Prio, Cur.Persist, Cur.Id, Cur.Rec = true, job.Prio, job.Persist == true, job.Id, job.Rec
		Cur.Center, Cur.PosGroup = job.Center == true, job.PosGroup
		-- colores de la paleta actual (el Editor de temas puede haberlos cambiado)
		V.card.BackgroundColor3, V.cardStroke.Color = PAL.Black, PAL.Gold
		V.bubble.BackgroundColor3, V.bubbleStroke.Color, V.bubbleText.TextColor3, V.fallback.TextColor3 = PAL.Graphite, PAL.Gold, PAL.Text, PAL.Gold
		local text = job.Text
		local hasText = type(text) == "string" and text ~= ""
		if job.Rec then
			V.image.Image = job.Rec.asset
			V.image.Visible = true
			V.fallback.Visible = false
			V.bubble.Visible = hasText
			if hasText then V.bubbleText.Text = text end
		else -- sin imagen: el texto va dentro de la tarjeta
			V.image.Visible = false
			V.fallback.Text = hasText and text or (job.Fallback or "")
			V.fallback.Visible = true
			V.bubble.Visible = false
		end
		local w, h = boxFor(job.Rec, V.Notif and S.NotifySize or S.Size)
		Cur.W, Cur.H = w, h
		stopMotion(V)
		local cx, cy = place(V, w, h)
		V.holder.Visible = true
		local style = job.Enter or (V.Notif and "drop" or "pop")
		if style == "drop" and Perf.AnimAllowed("effects") then -- cae desde arriba hasta su sitio
			V.pop.Scale = 1
			V.holder.Position = UDim2.fromOffset(cx, -h)
			tween(V.holder, V.Notif and 0.45 or 0.75, {Position = UDim2.fromOffset(cx, cy)}, Enum.EasingStyle.Back)
		else
			V.pop.Scale = 0.6
			tween(V.pop, 0.3, {Scale = 1}, Enum.EasingStyle.Back)
			if style == "shake" then shake(V, token) end
		end
		startMotion(V)
		if not job.Persist then task.delay(job.Duration or S.Duration, hide, V, token) end
	end

	local function present(V, job)
		if A.Destroyed then return end
		local Cur = V.Cur
		if Cur.Active and job.Prio < Cur.Prio then
			if job.Queue then
				if #V.Queue >= 4 then table.remove(V.Queue, 1) end
				table.insert(V.Queue, {job = job, at = os.clock()})
			end
			return
		end
		display(V, job)
	end

	-- Animacion de entrada de algunos sprites (el resto "salta" al aparecer).
	local ENTER = {Welcome = "drop", Death = "shake", Danger = "shake", Elimination = "shake"}

	-- Muestra un sprite del catalogo (espera su descarga si hace falta). Los sprites de notificacion salen en la vista de arriba.
	--   opts.Text = globo de texto | Duration | Priority | Persist = no se oculta solo | Queue = espera su turno si hay algo mas
	--   importante | Force = ignora "asistente desactivada" (solo Welcome / Loading / vistas previas) | MaxWait = segundos maximos
	--   de espera del sprite (si llega tarde ya no se muestra) | Check = fn() que debe seguir siendo true | OnDrop = fn() si se
	--   descarta por llegar tarde | PosGroup = tipo de posicion ("Int" / "Rea" / "Pet" / "Egg") | Enter = "pop" / "drop" / "shake".
	function A.Show(id, opts)
		opts = opts or {}
		if A.Destroyed or not (opts.Force or S.Enabled) then return false end
		local def = A.Catalog[id]
		if not def then return false end
		local stamp = os.clock()
		task.spawn(function()
			local rec = A.Load(id)
			if A.Destroyed then return end
			if os.clock() - stamp > (opts.MaxWait or 2.5) then
				if opts.OnDrop then pcall(opts.OnDrop) end
				return
			end
			if opts.Check and not opts.Check() then return end
			if not (opts.Force or S.Enabled) then return end
			present(def.Group == "notify" and Notif or Main, {
				Id = id, Rec = rec, Fallback = isEs() and def.Es or def.En, Text = opts.Text, Duration = opts.Duration,
				Prio = opts.Priority or def.Prio, Persist = opts.Persist, Queue = opts.Queue,
				Center = id == "Loading" or id == "Welcome", Enter = opts.Enter or ENTER[id],
				PosGroup = opts.PosGroup or GROUP_OF[def.Group],
			})
		end)
		return true
	end

	-- Oculta el sprite actual (si id es nil, cualquiera; si no, solo si es ese). Mira las dos vistas.
	function A.Hide(id)
		for _, V in ipairs(views) do
			if V.Cur.Active and (id == nil or V.Cur.Id == id) then hide(V, V.Cur.Token) end
		end
	end

	function A.Current() return Main.Cur.Active and Main.Cur.Id or nil end

	-- ------------------------------------------------------------------------
	-- Arrastrar y bloquear (vista principal)
	-- ------------------------------------------------------------------------
	Main.card.InputBegan:Connect(function(input)
		local t = input.UserInputType
		if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
		if Drag.Down or clickThrough() or Main.Cur.Center then return end -- bloqueada + clics atraviesan, o Loading / Welcome: ni arrastra ni acaricia
		Drag.Down, Drag.Moved, Drag.Input = true, false, input
		Drag.Start = Vector2.new(input.Position.X, input.Position.Y)
		Drag.Origin = Vector2.new(Main.holder.Position.X.Offset, Main.holder.Position.Y.Offset)
	end)

	QBH.Track(UserInputService.InputChanged:Connect(function(input)
		if not Drag.Down then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input ~= Drag.Input then return end
		local delta = Vector2.new(input.Position.X, input.Position.Y) - Drag.Start
		if delta.Magnitude > 6 then Drag.Moved = true end
		if Drag.Moved and not S.Locked then -- bloqueada: no se mueve (un toque sigue siendo caricia)
			local vp = viewport()
			local Cur = Main.Cur
			local cx = math.clamp(Drag.Origin.X + delta.X, Cur.W / 2, math.max(Cur.W / 2, vp.X - Cur.W / 2))
			local cy = math.clamp(Drag.Origin.Y + delta.Y, Cur.H / 2, math.max(Cur.H / 2, vp.Y - Cur.H / 2))
			Main.holder.Position = UDim2.fromOffset(cx, cy)
		end
	end), "Assistant")

	QBH.Track(UserInputService.InputEnded:Connect(function(input)
		if not Drag.Down then return end
		local isMouse = input.UserInputType == Enum.UserInputType.MouseButton1 and Drag.Input.UserInputType == Enum.UserInputType.MouseButton1
		if not (input == Drag.Input or isMouse) then return end
		Drag.Down = false
		if Drag.Moved then
			if not S.Locked then
				local vp = viewport()
				local kx, ky = posKeys(Main.Cur.PosGroup) -- guarda donde la dejaste (la posicion de su tipo, o la general)
				A.Set(kx, Main.holder.Position.X.Offset / vp.X)
				A.Set(ky, Main.holder.Position.Y.Offset / vp.Y)
			end
		elseif S.ClickPet then
			A.Pet()
		end
	end), "Assistant")

	QBH.Track(gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		for _, V in ipairs(views) do
			if V.Cur.Active and not (V == Main and Drag.Down) then place(V, V.Cur.W, V.Cur.H) end
		end
	end), "Assistant")

	-- Vista previa de posicion: Idle fijo y arrastrable. Con "PosPerType" se elige de que tipo es la posicion que se mueve.
	local editing, editGroup = false, nil
	local function showEditPreview()
		A.Show("Idle", {
			Force = true, Persist = true, Priority = 8, MaxWait = 8, PosGroup = editGroup, Check = function() return editing end,
			Text = isEs() and "Arrástrame a donde quieras" or "Drag me anywhere you like",
		})
	end
	function A.SetEditMode(on)
		on = on and true or false
		if on == editing then return editing end
		editing = on
		A.EditMode = on
		if on then showEditPreview() else A.Hide("Idle") end
		return editing
	end
	-- group = "Int" | "Rea" | "Pet" | "Egg" | nil (general)
	function A.SetEditGroup(group)
		editGroup = (type(group) == "string" and group ~= "") and group or nil
		A.EditGroup = editGroup
		if editing then showEditPreview() end
	end

	function A.Test()
		if A.Destroyed or not S.Enabled then return false end
		A.Show("Idle", {Priority = 3, Text = isEs() and "¡Hola! Aquí estoy" or "Hi! I'm here"})
		return true
	end

	-- Vista previa de la notificacion: se queda arriba para ajustar su posicion, su tamano y el sprite y el texto en vivo.
	local previewNotify = false
	function A.NotifyPreview(on)
		on = on and true or false
		if on == previewNotify then return previewNotify end
		previewNotify = on
		A.NotifyPreviewOn = on
		if on then
			A.Show("NotifyCustom", {
				Force = true, Persist = true, Priority = 8, MaxWait = 8, Check = function() return previewNotify end,
				Text = isEs() and "Así se ve una notificación" or "This is what a notification looks like",
			})
		else
			A.Hide("NotifyCustom")
		end
		return previewNotify
	end

	-- ------------------------------------------------------------------------
	-- Notificaciones
	-- ------------------------------------------------------------------------
	local NOTIFY_SPRITE = {
		update = "NotifyCustom", bye = "NotifyCustom", generic = "NotifyCustom", error = "NotifyError", warn = "NotifyWarn",
		success = "NotifySuccess", modOn = "NotifyModOn", modOff = "NotifyModOff",
	}
	-- Ajuste que debe estar activo para que la asistente muestre cada clase de aviso (si no, sale la notificacion normal del Hub).
	local NOTIFY_FLAG = {
		update = "NotifyGeneric", bye = "NotifyGeneric", generic = "NotifyGeneric", error = "NotifyAlerts", warn = "NotifyAlerts",
		success = "NotifySuccess", modOn = "NotifyModules", modOff = "NotifyModules",
	}
	local hint = nil

	-- El codigo que sabe que clase de aviso va a mostrar lo anuncia justo antes (p. ej. "update"): vale 1.5 s.
	function A.Hint(kind) hint = {kind = kind, at = os.clock()} end

	local function plain(text, maxChars)
		text = tostring(text or ""):gsub("<[^>]+>", ""):gsub("%s+", " ")
		text = text:match("^%s*(.-)%s*$")
		local len = utf8.len(text)
		if len and len > maxChars then
			local cut = utf8.offset(text, maxChars - 2)
			if cut then text = text:sub(1, cut - 1) .. "..." end
		end
		return text
	end

	local function classify(text, color, icon)
		if typeof(color) == "Color3" and color.R > 0.7 and color.G < 0.45 and color.B < 0.45 then return "error" end
		if icon == "x" or icon == "cross" then return "error" end
		local l = text:lower()
		if l:find("advertencia", 1, true) or l:find("warning", 1, true) or l:find("aviso", 1, true) or l:find("warn", 1, true) then return "warn" end
		if icon == "check" then return "success" end -- operacion exitosa
		return "generic"
	end

	-- Muestra la notificacion normal del Hub saltandose a la asistente (por si el sprite llego tarde).
	local function hubNotify(text, color, icon, duration)
		if not (QBH.UI and QBH.UI.notification) then return end
		A.Bypass = true
		pcall(QBH.UI.notification, text, color, icon, duration)
		A.Bypass = false
	end

	-- Lo llama FUNCTIONS.notification antes de dibujar. true = la asistente se encarga (el Hub no dibuja la suya).
	-- Mientras arranca el Hub (hasta que termina Welcome) y con la asistente apagada devuelve false: todo sigue como antes.
	function A.OnNotify(text, color, icon, duration)
		if A.Destroyed or A.Bypass or not (S.Enabled and S.Notify and A.Ready) then return false end
		local ok, handled = pcall(function()
			local raw = tostring(text or "")
			local clean = plain(raw, 140)
			local kind
			if hint and os.clock() - hint.at < 1.5 then kind = hint.kind end
			hint = nil
			kind = kind or classify(clean, color, icon)
			if not NOTIFY_SPRITE[kind] then kind = "generic" end
			if not S[NOTIFY_FLAG[kind]] or clean == "" then return false end
			local life = math.clamp(tonumber(duration) or 5, S.Duration, 9)
			local function onDrop() hubNotify(raw, color, icon, duration) end
			return A.Show(NOTIFY_SPRITE[kind], {Text = clean, Duration = life, Queue = true, MaxWait = 4, OnDrop = onDrop})
		end)
		return ok and handled == true
	end

	-- Un modulo se activo / desactivo (lo llama MM.SetEnabled). name = nombre del modulo.
	function A.OnModuleToggle(name, on)
		if A.Destroyed or not (S.Enabled and S.Notify and S.NotifyModules and A.Ready) then return end
		A.Show(on and "NotifyModOn" or "NotifyModOff", {Text = plain(name, 40), Queue = true, MaxWait = 3})
	end

	-- "Hasta luego": se muestra al cerrar QueenBee H desde Ajustes con el sprite Custom. La pantalla de la asistente queda 3 s mas
	-- aunque el Hub se destruya. Solo si el sprite ya esta en memoria (no se espera ninguna descarga al cerrar).
	function A.Goodbye()
		if A.Destroyed then return end
		if S.Enabled and S.Notify and S.NotifyGeneric and A.Record("NotifyCustom") then
			A.KeepOnExit = true
			A.Show("NotifyCustom", {Priority = 9, Duration = 3, MaxWait = 1, Text = isEs() and "¡Hasta luego!" or "See you later!"})
		end
	end

	-- ------------------------------------------------------------------------
	-- Interacciones del Hub (ganchos puntuales en el codigo del Hub)
	-- ------------------------------------------------------------------------
	local lastReact = 0
	local lastActivity = os.clock() -- ultima vez que el usuario hizo algo en el Hub (para "aburrida")
	local hubOpen = false
	local function touch() lastActivity = os.clock() end

	local function interaction(flag, id, prio, useCooldown)
		if A.Destroyed or not (S.Enabled and S[flag] and A.Ready) then return end
		if Main.Cur.Active and Main.Cur.Prio > (prio or 1) then return end -- no interrumpe algo mas importante
		local now = os.clock()
		if useCooldown ~= false then
			if now - lastReact < S.Cooldown then return end
			lastReact = now
		end
		A.Show(id, {Priority = prio or 1, MaxWait = 1.5})
	end

	-- El usuario pulso un toggle (ctrl.Value ya es el estado nuevo).
	function A.OnToggle(ctrl)
		touch()
		interaction("IntToggles", ctrl and ctrl.Value and "ToggleOn" or "ToggleOff")
	end

	-- El usuario termino de arrastrar un slider.
	function A.OnSlider(ctrl)
		touch()
		interaction("IntSliders", "Slider")
	end

	-- Easter eggs: no interrumpen algo mas importante y cada uno tiene su propio tiempo de espera.
	local lastEgg = {}
	local function eggShow(id, cooldown)
		local now = os.clock()
		if lastEgg[id] and now - lastEgg[id] < cooldown then return false end
		if Main.Cur.Active and Main.Cur.Prio > 5 then return false end
		lastEgg[id] = now
		return A.Show(id, {Priority = 5, Duration = 5, MaxWait = 2})
	end

	-- Cambio de modulo (pestana): sprite A / B / C al azar (nunca el mismo dos veces seguidas). Con demasiados cambios seguidos
	-- (8 en 20 s) sale el Easter egg "Auri detective".
	local switches, lastModuleSprite = {}, nil
	local MODULE_SPRITES = {"ModuleA", "ModuleB", "ModuleC"}
	function A.OnTabSwitch()
		touch()
		if A.Destroyed or not (S.Enabled and A.Ready) then return end
		local now = os.clock()
		table.insert(switches, now)
		while #switches > 0 and now - switches[1] > 20 do table.remove(switches, 1) end
		if #switches >= 8 and S.EggDetective and eggShow("EggDetective", 60) then
			table.clear(switches)
			return
		end
		if not S.IntModules then return end
		local pool = {}
		for _, id in ipairs(MODULE_SPRITES) do
			if id ~= lastModuleSprite then pool[#pool + 1] = id end
		end
		local pick = pool[math.random(#pool)]
		lastModuleSprite = pick
		interaction("IntModules", pick)
	end

	-- Entrar y salir del Hub varias veces (5 salidas en 45 s): Easter egg "Reina presumida" o "VIP" (uno al azar entre los activos).
	local exits, lastExit = {}, 0
	local function registerExit()
		local now = os.clock()
		if now - lastExit < 1.2 then return end -- minimizar y ocultar casi a la vez cuentan una sola vez
		lastExit = now
		table.insert(exits, now)
		while #exits > 0 and now - exits[1] > 45 do table.remove(exits, 1) end
		if #exits >= 5 and S.Enabled and A.Ready then
			local pool = {}
			if S.EggQueen then pool[#pool + 1] = "EggQueen" end
			if S.EggVip then pool[#pool + 1] = "EggVip" end
			if #pool > 0 and eggShow(pool[math.random(#pool)], 60) then table.clear(exits) end
		end
	end

	-- El Hub se cerro o se minimizo a la esfera. (Ya no tiene sprite propio: solo cuenta para los Easter eggs.)
	function A.OnHubClose()
		if A.Destroyed then return end
		hubOpen = false
		registerExit()
	end

	-- El Hub se expandio desde la esfera.
	function A.OnHubOpen()
		hubOpen = true
		touch()
	end

	-- El Hub se mostro u oculto. La primera vez que se muestra termina la carga: Loading se va y entra Welcome (siempre).
	function A.OnHubVisible(on)
		if A.Destroyed then return end
		if on then
			hubOpen = true
			touch()
			if not A.Booted then
				A.Booted = true
				A.Hide("Loading")
				A.Show("Welcome", {Force = true, Priority = 6, Duration = 4.5, MaxWait = 6})
				task.delay(5.2, function() A.Ready = true end)
				if S.Prefetch then task.delay(8, function() A.Prefetch() end) end
			end
		else
			A.OnHubClose()
		end
	end

	-- "Aburrida": con el Hub abierto y sin tocar nada durante 60 s (como mucho una vez cada 2 minutos).
	local boredAt = 0
	local function idleTick()
		if A.Destroyed or not (S.Enabled and S.IntBored and A.Ready and hubOpen) then return end
		local now = os.clock()
		if now - lastActivity < 60 or now - boredAt < 120 then return end
		boredAt = now
		A.Show("Bored", {Priority = 1, Duration = 5, MaxWait = 1.5})
	end
	Perf.Add("Assistant.Idle", idleTick, {interval = 5})

	-- ------------------------------------------------------------------------
	-- Caricia (5 niveles) y Married (4 niveles)
	-- Cada pulsacion suma 1 al contador (se guarda en Assistant/Progress.json). Cada "step" pulsaciones sube un nivel; con el
	-- ultimo nivel alcanzado, la siguiente pulsacion reinicia el ciclo (vuelve al sprite base). Tocar a la asistente tambien cuenta
	-- como caricia.
	-- ------------------------------------------------------------------------
	local PET = {
		pet = {key = "pet", base = "Pet", prefix = "PetN", max = 5, step = "PetStep"},
		married = {key = "married", base = "Married", prefix = "MarriedN", max = 4, step = "MarryStep"},
	}

	-- Nivel actual (0 = sprite base), pulsaciones guardadas y pulsaciones por nivel.
	function A.PetStatus(kind)
		local def = PET[kind]
		if not def then return 0, 0, 1, 0 end
		local step = S[def.step]
		local n = A.GetProgress(def.key)
		return math.min(def.max, math.floor(n / step)), n, step, def.max
	end

	local lastPet = {}
	local function petAction(kind)
		local def = PET[kind]
		if A.Destroyed or not def or not (S.Enabled and S.PetSprites) then return false end
		local now = os.clock()
		if lastPet[kind] and now - lastPet[kind] < 0.4 then return true end
		lastPet[kind] = now
		touch()
		local step = S[def.step]
		local before = math.min(def.max, math.floor(A.GetProgress(def.key) / step))
		local n = A.GetProgress(def.key)
		if n >= step * def.max then n = 0 else n += 1 end -- con el ultimo nivel alcanzado, la siguiente pulsacion reinicia
		A.SetProgress(def.key, n)
		if A.OnProgress then pcall(A.OnProgress) end -- la pestana actualiza su estado
		local level = math.min(def.max, math.floor(n / step))
		local text
		if level > before then
			if isEs() then text = level >= def.max and "¡Nivel máximo!" or ("¡Nivel " .. level .. "!")
			else text = level >= def.max and "Max level!" or ("Level " .. level .. "!") end
		end
		A.Show(level == 0 and def.base or (def.prefix .. level), {Priority = 4, MaxWait = 3, Text = text, Duration = S.Duration + 1})
		return true
	end

	function A.Pet() return petAction("pet") end
	function A.Marry() return petAction("married") end

	-- ------------------------------------------------------------------------
	-- Reacciones del juego (como espectadora)
	-- ------------------------------------------------------------------------
	local lastGame = {}
	local function gameReact(flag, id, key, prio, cooldown)
		if A.Destroyed or not (S.Enabled and S[flag]) then return end
		local now = os.clock()
		if lastGame[key] and now - lastGame[key] < cooldown then return end
		lastGame[key] = now
		A.Show(id, {Priority = prio, MaxWait = 1.5})
	end

	local function rootOf(char)
		return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
	end
	local function myAlive()
		local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
		return hum ~= nil and hum.Health > 0
	end

	local function onDied(player, char)
		if A.Destroyed then return end
		if player == localPlayer then
			gameReact("ReDeath", "Death", "death", 4, 3)
			return
		end
		if not S.ReElim then return end
		local mine, theirs = rootOf(localPlayer.Character), rootOf(char)
		if mine and theirs and myAlive() and (mine.Position - theirs.Position).Magnitude <= S.ElimRadius then
			gameReact("ReElim", "Elimination", "elim", 3, 4)
		end
	end

	local diedConns = setmetatable({}, {__mode = "k"}) -- Humanoid -> conexion de Died (se sueltan solas al destruirse el humanoide)
	local function hookCharacter(player, char)
		task.spawn(function()
			local hum = char:WaitForChild("Humanoid", 8)
			if not hum or A.Destroyed or diedConns[hum] then return end
			diedConns[hum] = hum.Died:Connect(function() onDied(player, char) end)
		end)
	end

	local playerConns = {}
	local function hookPlayer(player)
		if playerConns[player] then return end
		playerConns[player] = QBH.Track(player.CharacterAdded:Connect(function(char) hookCharacter(player, char) end), "Assistant")
		if player.Character then hookCharacter(player, player.Character) end
	end
	for _, p in ipairs(Players:GetPlayers()) do hookPlayer(p) end
	QBH.Track(Players.PlayerAdded:Connect(hookPlayer), "Assistant")
	QBH.Track(Players.PlayerRemoving:Connect(function(player)
		local conn = playerConns[player]
		playerConns[player] = nil
		if conn then QBH.Untrack(conn) end
	end), "Assistant")

	local round = {Active = nil, Since = 0}
	local danger = {Near = false}
	local function hasKnife(player)
		local char = player.Character
		if char and char:FindFirstChild("Knife") then return true end
		local backpack = player:FindFirstChildOfClass("Backpack")
		return backpack ~= nil and backpack:FindFirstChild("Knife") ~= nil
	end

	-- Cada 0.5 s: (1) ronda iniciada / terminada segun RoundTimerPart.Time de MM2; (2) peligro: alguien con Knife dentro del radio.
	local function gameTick()
		if A.Destroyed or not S.Enabled then return end
		local part = workspace:FindFirstChild("RoundTimerPart")
		local t = part and part:GetAttribute("Time")
		local active = type(t) == "number" and t > 0
		if round.Active == nil then
			round.Active, round.Since = active, os.clock() -- punto de partida: no reacciona a una ronda que ya estaba en curso
		elseif active ~= round.Active then
			round.Active = active
			if active then
				round.Since = os.clock()
				gameReact("ReStart", "RoundStart", "roundStart", 2, 5)
			elseif os.clock() - round.Since > 8 then
				gameReact("ReEnd", "RoundEnd", "roundEnd", 2, 5)
			end
		end
		if S.ReDanger then
			local near = false
			local mine = rootOf(localPlayer.Character)
			if mine and myAlive() and not hasKnife(localPlayer) then
				local radius = danger.Near and S.DangerRadius * 1.3 or S.DangerRadius -- histeresis: no parpadea en el borde
				for _, p in ipairs(Players:GetPlayers()) do
					if p ~= localPlayer then
						local root = rootOf(p.Character)
						if root and (root.Position - mine.Position).Magnitude <= radius and hasKnife(p) then
							near = true
							break
						end
					end
				end
			end
			if near and not danger.Near then gameReact("ReDanger", "Danger", "danger", 3, 12) end
			danger.Near = near
		end
	end

	-- La tarea solo corre si la asistente esta activa y alguna reaccion de ronda o peligro esta encendida.
	local watching = false
	local function refreshWatch()
		local need = S.Enabled and (S.ReDanger or S.ReStart or S.ReEnd)
		if need and not watching then
			watching = true
			round.Active, danger.Near = nil, false
			Perf.Resume("Assistant.Game")
		elseif not need and watching then
			watching = false
			Perf.Suspend("Assistant.Game")
		end
	end
	Perf.Add("Assistant.Game", gameTick, {interval = 0.5, suspended = true})

	A.OnChanged(function(key)
		local head = key:sub(1, 4)
		if key == "Size" or key == "PosPerType" or head == "PosX" or head == "PosY" then
			local V = Main
			if V.Cur.Active and not Drag.Down then
				local w, h = boxFor(V.Cur.Rec, S.Size)
				V.Cur.W, V.Cur.H = w, h
				place(V, w, h)
			end
		elseif key:sub(1, 6) == "Notify" and key ~= "Notify" and key ~= "NotifyGeneric" and key ~= "NotifyModules"
			and key ~= "NotifyAlerts" and key ~= "NotifySuccess" then
			-- posicion, tamano, desplazamiento del sprite y del texto de la notificacion: se ve en vivo
			local V = Notif
			if V.Cur.Active then
				local w, h = boxFor(V.Cur.Rec, S.NotifySize)
				V.Cur.W, V.Cur.H = w, h
				place(V, w, h)
			end
		elseif key == "Opacity" then
			applyOpacity()
		elseif key == "Locked" or key == "ClickThrough" then
			applyInput()
		elseif key == "Motion" or key == "MotionAmount" then
			for _, V in ipairs(views) do
				if V.Cur.Active then startMotion(V) end
			end
		elseif key == "Enabled" then
			if not S.Enabled then
				for _, V in ipairs(views) do
					local c = V.Cur
					if c.Active and not c.Persist and c.Id ~= "Welcome" then hide(V, c.Token) end
				end
			end
			refreshWatch()
		elseif key == "ReDanger" or key == "ReStart" or key == "ReEnd" then
			refreshWatch()
		end
	end)
	refreshWatch()

	-- ------------------------------------------------------------------------
	-- Acciones (atajos de teclado configurables) y cierre
	-- ------------------------------------------------------------------------
	QBH.Actions.Register("assistant.toggle", {
		Name = "UI.Actions.AssistantToggle", Category = "UI.Actions.CategoryGeneral", Run = function() A.Set("Enabled", not S.Enabled) end,
	})
	QBH.Actions.Register("assistant.pet", {
		Name = "UI.Actions.AssistantPet", Category = "UI.Actions.CategoryGeneral", Run = function() A.Pet() end,
	})
	QBH.Actions.Register("assistant.marry", {
		Name = "UI.Actions.AssistantMarry", Category = "UI.Actions.CategoryGeneral", Run = function() A.Marry() end,
	})

	table.insert(QBH.DestroyHooks, function()
		A.Destroyed = true
		for _, conn in pairs(diedConns) do pcall(function() conn:Disconnect() end) end
		Perf.Remove("Assistant.Game")
		Perf.Remove("Assistant.Idle")
		for _, V in ipairs(views) do stopMotion(V) end
		if A.KeepOnExit then
			task.delay(3.4, function() pcall(function() gui:Destroy() end) end)
		else
			pcall(function() gui:Destroy() end)
		end
	end)

	-- ------------------------------------------------------------------------
	-- Arranque: Loading se muestra desde ya (siempre, en el centro de la pantalla) hasta que el Hub aparece (A.OnHubVisible) o
	-- pasan 45 s. Welcome e Idle se descargan en paralelo para que esten listos.
	-- ------------------------------------------------------------------------
	A.Show("Loading", {Force = true, Persist = true, Priority = 9, MaxWait = 45, Check = function() return not A.Booted end})
	task.spawn(function()
		A.Load("Welcome")
		A.Load("Idle")
	end)
	task.delay(45, function()
		if not A.Booted and not A.Destroyed then
			A.Booted = true
			A.Hide("Loading")
			A.Ready = true
		end
	end)
	-- fin de buildAssistantEngine
	end
	buildAssistantEngine()
end

-- ============================================================================
-- [QBH v2] PARTE 5: UI Engine I
-- Notificaciones, botones flotantes por control (arrastrar / redimensionar / bloquear / tecla), dialogos.
-- Optimizado: un solo oyente de teclado y uno de soltar-clic para todos los botones flotantes (antes uno por boton),
-- notificaciones sin sondeo por frame y registro de tema incremental.
-- [QBH v3] Todas las animaciones pasan por FB.tw (respetan velocidad y categorias de Apariencia), las traducciones se
-- aplican a notificaciones, dialogos y botones flotantes, el atajo de tecla de un boton flotante reutiliza la captura de
-- QBH.Shortcuts (sin bloquear hilos) y se registra la seccion "floating" de los perfiles.
-- ============================================================================

local FUNCTIONS = {__v = QBH.Version}
QBH.UI = FUNCTIONS

local Root = Converted["_QBH"]                        -- ScreenGui principal
local FloatingHolder = Converted["_FloatingButtons1"] -- contenedor de los botones flotantes ya creados
local FloatingTemplate = Converted["_FloatingButton"]
-- [QBH v4.0.1] Borde dorado metalico (con reflejo y brillo) igual que el del Hub: el trazo es blanco y el UIGradient pone el color.
do
	local stroke = FloatingTemplate:FindFirstChildWhichIsA("UIStroke")
	if stroke and not stroke:FindFirstChildWhichIsA("UIGradient") then
		stroke.Color = Color3.new(1, 1, 1)
		local gradient = Instance.new("UIGradient")
		gradient.Color = QBH.Palette.GoldMetal
		gradient.Rotation = 180
		gradient.Parent = stroke
	end
end

-- Estado compartido de botones flotantes y notificaciones (una sola tabla para no gastar locals del chunk principal).
local FB = {
	Invokers = {},   -- key -> funcion que ejecuta el control (atajos de teclado)
	Pressed = {},    -- key -> closeRipple del boton que esta pulsado ahora mismo
	Notifs = {},     -- notificaciones visibles
	Items = {},      -- [QBH v3] key -> {item, name}: para volver a rotular los botones al cambiar de idioma
	InputConn = nil, -- unico InputBegan (teclas)
	ReleaseConn = nil, -- unico InputEnded (soltar clic/toque)
	DialogBusy = false, -- [QBH v3] un solo dialogo a la vez
	GuiService = game:GetService("GuiService"),
}

-- [QBH v3] Animaciones de la interfaz -------------------------------------------------------------------------------
-- FB.tw(objeto, TweenInfo, metas, categoria): reproduce un tween con la velocidad elegida en Apariencia. Si la categoria
-- ("tabs" | "window" | "buttons" | "effects") esta desactivada, o la velocidad es "off", las propiedades se aplican al
-- instante y devuelve nil. (No usa Perf.Tween: estos elementos tambien se ven con el panel cerrado.)
-- [QBH v4.0.0] Un objeto "flotante" es un boton flotante (o algo dentro de el) o su panel de ajuste.
function FB.isFloating(obj)
	return obj:IsDescendantOf(FloatingHolder) or obj:IsDescendantOf(fBSF)
end

function FB.tw(obj, info, goal, category)
	local perf = QBH.Perf
	-- [QBH v4.0.2] "Detener la animacion de los botones flotantes" SOLO detiene el giro del borde dorado (FB.refreshSpin); los tweens de
	-- pulsar, onda, aparecer y tamano siguen las categorias normales de Apariencia (botones, efectos, ventana).
	local allowed = perf.AnimAllowed(category)
	if not allowed then
		for k, v in pairs(goal) do pcall(function() obj[k] = v end) end
		return nil
	end
	local scale = perf.Anim.TimeScale
	if scale ~= 1 then
		info = TweenInfo.new(info.Time * scale, info.EasingStyle, info.EasingDirection, info.RepeatCount, info.Reverses, info.DelayTime * scale)
	end
	local tween = ts:Create(obj, info, goal)
	tween:Play()
	return tween
end

-- Igual que FB.tw pero espera a que termine (vuelve de inmediato si fue instantaneo).
function FB.twWait(obj, info, goal, category)
	local tween = FB.tw(obj, info, goal, category)
	if tween then tween.Completed:Wait() end
end

-- Ejecuta fn al terminar el tween (o ya, si fue instantaneo).
function FB.twDone(tween, fn)
	if tween then tween.Completed:Once(fn) else fn() end
end

-- [QBH v4.0.0] Estilo de los botones flotantes (Apariencia > Estilo de botones flotantes):
--   solid   = relleno del color del tema (el aspecto de siempre)
--   outline = SOLO el borde dorado y las letras (sin fondo); las letras llevan un contorno oscuro fino para leerse sobre el juego
-- El boton que el usuario oculto con el ojo del panel de ajuste (texto transparente) conserva su fondo transparente.
function FB.visibleBg() return QBH.Appearance.Get("floatStyle") == "outline" and 1 or 0 end
function FB.hiddenBg() local v = FB.visibleBg() return v + (1 - v) * 0.5 end

function FB.styleButton(btn)
	local outline = QBH.Appearance.Get("floatStyle") == "outline"
	if btn.TextTransparency < 1 then btn.BackgroundTransparency = outline and 1 or 0 end
	local stroke = btn:FindFirstChildWhichIsA("UIStroke")
	if stroke then stroke.Thickness = outline and 2 or 1 end
	btn.TextStrokeColor3 = QBH.Palette.Black
	btn.TextStrokeTransparency = outline and 0.5 or 1
end

QBH.Appearance.RegisterApplier("floatStyle", function()
	for _, b in ipairs(FloatingHolder:GetChildren()) do
		if b:IsA("TextButton") then FB.styleButton(b) end
	end
end)

-- [QBH v4.0.1] Giro del borde dorado de los botones flotantes (como el del Hub). Un tween en bucle por boton (no cuenta en el
-- limite de tweens). "Detener la animacion de los botones flotantes" y el modo de rendimiento lo pausan donde estaba.
FB.Spin = setmetatable({}, {__mode = "k"})
function FB.borderAnimated()
	return QBH.Appearance.Get("noFloatAnim") ~= true and QBH.Appearance.Get("performanceMode") ~= true
end
function FB.attachSpin(btn)
	local stroke = btn:FindFirstChildWhichIsA("UIStroke")
	local gradient = stroke and stroke:FindFirstChildWhichIsA("UIGradient")
	if not gradient then return end
	local old = FB.Spin[btn]
	if old then pcall(function() old:Cancel() end) end
	gradient.Rotation = 180
	local tween = ts:Create(gradient, TweenInfo.new(10, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), {Rotation = -180})
	FB.Spin[btn] = tween
	if FB.borderAnimated() then tween:Play() end
end
function FB.refreshSpin()
	local on = FB.borderAnimated()
	for btn, tween in pairs(FB.Spin) do
		if btn.Parent then
			if on then tween:Play() else tween:Pause() end
		end
	end
end
QBH.Appearance.RegisterApplier("performanceMode", function() FB.refreshSpin() end)

-- [QBH v4.0.2] Este interruptor solo afecta al giro del borde dorado (el deslizamiento al arrastrar ya no depende de el).
QBH.Appearance.RegisterApplier("noFloatAnim", function() FB.refreshSpin() end)

-- Un solo oyente de teclado para todos los atajos de botones flotantes.
function FB.ensureInput()
	if FB.InputConn or not (UserInputService.KeyboardEnabled and UserInputService.MouseEnabled) then return end
	FB.InputConn = QBH.Track(UserInputService.InputBegan:Connect(function(inp, processed)
		if processed then return end
		-- [QBH v3] el interruptor general de atajos tambien apaga las teclas de los botones flotantes
		if QBH.Shortcuts and not QBH.Shortcuts.IsActive() then return end
		for key, keycode in pairs(floatingButtonKeybinds) do
			if inp.KeyCode == keycode then
				local invoke = FB.Invokers[key]
				if invoke then QBH.Safe("keybind " .. key, invoke) end
			end
		end
	end))
end

-- Un solo oyente de "soltar" que solo avisa a los botones que estaban pulsados.
function FB.ensureRelease()
	if FB.ReleaseConn then return end
	FB.ReleaseConn = QBH.Track(UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			for key, release in pairs(FB.Pressed) do
				FB.Pressed[key] = nil
				release()
			end
		end
	end))
end

-- Compatibilidad con modulos que usan la tabla de utilidades (fu.getTheme(), fu.to_base64...)
FUNCTIONS.getTheme = Theme.get
FUNCTIONS.setTheme = Theme.set
FUNCTIONS.to_base64 = Util.to_base64
FUNCTIONS.from_base64 = Util.from_base64

-- Theme.register: version de la Parte 4 que ademas incluye al propio objeto "gui".
-- Registra gui y sus descendientes y colorea SOLO lo que era nuevo.
-- [QBH v3] Igual que ThemeManager:sortObjects: vincula traducciones (QBHi18n) y remapea los colores de paleta fijos.
function Theme.register(gui)
	local added = {}
	local function one(obj)
		local tag = obj:FindFirstChild("themedColor")
		if tag and tag:IsA("StringValue") then
			local kind = tag.Value
			if kind == "primaryColor" or kind == "secondaryColor" or kind == "accentColor" then
				themeAdd(kind, obj, added)
			elseif kind == "backgroundColorCSQ" then
				local gradient = obj:FindFirstChildWhichIsA("UIGradient")
				if gradient then themeAdd(kind, gradient, added) end
			end
		end
		if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
			local tc = obj.TextColor3
			if tc == Color3.new(1, 1, 1) or tc == QBH.PaletteBase.Text or tc == QBH.Palette.Text then themeAdd("textColor", obj, added) end
		end
		if obj:IsA("UIStroke") then
			local gradient = obj:FindFirstChildWhichIsA("UIGradient")
			if gradient then themeAdd("strokeColorCSQ", gradient, added) end
		end
		-- [QBH v3]
		if QBH.I18n then QBH.I18n.BindAttrs(obj) end
		if Theme.RemapActive then Theme.RemapObject(obj, tag ~= nil) end
	end
	one(gui)
	for _, d in ipairs(gui:GetDescendants()) do one(d) end
	for key, objs in pairs(added) do
		local color = Theme.colors[key]
		if color ~= nil then
			for _, obj in ipairs(objs) do pcall(paintOne, key, obj, color) end
		end
	end
end

-- Notificaciones ---------------------------------------------------------------
-- notification(texto, color?, icono?, duracion?)   (duracion = 4to argumento nuevo; por defecto 5 s)
-- [QBH v3] El texto puede ser un ID de traduccion ("UI.Floating.KeyBound") o un texto literal.
function FUNCTIONS.notification(s, color, icon, duration)
	-- [QBH v3.1] la asistente puede encargarse de la notificacion (devuelve true); si no, sigue el flujo normal del Hub
	if QBH.Assistant and QBH.Assistant.OnNotify(QBH.I18n.Tr(tostring(s)), color, icon, duration) then return end
	-- una notificacion nueva desplaza a las anteriores (antes: bandera global que cada notificacion sondeaba en cada frame)
	for old in pairs(FB.Notifs) do old:SetAttribute("close", true) end
	task.spawn(function()
		s = QBH.I18n.Tr(tostring(s))
		local notif = Converted["_NotificationSample"]:Clone()
		FB.Notifs[notif] = true
		notif.Parent = Root
		notif.Position = UDim2.fromScale(0.5, -0.1)
		notif.UIScale.Scale = 0.5
		notif.Visible = true
		notif.Name = s

		if typeof(color) == "Color3" then -- (el original comprobaba typeof(icon): era un error)
			notif.UIStroke.Color = color
			notif.ImageLabel.ImageColor3 = color
		end

		if icon then
			if icons[icon] then
				notif.ImageLabel.Image = icons[icon]
			elseif tonumber(icon) then
				notif.ImageLabel.Image = "rbxassetid://" .. tonumber(icon)
			else
				notif.ImageLabel.Image = icon
			end
		end

		notif.TextLabel.MaxVisibleGraphemes = 0
		notif.TextLabel.Text = s
		notif:SetAttribute("close", false)
		FB.tw(notif, TweenInfo.new(0.7, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
			Position = UDim2.new(0.5, 0, 0, 10)
		}, "effects")

		FB.tw(notif.UIScale, TweenInfo.new(0.8, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
			Scale = 0.8
		}, "effects")

		FB.tw(notif.TextLabel, TweenInfo.new(0.7, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
			MaxVisibleGraphemes = #s
		}, "effects")

		notif.Close.MouseButton1Click:Connect(function()
			notif:SetAttribute("close", true)
		end)

		local lastclock = os.clock()
		local life = tonumber(duration) or 5
		repeat task.wait(0.1) until os.clock() - lastclock > life or notif:GetAttribute("close")
		FB.Notifs[notif] = nil

		local finish = FB.tw(notif, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
			Position = UDim2.fromScale(0.5, -0.1)
		}, "effects")
		FB.twDone(finish, function()
			notif:Destroy()
		end)
	end)
end

-- [QBH v3] QBH.Notify acepta las dos formas de llamada:
--   QBH.Notify(texto, color?, icono?, duracion?)      (la original de los modulos)
--   QBH.Notify(titulo, texto, duracion?)              (la de QBH.EarlyNotify, usada por perfiles y copias)
function QBH.Notify(a, b, c, d)
	if type(b) == "string" then
		return FUNCTIONS.notification(b, nil, nil, tonumber(c))
	end
	return FUNCTIONS.notification(a, b, c, d)
end
FUNCTIONS.notify = QBH.Notify

local lockMode = false
function FUNCTIONS.lockModeSet(s)
	lockMode = s
end

-- Botones flotantes ------------------------------------------------------------
-- Las claves de guardado usan item.Id (unico por modulo) cuando existe; si no, el nombre sin "_".
local function floatKey(item, buttonname)
	if type(item) == "table" and item.Id then return tostring(item.Id) end
	return (string.gsub(buttonname, "_", ""))
end

-- [QBH v3] El rotulo se traduce (item.OwnerId = modulo que aporta sus propias traducciones).
local function floatLabel(item, buttonname)
	local label
	if type(item) == "table" and item.Label then
		label = tostring(item.Label)
	else
		label = (string.gsub(buttonname, "_", " "))
	end
	return QBH.I18n.Tr(label, type(item) == "table" and (item.OwnerId or item.Owner) or nil)
end

-- Ejecuta la accion del control. item.Invoke (QBH) o item.Args[2] (formato ODH: funcion o tabla por nombre).
local function invokeItem(item, button, buttonname)
	if item.Invoke then
		item.Invoke(button)
	elseif typeof(item["Args"][2]) == "function" then
		item["Args"][2](button)
	else
		item["Args"][2][buttonname](button)
	end
end

local function saveFloatState(key, button, dragger)
	FloatingStore:set(key, udim2Serializer(button.Position) .. "|" .. udim2Serializer(button.Size) .. "|" .. tostring(button.Visible) .. "|" .. tostring(dragger.CanBeDragged))
end

function FUNCTIONS.closeFinetuneFB()
	if not fBS.Button then return end
	for _, b in ipairs(FloatingHolder:GetChildren()) do
		if b:IsA("TextButton") and b:FindFirstChildWhichIsA("UIScale") then
			local buttonScale = b:FindFirstChildWhichIsA("UIScale")
			FB.tw(buttonScale, TweenInfo.new(0.3), {
				Scale = 1
			}, "buttons")
		end
	end

	local buttonScale = fBS.Button:FindFirstChildWhichIsA("UIScale") or Instance.new("UIScale", fBS.Button)
	FB.tw(buttonScale, TweenInfo.new(0.3), {
		Scale = 0
	}, "buttons")
	FB.tw(fBSF, TweenInfo.new(0.3), {
		BackgroundTransparency = 1
	}, "window")
	FB.twWait(fBSF.ControlBarContainer.UIScale, TweenInfo.new(0.3), {
		Scale = 0
	}, "window")
	if fBS.ResizeDragger then pcall(function() fBS.ResizeDragger:Disable() end) end
	if fBS.Button then fBS.Button:Destroy() end
	fBSF.Visible = false

	fBS.Button = nil
	fBS.RealButton = nil
	fBS.ButtonDragger = nil
	fBS.ResizeDragger = nil
end

-- [QBH v4.0.1] Vuelta atras segura: si el ajuste falla a medias, los botones vuelven a su tamano y el panel se cierra (nunca quedan invisibles).
function FB.restoreFloating()
	for _, b in ipairs(FloatingHolder:GetChildren()) do
		if b:IsA("TextButton") then
			local sc = b:FindFirstChildWhichIsA("UIScale")
			if sc then sc.Scale = 1 end
		end
	end
	if fBS.ResizeDragger then pcall(function() fBS.ResizeDragger:Disable() end) end
	if fBS.Button then pcall(function() fBS.Button:Destroy() end) end
	fBSF.Visible = false
	fBS.Button, fBS.RealButton, fBS.ButtonDragger, fBS.ResizeDragger = nil, nil, nil, nil
end

function FB.finetuneInner(button, dragger) -- (campo de FB, no un local: el chunk principal esta cerca del limite de 200 locales)
	if fBS.RealButton then return end
	fBS.RealButton = button
	for _, b in ipairs(FloatingHolder:GetChildren()) do
		if b:IsA("TextButton") and b:FindFirstChildWhichIsA("UIScale") then
			local buttonScale = b:FindFirstChildWhichIsA("UIScale")
			FB.tw(buttonScale, TweenInfo.new(0.3), {
				Scale = 0
			}, "buttons")
		end
	end

	local finetuningButton = button:Clone()
	fBS.Button = finetuningButton
	-- [QBH v4.0.1] Sin animaciones el UIScale del boton original ya esta a 0 al clonarlo (el tween es instantaneo) y el clon salia
	-- invisible: se fuerza a su tamano normal. Tambien se reinicia el giro del borde del clon.
	local cloneScale = finetuningButton:FindFirstChildWhichIsA("UIScale")
	if cloneScale then cloneScale.Scale = 1 end
	finetuningButton.Visible = true
	finetuningButton.Parent = fBSF
	finetuningButton.Name = "fBSFButton"
	FB.attachSpin(finetuningButton)
	finetuningButton.AnchorPoint = Vector2.new(0, 0)
	finetuningButton.Position = UDim2.fromOffset(button.AbsolutePosition.X, button.AbsolutePosition.Y + FB.GuiService:GetGuiInset().Y)

	fBS.ResizeDragger = DraggableObject.new(finetuningButton, nil, nil, true)

	fBS.ButtonDragger = dragger
	local startingSize = finetuningButton.Size
	fBS.ResizeDragger.DragStarted = function()
		startingSize = finetuningButton.Size
	end
	fBS.ResizeDragger.Dragged = function(pos)
		local newSize = UDim2.fromOffset(math.clamp(startingSize.X.Offset + pos.X.Offset, 30, 500), math.clamp(startingSize.Y.Offset + pos.Y.Offset, 10, 350))
		FB.tw(finetuningButton, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = newSize
		}, "buttons")
		button.Size = newSize
		saveFloatState((string.gsub(button.Name, "_", "")), button, dragger)
	end
	fBS.ResizeDragger:Enable()

	fBSF.ControlBarContainer.UIScale.Scale = 0
	fBSF.BackgroundTransparency = 1
	fBSF.Visible = true
	FB.tw(fBSF, TweenInfo.new(0.3), {
		BackgroundTransparency = 0.5
	}, "window")
	FB.tw(fBSF.ControlBarContainer.UIScale, TweenInfo.new(0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Scale = 1
	}, "window")
	FB.tw(finetuningButton, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5)
	}, "window")

	if finetuningButton.TextTransparency == 1 then -- [QBH v4.0.0] (antes se miraba el fondo; con el estilo "solo borde" el fondo ya es transparente)
		finetuningButton.Lock.TextTransparency = 0
		FB.tw(finetuningButton, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
			BackgroundTransparency = FB.hiddenBg(),
			TextTransparency = 0.5
		}, "buttons")
		FB.tw(finetuningButton.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
			Transparency = 0.5
		}, "buttons")
	end
end

function FUNCTIONS.finetuneFloatingButton(button, dragger)
	local ok, err = pcall(FB.finetuneInner, button, dragger)
	if not ok then
		Log.warn("Floating button settings failed (" .. tostring(err) .. "); restoring the buttons")
		FB.restoreFloating()
	end
end

function FUNCTIONS.ftToggleLock()
	if not (fBS.ButtonDragger and fBS.RealButton and fBS.Button) then return end
	if fBS.ButtonDragger.CanBeDragged then
		fBS.ButtonDragger:Disable()
		fBS.RealButton.Lock.UIScale.Scale = 1
		FB.tw(fBS.Button.Lock.UIScale, TweenInfo.new(0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Scale = 1
		}, "buttons")
	else
		fBS.ButtonDragger:Enable()
		fBS.RealButton.Lock.UIScale.Scale = 0
		FB.tw(fBS.Button.Lock.UIScale, TweenInfo.new(0.3), {
			Scale = 0
		}, "buttons")
	end
	saveFloatState((string.gsub(fBS.RealButton.Name, "_", "")), fBS.RealButton, fBS.ButtonDragger)
end

function FUNCTIONS.ftToggleVisibility()
	if not (fBS.ButtonDragger and fBS.RealButton and fBS.Button) then return end
	if fBS.Button.TextTransparency == 0 then -- [QBH v4.0.0] (visible = texto opaco; antes se miraba el fondo, que en el estilo "solo borde" siempre es transparente)
		fBS.RealButton.BackgroundTransparency = 1
		fBS.RealButton.TextTransparency = 1
		fBS.RealButton.UIStroke.Transparency = 1
		fBS.RealButton.Lock.TextTransparency = 1

		FB.tw(fBS.Button, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
			BackgroundTransparency = FB.hiddenBg(),
			TextTransparency = 0.5
		}, "buttons")
		FB.tw(fBS.Button.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
			Transparency = 0.5
		}, "buttons")
	else
		fBS.RealButton.BackgroundTransparency = FB.visibleBg()
		fBS.RealButton.TextTransparency = 0
		fBS.RealButton.UIStroke.Transparency = 0
		fBS.RealButton.Lock.TextTransparency = 0

		FB.tw(fBS.Button, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
			BackgroundTransparency = FB.visibleBg(),
			TextTransparency = 0
		}, "buttons")
		FB.tw(fBS.Button.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
			Transparency = 0
		}, "buttons")
	end
	saveFloatState((string.gsub(fBS.RealButton.Name, "_", "")), fBS.RealButton, fBS.ButtonDragger)
end

-- Botones del panel de ajustes (en el original eran LocalScripts hijos de cada boton)
QBH.Track(Converted["_Visibility"].MouseButton1Click:Connect(function() FUNCTIONS.ftToggleVisibility() end))
QBH.Track(Converted["_Lock1"].MouseButton1Click:Connect(function() FUNCTIONS.ftToggleLock() end))
QBH.Track(Converted["_Exit"].MouseButton1Click:Connect(function() FUNCTIONS.closeFinetuneFB() end))

-- Crea (o, si ya existe, elimina) el boton flotante de un control. fromload = restaurado desde el guardado.
-- item = {Id?, Label?, OwnerId?, Invoke? | Args = {nombre, accion}}   button = el boton original del panel
function FUNCTIONS.createFloatingButton(item, button, buttonname, fromload)
	local key = floatKey(item, buttonname)
	if not FloatingHolder:FindFirstChild(key) then
		if not fromload then
			FloatingStore:set(key, udim2Serializer(UDim2.fromOffset(125, 90)) .. "|" .. udim2Serializer(UDim2.fromOffset(200, 50)) .. "|true|true")
		end

		local newFloatingButton = FloatingTemplate:Clone()
		newFloatingButton.Parent = FloatingHolder

		newFloatingButton.Name = key
		newFloatingButton.Text = floatLabel(item, buttonname)
		FB.Items[key] = {item = item, name = buttonname} -- [QBH v3] para rotular de nuevo al cambiar de idioma

		newFloatingButton.BackgroundColor3 = Theme.get().primaryColor
		local themedColor = Instance.new("StringValue")
		themedColor.Name = "themedColor"
		themedColor.Value = "primaryColor"
		themedColor.Parent = newFloatingButton
		newFloatingButton.Visible = true

		newFloatingButton.Font = Enum.Font.Montserrat
		Theme.register(newFloatingButton)
		FB.styleButton(newFloatingButton) -- [QBH v4.0.0] estilo elegido en Apariencia
		FB.attachSpin(newFloatingButton) -- [QBH v4.0.1] borde dorado animado (se detiene con "Detener la animacion de los botones flotantes")

		table.insert(floatingButtonObjects, newFloatingButton)
		local floatingButtonObjectSelf = newFloatingButton

		newFloatingButton.MouseButton1Click:Connect(function()
			QBH.Safe("floating button " .. key, invokeItem, item, button, buttonname)
		end)

		local ripple
		local closeRipple

		newFloatingButton.MouseButton1Down:Connect(function(x, y)
			FB.Pressed[key] = closeRipple
			FB.ensureRelease()
			FB.tw(newFloatingButton.UIScale, TweenInfo.new(0.1), {
				Scale = 0.95
			}, "buttons")

			ripple = newFloatingButton.Ripple:Clone()
			ripple.BackgroundColor3 = Theme.get().textColor
			ripple.Parent = newFloatingButton
			ripple.Position = UDim2.fromOffset(x - newFloatingButton.AbsolutePosition.X, (y - newFloatingButton.AbsolutePosition.Y) - FB.GuiService:GetGuiInset().Y)
			FB.tw(ripple, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
				BackgroundTransparency = 0.6,
				Size = UDim2.fromOffset(50, 50)
			}, "effects")
		end)

		closeRipple = function()
			if not fBS.RealButton then
				FB.tw(newFloatingButton.UIScale, TweenInfo.new(0.1), {
					Scale = 1
				}, "buttons")
			end

			if ripple then
				task.spawn(function()
					local rippleToRemove = ripple
					local fade = FB.tw(rippleToRemove, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
						BackgroundTransparency = 1,
						Size = UDim2.fromOffset(150, 150)
					}, "effects")
					FB.twDone(fade, function()
						rippleToRemove:Destroy()
					end)
				end)
			end
		end
		-- (el "soltar" lo gestiona FB.ensureRelease: un solo oyente para todos los botones)

		local shouldBeDraggable = true
		local saved = FloatingStore:get(key)
		if not fromload then
			newFloatingButton.Position = UDim2.fromOffset(-125, 90)
		elseif saved then
			local data = tostring(saved):split("|")
			newFloatingButton.Position = udim2Serializer(data[1])
			FB.tw(newFloatingButton, TweenInfo.new(2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
				Size = udim2Serializer(data[2])
			}, "buttons")
			newFloatingButton.Visible = (data[3] == "true")
			if data[4] == "false" then
				newFloatingButton.Lock.UIScale.Scale = 1
				shouldBeDraggable = false
			end
		end

		if not fromload then
			FB.tw(newFloatingButton, TweenInfo.new(2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
				Size = UDim2.fromOffset(200, 50)
			}, "buttons")
			FB.tw(newFloatingButton, TweenInfo.new(0.7, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
				Position = UDim2.fromOffset(125, 90)
			}, "buttons")
		end

		local dragger = DraggableObject.new(newFloatingButton)
		floatingButtonDraggers[key] = dragger
		if shouldBeDraggable then
			dragger:Enable()
		end
		dragger.Dragged = function(newPos)
			FloatingStore:set(key, udim2Serializer(newPos) .. "|" .. udim2Serializer(newFloatingButton.Size) .. "|" .. tostring(newFloatingButton.Visible) .. "|" .. tostring(dragger.CanBeDragged))
		end

		local holder = ClickAndHold.new(newFloatingButton)
		holder.Holded.Event:Connect(function()
			if dragger.Dragging then return end
			if ripple then
				ripple:Destroy()
			end
			FUNCTIONS.finetuneFloatingButton(floatingButtonObjectSelf, dragger)
		end)

		-- Clic derecho: asignar una tecla al boton (solo PC).
		-- [QBH v3] Usa la captura de QBH.Shortcuts (no bloquea el hilo, Escape cancela y los atajos no se disparan mientras tanto).
		newFloatingButton.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton2 then
				local label = floatLabel(item, buttonname)
				FUNCTIONS.notification(QBH.I18n.T("UI.Floating.PressKey", nil, label))
				QBH.Shortcuts.Capture(function(combo)
					if not combo then
						FUNCTIONS.notification("UI.Floating.BindCancelled")
						return
					end
					local okKey, keycode = pcall(function() return Enum.KeyCode[combo.Key] end)
					if not okKey or not keycode then return end
					local taken = QBH.Shortcuts.FindConflict({Key = combo.Key})
					if taken then
						local action = QBH.Actions.Get(taken)
						FUNCTIONS.notification(QBH.I18n.T("UI.Floating.KeyInUse", nil, combo.Key, QBH.I18n.Tr(action and action.Name or taken)))
						return
					end
					floatingButtonKeybinds[key] = keycode
					FUNCTIONS.notification(QBH.I18n.T("UI.Floating.KeyBound", nil, label, combo.Key))
				end, 10)
			end
		end)

		-- Atajo de teclado: un solo oyente compartido (FB.ensureInput) en vez de uno por boton
		FB.Invokers[key] = function() invokeItem(item, button, buttonname) end
		FB.ensureInput()

	else
		floatingButtonKeybinds[key] = nil
		FB.Invokers[key] = nil
		FB.Pressed[key] = nil
		FB.Items[key] = nil
		if floatingButtonDraggers[key] then
			pcall(function() floatingButtonDraggers[key]:Disable() end)
			floatingButtonDraggers[key] = nil
		end
		FloatingStore:remove(key)
		task.spawn(function()
			local buttontodestroy = FloatingHolder:FindFirstChild(key)
			if not buttontodestroy then return end
			FB.twWait(buttontodestroy, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
				Size = UDim2.new(0, 0, 0, 0)
			}, "buttons")
			buttontodestroy:Destroy()
		end)
	end
end

-- Registro de controles "flotables" (botones). El renderer (Parte 6) llama registerFloatable por cada boton;
-- si ese boton tenia un flotante guardado, se restaura al instante.
local floatableRegistry = {}

function FUNCTIONS.registerFloatable(item, buttonname)
	table.insert(floatableRegistry, {item = item, name = buttonname})
	local key = floatKey(item, buttonname)
	if FloatingStore:get(key) and not FloatingHolder:FindFirstChild(key) then
		FUNCTIONS.createFloatingButton(item, Instance.new("TextButton"), buttonname, true)
	end
end

function FUNCTIONS.loadFloatingButtons() -- idempotente: no alterna los que ya existen
	for _, entry in ipairs(floatableRegistry) do
		local key = floatKey(entry.item, entry.name)
		if FloatingStore:get(key) and not FloatingHolder:FindFirstChild(key) then
			FUNCTIONS.createFloatingButton(entry.item, Instance.new("TextButton"), entry.name, true)
		end
	end
end

-- Dialogos ---------------------------------------------------------------------
-- dialog(titulo, descripcion, {"Opcion 1", "Opcion 2"}) y luego waitfordialog() devuelve la opcion elegida.
-- [QBH v3] Titulo, descripcion y opciones pueden ser IDs de traduccion. El valor devuelto es SIEMPRE el nombre original de la
-- opcion (el ID o el texto que se paso), no el texto traducido, asi que las comparaciones no dependen del idioma.
function FUNCTIONS.dialog(title, description, buttons)
	local dialog = Converted["_Dialog"]
	dialog.DialogTitle.Text = QBH.I18n.Tr(tostring(title))
	dialog.DialogDesc.Text = QBH.I18n.Tr(tostring(description))

	for _, v in ipairs(dialog.Options:GetChildren()) do
		if v:IsA("TextButton") and v.Name ~= "OptionPlaceholder" then v:Destroy() end
	end
	for _, name in ipairs(buttons) do
		local newButton = dialog.Options.OptionPlaceholder:Clone()

		newButton.Visible = true
		newButton.Name = name
		newButton.Text = QBH.I18n.Tr(name)
		newButton.Parent = dialog.Options
		newButton.MouseButton1Click:Connect(function()
			dialog.OnSelect:Fire(newButton.Name)
		end)
	end

	dialog.Size = UDim2.fromOffset(0, 147) -- el original asumia este estado inicial; aqui se fuerza
	dialog.UIScale.Scale = 0
	dialog.Visible = true
	FB.tw(dialog, TweenInfo.new(1.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.fromOffset(313, 147)
	}, "window")

	FB.tw(dialog.UIScale, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Scale = 1
	}, "window")
end

function FUNCTIONS.closedialog()
	local dialog = Converted["_Dialog"]
	FB.tw(dialog, TweenInfo.new(1.1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
		Size = UDim2.fromOffset(0, 147)
	}, "window")

	local hide = FB.tw(dialog.UIScale, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Scale = 0
	}, "window")
	FB.twDone(hide, function()
		dialog.Visible = false
	end)
end

function FUNCTIONS.waitfordialog()
	return Converted["_Dialog"].OnSelect.Event:Wait()
end

-- Atajo: pregunta de confirmacion. Devuelve el nombre de la opcion elegida.
-- [QBH v3] Solo un dialogo a la vez: si ya hay uno abierto, espera su turno (los dialogos comparten una sola ventana).
function FUNCTIONS.ask(title, description, options)
	while FB.DialogBusy do task.wait(0.1) end
	FB.DialogBusy = true
	local ok, choice = pcall(function()
		FUNCTIONS.dialog(title, description, options)
		return FUNCTIONS.waitfordialog()
	end)
	pcall(FUNCTIONS.closedialog)
	FB.DialogBusy = false
	if not ok then
		Log.error("dialog failed: " .. tostring(choice))
		return nil
	end
	return choice
end

-- [QBH v3] Confirmacion antes de reemplazar o eliminar datos: devuelve true solo si se pulsa Confirmar.
-- confirmId = ID o texto del boton de confirmacion (por defecto "UI.Common.Confirm"). Cancelar o cerrar = false.
function FUNCTIONS.confirm(title, description, confirmId)
	confirmId = confirmId or "UI.Common.Confirm"
	return FUNCTIONS.ask(title, description, {confirmId, "UI.Common.Cancel"}) == confirmId
end

-- ---- [QBH v3] Perfiles: seccion "floating" (posicion, tamano, visibilidad y bloqueo de los botones flotantes) ----
-- Formato de cada valor: "posicion|tamano|visible|arrastrable" (el mismo que se guarda en Settings/Controls.json).
-- Los botones de modulos que no estan cargados se guardan y se restauran cuando el modulo cree ese control.
do
	local function parse(value)
		if type(value) ~= "string" or #value > 200 then return nil end
		local parts = value:split("|")
		if #parts ~= 4 then return nil end
		local okP, pos = pcall(udim2Serializer, parts[1])
		local okS, size = pcall(udim2Serializer, parts[2])
		if not (okP and okS and typeof(pos) == "UDim2" and typeof(size) == "UDim2") then return nil end
		return pos, size, parts[3] == "true", parts[4] ~= "false"
	end

	QBH.Profiles.RegisterProvider("floating", {
		Capture = function()
			local buttons = {}
			for _, key in ipairs(FloatingStore:keys()) do
				local v = FloatingStore:get(key)
				if parse(v) then buttons[key] = v end
			end
			return {buttons = buttons}
		end,
		Apply = function(data)
			local list = type(data.buttons) == "table" and data.buttons or {}
			local keys, invalid = {}, 0
			for key, value in pairs(list) do
				if type(key) ~= "string" or #key > 120 or not parse(value) then
					invalid = invalid + 1
				else
					table.insert(keys, key)
				end
			end
			table.sort(keys)
			for _, key in ipairs(keys) do
				local value = list[key]
				FloatingStore:set(key, value)
				local btn = FloatingHolder:FindFirstChild(key)
				if btn then -- ya existe: se actualiza en vivo
					local pos, size, visible, draggable = parse(value)
					pcall(function()
						btn.Position, btn.Size, btn.Visible = pos, size, visible
						btn.Lock.UIScale.Scale = draggable and 0 or 1
						local dragger = floatingButtonDraggers[key]
						if dragger then
							if draggable then dragger:Enable() else dragger:Disable() end
						end
					end)
				end
			end
			FUNCTIONS.loadFloatingButtons() -- crea los que tienen control registrado pero aun no boton
			local pending = 0
			for _, key in ipairs(keys) do
				if not FloatingHolder:FindFirstChild(key) then pending = pending + 1 end
			end
			local warnings = {}
			if pending > 0 then
				table.insert(warnings, {reason = "pending", count = pending, detail = "floating buttons of modules that are not loaded (saved, restored when the module loads)"})
			end
			if invalid > 0 then
				table.insert(warnings, {reason = "ignored", count = invalid, detail = "invalid floating button entries"})
			end
			return true, warnings
		end,
	})

	-- Al cambiar de idioma los botones flotantes se rotulan de nuevo.
	QBH.I18n.OnChanged(function()
		for key, rec in pairs(FB.Items) do
			local b = FloatingHolder:FindFirstChild(key)
			if b then b.Text = floatLabel(rec.item, rec.name) end
		end
	end)

	table.insert(QBH.DestroyHooks, function()
		FB.Invokers, FB.Pressed, FB.Notifs, FB.Items = {}, {}, {}, {}
		FB.InputConn, FB.ReleaseConn, FB.DialogBusy = nil, nil, false
	end)
end

QBH.I18n.Add("en", {
	["UI.Floating.PressKey"] = "Press a key to bind %s to... (Esc cancels)",
	["UI.Floating.BindCancelled"] = "Key binding cancelled.",
	["UI.Floating.KeyBound"] = "%s bound to key %s!",
	["UI.Floating.KeyInUse"] = "Key %s is already used by the shortcut \"%s\".",
})
QBH.I18n.Add("es", {
	["UI.Floating.PressKey"] = "Pulsa una tecla para asignarla a %s... (Esc cancela)",
	["UI.Floating.BindCancelled"] = "Asignación de tecla cancelada.",
	["UI.Floating.KeyBound"] = "¡%s asignado a la tecla %s!",
	["UI.Floating.KeyInUse"] = "La tecla %s ya la usa el atajo \"%s\".",
})
-- ============================================================================
-- [QBH v2] PARTE 6: Component Renderer + ODH Compatibility Layer
-- (reemplaza el "loader" original, lineas 2265-2645: en vez de reconstruir la pagina al elegir un modulo,
--  cada pestana tiene su propia pagina persistente y sus controles conservan estado y referencia)
--
-- Flujo:  shared.CreateTab -> tab:AddSection -> section:AddToggle/AddSlider/... -> Component Renderer
--         -> control visual -> callback (con persistencia en Config por id unico de control)
-- v2: el arrastre solo mantiene conexiones mientras se arrastra, los atajos de teclado de los Keybind comparten UN oyente,
--     las animaciones del panel pasan por QBH.Perf.Tween y cada control libera sus conexiones al destruirse.
-- v3: cada control se registra en Config.Live (los perfiles y las copias pueden aplicarle valores en vivo), los textos se
--     traducen (el nombre ORIGINAL sigue formando el id de configuracion, asi nada guardado se pierde), las animaciones
--     respetan las categorias de Apariencia y los botones aceptan estilos (compacto, redondeado, minimo, contorno).
-- ============================================================================

local Adapter = {Tabs = {}, ByName = {}, Listeners = {}, CurrentModuleId = "External", Selected = nil, Keybinds = {}, KeybindConn = nil}
QBH.Adapter = Adapter

local API = {Name = QBH.Name, Version = QBH.Version, __qbh = true}
QBH.API = API

-- Utilidades locales del renderer --------------------------------------------------
local function mk(class, props, parent)
	local obj = Instance.new(class)
	for k, v in pairs(props) do obj[k] = v end
	if parent then obj.Parent = parent end
	return obj
end

local function tag(obj, kind) mk("StringValue", {Name = "themedColor", Value = kind}, obj) end
local function corner(obj, r) return mk("UICorner", {CornerRadius = UDim.new(0, r or 8)}, obj) end
local function colors() return Theme.get() end
local function clampNum(v, lo, hi) return math.max(lo, math.min(hi, v)) end

local function toColor3(v)
	if typeof(v) == "Color3" then return v end
	if type(v) == "string" then
		local hex = v:gsub("^#", "")
		if #hex == 3 then hex = hex:gsub(".", "%0%0") end
		if #hex == 6 and hex:match("^%x+$") then
			return Color3.fromRGB(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16))
		end
	end
	return nil
end

local function toHex(c)
	return string.format("#%02X%02X%02X", math.round(c.R * 255), math.round(c.G * 255), math.round(c.B * 255))
end

-- [QBH v3] Traducciones de los textos de controles ------------------------------------------------------------------
-- Adapter.bindText(objeto, texto, idModulo, propiedad): muestra el texto traducido y lo actualiza al cambiar de idioma.
-- "texto" puede ser un ID ("UI.Settings.Title"), o un texto literal que el modulo traduce con QBH.I18n.RegisterModule.
-- Si no hay traduccion se ve el texto original (un ID sin traducir se muestra legible); jamas queda vacio.
function Adapter.bindText(gui, text, ownerId, prop)
	local I18n = QBH.I18n
	text = tostring(text)
	local default = text
	if default:match("^%u[%w_]*%.[%w_]+%.[%w_%.]+$") then default = I18n.Tr(default, ownerId) end
	I18n.Bind(gui, prop or "Text", text, ownerId, default)
end

-- Quita la vinculacion (texto dinamico asignado por codigo, por ejemplo un estado que cambia).
function Adapter.unbindText(gui, prop)
	local map = QBH.I18n.Bound[gui]
	if map then map[prop or "Text"] = nil end
end

-- Imagenes que siguen al color de acento del tema
local accentImages = setmetatable({}, {__mode = "k"})
Theme.onChanged(function(c)
	for img in pairs(accentImages) do
		if img.Parent then img.ImageColor3 = c.accentColor end
	end
end)

-- [QBH v3] Estilos de boton (Apariencia > Estilo de botones). Los botones se registran con Adapter.RegisterButton(boton)
-- al crearlos; cambiar el estilo los actualiza a todos. "default" restaura el aspecto original guardado.
do
	local STYLES = {
		default = {},
		compact = {radius = UDim.new(0, 6), heightScale = 0.82},
		rounded = {radius = UDim.new(0.5, 0)},
		minimal = {bgTransparency = 0.8, strokeTransparency = 1},
		outline = {bgTransparency = 1, strokeThickness = 2, strokeTransparency = 0},
	}
	local saved = setmetatable({}, {__mode = "k"})
	Adapter.StyledButtons = setmetatable({}, {__mode = "k"})

	function Adapter.applyButtonStyle(btn, styleName)
		local style = STYLES[styleName] or STYLES.default
		local cornerObj = btn:FindFirstChildWhichIsA("UICorner")
		local strokeObj = btn:FindFirstChildWhichIsA("UIStroke")
		local orig = saved[btn]
		if not orig then
			orig = {
				bgT = btn.BackgroundTransparency, size = btn.Size, radius = cornerObj and cornerObj.CornerRadius,
				thick = strokeObj and strokeObj.Thickness, strokeT = strokeObj and strokeObj.Transparency,
			}
			saved[btn] = orig
		end
		btn.BackgroundTransparency = style.bgTransparency or orig.bgT
		if style.heightScale then
			btn.Size = UDim2.new(orig.size.X.Scale, orig.size.X.Offset, orig.size.Y.Scale * style.heightScale, orig.size.Y.Offset * style.heightScale)
		else
			btn.Size = orig.size
		end
		if cornerObj and orig.radius then cornerObj.CornerRadius = style.radius or orig.radius end
		if strokeObj and orig.thick then
			strokeObj.Thickness = style.strokeThickness or orig.thick
			strokeObj.Transparency = style.strokeTransparency or orig.strokeT
		end
	end

	function Adapter.RegisterButton(btn)
		if not btn then return btn end
		Adapter.StyledButtons[btn] = true
		pcall(Adapter.applyButtonStyle, btn, QBH.Appearance.Get("buttonStyle"))
		return btn
	end

	QBH.Appearance.RegisterApplier("buttonStyle", function(style)
		for btn in pairs(Adapter.StyledButtons) do
			if btn.Parent then pcall(Adapter.applyButtonStyle, btn, style) end
		end
	end)
end

-- InputObject.Position y GuiObject.AbsolutePosition comparten espacio (el inset de la barra superior ya esta descontado en ambos),
-- asi que NO hay que sumarlo: sumarlo desplazaba el cursor del colorpicker ~36 px respecto al dedo/raton.
-- Por si algun cliente se comporta distinto, en cada pulsacion se comprueba que el punto caiga dentro del objeto pulsado
-- (si no, se prueba con +-inset y se recuerda la correccion).
local yShift = 0
local function calibrateInput(gui, pos)
	local inset = FB.GuiService:GetGuiInset().Y
	if inset == 0 then return end
	local ap, as = gui.AbsolutePosition, gui.AbsoluteSize
	local function inside(y) return y >= ap.Y - 2 and y <= ap.Y + as.Y + 2 end
	if inside(pos.Y + yShift) then return end
	for _, candidate in ipairs({0, inset, -inset}) do
		if inside(pos.Y + candidate) then
			yShift = candidate
			return
		end
	end
end
local function inputGuiPos(pos)
	return Vector2.new(pos.X, pos.Y + yShift)
end

-- Arrastre generico (mouse y tactil). onMove recibe la posicion del input.
-- Solo la conexion de "pulsar" vive siempre; las de mover y soltar existen unicamente mientras se arrastra
-- (antes: 2 conexiones globales por cada slider/colorpicker, activas aunque nadie estuviera arrastrando).
local function bindDrag(gui, onMove, onStart, onEnd)
	local dragging = false
	local moveConn, endConn
	local function isPress(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
	local function release()
		if moveConn then
			QBH.Untrack(moveConn)
			moveConn = nil
		end
		if endConn then
			QBH.Untrack(endConn)
			endConn = nil
		end
	end
	local function stop()
		if not dragging then return end
		dragging = false
		release()
		if onEnd then onEnd() end
	end
	local begin = QBH.Track(gui.InputBegan:Connect(function(input)
		if not isPress(input) then return end
		dragging = true
		if onStart then onStart() end
		onMove(input.Position)
		if not moveConn then
			moveConn = QBH.Track(UserInputService.InputChanged:Connect(function(i)
				if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
					onMove(i.Position)
				end
			end))
			endConn = QBH.Track(UserInputService.InputEnded:Connect(function(i)
				if dragging and isPress(i) then stop() end
			end))
		end
	end))
	-- el segundo elemento permite soltar las conexiones dinamicas si el control se destruye a mitad de arrastre
	return {begin, {Disconnect = function()
		dragging = false
		release()
	end}}
end

-- Popups (dropdown y colorpicker): un solo popup abierto a la vez, se cierra al tocar fuera ---------------
local dropdownFrame = Converted["_DropdownFrameSample"]
local dropdownScroll = dropdownFrame.ScrollingFrame
dropdownFrame.ZIndex = 91

local blocker = mk("TextButton", {
	Name = "PopupBlocker", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
	Size = UDim2.fromScale(1, 1), ZIndex = 90, Visible = false
}, Root)

local openPopup = nil
local popupToken = 0

local function closePopup()
	if openPopup then
		local p = openPopup
		openPopup = nil
		blocker.Visible = false
		p.close()
	end
end
blocker.MouseButton1Click:Connect(closePopup)

local function placePopup(frame, anchor, w, h)
	local cam = workspace.CurrentCamera
	local viewport = cam and cam.ViewportSize or Vector2.new(800, 600)
	local ap, as = anchor.AbsolutePosition, anchor.AbsoluteSize
	local x = clampNum(ap.X + as.X / 2, w / 2 + 4, viewport.X - w / 2 - 4)
	local y = ap.Y + as.Y + 4
	if y + h > viewport.Y - 4 then y = math.max(4, ap.Y - h - 4) end
	frame.Position = UDim2.fromOffset(x, y)
end

local function openDropdown(anchor, getItems, onPick)
	closePopup()
	popupToken += 1
	for _, v in ipairs(dropdownScroll:GetChildren()) do
		if v:IsA("TextButton") and v.Name ~= "Sample" then v:Destroy() end
	end

	local items = getItems()
	if type(items) ~= "table" then items = {} end
	if #items == 0 then items = {"(empty)"} end
	for _, v in ipairs(items) do
		local b = dropdownScroll.Sample:Clone()
		b.Name = tostring(v)
		-- [QBH v3] el marcador "(empty)" se muestra traducido; el nombre interno no cambia (se compara con el original)
		b.Text = (v == "(empty)") and QBH.I18n.T("UI.Common.Empty", "(empty)") or tostring(v)
		b.Visible = true
		b.Parent = dropdownScroll
		b.MouseButton1Click:Connect(function()
			closePopup()
			if v ~= "(empty)" then onPick(v) end
		end)
	end

	local w = math.max(108, anchor.AbsoluteSize.X)
	local h = clampNum(#items * 38 + 4, 44, 239)
	placePopup(dropdownFrame, anchor, w, h)
	dropdownFrame.Size = UDim2.fromOffset(w / 2, 0)
	dropdownFrame.Visible = true
	blocker.Visible = true
	QBH.Perf.Tween(dropdownFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(w, h)}, "buttons")

	local token = popupToken
	openPopup = {close = function()
		local t = QBH.Perf.Tween(dropdownFrame, TweenInfo.new(0.1, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(w / 2, 0)}, "buttons")
		if t then
			t.Completed:Once(function()
				if popupToken == token then dropdownFrame.Visible = false end
			end)
		elseif popupToken == token then
			dropdownFrame.Visible = false -- sin animacion (animaciones desactivadas, panel cerrado o demasiados tweens)
		end
	end}
end

-- Colorpicker (popup compartido: cuadro SV + barra de matiz + hex) ----------------------------------------
local ColorUI = nil
local function getColorUI()
	if ColorUI then return ColorUI end
	local ui = {h = 0, s = 0, v = 1, target = nil}

	local frame = mk("Frame", {
		Name = "ColorPopup", AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(200, 190),
		BackgroundColor3 = colors().primaryColor, BorderSizePixel = 0, Visible = false, ZIndex = 91, Active = true
	}, Root)
	corner(frame, 10)
	tag(frame, "primaryColor")
	mk("UIStroke", {Color = QBH.Palette.Gold, Thickness = 1.5, Transparency = 0.3}, frame)

	local sv = mk("Frame", {
		Name = "SV", Position = UDim2.fromOffset(8, 8), Size = UDim2.new(1, -16, 0, 120),
		BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 0, 0), Active = true
	}, frame)
	corner(sv, 6)
	local white = mk("Frame", {Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1)}, sv)
	corner(white, 6)
	mk("UIGradient", {Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)}}, white)
	local black = mk("Frame", {Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0)}, sv)
	corner(black, 6)
	mk("UIGradient", {Rotation = 90, Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)}}, black)
	local cursor = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1}, sv)
	corner(cursor, 5)
	mk("UIStroke", {Color = Color3.new(1, 1, 1), Thickness = 2}, cursor)

	local hue = mk("Frame", {
		Name = "Hue", Position = UDim2.fromOffset(8, 136), Size = UDim2.new(1, -16, 0, 14),
		BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1), Active = true
	}, frame)
	corner(hue, 7)
	mk("UIGradient", {Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
		ColorSequenceKeypoint.new(1 / 6, Color3.fromHSV(1 / 6, 1, 1)),
		ColorSequenceKeypoint.new(2 / 6, Color3.fromHSV(2 / 6, 1, 1)),
		ColorSequenceKeypoint.new(3 / 6, Color3.fromHSV(3 / 6, 1, 1)),
		ColorSequenceKeypoint.new(4 / 6, Color3.fromHSV(4 / 6, 1, 1)),
		ColorSequenceKeypoint.new(5 / 6, Color3.fromHSV(5 / 6, 1, 1)),
		ColorSequenceKeypoint.new(1, Color3.fromHSV(0, 1, 1)),
	}}, hue)
	local hueCursor = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(6, 20), Position = UDim2.fromScale(0, 0.5),
		BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0
	}, hue)
	corner(hueCursor, 3)
	mk("UIStroke", {Color = Color3.new(0, 0, 0), Thickness = 1}, hueCursor)

	local hex = mk("TextBox", {
		Position = UDim2.fromOffset(8, 158), Size = UDim2.new(1, -16, 0, 24), BackgroundColor3 = colors().secondaryColor,
		BorderSizePixel = 0, Font = Enum.Font.Montserrat, TextSize = 13, TextColor3 = QBH.Palette.Text,
		PlaceholderText = "#RRGGBB", Text = "", ClearTextOnFocus = false
	}, frame)
	corner(hex, 6)
	tag(hex, "secondaryColor")
	Theme.register(frame)

	local function refresh()
		sv.BackgroundColor3 = Color3.fromHSV(ui.h, 1, 1)
		cursor.Position = UDim2.fromScale(ui.s, 1 - ui.v)
		hueCursor.Position = UDim2.fromScale(ui.h, 0.5)
		hex.Text = toHex(Color3.fromHSV(ui.h, ui.s, ui.v))
	end
	local function push()
		refresh()
		if ui.target and ui.target.Alive then
			ui.target:SetRGBValue(Color3.fromHSV(ui.h, ui.s, ui.v), false, true)
		end
	end

	local svFresh = false
	bindDrag(sv, function(pos)
		if svFresh then
			svFresh = false
			calibrateInput(sv, pos)
		end
		local p, s = sv.AbsolutePosition, sv.AbsoluteSize
		local g = inputGuiPos(pos)
		ui.s = clampNum((g.X - p.X) / math.max(1, s.X), 0, 1)
		ui.v = 1 - clampNum((g.Y - p.Y) / math.max(1, s.Y), 0, 1)
		push()
	end, function() svFresh = true end)
	bindDrag(hue, function(pos)
		local p, s = hue.AbsolutePosition, hue.AbsoluteSize
		ui.h = clampNum((pos.X - p.X) / math.max(1, s.X), 0, 0.999)
		push()
	end)
	hex.FocusLost:Connect(function()
		local c = toColor3(hex.Text)
		if c then
			ui.h, ui.s, ui.v = c:ToHSV()
			push()
		else
			refresh()
		end
	end)

	function ui.load(c)
		ui.h, ui.s, ui.v = c:ToHSV()
		refresh()
	end
	ui.frame = frame
	ColorUI = ui
	return ui
end

local function openColorPicker(anchor, ctrl)
	closePopup()
	popupToken += 1
	local ui = getColorUI()
	ui.target = ctrl
	ui.load(ctrl.Value or Color3.new(1, 1, 1))
	placePopup(ui.frame, anchor, 200, 190)
	ui.frame.Visible = true
	blocker.Visible = true
	openPopup = {frame = ui.frame, close = function()
		ui.frame.Visible = false
		ui.target = nil
	end}
end

-- Control base ---------------------------------------------------------------------------
local Control = {}
Control.__index = Control
Control.__call = function(self, ...)
	if self._call then return self._call(self, ...) end
end

local function fire(ctrl, ...)
	if ctrl.Callback then
		QBH.Safe(ctrl.Tab.Name .. " > " .. ctrl.Name, ctrl.Callback, ...)
	end
end

-- Al restaurar valores guardados se llama al callback (en diferido, para que el modulo termine de cargar).
-- Se puede desactivar con QBH.Settings:set("restoreFiresCallbacks", false).
local function deferFire(ctrl, ...)
	if QBH.Settings:get("restoreFiresCallbacks") == false then return end
	local args = table.pack(...)
	task.defer(function()
		if ctrl.Alive then fire(ctrl, table.unpack(args, 1, args.n)) end
	end)
end

-- Un solo oyente de teclado para todos los controles Keybind (antes: uno por control).
function Adapter.ensureKeybindInput()
	if Adapter.KeybindConn then return end
	Adapter.KeybindConn = QBH.Track(UserInputService.InputBegan:Connect(function(input, processed)
		if processed then return end
		-- [QBH v3] mientras el editor de atajos captura una tecla, ningun Keybind se dispara
		if QBH.Shortcuts and QBH.Shortcuts.Capturing then return end
		for ctrl in pairs(Adapter.Keybinds) do
			if ctrl.Alive and ctrl.Enabled and ctrl.Key and input.KeyCode == ctrl.Key and not ctrl.IsCapturing() then
				fire(ctrl)
			end
		end
	end))
end

-- Las conexiones de cada control se agrupan por modulo dueno (QBH.DisconnectGroup(ownerId) las suelta de golpe).
function Control:_track(conn)
	table.insert(self.Conns, QBH.Track(conn, self.Tab and self.Tab.OwnerId))
	return conn
end

-- [QBH v3] Rotula un TextLabel/TextButton del control con su nombre traducido (el id de configuracion usa el nombre original).
function Control:_label(gui, prop)
	Adapter.bindText(gui, self.Name, self.Tab and self.Tab.OwnerId, prop)
end

function Control:GetValue() return self.Value end

function Control:SetValue(...)
	if self._set then return self._set(...) end
end

function Control:SetVisible(on)
	self.Visible = on and true or false
	self.Holder.Visible = self.Visible
end

function Control:SetEnabled(on)
	self.Enabled = on and true or false
	if not self._shield then
		self._shield = mk("TextButton", {
			Name = "Shield", Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.45, Size = UDim2.fromScale(1, 1), ZIndex = 5, Visible = false
		}, self.Holder)
		corner(self._shield, 8)
	end
	self._shield.Visible = not self.Enabled
end

function Control:Destroy()
	if not self.Alive then return end
	self.Alive = false
	Adapter.Keybinds[self] = nil
	Config.UnregisterLive(self) -- [QBH v3]
	for _, c in ipairs(self.Conns) do QBH.Untrack(c) end -- desconecta y retira de la lista global (sin fugas)
	if self.Folder and self.Folder.Alive then self.Folder:Destroy() end
	if ColorUI and ColorUI.target == self then closePopup() end
	local list = self.Section.Controls
	local i = table.find(list, self)
	if i then table.remove(list, i) end
	if self.Holder then self.Holder:Destroy() end
end

-- Section (y Folder: mismo conjunto de metodos Add*) ---------------------------------------
local Sec = {}
Sec.__index = Sec

function Sec:_new(kind, name)
	name = tostring(name)
	local holder = mk("Frame", {
		Name = "Holder", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = #self.Controls + 1
	}, self.Content)
	local key = kind .. "|" .. name
	self.Counts[key] = (self.Counts[key] or 0) + 1
	local ctrl = setmetatable({
		Kind = kind, Name = name, Section = self, Tab = self.Tab, Holder = holder,
		Alive = true, Enabled = true, Visible = true, Conns = {},
	}, Control)
	-- id unico: modulo :: pestana :: seccion :: tipo :: nombre :: indice  (dos modulos nunca comparten estado)
	ctrl.Id = Config.MakeId(self.Tab.OwnerId, self.Tab.Name, self.IdPath, kind, name, self.Counts[key])
	table.insert(self.Controls, ctrl)
	Config.RegisterLive(ctrl) -- [QBH v3] perfiles y copias pueden aplicarle valores en vivo
	task.defer(function()
		if ctrl.Alive and holder.Parent then Theme.register(holder) end
	end)
	return ctrl
end

local function clone(templateKey, ctrl)
	local f = Converted[templateKey]:Clone()
	f.Visible = true
	f.Parent = ctrl.Holder
	-- [QBH v3] el boton interno de _Dropdown trae la marca "UI.Common.Select" (plantilla); cada control gestiona su propio texto
	if templateKey == "_Dropdown" then
		local inner = f:FindFirstChild("Frame")
		if inner then
			inner:SetAttribute("QBHi18n", nil)
			inner:SetAttribute("QBHdef_Text", nil)
		end
	end
	return f
end

local function makeFloatable(ctrl, gui, invoke)
	-- [QBH v3] OwnerId: el boton flotante traduce su rotulo con las traducciones del modulo
	local item = {Id = ctrl.Id, Label = ctrl.Name, Invoke = invoke, OwnerId = ctrl.Tab and ctrl.Tab.OwnerId}
	local hold = ClickAndHold.new(gui, 0.5)
	hold.Holded.Event:Connect(function()
		FUNCTIONS.createFloatingButton(item, gui, ctrl.Name)
	end)
	FUNCTIONS.registerFloatable(item, ctrl.Name)
end

-- Label (text, allow_edit) ---------------------------------------------------------------
function Sec:AddLabel(text, allow_edit)
	local ctrl = self:_new("Label", text)
	local label = mk("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 18), AutomaticSize = Enum.AutomaticSize.Y,
		Text = tostring(text), TextWrapped = true, RichText = true, Font = Enum.Font.Montserrat, TextSize = 14,
		TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Left
	}, ctrl.Holder)
	ctrl.Value = tostring(text)
	ctrl.Label = label
	ctrl:_label(label) -- [QBH v3]
	-- Un texto asignado por codigo (estado, contador...) es dinamico: se traduce una vez y deja de seguir al idioma.
	ctrl._set = function(t)
		ctrl.Value = tostring(t)
		Adapter.unbindText(label)
		label.Text = QBH.I18n.Tr(ctrl.Value, ctrl.Tab.OwnerId)
	end
	return ctrl
end

-- Paragraph (title, description, allow_edit) -------------------------------------------------
function Sec:AddParagraph(title, description, allow_edit)
	local ctrl = self:_new("Paragraph", title)
	local box = mk("Frame", {
		BackgroundColor3 = colors().primaryColor, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y
	}, ctrl.Holder)
	corner(box, 8)
	tag(box, "primaryColor")
	mk("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, box)
	mk("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, box)
	local t = mk("TextLabel", {
		LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16), AutomaticSize = Enum.AutomaticSize.Y,
		Text = tostring(title), TextWrapped = true, RichText = true, Font = Enum.Font.GothamBold, TextSize = 14,
		TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Left
	}, box)
	local d = mk("TextLabel", {
		LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 14), AutomaticSize = Enum.AutomaticSize.Y,
		Text = tostring(description or ""), TextWrapped = true, RichText = true, Font = Enum.Font.Gotham, TextSize = 13,
		TextTransparency = 0.2, TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Left
	}, box)
	-- [QBH v3] titulo y descripcion traducibles (la descripcion solo si trae texto)
	Adapter.bindText(t, title, ctrl.Tab.OwnerId)
	if description and tostring(description) ~= "" then Adapter.bindText(d, description, ctrl.Tab.OwnerId) end
	ctrl.Value = tostring(description or "")
	ctrl._set = function(text)
		ctrl.Value = tostring(text)
		Adapter.unbindText(d)
		d.Text = QBH.I18n.Tr(ctrl.Value, ctrl.Tab.OwnerId)
	end
	function ctrl:SetTitle(text)
		Adapter.unbindText(t)
		t.Text = QBH.I18n.Tr(tostring(text), ctrl.Tab.OwnerId)
	end
	return ctrl
end

-- Toggle (name, callback)  -> el control es invocable: ctrl() alterna el estado y llama al callback ----------
function Sec:AddToggle(name, callback, default)
	local ctrl = self:_new("Toggle", name)
	ctrl.Callback = callback
	default = default == true
	local frame = clone("_Toggle", ctrl)
	ctrl:_label(frame.TextLabel) -- [QBH v3] (el id de configuracion sigue usando el nombre original)
	frame.TextLabel.Font = Enum.Font.Montserrat
	local toggler = frame.Frame.Frame.Toggler
	local img = toggler.ImageLabel
	accentImages[img] = true
	img.ImageColor3 = colors().accentColor
	toggler.Parent.BackgroundColor3 = colors().primaryColor
	tag(toggler.Parent, "primaryColor")

	local function render(state, animate)
		local pos = UDim2.fromScale(state and 0.7 or 0.3, 0.5)
		if animate then
			QBH.Perf.Tween(toggler, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {Position = pos}, "buttons")
		else
			toggler.Position = pos
		end
		img.Image = state and "rbxassetid://5959696880" or "rbxassetid://10002373478"
	end
	local function set(state, silent)
		state = state and true or false
		ctrl.Value = state
		render(state, true)
		Config.Set(ctrl.Id, state)
		if not silent then fire(ctrl, state) end
	end

	ctrl.Value = default
	Config.RegisterDefault(ctrl.Id, default)
	local saved = Config.Get(ctrl.Id, default)
	if type(saved) ~= "boolean" then saved = default end
	ctrl.Value = saved
	render(saved, false)

	ctrl._set = set
	function ctrl:Toggle() set(not ctrl.Value) end
	ctrl._call = function() ctrl:Toggle() end
	ctrl:_track(toggler.MouseButton1Click:Connect(function()
		ctrl:Toggle()
		if QBH.Assistant then QBH.Assistant.OnToggle(ctrl) end -- [QBH v3.1] la asistente reacciona (solo cuando pulsa el usuario)
	end))
	makeFloatable(ctrl, toggler, function() ctrl:Toggle() end)
	if saved then deferFire(ctrl, true) end
	return ctrl
end

-- Slider (name, min, max, default, callback) -------------------------------------------------
function Sec:AddSlider(name, min, max, default, callback)
	local ctrl = self:_new("Slider", name)
	ctrl.Callback = callback
	min = tonumber(min) or 0
	max = tonumber(max) or 100
	if max < min then min, max = max, min end
	if max == min then max = min + 1 end
	default = clampNum(tonumber(default) or min, min, max)
	local isInt = (min % 1 == 0) and (max % 1 == 0) and (default % 1 == 0)
	local step = isInt and 1 or 10 ^ math.floor(math.log10((max - min) / 100))
	local function snap(v)
		v = clampNum(tonumber(v) or default, min, max)
		v = math.round(v / step) * step
		return clampNum(tonumber(string.format("%.6g", v)), min, max)
	end

	local frame = clone("_Range", ctrl)
	ctrl:_label(frame.TextLabel) -- [QBH v3]
	frame.TextLabel.Font = Enum.Font.Montserrat
	local track = frame.Frame.Track
	track.Ball.BackgroundColor3 = colors().accentColor
	track.BackgroundColor3 = colors().primaryColor
	tag(track.Ball, "accentColor")
	tag(track, "primaryColor")

	local function render(v)
		local frac = (v - min) / (max - min)
		track.Ball.Size = UDim2.new(lrp(0.06, 1, frac), 0, 1, 0)
		local text = tostring(v)
		track.Ball.BallProgress.Text = text
		track.TrackProgress.Text = text
		local inBall = frac > 0.5
		track.Ball.BallProgress.TextTransparency = inBall and 0 or 1
		track.Ball.BallProgress.TextStrokeTransparency = inBall and 0 or 1
		track.TrackProgress.TextTransparency = inBall and 1 or 0
		track.TrackProgress.TextStrokeTransparency = inBall and 1 or 0
	end
	local function set(v, silent)
		v = snap(v)
		local changed = v ~= ctrl.Value
		ctrl.Value = v
		render(v)
		Config.Set(ctrl.Id, v)
		if changed and not silent then fire(ctrl, v) end
		return v
	end

	ctrl.Value = default
	Config.RegisterDefault(ctrl.Id, default)
	local saved = Config.Get(ctrl.Id, default)
	saved = type(saved) == "number" and snap(saved) or default
	ctrl.Value = saved
	render(saved)

	ctrl._set = function(v) return set(v, false) end
	ctrl.Min, ctrl.Max = min, max

	ctrl.Drag = bindDrag(frame.Frame, function(pos)
		local p, s = track.AbsolutePosition, track.AbsoluteSize
		-- el borde derecho de la bola sigue al dedo/cursor
		local frac = clampNum((pos.X - p.X) / math.max(1, s.X), 0.06, 1)
		set(min + ((frac - 0.06) / 0.94) * (max - min), false)
	end, function()
		ctrl.Tab.Page.ScrollingEnabled = false
	end, function()
		ctrl.Tab.Page.ScrollingEnabled = true
		if QBH.Assistant then QBH.Assistant.OnSlider(ctrl) end -- [QBH v3.1] al soltar el slider
	end)
	for _, c in ipairs(ctrl.Drag) do table.insert(ctrl.Conns, c) end
	if saved ~= default then deferFire(ctrl, saved) end
	return ctrl
end

-- Colorpicker (name, default_color, callback) ------------------------------------------------
function Sec:AddColorpicker(name, default_color, callback)
	local ctrl = self:_new("Colorpicker", name)
	ctrl.Callback = callback
	local default = toColor3(default_color) or Color3.new(1, 1, 1)
	local frame = clone("_Dropdown", ctrl)
	ctrl:_label(frame.TextLabel) -- [QBH v3]
	local swatch = frame.Frame
	swatch.Text = ""
	mk("UIStroke", {Color = QBH.Palette.Gold, Transparency = 0.4, Thickness = 1}, swatch)

	function ctrl:SetRGBValue(c, silent, fromPopup)
		c = toColor3(c)
		if not c then return end
		ctrl.Value = c
		swatch.BackgroundColor3 = c
		Config.Set(ctrl.Id, c)
		if not fromPopup and ColorUI and ColorUI.target == ctrl then ColorUI.load(c) end
		if not silent then fire(ctrl, c) end
	end
	function ctrl:SetHexValue(hex, silent) ctrl:SetRGBValue(toColor3(hex), silent) end
	ctrl._set = function(v, silent) ctrl:SetRGBValue(v, silent) end

	Config.RegisterDefault(ctrl.Id, default)
	local saved = Config.Get(ctrl.Id, default)
	if typeof(saved) ~= "Color3" then saved = default end
	ctrl.Value = saved
	swatch.BackgroundColor3 = saved
	ctrl:_track(swatch.MouseButton1Click:Connect(function() openColorPicker(swatch, ctrl) end))
	if saved ~= default then deferFire(ctrl, saved) end
	return ctrl
end

QBH.I18n.Add("en", {["UI.Common.Empty"] = "(empty)"})
QBH.I18n.Add("es", {["UI.Common.Empty"] = "(vacío)"})
-- [QBH v3] Texto del boton de un Dropdown / Keybind: si no hay valor muestra el texto "vacio" traducido (sigue al idioma);
-- con valor muestra el valor tal cual (los valores son datos, no se traducen).
function Adapter.choiceText(button, value, emptyId, emptyDefault)
	if value == nil then
		QBH.I18n.Bind(button, "Text", emptyId or "UI.Common.Select", nil, emptyDefault or "Select...")
	else
		Adapter.unbindText(button)
		button.Text = tostring(value)
	end
end

-- Dropdown (name, list, callback)  [list: array o funcion que devuelve un array] ------------------------
local function itemsOf(ctrl)
	local l = ctrl.Items
	if type(l) == "function" then
		local ok, r = pcall(l)
		l = ok and r or {}
	end
	return type(l) == "table" and l or {}
end

function Sec:AddDropdown(name, list, callback)
	local ctrl = self:_new("Dropdown", name)
	ctrl.Callback = callback
	ctrl.Items = list
	local frame = clone("_Dropdown", ctrl)
	ctrl:_label(frame.TextLabel) -- [QBH v3]
	local button = frame.Frame

	local function set(v, silent)
		ctrl.Value = v
		Adapter.choiceText(button, v) -- [QBH v3]
		Config.Set(ctrl.Id, v ~= nil and tostring(v) or nil)
		if not silent and v ~= nil then fire(ctrl, v) end
	end

	function ctrl:Select(text)
		for _, v in ipairs(itemsOf(ctrl)) do
			if tostring(v) == tostring(text) then
				set(v)
				return true
			end
		end
		return false
	end
	function ctrl:ChangeItems(newList)
		ctrl.Items = newList
		if ctrl.Value ~= nil then
			local found = false
			for _, v in ipairs(itemsOf(ctrl)) do
				if tostring(v) == tostring(ctrl.Value) then found = true break end
			end
			if not found then
				ctrl.Value = nil
				Adapter.choiceText(button, nil)
			end
		end
	end
	ctrl._set = function(v) return ctrl:Select(v) end

	Adapter.choiceText(button, nil)
	local saved = Config.Get(ctrl.Id, nil)
	if saved ~= nil then
		for _, v in ipairs(itemsOf(ctrl)) do
			if tostring(v) == tostring(saved) then
				set(v, true)
				deferFire(ctrl, v)
				break
			end
		end
	end
	ctrl:_track(button.MouseButton1Click:Connect(function()
		openDropdown(button, function() return itemsOf(ctrl) end, function(v) set(v) end)
	end))
	return ctrl
end

-- PlayerDropdown (name, callback)  -> el callback recibe el Player ---------------------------------------
function Sec:AddPlayerDropdown(name, callback)
	local ctrl = self:_new("PlayerDropdown", name)
	ctrl.Callback = callback
	local frame = clone("_Dropdown", ctrl)
	ctrl:_label(frame.TextLabel) -- [QBH v3]
	local button = frame.Frame
	Adapter.choiceText(button, nil)

	local function names()
		local out = {}
		for _, p in ipairs(Players:GetPlayers()) do table.insert(out, p.Name) end
		table.sort(out)
		return out
	end
	local function set(plrName, silent)
		ctrl.Value = plrName
		Adapter.choiceText(button, plrName) -- [QBH v3]
		local plr = plrName and Players:FindFirstChild(plrName)
		if plr and not silent then fire(ctrl, plr) end
	end
	function ctrl:Select(plrName)
		if Players:FindFirstChild(tostring(plrName)) then set(tostring(plrName)) return true end
		return false
	end
	ctrl._set = function(v)
		if typeof(v) == "Instance" then v = v.Name end
		return ctrl:Select(v)
	end
	function ctrl:GetValue() return ctrl.Value and Players:FindFirstChild(ctrl.Value) or nil end
	ctrl:_track(Players.PlayerRemoving:Connect(function(p)
		if ctrl.Value == p.Name then set(nil, true) end
	end))
	ctrl:_track(button.MouseButton1Click:Connect(function()
		openDropdown(button, names, function(v) set(v) end)
	end))
	return ctrl
end

-- TextBox (name, callback)  -> el callback recibe el texto (boton "OK" o Enter) ---------------------------------
function Sec:AddTextBox(name, callback)
	local ctrl = self:_new("TextBox", name)
	ctrl.Callback = callback
	local frame = clone("_TextBoxPlaceholder", ctrl)
	local box, ok = frame.TextBox, frame.TextButton
	ctrl:_label(box, "PlaceholderText") -- [QBH v3] el nombre traducido es el texto de ayuda
	QBH.I18n.Bind(ok, "Text", "UI.Common.Ok", nil, "OK")
	box.TextColor3 = QBH.Palette.Text
	ok.TextColor3 = QBH.Palette.Text
	box.BackgroundColor3 = colors().primaryColor
	ok.BackgroundColor3 = colors().primaryColor
	tag(box, "primaryColor")
	tag(ok, "primaryColor")
	ctrl.TextBox = box

	local saved = Config.Get(ctrl.Id, "")
	ctrl.Value = type(saved) == "string" and saved or ""
	box.Text = ctrl.Value

	local function submit()
		ctrl.Value = box.Text
		Config.Set(ctrl.Id, ctrl.Value)
		fire(ctrl, ctrl.Value)
	end
	ctrl._set = function(text, silent)
		box.Text = tostring(text)
		ctrl.Value = box.Text
		Config.Set(ctrl.Id, ctrl.Value)
		if not silent then fire(ctrl, ctrl.Value) end
	end
	ctrl:_track(ok.MouseButton1Click:Connect(submit))
	ctrl:_track(box.FocusLost:Connect(function(enter) if enter then submit() end end))
	return ctrl
end

-- Button (name, callback)  -> mantener pulsado crea un boton flotante ---------------------------------------
function Sec:AddButton(name, callback)
	local ctrl = self:_new("Button", name)
	ctrl.Callback = callback
	local button = mk("TextButton", {
		Text = ctrl.Name, TextScaled = true, TextColor3 = QBH.Palette.Text, Font = Enum.Font.GothamBold,
		Size = UDim2.new(1, 0, 0, 25), BackgroundColor3 = colors().primaryColor, BorderSizePixel = 0
	}, ctrl.Holder)
	mk("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5)}, button)
	corner(button, 8)
	tag(button, "primaryColor")
	ctrl.Button = button
	ctrl.Value = ctrl.Name
	ctrl:_label(button) -- [QBH v3]
	Adapter.RegisterButton(button) -- [QBH v3] estilo de botones (Apariencia)
	ctrl._set = function(text)
		ctrl.Value = tostring(text)
		Adapter.unbindText(button)
		button.Text = QBH.I18n.Tr(ctrl.Value, ctrl.Tab.OwnerId)
	end
	ctrl._call = function() fire(ctrl) end
	ctrl:_track(button.MouseButton1Click:Connect(function() fire(ctrl) end))
	makeFloatable(ctrl, button, function() fire(ctrl) end)
	return ctrl
end

-- Keybind (name, default_key, callback) --------------------------------------------------------------------
-- [QBH v3] La captura usa QBH.Shortcuts.Capture: no bloquea, Escape cancela (conserva la tecla), Backspace quita la tecla,
-- caduca a los 10 s y, mientras captura, ni los atajos del hub ni los demas Keybind se disparan. Si la tecla elegida ya
-- la usa un atajo del hub (por ejemplo RightShift) se avisa y no se asigna.
function Sec:AddKeybind(name, default_key, callback)
	local ctrl = self:_new("Keybind", name)
	ctrl.Callback = callback
	local frame = clone("_Dropdown", ctrl)
	ctrl:_label(frame.TextLabel)
	local button = frame.Frame

	local function parse(k)
		if typeof(k) == "EnumItem" then return k end
		if type(k) == "string" then
			local ok, kc = pcall(function() return Enum.KeyCode[k] end)
			if ok then return kc end
		end
		return nil
	end
	local capturing = false
	local cancelCapture = nil
	local function set(key, noSave)
		ctrl.Key = key
		ctrl.Value = key and key.Name or nil
		Adapter.choiceText(button, key and key.Name or nil, "UI.Common.None", "None")
		if not noSave then Config.Set(ctrl.Id, key or "None") end
	end

	local default = parse(default_key)
	Config.RegisterDefault(ctrl.Id, default or "None")
	local saved = Config.Get(ctrl.Id, default or "None")
	local initial = default
	if typeof(saved) == "EnumItem" then
		initial = saved
	elseif saved == "None" then
		initial = nil -- el usuario quito la tecla
	end
	set(initial, true)

	ctrl._set = function(v) set(parse(v)) end
	ctrl._call = function() fire(ctrl) end
	ctrl:_track(button.MouseButton1Click:Connect(function()
		if capturing then return end
		capturing = true
		Adapter.choiceText(button, "...")
		cancelCapture = QBH.Shortcuts.Capture(function(combo)
			capturing = false
			cancelCapture = nil
			if not ctrl.Alive then return end
			if not combo then -- Escape o tiempo agotado: se conserva la tecla actual
				set(ctrl.Key, true)
			elseif combo.Key == "Backspace" then
				set(nil)
			else
				local key = parse(combo.Key)
				local taken = key and QBH.Shortcuts.FindConflict({Key = combo.Key})
				if taken then
					local action = QBH.Actions.Get(taken)
					FUNCTIONS.notification(QBH.I18n.T("UI.Keybind.InUse", nil, combo.Key, QBH.I18n.Tr(action and action.Name or taken)))
					set(ctrl.Key, true)
				elseif key then
					set(key)
				else
					set(ctrl.Key, true)
				end
			end
		end, 10)
	end))
	-- si el control se destruye a mitad de captura, se cancela (el truco {Disconnect} es el mismo que usa bindDrag)
	table.insert(ctrl.Conns, {Disconnect = function()
		if cancelCapture then cancelCapture("cancelled") end
	end})
	ctrl.IsCapturing = function() return capturing end
	Adapter.Keybinds[ctrl] = true
	Adapter.ensureKeybindInput()
	return ctrl
end

-- Extensiones propias de QueenBee H -----------------------------------------------------------------------
-- AddDivider(text?)
function Sec:AddDivider(text)
	local ctrl = self:_new("Divider", text or "")
	local box = mk("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}, ctrl.Holder)
	mk("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, box)
	mk("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4)}, box)
	local label
	if text and tostring(text) ~= "" then
		label = mk("TextLabel", {
			LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 14), Text = tostring(text),
			Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = QBH.Palette.TextDim, TextXAlignment = Enum.TextXAlignment.Left
		}, box)
		ctrl:_label(label) -- [QBH v3]
	end
	mk("Frame", {LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = QBH.Palette.Gold, BackgroundTransparency = 0.75, BorderSizePixel = 0}, box)
	ctrl._set = function(t)
		if label then
			Adapter.unbindText(label)
			label.Text = QBH.I18n.Tr(tostring(t), ctrl.Tab.OwnerId)
		end
	end
	return ctrl
end

-- AddProgressBar(name, default, max)
function Sec:AddProgressBar(name, default, max)
	local ctrl = self:_new("ProgressBar", name)
	max = tonumber(max) or 100
	if max <= 0 then max = 100 end
	local box = mk("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34)}, ctrl.Holder)
	local label = mk("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.new(0.7, 0, 0, 16), Text = ctrl.Name, Font = Enum.Font.Montserrat,
		TextSize = 13, TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Left
	}, box)
	ctrl:_label(label) -- [QBH v3]
	local pct = mk("TextLabel", {
		BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0.3, 0, 0, 16),
		Text = "0%", Font = Enum.Font.Montserrat, TextSize = 12, TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Right
	}, box)
	local trackBar = mk("Frame", {Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = colors().primaryColor, BorderSizePixel = 0}, box)
	corner(trackBar, 4)
	tag(trackBar, "primaryColor")
	local fill = mk("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = colors().accentColor, BorderSizePixel = 0}, trackBar)
	corner(fill, 4)
	tag(fill, "accentColor")
	local function render(v)
		local frac = clampNum(v / max, 0, 1)
		QBH.Perf.Tween(fill, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.fromScale(frac, 1)}, "effects")
		pct.Text = tostring(math.round(frac * 100)) .. "%"
	end
	ctrl.Value = clampNum(tonumber(default) or 0, 0, max)
	render(ctrl.Value)
	ctrl.Label = label
	ctrl._set = function(v)
		ctrl.Value = clampNum(tonumber(v) or 0, 0, max)
		render(ctrl.Value)
	end
	return ctrl
end

-- AddImage(image, height)  [image: rbxassetid://, id numerico o URL de imagen de Roblox]
function Sec:AddImage(image, height)
	local ctrl = self:_new("Image", tostring(image))
	local img = mk("ImageLabel", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, tonumber(height) or 100), ScaleType = Enum.ScaleType.Fit
	}, ctrl.Holder)
	local function norm(v)
		if tonumber(v) then return "rbxassetid://" .. tonumber(v) end
		return tostring(v)
	end
	img.Image = norm(image)
	ctrl.Value = img.Image
	ctrl._set = function(v)
		img.Image = norm(v)
		ctrl.Value = img.Image
	end
	return ctrl
end

-- AddStatus(name, text, kind)  kind: "ok" | "warn" | "error" | "info"
local statusColors = {
	ok = QBH.Palette.Ok, warn = QBH.Palette.Gold,
	error = QBH.Palette.Danger, info = Color3.fromRGB(110, 165, 255),
}
function Sec:AddStatus(name, text, kind)
	local ctrl = self:_new("Status", name)
	local box = mk("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22)}, ctrl.Holder)
	local dot = mk("Frame", {
		AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = statusColors[kind] or Color3.fromRGB(140, 140, 140), BorderSizePixel = 0
	}, box)
	corner(dot, 4)
	local nameLabel = mk("TextLabel", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 0), Size = UDim2.new(0.5, -16, 1, 0), Text = ctrl.Name,
		Font = Enum.Font.Montserrat, TextSize = 13, TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Left
	}, box)
	ctrl:_label(nameLabel) -- [QBH v3]
	local value = mk("TextLabel", {
		BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0.5, 0, 1, 0),
		Text = tostring(text or ""), Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Right
	}, box)
	-- el estado inicial se traduce y sigue al idioma; los cambios posteriores (_set) son texto dinamico
	if text and tostring(text) ~= "" then Adapter.bindText(value, text, ctrl.Tab.OwnerId) end
	ctrl.Value = tostring(text or "")
	ctrl._set = function(t, k)
		ctrl.Value = tostring(t)
		Adapter.unbindText(value)
		value.Text = QBH.I18n.Tr(ctrl.Value, ctrl.Tab.OwnerId)
		if k ~= nil then dot.BackgroundColor3 = statusColors[k] or Color3.fromRGB(140, 140, 140) end
	end
	return ctrl
end

-- AddFolder(name, start_open) -> grupo plegable con los mismos metodos Add* ---------------------------------
function Sec:AddFolder(name, start_open)
	local ctrl = self:_new("Folder", name)
	local box = mk("Frame", {
		BackgroundColor3 = colors().primaryColor, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y
	}, ctrl.Holder)
	corner(box, 8)
	tag(box, "primaryColor")
	mk("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, box)
	mk("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}, box)
	local OPEN, CLOSED = "\u{25BE}  ", "\u{25B8}  "
	local header = mk("TextButton", {
		LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24), Font = Enum.Font.GothamBold, TextSize = 13,
		TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Left, Text = ""
	}, box)
	local content = mk("Frame", {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}, box)
	mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, content)

	local open = start_open ~= false
	local function render()
		-- [QBH v3] el nombre del folder se traduce (la flecha no forma parte del texto traducible)
		header.Text = (open and OPEN or CLOSED) .. QBH.I18n.Tr(ctrl.Name, ctrl.Tab.OwnerId)
		content.Visible = open
	end
	render()
	local stopLang = QBH.I18n.OnChanged(render) -- se actualiza al cambiar de idioma
	table.insert(ctrl.Conns, {Disconnect = stopLang})
	ctrl:_track(header.MouseButton1Click:Connect(function()
		open = not open
		render()
	end))
	ctrl.Value = open
	ctrl._set = function(v)
		open = v and true or false
		ctrl.Value = open
		render()
	end

	local folder = setmetatable({
		Tab = self.Tab, Title = self.Title, IdPath = self.IdPath .. "/" .. ctrl.Name, Content = content,
		Controls = {}, Counts = {}, Alive = true, Control = ctrl,
	}, Sec)
	ctrl.Folder = folder
	return folder
end

-- Metodos de la seccion (y del folder) ---------------------------------------------------------------------
function Sec:SetVisible(on)
	if self.Control then self.Control:SetVisible(on) elseif self.Frame then self.Frame.Visible = on and true or false end
end

function Sec:GetControls() return self.Controls end

function Sec:Destroy()
	if not self.Alive then return end
	self.Alive = false
	for i = #self.Controls, 1, -1 do self.Controls[i]:Destroy() end
	if self.Control then
		self.Control:Destroy()
	else
		local list = self.Tab.Sections
		local i = table.find(list, self)
		if i then table.remove(list, i) end
		if self.Frame then self.Frame:Destroy() end
	end
end

-- ============================================================================
-- [QBH v2] PARTE 7: Pestanas (Tab) + API publica + Barra de pestanas + Module Manager + GitHub Manager (nucleo)
-- (original: refreshlist 2646-2723 -> lista de pestanas; refresharea 2724-2727 ya no hace falta)
-- v2: barra inferior horizontal con indicador dorado, botones incrementales (no se reconstruye toda la barra),
--     cache de iconos en memoria y en disco (Cache/), rutas desde Storage.Paths, escaneo de modulos locales incremental,
--     las conexiones de un modulo se sueltan por grupo al descargarlo y los OnUnload se ejecutan al destruir el hub.
-- v3: titulos de seccion y de pestana traducibles (el nombre original sigue siendo el id), transicion de pestanas con la
--     categoria "tabs" de Apariencia y las traducciones de un modulo se resuelven por su OwnerId.
-- ============================================================================
-- El modulo "dueno" de una pestana se resuelve por hilo (sobrevive a task.wait) y, si no, por RunAs.
Adapter.OwnerByThread = setmetatable({}, {__mode = "k"})
-- Tabs -------------------------------------------------------------------------------------------------
local Tab = {}
Tab.__index = Tab
function Adapter.OnChanged(fn) table.insert(Adapter.Listeners, fn) end
function Adapter.fire(event, tab)
	for _, fn in ipairs(Adapter.Listeners) do QBH.Safe("Adapter listener", fn, event, tab) end
end
-- [QBH v4.0.1] Reajuste de textos. Los textos con tamano automatico (descripciones, parrafos) se miden con el ancho que tenga el
-- contenedor en ese momento. Si la ventana cambia de tamano de golpe (minimizar / expandir o ocultar / mostrar con las animaciones
-- apagadas) algunos quedan medidos con un ancho viejo y se ven en una columna estrecha, partidos en trozos de 4-5 letras. El reajuste
-- NO colapsa nada (no parpadea): (1) obliga a cada texto visible a medirse de nuevo (TextWrapped apagado y encendido en el mismo frame),
-- (2) encoge 2 px un frame cada ScrollingFrame visible para que el cambio de ancho llegue a todo lo que lleva dentro y (3) si aun asi
-- queda algun texto estrecho dentro de una caja ancha, le fija la altura calculada con TextService (ultimo recurso). Debe llamarse desde un hilo.
function Adapter.IsParagraphLabel(ch)
	return ch:IsA("TextLabel") and ch.TextWrapped and not ch.TextScaled and ch.AutomaticSize ~= Enum.AutomaticSize.None
end
function Adapter.Relayout(root)
	if Adapter.Relaying or typeof(root) ~= "Instance" or not root.Parent then return end
	Adapter.Relaying = true
	local labels, pages = {}, {}
	if root:IsA("ScrollingFrame") then pages[1] = root end -- [QBH v4.0.2] la propia pagina de la pestana tambien se reajusta (al cambiar de modulo)
	local function walk(obj)
		for _, ch in ipairs(obj:GetChildren()) do
			if ch:IsA("GuiObject") and ch.Visible then
				-- [QBH v4.0.2] solo textos de parrafo (tamano automatico); las etiquetas de toggles y sliders (TextScaled) no se tocan
				if Adapter.IsParagraphLabel(ch) then labels[#labels + 1] = ch end
				if ch:IsA("ScrollingFrame") then pages[#pages + 1] = ch end
				walk(ch)
			end
		end
	end
	pcall(walk, root)
	for _, l in ipairs(labels) do pcall(function() l.TextWrapped = false; l.TextWrapped = true end) end
	local saved = {}
	for _, pg in ipairs(pages) do
		saved[#saved + 1] = {pg, pg.Size}
		pcall(function() pg.Size = pg.Size - UDim2.fromOffset(2, 0) end)
	end
	RunService.Heartbeat:Wait()
	for _, e in ipairs(saved) do pcall(function() if e[1].Parent then e[1].Size = e[2] end end) end
	RunService.Heartbeat:Wait()
	Adapter.Relaying = false
	if Adapter.HasStaleText(root) then
		Log.warn("Text layout still narrow after relayout (" .. tostring(Adapter.LastStale) .. "); fixing the heights by hand")
		Adapter.FixStale(root)
	end
end
-- Detecta textos medidos con un ancho viejo: un TextLabel que deberia ocupar todo el ancho de su contenedor (Size.X = 100 %) pero mide
-- menos de la mitad. Asi la red de seguridad solo actua cuando de verdad hay un texto roto.
function Adapter.HasStaleText(root)
	local found = false
	local function walk(obj)
		for _, ch in ipairs(obj:GetChildren()) do
			if found then return end
			if ch:IsA("GuiObject") and ch.Visible then
				if Adapter.IsParagraphLabel(ch) and ch.Size.X.Scale >= 0.99 then
					local parent = ch.Parent
					if parent and parent:IsA("GuiObject") and parent.AbsoluteSize.X > 160 and ch.AbsoluteSize.X * 2 < parent.AbsoluteSize.X then
						found = true
						Adapter.LastStale = string.format("%s/%s label %dpx, container %dpx, text '%s'", parent.Name, ch.Name,
							ch.AbsoluteSize.X, parent.AbsoluteSize.X, string.sub(ch.Text, 1, 24))
						return
					end
				end
				walk(ch)
			end
		end
	end
	pcall(walk, root)
	return found
end
-- Ultimo recurso: a los textos que siguen estrechos dentro de una caja ancha se les fija un ancho del 100 % y la altura calculada con
-- TextService (con el ancho real de la caja). Si el texto cambia despues, el tamano automatico se vuelve a activar solo.
function Adapter.FixStale(root)
	local TextService = game:GetService("TextService")
	local uiScale = Adapter.UiScaleObj and Adapter.UiScaleObj.Scale or 1
	if uiScale < 0.2 then return end
	local list = {}
	local function walk(obj)
		for _, ch in ipairs(obj:GetChildren()) do
			if ch:IsA("GuiObject") and ch.Visible then
				if Adapter.IsParagraphLabel(ch) and ch.Size.X.Scale >= 0.99 then
					local parent = ch.Parent
					if parent and parent:IsA("GuiObject") and parent.AbsoluteSize.X > 160 and ch.AbsoluteSize.X * 2 < parent.AbsoluteSize.X then
						list[#list + 1] = ch
					end
				end
				walk(ch)
			end
		end
	end
	pcall(walk, root)
	for _, ch in ipairs(list) do
		pcall(function()
			local parent = ch.Parent
			local pad = parent:FindFirstChildOfClass("UIPadding")
			local width = parent.AbsoluteSize.X / uiScale - (pad and (pad.PaddingLeft.Offset + pad.PaddingRight.Offset) or 0)
			if width < 40 then return end
			local params = Instance.new("GetTextBoundsParams")
			params.Text = ch.Text
			params.Font = ch.FontFace
			params.Size = ch.TextSize
			params.Width = width
			pcall(function() params.RichText = ch.RichText end)
			local bounds = TextService:GetTextBoundsAsync(params)
			local autoSize, baseSize = ch.AutomaticSize, ch.Size
			ch.AutomaticSize = Enum.AutomaticSize.None
			ch.Size = UDim2.new(1, 0, 0, math.ceil(bounds.Y))
			local conn
			conn = ch:GetPropertyChangedSignal("Text"):Connect(function() -- si el texto cambia, vuelve el tamano automatico
				conn:Disconnect()
				if ch.Parent then
					ch.AutomaticSize = autoSize
					ch.Size = baseSize
				end
			end)
		end)
	end
end
function Adapter.RelayoutIfStale(root)
	if typeof(root) == "Instance" and Adapter.HasStaleText(root) then
		Log.warn("Narrow text detected (" .. tostring(Adapter.LastStale) .. "); relayout")
		Adapter.Relayout(root)
	end
end
-- [QBH v4.0.3] Texto estrecho al cambiar de modulo: en vez de suponer, se MIDE (TextBounds frente al ancho de su caja) y se repara por
-- pasos. Las ultimas mediciones salen en el Centro de diagnostico (comprobacion "Text layout").
QBH.TextLayout = {History = {}}
function Adapter.IsBrokenText(l)
	local box, parent = l.AbsoluteSize, l.Parent
	if parent and parent:IsA("GuiObject") and parent.AbsoluteSize.X > 160 and box.X * 2 < parent.AbsoluteSize.X then return true end
	-- la caja es ancha pero el texto se parte en una columna: varias lineas que no llegan ni al 40 % del ancho
	return box.X > 160 and l.TextBounds.Y > l.TextSize * 3 and l.TextBounds.X < box.X * 0.4
end
function Adapter.ProbeText(page)
	local total, broken, worst, ratio = 0, {}, nil, math.huge
	for _, d in ipairs(page:GetDescendants()) do
		if Adapter.IsParagraphLabel(d) and d.Visible and d.Text ~= "" then
			total += 1
			if Adapter.IsBrokenText(d) then broken[#broken + 1] = d end
			local r = d.TextBounds.X / math.max(1, d.AbsoluteSize.X)
			if d.TextBounds.Y > d.TextSize * 1.5 and r < ratio then worst, ratio = d, r end
		end
	end
	worst = broken[1] or worst
	local sample = "single lines only"
	if worst then
		local parent = worst.Parent
		sample = string.format("box %d, text %dx%d, container %d, page %d, '%s'", math.floor(worst.AbsoluteSize.X),
			math.floor(worst.TextBounds.X), math.floor(worst.TextBounds.Y),
			math.floor(parent and parent:IsA("GuiObject") and parent.AbsoluteSize.X or 0), math.floor(page.AbsoluteSize.X),
			string.sub(worst.Text, 1, 20))
	end
	return broken, total, sample
end
function Adapter.RepairText(tab)
	local page = tab.Page
	local function current() return tab.Alive and page.Parent ~= nil and page.Visible and Adapter.Selected == tab end
	local function frames(n)
		for _ = 1, n do RunService.RenderStepped:Wait() end
		return current()
	end
	if not frames(2) then return end
	-- paso 1 (siempre): un cambio real de ancho de la pagina durante un frame
	page.Size = UDim2.new(1, -40, 1, 0)
	RunService.RenderStepped:Wait()
	page.Size = UDim2.fromScale(1, 1)
	task.wait(0.55) -- fin del deslizamiento de la pagina (0.45 s)
	if not current() then return end
	local broken, total, sample = Adapter.ProbeText(page)
	if total == 0 then return end
	local count, result = #broken, "ok"
	if count > 0 then
		-- paso 2: ocultar la pagina un frame y estrechar a la mitad los textos rotos (imita cerrar y abrir el Hub)
		local saved = {}
		page.Visible = false
		for _, l in ipairs(broken) do
			saved[#saved + 1] = {l, l.Size}
			l.Size = l.Size - UDim2.fromScale(0.5, 0)
		end
		RunService.RenderStepped:Wait()
		page.Visible = Adapter.Selected == tab
		for _, e in ipairs(saved) do e[1].Size = e[2] end
		if not frames(3) then return end
		broken = Adapter.ProbeText(page)
		result = "fixed at step 2"
		if #broken > 0 then
			-- paso 3: volver a montar SOLO los textos que sigan rotos (la interfaz los calcula desde cero)
			for _, l in ipairs(broken) do
				local parent = l.Parent
				if parent then
					l.Parent = nil
					l.Parent = parent
				end
			end
			if not frames(3) then return end
			broken = Adapter.ProbeText(page)
			result = #broken > 0 and "STILL BROKEN" or "fixed at step 3"
		end
	end
	local history = QBH.TextLayout.History
	history[#history + 1] = {
		still = #broken > 0,
		text = string.format("%s: %d texts, %d broken, %s (%s)", tostring(tab.Name), total, count, result, sample),
	}
	if #history > 6 then table.remove(history, 1) end
	if count > 0 then Log.warn("Text layout: " .. history[#history].text) end
end
function Adapter.SelectTab(tab)
	closePopup()
	Adapter.Selected = tab
	AREA.Visible = (tab == nil)
	for _, t in ipairs(Adapter.Tabs) do
		if t ~= tab then t.Page.Visible = false end
	end
	if tab then
		tab.Page.CanvasPosition = Vector2.zero
		tab.Page.Position = UDim2.fromScale(0.58, 0.5)
		tab.Page.Visible = true
		-- [QBH v4.0.2] al mostrar la pagina los parrafos se miden de nuevo con el ancho actual (sin esperar; solo textos de parrafo)
		for _, d in ipairs(tab.Page:GetDescendants()) do
			if Adapter.IsParagraphLabel(d) then pcall(function() d.TextWrapped = false; d.TextWrapped = true end) end
		end
		QBH.Perf.Tween(tab.Page, TweenInfo.new(0.45, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {Position = UDim2.fromScale(0.5, 0.5)}, "tabs")
	end
	Adapter.fire("selected", tab)
	if QBH.Assistant then QBH.Assistant.OnTabSwitch() end -- [QBH v3.1]
	if tab then -- [QBH v4.0.1] red de seguridad: si algun texto quedo medido con un ancho viejo, se vuelve a medir
		task.spawn(QBH.Safe, "text layout repair", Adapter.RepairText, tab) -- [QBH v4.0.3]
	end
end
function Tab:AddSection(title, subtitle)
	title = tostring(title or "Section")
	local frame = mk("Frame", {
		Name = title, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = #self.Sections + 1
	}, self.Page)
	mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, frame)

	local header = mk("Frame", {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}, frame)
	mk("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}, header)
	local titleLabel = mk("TextLabel", {
		LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 18), AutomaticSize = Enum.AutomaticSize.Y,
		Text = title, TextWrapped = true, RichText = true, Font = Enum.Font.GothamBold, TextSize = 16,
		TextColor3 = QBH.Palette.Text, TextXAlignment = Enum.TextXAlignment.Left
	}, header)
	Adapter.bindText(titleLabel, title, self.OwnerId) -- [QBH v3]
	if subtitle and tostring(subtitle) ~= "" then
		local subLabel = mk("TextLabel", {
			LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 14), AutomaticSize = Enum.AutomaticSize.Y,
			Text = tostring(subtitle), TextWrapped = true, RichText = true, Font = Enum.Font.Gotham, TextSize = 12,
			TextColor3 = QBH.Palette.TextDim, TextXAlignment = Enum.TextXAlignment.Left
		}, header)
		Adapter.bindText(subLabel, subtitle, self.OwnerId) -- [QBH v3]
	end
	local line = mk("Frame", {LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = colors().accentColor, BorderSizePixel = 0}, header)
	corner(line, 1)
	tag(line, "accentColor")

	local content = mk("Frame", {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}, frame)
	mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, content)

	local sec = setmetatable({
		Tab = self, Title = title, IdPath = title, Frame = frame, Content = content,
		Controls = {}, Counts = {}, Alive = true,
	}, Sec)
	table.insert(self.Sections, sec)
	Theme.register(frame)
	return sec
end
function Tab:Select() Adapter.SelectTab(self) end
function Tab:SetVisible(on)
	self.Hidden = not on
	Adapter.fire("changed", self)
end

function Tab:Destroy()
	if not self.Alive then return end
	self.Alive = false
	for i = #self.Sections, 1, -1 do self.Sections[i]:Destroy() end
	local i = table.find(Adapter.Tabs, self)
	if i then table.remove(Adapter.Tabs, i) end
	if Adapter.ByName[self.Name] == self then Adapter.ByName[self.Name] = nil end
	if Adapter.Selected == self then Adapter.SelectTab(nil) end
	self.Page:Destroy()
	Adapter.fire("removed", self)
end

-- shared.CreateTab(name, icon_path) ------------------------------------------------------------------------
-- Mismo modulo + mismo nombre = se reemplaza la pestana (re-ejecutar un plugin no duplica nada).
-- Otro modulo con el mismo nombre = se le agrega un sufijo " (2)", " (3)"...
function API.CreateTab(name, icon)
	name = tostring(name or "Module")
	local owner = Adapter.OwnerByThread[coroutine.running()] or Adapter.CurrentModuleId
	local existing = Adapter.ByName[name]
	if existing then
		if existing.OwnerId == owner then
			Log.info("Tab '" .. name .. "' replaced (module re-executed)")
			existing:Destroy()
		else
			local n = 2
			while Adapter.ByName[name .. " (" .. n .. ")"] do n += 1 end
			Log.warn("Duplicate tab name '" .. name .. "' from another module; using '" .. name .. " (" .. n .. ")'")
			name = name .. " (" .. n .. ")"
		end
	end

	local page = mk("ScrollingFrame", {
		Name = "Page_" .. name, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 0, AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, BorderSizePixel = 0,
		Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Selectable = false, Visible = false, Active = true
	}, AREACONTAINER)
	mk("UIListLayout", {Padding = UDim.new(0, 14), FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center}, page)
	mk("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 10)}, page)

	local tab = setmetatable({
		Name = name, Icon = icon, OwnerId = owner, Page = page, Sections = {}, Alive = true, Hidden = false,
		Id = Config.MakeId(owner, name),
	}, Tab)
	table.insert(Adapter.Tabs, tab)
	Adapter.ByName[name] = tab
	Adapter.fire("added", tab)
	return tab
end

function API.GetTab(name) return Adapter.ByName[tostring(name)] end
function API.GetTabs() return table.clone(Adapter.Tabs) end

-- shared.Notify(text, duration)  (3.er y 4.º argumento opcionales: color e icono)
-- [QBH v3] El texto se traduce con las traducciones del modulo que llama.
function API.Notify(text, duration, color, icon)
	local owner = Adapter.OwnerByThread[coroutine.running()] or Adapter.CurrentModuleId
	FUNCTIONS.notification(QBH.I18n.Tr(tostring(text), owner), color, icon, duration)
end

-- Ejecuta fn atribuyendo las pestanas creadas a un modulo (lo usa el Module Manager)
function Adapter.RunAs(moduleId, fn, ...)
	local prev = Adapter.CurrentModuleId
	Adapter.CurrentModuleId = tostring(moduleId)
	local res = table.pack(pcall(fn, ...))
	Adapter.CurrentModuleId = prev
	return table.unpack(res, 1, res.n)
end

function Adapter.DestroyByOwner(moduleId)
	for i = #Adapter.Tabs, 1, -1 do
		local t = Adapter.Tabs[i]
		if t.OwnerId == tostring(moduleId) then t:Destroy() end
	end
end

-- Publicacion de la API. NO se exponen datos de cuenta/hardware de ODH (premium, discord, hwid...).
function Adapter.Publish()
	shared.CreateTab = API.CreateTab
	shared.Notify = API.Notify
	if QBH.Env.odh_shared_plugins == nil or (type(QBH.Env.odh_shared_plugins) == "table" and rawget(QBH.Env.odh_shared_plugins, "__qbh")) then
		QBH.Env.odh_shared_plugins = API -- alias: los plugins escritos para ODH (local shared = odh_shared_plugins) funcionan igual
	end
	QBH.Env.QueenBeeH_API = API
end

function Adapter.Unpublish()
	if shared.CreateTab == API.CreateTab then shared.CreateTab = nil end
	if shared.Notify == API.Notify then shared.Notify = nil end
	if QBH.Env.odh_shared_plugins == API then QBH.Env.odh_shared_plugins = nil end
	if QBH.Env.QueenBeeH_API == API then QBH.Env.QueenBeeH_API = nil end
end

local destroyUi = QBH.Destroy
function QBH.Destroy()
	pcall(Adapter.Unpublish)
	-- v2: los modulos cargados reciben su OnUnload antes de liberar el hub (detienen bucles y conexiones propias)
	local mm = QBH.ModuleManager
	if mm then
		local hooks = mm.Hooks
		mm.Hooks = {}
		for id, list in pairs(hooks) do
			for _, hook in ipairs(list) do task.spawn(QBH.Safe, "OnUnload " .. tostring(id), hook) end
		end
	end
	pcall(table.clear, Adapter.OwnerByThread)
	destroyUi()
end

-- HTTP (GET) con mensajes de error claros. Devuelve: ok, cuerpo | mensaje, codigo ----------------------------
function QBH.HttpGet(url, headers)
	local req = QBH.Capabilities.Http
	if not req then return false, "HTTP requests are unavailable in this executor (request/http_request missing)", 0 end
	local ok, res = pcall(req, {Url = url, Method = "GET", Headers = headers or {["User-Agent"] = "QueenBeeH/" .. QBH.Version}})
	if not ok or type(res) ~= "table" then return false, "Connection error: " .. tostring(res), 0 end
	local code = tonumber(res.StatusCode or res.status_code) or 0
	if code >= 200 and code < 300 then return true, res.Body or "", code end
	return false, res.Body or res.StatusMessage or "", code
end

QBH.I18n.Add("en", {
	["UI.Common.Ok"] = "OK",
	["UI.Keybind.InUse"] = "Key %s is already used by the hub shortcut \"%s\".",
})
QBH.I18n.Add("es", {
	["UI.Common.Ok"] = "Aceptar",
	["UI.Keybind.InUse"] = "La tecla %s ya la usa el atajo del hub \"%s\".",
})
-- Barra de pestanas inferior (equivale al refreshlist original) ---------------------------------------------------------
-- v2:
--  * horizontal dentro de _ScrollingFrame1 (la barra fija de abajo): pestana activa en dorado y el indicador _NavIndicator debajo;
--  * incremental: solo se crean botones para las pestanas nuevas y solo se destruyen los de las retiradas
--    (antes cada cambio destruia y reconstruia TODOS los botones);
--  * iconos con cache en memoria (Perf.IconGet/IconSet) y en disco (Storage.Paths.Cache), una sola descarga por icono;
--  * el indicador se anima con Perf.Tween: con el panel cerrado se coloca al instante y no consume nada.
-- v3: el rotulo del boton se traduce (tab.TitleId = ID de traduccion opcional; si no, tab.Name) y se recoloca el indicador al
--     cambiar de idioma; las transiciones usan las categorias "tabs" y "buttons" de Apariencia.
do
	local listScroll = Converted["_ScrollingFrame1"]
	local navBar = Converted["_List"]
	local indicator = Converted["_NavIndicator"]
	local template = Converted["_ListButton"]
	local padLeft = Converted["_UIPadding12"].PaddingLeft.Offset
	local buttons = {} -- [tab] = TextButton
	local lastBtn = nil
	local getAsset = (type(getcustomasset) == "function" and getcustomasset) or (type(getsynasset) == "function" and getsynasset) or nil
	local loadingIcons = {}

	-- Icono de pestana: rbxassetid, o ruta de GitHub estilo ODH ("/user/repo/refs/heads/main/icon" -> .png).
	-- Cache en memoria (incluye los fallos, para no repetir la descarga) y en disco.
	local function iconAsset(icon)
		if icon == nil then return nil end
		if type(icon) == "number" then return "rbxassetid://" .. icon end
		icon = tostring(icon)
		if icon:match("^rbxasset") then return icon end
		if icon:sub(1, 1) == "/" and getAsset and Storage.Available then
			local cached = QBH.Perf.IconGet(icon)
			if cached ~= nil then return cached or nil end
			if loadingIcons[icon] then
				-- otra pestana ya esta descargando este mismo icono: se espera su resultado
				while loadingIcons[icon] do task.wait(0.1) end
				cached = QBH.Perf.IconGet(icon)
				return cached or nil
			end
			loadingIcons[icon] = true
			local asset = nil
			local rel = Storage.Paths.Cache .. "/icon_" .. (icon:gsub("[^%w_%-]", "_")) .. ".png"
			if not Storage.FileExists(rel) then
				local ok, body = QBH.HttpGet("https://raw.githubusercontent.com" .. icon .. ".png")
				if ok and #body > 0 then Storage.Write(rel, body) end
			end
			if Storage.FileExists(rel) then
				local ok, a = pcall(getAsset, Storage.Path(rel))
				if ok then asset = a end
			end
			QBH.Perf.IconSet(icon, asset or false)
			loadingIcons[icon] = nil
			return asset
		end
		return nil
	end

	local function paint(btn, on, animate)
		local c = colors()
		local goal = {
			BackgroundColor3 = on and QBH.Palette.Gold or c.primaryColor,
			TextColor3 = on and QBH.Palette.Black or c.textColor,
		}
		if animate then
			QBH.Perf.Tween(btn, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), goal, "tabs")
		else
			for k, v in pairs(goal) do btn[k] = v end
		end
	end

	-- Hace visible el boton elegido dentro del scroll horizontal (cambio instantaneo, sin animacion)
	local function reveal(btn)
		local sx, sw = listScroll.AbsolutePosition.X, listScroll.AbsoluteSize.X
		local bx, bw = btn.AbsolutePosition.X, btn.AbsoluteSize.X
		local cx = listScroll.CanvasPosition.X
		if bx < sx then
			cx = cx - (sx - bx) - 8
		elseif bx + bw > sx + sw then
			cx = cx + (bx + bw - (sx + sw)) + 8
		else
			return
		end
		listScroll.CanvasPosition = Vector2.new(math.max(0, cx), 0)
	end

	-- Coloca el indicador dorado bajo la pestana activa (recortado a la parte visible del scroll)
	local function placeIndicator(animate)
		local tab = Adapter.Selected
		local btn = tab and buttons[tab]
		if not (btn and btn.Parent) then
			indicator.Visible = false
			return
		end
		local bw = btn.AbsoluteSize.X
		if bw <= 0 then return end -- el layout aun no calculo el boton; AbsoluteCanvasSize vuelve a llamar a esta funcion
		local sx, sw = listScroll.AbsolutePosition.X, listScroll.AbsoluteSize.X
		local left = math.max(btn.AbsolutePosition.X, sx)
		local right = math.min(btn.AbsolutePosition.X + bw, sx + sw)
		if right - left < 8 then
			indicator.Visible = false
			return
		end
		local inset = math.min(10, (right - left) * 0.2)
		local goalPos = UDim2.new(0, left + inset - (navBar.AbsolutePosition.X + padLeft), 1, 2)
		local goalSize = UDim2.fromOffset(right - left - inset * 2, 2)
		if animate and indicator.Visible then
			QBH.Perf.Tween(indicator, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = goalPos, Size = goalSize}, "tabs")
		else
			indicator.Position, indicator.Size = goalPos, goalSize
			indicator.Visible = true
		end
	end

	local function makeButton(tab, order)
		local btn = template:Clone()
		btn.Name = tab.Name
		btn.Text = tab.Name
		Adapter.bindText(btn, tab.TitleId or tab.Name, tab.OwnerId) -- [QBH v3] rotulo traducido (el nombre sigue siendo el id)
		btn.LayoutOrder = order
		btn.AnchorPoint = Vector2.zero
		btn.AutomaticSize = Enum.AutomaticSize.X
		btn.Size = UDim2.fromOffset(0, 34)
		btn.TextWrapped = false
		btn.TextSize = 13
		btn.Font = Enum.Font.GothamMedium
		local pad = mk("UIPadding", {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}, btn)
		btn.Visible = true
		btn.Parent = listScroll
		buttons[tab] = btn
		paint(btn, Adapter.Selected == tab, false)
		if Adapter.Selected == tab then lastBtn = btn end

		-- Las conexiones de un boton viven en el propio boton: se sueltan solas al destruirlo (no se registran aparte).
		btn.MouseButton1Click:Connect(function() Adapter.SelectTab(tab) end)
		btn.MouseButton1Down:Connect(function()
			QBH.Perf.Tween(btn, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0.35}, "buttons")
		end)
		local function release()
			QBH.Perf.Tween(btn, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}, "buttons")
		end
		btn.MouseButton1Up:Connect(release)
		btn.MouseLeave:Connect(release)

		if tab.Icon then
			task.spawn(function()
				local asset = iconAsset(tab.Icon)
				if asset and btn.Parent then
					mk("ImageLabel", {
						AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Size = UDim2.fromOffset(18, 18),
						BackgroundTransparency = 1, Image = asset
					}, btn)
					pad.PaddingLeft = UDim.new(0, 32)
				end
			end)
		end
	end

	-- Sincroniza los botones con la lista de pestanas: crea los que faltan, destruye los sobrantes y reordena.
	local function sync()
		local ordered = {}
		for _, t in ipairs(Adapter.Tabs) do if t.OwnerId == "QBH" and not t.Hidden then table.insert(ordered, t) end end
		for _, t in ipairs(Adapter.Tabs) do if t.OwnerId ~= "QBH" and not t.Hidden then table.insert(ordered, t) end end
		local wanted = {}
		for _, t in ipairs(ordered) do wanted[t] = true end
		for t, btn in pairs(table.clone(buttons)) do
			if not wanted[t] then
				if lastBtn == btn then lastBtn = nil end
				btn:Destroy()
				buttons[t] = nil
			end
		end
		for i, tab in ipairs(ordered) do
			local btn = buttons[tab]
			if btn then
				btn.LayoutOrder = i
			else
				QBH.Safe("list button " .. tab.Name, makeButton, tab, i)
			end
		end
		task.defer(placeIndicator, false)
	end

	local queued = false
	Adapter.OnChanged(function(event)
		if event == "selected" then
			local btn = Adapter.Selected and buttons[Adapter.Selected] or nil
			-- solo cambian dos botones (el anterior y el nuevo): no se anima la barra completa
			if lastBtn and lastBtn ~= btn and lastBtn.Parent then paint(lastBtn, false, true) end
			if btn then paint(btn, true, true) end
			lastBtn = btn
			task.defer(function()
				if btn and btn.Parent then reveal(btn) end
				placeIndicator(true)
			end)
		elseif not queued then
			queued = true
			task.defer(function()
				queued = false
				sync()
			end)
		end
	end)

	-- El indicador solo se recalcula con el panel abierto; al abrirse se coloca de golpe.
	QBH.Track(listScroll:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
		if QBH.Perf.UiActive then placeIndicator(false) end
	end))
	QBH.Track(listScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if QBH.Perf.UiActive then placeIndicator(false) end
	end))
	QBH.Perf.OnUiState(function(active)
		if active then task.defer(placeIndicator, false) end
	end)
	Theme.onChanged(function()
		task.defer(function()
			for t, b in pairs(buttons) do
				if b.Parent then paint(b, t == Adapter.Selected, false) end
			end
		end)
	end)
	-- [QBH v3] al cambiar de idioma el ancho de los botones cambia: se recoloca el indicador
	QBH.I18n.OnChanged(function()
		task.defer(function()
			local btn = Adapter.Selected and buttons[Adapter.Selected]
			if btn and btn.Parent then reveal(btn) end
			placeIndicator(false)
		end)
	end)
	sync()
end

-- ============================================================================
-- MODULE MANAGER: modulos Local (Modules/Local/*.lua), Imported (GitHub) y Built-in
-- Metadatos: Name, Author, Description, Enabled, ModuleId (unico), Dependencies (+ Version)
-- [QBH v3] Registro de fallos para el Centro de Diagnostico, traducciones aportadas por cada modulo
-- (API.RegisterTranslations), seccion "modules" de los perfiles y seccion de copias para los modulos locales.
-- (El bloque "do" de este Module Manager continua en la Parte 11 con el GitHub Manager.)
-- ============================================================================
do
	local MM = {Modules = {}, Listeners = {}, Hooks = {}, FileIndex = {}, FailLog = {}} -- FileIndex: [ruta] = {Hash, Id} (escaneo incremental)
	QBH.ModuleManager = MM
	local EnabledStore = Storage.KV(Storage.Paths.ModulesState)

	local function safeId(s) return (tostring(s):gsub("[^%w_%-%./@]", "_")) end
	MM.SafeId = safeId

	local function quickHash(s)
		local h = 5381
		for i = 1, #s do h = (h * 33 + s:byte(i)) % 4294967296 end
		return string.format("%08x:%d", h, #s)
	end
	MM.Hash = quickHash

	function MM.OnChanged(fn) table.insert(MM.Listeners, fn) end
	function MM.fire(event, rec)
		-- [QBH v3] los fallos se anotan (maximo 30) para el Centro de Diagnostico
		if event == "error" and rec then
			table.insert(MM.FailLog, {id = rec.ModuleId, name = rec.Name, reason = tostring(rec.Error or "unknown"), time = os.time()})
			if #MM.FailLog > 30 then table.remove(MM.FailLog, 1) end
		end
		for _, fn in ipairs(MM.Listeners) do QBH.Safe("ModuleManager listener", fn, event, rec) end
	end

	-- Metadatos desde el encabezado del archivo (primeras 40 lineas). Formatos validos:
	--   --[[ @QBH            -- Name: Mi modulo
	--   Name: Mi modulo      -- Author: yo
	--   Author: yo           -- Dependencies: otro_modulo, local/otro
	--   ]]
	local KNOWN = {name = "Name", author = "Author", description = "Description", version = "Version",
		dependencies = "Dependencies", depends = "Dependencies", moduleid = "ModuleId", id = "ModuleId"}
	function MM.ParseMetadata(src, fallback)
		local meta = {Name = fallback, Author = "Unknown", Description = "", Version = "", Dependencies = {}}
		local n = 0
		for line in tostring(src):gmatch("[^\r\n]+") do
			n += 1
			if n > 40 then break end
			local key, value = line:match("^%s*%-*%s*%[*=*%[*%s*@?(%a+)%s*:%s*(.-)%s*$")
			local canon = key and KNOWN[key:lower()]
			if canon then
				value = value:gsub("%]=*%]%s*$", "")
				value = value:match("^(.-)%s*$")
				if canon == "Dependencies" then
					local deps = {}
					for d in value:gmatch("[^,;]+") do
						d = d:match("^%s*(.-)%s*$")
						if d ~= "" then table.insert(deps, d) end
					end
					meta.Dependencies = deps
				elseif value ~= "" then
					meta[canon] = value
				end
			end
		end
		return meta
	end

	function MM.Find(nameOrId)
		local q = tostring(nameOrId)
		if MM.Modules[q] then return MM.Modules[q] end
		local lower = q:lower()
		for _, rec in pairs(MM.Modules) do
			if rec.Name:lower() == lower then return rec end
		end
		return nil
	end

	local KIND_ORDER = {builtin = 1, official = 2, imported = 3, ["local"] = 4} -- [QBH v4.0.0] official
	function MM.List()
		local out = {}
		for _, rec in pairs(MM.Modules) do table.insert(out, rec) end
		table.sort(out, function(a, b)
			if a.Kind ~= b.Kind then return (KIND_ORDER[a.Kind] or 9) < (KIND_ORDER[b.Kind] or 9) end
			return a.Name:lower() < b.Name:lower()
		end)
		return out
	end

	-- rec = {ModuleId, Name, Author, Description, Version, Dependencies, Kind = "builtin"|"local"|"imported",
	--        Path (archivo relativo a la carpeta base), Run (solo builtin), Origin/Versions/Current (imported)}
	function MM.Register(rec)
		rec.ModuleId = safeId(rec.ModuleId)
		rec.Dependencies = rec.Dependencies or {}
		local old = MM.Modules[rec.ModuleId]
		if old then
			for k, v in pairs(rec) do
				if k ~= "Name" then old[k] = v end -- el nombre mostrado ya es unico: se conserva
			end
			MM.fire("updated", old)
			return old
		end
		-- nombres duplicados: otro modulo con el mismo nombre recibe el sufijo " (2)", " (3)"...
		local base = rec.Name or rec.ModuleId
		local name, n = base, 1
		local function taken(nm)
			for _, m in pairs(MM.Modules) do
				if m.Name:lower() == nm:lower() then return true end
			end
			return false
		end
		while taken(name) do
			n += 1
			name = base .. " (" .. n .. ")"
		end
		rec.Name = name
		local saved = EnabledStore:get(rec.ModuleId)
		rec.Enabled = (saved == nil) or (saved == true)
		rec.Loaded = false
		MM.Modules[rec.ModuleId] = rec
		MM.fire("added", rec)
		return rec
	end

	function MM.RegisterBuiltin(meta, run)
		meta.Kind = "builtin"
		meta.Run = run
		meta.Author = meta.Author or "QueenBee H"
		return MM.Register(meta)
	end

	function MM.Unregister(id)
		local rec = MM.Modules[id]
		if not rec then return end
		MM.Modules[id] = nil
		MM.fire("removed", rec)
	end

	-- Ejecuta fn en un hilo propio: si el modulo hace task.wait no bloquea a los demas, y sus pestanas se le atribuyen.
	local function runIsolated(rec, fn)
		local done, okRun, errRun = false, true, nil
		task.spawn(function()
			Adapter.OwnerByThread[coroutine.running()] = rec.ModuleId
			okRun, errRun = pcall(fn)
			done = true
			if not okRun then
				rec.Error = tostring(errRun)
				rec.Loaded = false
				Log.error("Module '" .. rec.Name .. "' failed: " .. rec.Error)
				MM.fire("error", rec)
			end
		end)
		return done, okRun, errRun
	end

	function MM.Load(id, stack)
		local rec = MM.Modules[id]
		if not rec then return false, "unknown module" end
		if rec.Loaded then return true end
		stack = stack or {}
		if stack[id] then return false, "dependency cycle at " .. id end
		stack[id] = true

		for _, dep in ipairs(rec.Dependencies) do
			local d = MM.Find(dep)
			if not d then
				rec.Error = "Missing dependency: " .. dep
				MM.fire("error", rec)
				return false, rec.Error
			end
			if not d.Loaded then
				local ok, err = MM.Load(d.ModuleId, stack)
				if not ok then
					rec.Error = "Dependency '" .. dep .. "' failed: " .. tostring(err)
					MM.fire("error", rec)
					return false, rec.Error
				end
			end
		end

		local fn = rec.Run
		if not fn then
			if not QBH.Capabilities.Loadstring then
				rec.Error = "loadstring is unavailable in this executor"
				MM.fire("error", rec)
				return false, rec.Error
			end
			local okR, src = Storage.Read(rec.Path or "")
			if not okR then
				rec.Error = "Cannot read " .. tostring(rec.Path) .. ": " .. tostring(src)
				MM.fire("error", rec)
				return false, rec.Error
			end
			local compiled, cerr
			if QBH.Compat then compiled, cerr = QBH.Compat.Compile(rec, src) else compiled, cerr = loadstring(src, "=" .. rec.ModuleId) end
			if not compiled then
				rec.Error = "Syntax error: " .. tostring(cerr)
				Log.error("Module '" .. rec.Name .. "': " .. rec.Error)
				MM.fire("error", rec)
				return false, rec.Error
			end
			fn = compiled
		end

		rec.Error = nil
		rec.Loaded = true
		local done, ok, err = runIsolated(rec, fn)
		if done and not ok then return false, tostring(err) end
		MM.fire("loaded", rec)
		return true
	end

	function MM.Unload(id)
		local rec = MM.Modules[id]
		if not rec then return false end
		for _, hook in ipairs(MM.Hooks[id] or {}) do QBH.Safe("OnUnload " .. id, hook) end
		MM.Hooks[id] = nil
		if QBH.Compat then QBH.Compat.Cleanup(id) end
		Adapter.DestroyByOwner(id)
		QBH.DisconnectGroup(id) -- v2: suelta de golpe las conexiones que el modulo dejo registradas
		QBH.I18n.Modules[id] = nil -- [QBH v3] las traducciones integradas del modulo se retiran con el (las del usuario se conservan)
		rec.Loaded = false
		MM.fire("unloaded", rec)
		return true
	end

	function MM.Reload(id)
		MM.Unload(id)
		return MM.Load(id)
	end

	function MM.SetEnabled(id, on)
		local rec = MM.Modules[id]
		if not rec then return false end
		on = on and true or false
		if rec.Enabled == on then return true end
		rec.Enabled = on
		EnabledStore:set(id, on)
		if QBH.Assistant then QBH.Assistant.OnModuleToggle(rec.Name, on) end -- [QBH v3.1]
		MM.fire("updated", rec)
		task.spawn(function()
			if on then
				local ok, err = MM.Load(id)
				if not ok then QBH.Notify(rec.Name .. ": " .. tostring(err), Color3.fromRGB(235, 70, 70), "x", 7) end
			else
				MM.Unload(id)
			end
		end)
		return true
	end

	function MM.LoadAll()
		for _, rec in ipairs(MM.List()) do
			if rec.Enabled and not rec.Loaded then
				local ok, err = MM.Load(rec.ModuleId)
				if not ok then
					Log.warn("Module '" .. rec.Name .. "' not loaded: " .. tostring(err))
					QBH.Notify(rec.Name .. ": " .. tostring(err), Color3.fromRGB(235, 70, 70), "x", 7)
				end
			end
		end
	end

	-- Local Modules: detecta los .lua de Modules/Local.
	-- v2: incremental. Un archivo cuyo hash no cambio no se vuelve a analizar ni a registrar (antes cada escaneo reanalizaba
	-- todo y disparaba un evento "updated" por modulo, que reconstruia las listas de la interfaz).
	function MM.ScanLocal()
		if not Storage.Available then return 0 end
		local seen, count, present = {}, 0, {}
		local index = MM.FileIndex
		for _, f in ipairs(Storage.List("Modules/Local")) do
			if not f.IsFolder and f.Name:lower():match("%.luau?$") then
				local rel = "Modules/Local/" .. f.Name
				local ok, src = Storage.Read(rel)
				if ok then
					present[rel] = true
					local hash = quickHash(src)
					local known = index[rel]
					if known and known.Hash == hash and MM.Modules[known.Id] then
						seen[known.Id] = true -- sin cambios: no se toca
						count += 1
					else
						local base = f.Name:gsub("%.luau?$", "")
						local meta = MM.ParseMetadata(src, base)
						local id = safeId(meta.ModuleId or ("local/" .. base))
						local prev = MM.Modules[id]
						seen[id] = true
						count += 1
						index[rel] = {Hash = hash, Id = id}
						local rec = MM.Register({
							ModuleId = id, Name = meta.Name, Author = meta.Author, Description = meta.Description,
							Version = meta.Version, Dependencies = meta.Dependencies, Kind = "local", Path = rel, Hash = hash,
						})
						if QBH.Compat then rec.Format = QBH.Compat.Detect(src) end
						if prev and prev.Hash ~= hash and prev.Loaded then rec.Stale = true end -- el archivo cambio: recargar para aplicar
					end
				end
			end
		end
		for rel in pairs(table.clone(index)) do
			if not present[rel] then index[rel] = nil end
		end
		for id, rec in pairs(table.clone(MM.Modules)) do
			if rec.Kind == "local" and not seen[id] then
				MM.Unload(id)
				MM.Unregister(id)
			end
		end
		return count
	end

	-- Imported Modules: Modules/Imported/<id>.json describe el modulo y sus versiones guardadas
	function MM.RegisterImported(record)
		local current
		for _, v in ipairs(record.Versions or {}) do
			if v.Sha == record.Current then current = v end
		end
		if not current or not Storage.FileExists(current.File) then return nil, "current version file missing" end
		return MM.Register({
			ModuleId = record.ModuleId, Name = record.Name, Author = record.Author, Description = record.Description,
			Version = record.Version, Dependencies = record.Dependencies, Kind = "imported", Path = current.File,
			Origin = record.Origin, Versions = record.Versions, Current = record.Current, Hash = current.Hash,
		})
	end

	function MM.ScanImported()
		if not Storage.Available then return 0 end
		local count = 0
		for _, f in ipairs(Storage.List("Modules/Imported")) do
			if not f.IsFolder and f.Name:lower():match("%.json$") then
				local record = Storage.ReadJSON("Modules/Imported/" .. f.Name, nil)
				if type(record) == "table" and record.ModuleId and type(record.Versions) == "table" then
					local rec, err = MM.RegisterImported(record)
					if rec then
						count += 1
					else
						Log.warn("Imported module '" .. f.Name .. "' skipped: " .. tostring(err))
					end
				elseif f.Name ~= "" then
					Log.warn("Imported module metadata is incomplete: " .. f.Name)
				end
			end
		end
		return count
	end

	function MM.Remove(id)
		local rec = MM.Modules[id]
		if not rec then return false, "unknown module" end
		if rec.Kind == "builtin" then return false, "built-in modules cannot be removed (disable them instead)" end
		if rec.Kind == "official" then return false, "official modules cannot be removed (disable them instead)" end -- [QBH v4.0.0]
		MM.Unload(id)
		if rec.Kind == "local" then
			Storage.Delete(rec.Path)
			MM.FileIndex[rec.Path] = nil
		else
			for _, v in ipairs(rec.Versions or {}) do Storage.Delete(v.File) end
			Storage.Delete("Modules/Imported/" .. (id:gsub("/", "__")) .. ".json")
		end
		Config.RemoveModule(id)
		EnabledStore:remove(id)
		MM.Unregister(id)
		return true
	end

	function MM.Init()
		MM.ScanLocal()
		MM.ScanImported()
	end

	-- API extra para los modulos
	function API.OnUnload(fn)
		local owner = Adapter.OwnerByThread[coroutine.running()] or Adapter.CurrentModuleId
		MM.Hooks[owner] = MM.Hooks[owner] or {}
		table.insert(MM.Hooks[owner], fn)
	end
	function API.GetModuleId() return Adapter.OwnerByThread[coroutine.running()] or Adapter.CurrentModuleId end
	function API.GetModules()
		local out = {}
		for _, rec in ipairs(MM.List()) do
			table.insert(out, {ModuleId = rec.ModuleId, Name = rec.Name, Author = rec.Author, Description = rec.Description,
				Enabled = rec.Enabled, Loaded = rec.Loaded, Dependencies = rec.Dependencies, Version = rec.Version})
		end
		return out
	end

	-- [QBH v3] Traducciones aportadas por el propio modulo. Se llama desde el codigo del modulo:
	--   shared.RegisterTranslations({default = "en", languages = {es = {["Fly Speed"] = "Velocidad de vuelo"}, en = {...}}})
	-- Las claves son los nombres de los controles (o IDs propios). Si falta una traduccion se ve el texto original del modulo.
	function API.RegisterTranslations(def)
		local owner = Adapter.OwnerByThread[coroutine.running()] or Adapter.CurrentModuleId
		return QBH.I18n.RegisterModule(owner, def)
	end
	-- Traduce un texto con las traducciones del modulo que llama (para textos que el modulo arma por codigo).
	function API.Translate(text)
		local owner = Adapter.OwnerByThread[coroutine.running()] or Adapter.CurrentModuleId
		return QBH.I18n.Tr(tostring(text), owner)
	end
	function API.GetLanguage() return QBH.I18n.Current end

	-- [QBH v3] Datos para el Centro de Diagnostico (solo lo que el gestor sabe de verdad).
	QBH.Diagnostics.Sources.Modules = function()
		local info = {Total = 0, Enabled = 0, Loaded = 0, Failed = {}, Recent = table.clone(MM.FailLog)}
		for _, rec in pairs(MM.Modules) do
			info.Total += 1
			if rec.Enabled then info.Enabled += 1 end
			if rec.Loaded then info.Loaded += 1 end
			if rec.Error and not rec.Loaded then
				table.insert(info.Failed, {id = rec.ModuleId, name = rec.Name, reason = tostring(rec.Error)})
			end
		end
		table.sort(info.Failed, function(a, b) return a.name:lower() < b.name:lower() end)
		return info
	end

	-- [QBH v3] Seccion "modules" de los perfiles y copias: que modulos estan activados.
	-- Seguridad: un perfil o copia puede DESACTIVAR cualquier modulo, pero solo ACTIVA modulos integrados. Un modulo local o
	-- importado que el usuario tiene desactivado no se activa desde un archivo ajeno: se avisa y se activa a mano.
	QBH.Profiles.RegisterProvider("modules", {
		Capture = function()
			local enabled = {}
			for _, key in ipairs(EnabledStore:keys()) do
				local v = EnabledStore:get(key)
				if type(v) == "boolean" then enabled[key] = v end
			end
			for id, rec in pairs(MM.Modules) do enabled[id] = rec.Enabled == true end
			return {enabled = enabled}
		end,
		Apply = function(data)
			local list = type(data.enabled) == "table" and data.enabled or {}
			local ids = {}
			for id, v in pairs(list) do
				if type(id) == "string" and #id <= 120 and type(v) == "boolean" then table.insert(ids, id) end
			end
			table.sort(ids)
			local pending, manual = 0, {}
			for _, id in ipairs(ids) do
				local want = list[id]
				local rec = MM.Modules[id]
				if not rec then
					EnabledStore:set(id, want) -- modulo aun no instalado: se recuerda por si se añade despues
					pending += 1
				elseif rec.Enabled ~= want then
					if want and rec.Kind ~= "builtin" and rec.Kind ~= "official" then -- [QBH v4.0.0] los oficiales tambien se pueden activar desde un perfil
						table.insert(manual, rec.Name)
					else
						MM.SetEnabled(id, want)
					end
				end
			end
			local warnings = {}
			if pending > 0 then
				table.insert(warnings, {reason = "pending", count = pending, detail = "modules that are not installed (state remembered)"})
			end
			if #manual > 0 then
				table.insert(warnings, {reason = "needs_manual_enable", count = #manual, detail = "enable manually: " .. table.concat(manual, ", ")})
			end
			return true, warnings
		end,
	})

	-- [QBH v3] Copias de seguridad de los modulos locales (Modules/Local/*.lua). Desactivada por defecto: son archivos de
	-- codigo del usuario y pueden contener datos propios; solo se incluye si se activa en la configuracion de copias.
	do
		local B = QBH.Backups
		B.RegisterSection("localModules", {
			Capture = function()
				local out = {}
				for _, f in ipairs(Storage.List("Modules/Local")) do
					if not f.IsFolder and f.Name:lower():match("%.luau?$") then
						local ok, src = Storage.Read("Modules/Local/" .. f.Name)
						if ok and type(src) == "string" and #src <= 524288 then out[f.Name] = src end
					end
				end
				return out
			end,
			Apply = function(data)
				local written, failed = 0, 0
				for name, src in pairs(data) do
					if type(name) == "string" and type(src) == "string" and #src <= 524288
						and name:match("^[%w_%- %.]+%.[Ll][Uu][Aa][Uu]?$") and not name:find("..", 1, true) then
						if Storage.Write("Modules/Local/" .. name, src) then written += 1 else failed += 1 end
					else
						failed += 1
					end
				end
				MM.ScanLocal() -- los modulos restaurados aparecen desactivados/sin cargar hasta que el usuario los active
				local warnings = {}
				if failed > 0 then table.insert(warnings, {reason = "failed", count = failed, detail = "module files that could not be restored"}) end
				return true, warnings
			end,
		})
		if B.Store:get("exclude") == nil then B.Store:set("exclude", {localModules = true}) end
	end
	-- ========================================================================
	-- GITHUB MANAGER (nucleo): validar -> consultar -> identificar -> inspeccionar -> autorizar -> importar
	-- Entradas: repo (github.com/user/repo), ruta .lua (user/repo:ruta.lua), URL raw, commit fijo (...@sha)
	-- v3: mensajes y avisos traducibles (UI.GitHub.*), las direcciones con token o credenciales se rechazan y nunca se guardan
	--     (tampoco ?query ni #fragmento), una sola operacion a la vez (GH.Busy), y confirmacion antes de reemplazar un modulo
	--     ya importado. Las fuentes de confianza y favoritos van en Settings/GitHubSources.json (seccion "github" de las copias).
	-- ========================================================================
	local T = QBH.I18n.T

	QBH.I18n.Add("en", {
		["UI.GitHub.Err.Empty"] = "Enter a repository, a raw URL or a .lua path",
		["UI.GitHub.Err.Credentials"] = "The address contains a token or credentials. Remove them: QueenBee H never stores credentials",
		["UI.GitHub.Err.NotFound"] = "Not found (404): the repository, branch or file does not exist or is private",
		["UI.GitHub.Err.RateLimit"] = "GitHub API rate limit reached; try again in a few minutes",
		["UI.GitHub.Err.Denied"] = "Access denied by GitHub (%s)",
		["UI.GitHub.Err.Http"] = "GitHub returned HTTP %s",
		["UI.GitHub.Err.BadResponse"] = "Invalid response from GitHub",
		["UI.GitHub.Err.RawUrl"] = "Invalid raw URL",
		["UI.GitHub.Err.BadAddress"] = "Not a valid GitHub address",
		["UI.GitHub.Err.NeedLua"] = "The file must be .lua or .luau",
		["UI.GitHub.Err.NothingInspect"] = "Nothing to inspect yet",
		["UI.GitHub.Err.TooLarge"] = "File too large (over 1.5 MB)",
		["UI.GitHub.Err.NoLuaFiles"] = "No .lua files were found in this repository",
		["UI.GitHub.Err.InspectFirst"] = "Inspect a module first",
		["UI.GitHub.Err.NoStorage"] = "Persistent storage is unavailable, so the module cannot be saved (missing: %s)",
		["UI.GitHub.Err.SaveFile"] = "Could not save the module: %s",
		["UI.GitHub.Err.SaveMeta"] = "Could not save the module metadata: %s",
		["UI.GitHub.Err.Busy"] = "Another GitHub operation is still in progress",
		["UI.GitHub.Err.NoUpdate"] = "No update available",
		["UI.GitHub.Err.NotImported"] = "This is not an imported module",
		["UI.GitHub.Err.NoEarlier"] = "No earlier version is stored",
		["UI.GitHub.Err.Rejected"] = "Import cancelled",
		["UI.GitHub.Risk.Loadstring"] = "loads more code (loadstring)",
		["UI.GitHub.Risk.Environment"] = "environment tampering (getfenv/setfenv/hook*)",
		["UI.GitHub.Risk.Network"] = "network requests",
		["UI.GitHub.Risk.Webhook"] = "Discord webhooks",
		["UI.GitHub.Risk.Files"] = "writes/deletes files",
		["UI.GitHub.Risk.Clipboard"] = "clipboard access",
		["UI.GitHub.Risk.Fingerprint"] = "identifiers/fingerprinting (HWID, executor)",
		["UI.GitHub.Risk.RequireAsset"] = "requires an asset by id",
		["UI.GitHub.Risk.Kick"] = "kicks/shuts down the game",
		["UI.GitHub.Preview.Truncated"] = "... (truncated; the full file is saved for review after importing)",
		["UI.GitHub.Auth.Title"] = "Authorize module?",
		["UI.GitHub.Auth.Body"] = "%s %s by %s\n%s @ %s\nThis code runs with full access to your client. Authorize only what you inspected.",
		["UI.GitHub.Auth.Replace"] = "\nThis replaces %s. The previous version is kept and can be restored with Rollback.",
		["UI.GitHub.Authorize"] = "Authorize",
		["UI.GitHub.Reject"] = "Reject",
		["UI.GitHub.Replace.Title"] = "Replace module?",
		["UI.GitHub.Replace.Body"] = "%s is already imported (%s). Replace it with %s?\nThe previous version is kept and can be restored with Rollback.",
		["UI.GitHub.Replace"] = "Replace",
	})
	QBH.I18n.Add("es", {
		["UI.GitHub.Err.Empty"] = "Escribe un repositorio, una URL raw o la ruta de un .lua",
		["UI.GitHub.Err.Credentials"] = "La dirección contiene un token o credenciales. Quítalos: QueenBee H nunca guarda credenciales",
		["UI.GitHub.Err.NotFound"] = "No encontrado (404): el repositorio, la rama o el archivo no existe o es privado",
		["UI.GitHub.Err.RateLimit"] = "Se alcanzó el límite de la API de GitHub; inténtalo de nuevo en unos minutos",
		["UI.GitHub.Err.Denied"] = "GitHub denegó el acceso (%s)",
		["UI.GitHub.Err.Http"] = "GitHub respondió con HTTP %s",
		["UI.GitHub.Err.BadResponse"] = "Respuesta no válida de GitHub",
		["UI.GitHub.Err.RawUrl"] = "URL raw no válida",
		["UI.GitHub.Err.BadAddress"] = "No es una dirección de GitHub válida",
		["UI.GitHub.Err.NeedLua"] = "El archivo debe ser .lua o .luau",
		["UI.GitHub.Err.NothingInspect"] = "Todavía no hay nada que inspeccionar",
		["UI.GitHub.Err.TooLarge"] = "Archivo demasiado grande (más de 1.5 MB)",
		["UI.GitHub.Err.NoLuaFiles"] = "No se encontraron archivos .lua en este repositorio",
		["UI.GitHub.Err.InspectFirst"] = "Inspecciona primero un módulo",
		["UI.GitHub.Err.NoStorage"] = "El almacenamiento persistente no está disponible, así que el módulo no se puede guardar (faltan: %s)",
		["UI.GitHub.Err.SaveFile"] = "No se pudo guardar el módulo: %s",
		["UI.GitHub.Err.SaveMeta"] = "No se pudieron guardar los metadatos del módulo: %s",
		["UI.GitHub.Err.Busy"] = "Otra operación de GitHub sigue en curso",
		["UI.GitHub.Err.NoUpdate"] = "No hay actualización disponible",
		["UI.GitHub.Err.NotImported"] = "Este no es un módulo importado",
		["UI.GitHub.Err.NoEarlier"] = "No hay una versión anterior guardada",
		["UI.GitHub.Err.Rejected"] = "Importación cancelada",
		["UI.GitHub.Risk.Loadstring"] = "carga más código (loadstring)",
		["UI.GitHub.Risk.Environment"] = "manipula el entorno (getfenv/setfenv/hook*)",
		["UI.GitHub.Risk.Network"] = "peticiones de red",
		["UI.GitHub.Risk.Webhook"] = "webhooks de Discord",
		["UI.GitHub.Risk.Files"] = "escribe o borra archivos",
		["UI.GitHub.Risk.Clipboard"] = "acceso al portapapeles",
		["UI.GitHub.Risk.Fingerprint"] = "identificadores/huella digital (HWID, executor)",
		["UI.GitHub.Risk.RequireAsset"] = "requiere un asset por id",
		["UI.GitHub.Risk.Kick"] = "expulsa o cierra el juego",
		["UI.GitHub.Preview.Truncated"] = "... (recortado; el archivo completo se guarda para revisarlo después de importar)",
		["UI.GitHub.Auth.Title"] = "¿Autorizar módulo?",
		["UI.GitHub.Auth.Body"] = "%s %s de %s\n%s @ %s\nEste código se ejecuta con acceso total a tu cliente. Autoriza solo lo que revisaste.",
		["UI.GitHub.Auth.Replace"] = "\nEsto reemplaza %s. La versión anterior se conserva y se puede recuperar con Rollback.",
		["UI.GitHub.Authorize"] = "Autorizar",
		["UI.GitHub.Reject"] = "Rechazar",
		["UI.GitHub.Replace.Title"] = "¿Reemplazar módulo?",
		["UI.GitHub.Replace.Body"] = "%s ya está importado (%s). ¿Reemplazarlo por %s?\nLa versión anterior se conserva y se puede recuperar con Rollback.",
		["UI.GitHub.Replace"] = "Reemplazar",
	})

	local GH = {Pending = nil, Listeners = {}, Busy = false}
	QBH.GitHub = GH
	local Sources = Storage.KV(Storage.Paths.GitHubSources) -- favorites, trusted

	function GH.OnChanged(fn) table.insert(GH.Listeners, fn) end
	local function ghFire(event)
		for _, fn in ipairs(GH.Listeners) do QBH.Safe("GitHub listener", fn, event, GH.Pending) end
	end

	local function explain(code, body)
		body = tostring(body or "")
		if code == 0 then return body end
		if code == 404 then return T("UI.GitHub.Err.NotFound") end
		if code == 403 or code == 429 then
			if body:lower():find("rate limit", 1, true) then return T("UI.GitHub.Err.RateLimit") end
			return T("UI.GitHub.Err.Denied", nil, tostring(code))
		end
		return T("UI.GitHub.Err.Http", nil, tostring(code))
	end

	local function api(path)
		local ok, body, code = QBH.HttpGet("https://api.github.com" .. path, {
			Accept = "application/vnd.github+json", ["User-Agent"] = "QueenBeeH/" .. QBH.Version
		})
		if not ok then return false, explain(code, body) end
		local okJ, data = pcall(HttpService.JSONDecode, HttpService, body)
		if not okJ then return false, T("UI.GitHub.Err.BadResponse") end
		return true, data
	end

	local function isSha(s) return type(s) == "string" and #s >= 7 and #s <= 40 and s:match("^%x+$") ~= nil end

	-- Valida y normaliza la direccion. Devuelve spec o nil, mensaje.
	-- v3: spec.Input es la direccion LIMPIA (sin ?query ni #fragmento): es lo unico que se guarda en favoritos y en el registro del modulo.
	function GH.Parse(input)
		local s = tostring(input or ""):match("^%s*(.-)%s*$")
		if s == "" then return nil, T("UI.GitHub.Err.Empty") end
		if #s > 400 then return nil, T("UI.GitHub.Err.BadAddress") end
		-- usuario:token@host, tokens clasicos (ghp_/gho_) y tokens de grano fino (github_pat_): se rechazan, no se limpian
		if s:match("^%a[%w%+%.%-]*://[^/%s]*@") or s:find("ghp_%w%w%w%w") or s:find("gho_%w%w%w%w") or s:find("github_pat_", 1, true) then
			return nil, T("UI.GitHub.Err.Credentials")
		end
		s = (s:gsub("[%?#].*$", "")) -- la query y el fragmento tambien pueden llevar tokens
		local clean = s
		local pin
		local base, p = s:match("^(.-)@(%x+)$")
		if base and isSha(p) then s, pin = base, p end
		s = s:gsub("^https?://", ""):gsub("^www%.", "")
		local spec = {Pin = pin, Input = clean}
		local u, r, rest = s:match("^raw%.githubusercontent%.com/([^/]+)/([^/]+)/(.+)$")
		if u then
			local ref, path = rest:match("^refs/heads/([^/]+)/(.+)$")
			if not ref then ref, path = rest:match("^([^/]+)/(.+)$") end
			if not ref then return nil, T("UI.GitHub.Err.RawUrl") end
			spec.Kind, spec.User, spec.Repo, spec.Ref, spec.Path = "file", u, r, ref, path
		else
			u, r, rest = s:match("^github%.com/([^/]+)/([^/]+)(.*)$")
			if u then
				spec.User, spec.Repo = u, r
				local ref, path = rest:match("^/blob/([^/]+)/(.+)$")
				if not ref then ref, path = rest:match("^/raw/([^/]+)/(.+)$") end
				if ref then
					spec.Kind, spec.Ref, spec.Path = "file", ref, path
				else
					spec.Kind = "repo"
					local tref, dir = rest:match("^/tree/([^/]+)/?(.*)$")
					if tref then
						spec.Ref = tref
						if dir ~= "" then spec.Dir = dir end
					end
				end
			else
				local u2, r2, path = s:match("^([%w%-_%.]+)/([%w%-_%.]+):(.+)$")
				if u2 then
					spec.Kind, spec.User, spec.Repo, spec.Path = "file", u2, r2, path
				else
					u2, r2, path = s:match("^([%w%-_%.]+)/([%w%-_%.]+)/(.+)$")
					if u2 and path:match("%.luau?$") then
						spec.Kind, spec.User, spec.Repo, spec.Path = "file", u2, r2, path
					else
						u2, r2 = s:match("^([%w%-_%.]+)/([%w%-_%.]+)$")
						if not u2 then return nil, T("UI.GitHub.Err.BadAddress") end
						spec.Kind, spec.User, spec.Repo = "repo", u2, r2
					end
				end
			end
		end
		spec.Repo = spec.Repo:gsub("%.git$", "")
		if spec.Ref and #spec.Ref == 40 and spec.Ref:match("^%x+$") then spec.Pin = spec.Pin or spec.Ref end
		if spec.Kind == "file" and not spec.Path:match("%.luau?$") then return nil, T("UI.GitHub.Err.NeedLua") end
		spec.Pinned = spec.Pin ~= nil
		spec.Key = (spec.User .. "/" .. spec.Repo):lower()
		return spec
	end

	local function rawUrl(spec, sha, path)
		local enc = path:gsub("[^%w%-%._~/]", function(c) return string.format("%%%02X", c:byte()) end)
		return ("https://raw.githubusercontent.com/%s/%s/%s/%s"):format(spec.User, spec.Repo, sha, enc)
	end

	-- Revision estatica del codigo: lista lo que suele ser riesgoso para que el usuario sepa que mirar.
	-- v3: cada riesgo tiene un ID de traduccion; Scan devuelve {Id, Label (ya traducido), Count} para que la interfaz pueda
	--     volver a traducir por Id si cambia el idioma con la vista abierta.
	local RISKS = {
		{"UI.GitHub.Risk.Loadstring", "loads more code (loadstring)", {"loadstring%s*%("}},
		{"UI.GitHub.Risk.Environment", "environment tampering (getfenv/setfenv/hook*)", {"getfenv", "setfenv", "hookfunction", "hookmetamethod", "getrawmetatable"}},
		{"UI.GitHub.Risk.Network", "network requests", {"HttpGet", "HttpPost", "request%s*%(", "http_request", "WebSocket"}},
		{"UI.GitHub.Risk.Webhook", "Discord webhooks", {"discord%.com/api/webhooks", "discordapp%.com/api/webhooks"}},
		{"UI.GitHub.Risk.Files", "writes/deletes files", {"writefile", "appendfile", "delfile", "delfolder", "makefolder"}},
		{"UI.GitHub.Risk.Clipboard", "clipboard access", {"setclipboard", "toclipboard"}},
		{"UI.GitHub.Risk.Fingerprint", "identifiers/fingerprinting (HWID, executor)", {"gethwid", "HWID", "identifyexecutor", "RbxAnalyticsService"}},
		{"UI.GitHub.Risk.RequireAsset", "requires an asset by id", {"require%s*%(%s*%d+"}},
		{"UI.GitHub.Risk.Kick", "kicks/shuts down the game", {":Kick%(", "Shutdown%("}},
	}
	function GH.Scan(src)
		local findings = {}
		for _, risk in ipairs(RISKS) do
			local total = 0
			for _, pat in ipairs(risk[3]) do total += select(2, src:gsub(pat, "")) end
			if total > 0 then table.insert(findings, {Id = risk[1], Label = T(risk[1], risk[2]), Count = total}) end
		end
		return findings
	end

	-- Texto del codigo apto para RichText (escapado y recortado)
	function GH.Preview(src, maxChars)
		src = tostring(src or "")
		local cut = #src > (maxChars or 2500)
		src = src:sub(1, maxChars or 2500):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
		return src .. (cut and ("\n" .. T("UI.GitHub.Preview.Truncated")) or "")
	end

	local function pickDefault(files, repo)
		local wanted = {"main.lua", "init.lua", "module.lua", "script.lua", (repo or ""):lower() .. ".lua"}
		for _, w in ipairs(wanted) do
			for _, f in ipairs(files) do
				if f:lower():match("([^/]+)$") == w then return f end
			end
		end
		return files[1]
	end

	-- Descarga y analiza un archivo concreto del repositorio inspeccionado
	function GH.SelectFile(path)
		local p = GH.Pending
		if not p then return false, T("UI.GitHub.Err.NothingInspect") end
		local url = rawUrl(p.Spec, p.Sha, path)
		local ok, src, code = QBH.HttpGet(url)
		if not ok then return false, explain(code, src) .. " (" .. path .. ")" end
		if #src > 1500000 then return false, T("UI.GitHub.Err.TooLarge") end
		p.Path, p.Url, p.Source = path, url, src
		p.Meta = MM.ParseMetadata(src, path:match("([^/]+)%.luau?$") or path)
		p.Scan = GH.Scan(src)
		p.Hash = quickHash(src)
		p.Lines = select(2, src:gsub("\n", "\n")) + 1
		ghFire("file")
		return true
	end

	-- Una sola operacion con red/dialogo a la vez (inspeccionar, importar, actualizar). Un error inesperado nunca deja el
	-- gestor bloqueado: la bandera se libera siempre y la interfaz recibe el evento "busy".
	local function guarded(name, fn)
		return function(...)
			if GH.Busy then return false, T("UI.GitHub.Err.Busy") end
			GH.Busy = true
			ghFire("busy")
			local res = table.pack(pcall(fn, ...))
			GH.Busy = false
			ghFire("idle")
			if not res[1] then
				Log.error("GitHub " .. name .. " failed: " .. tostring(res[2]))
				return false, tostring(res[2])
			end
			return table.unpack(res, 2, res.n)
		end
	end

	-- Consulta el repositorio/commit y deja el resultado en GH.Pending. Hace llamadas HTTP: usar dentro de task.spawn.
	local function inspectInner(input)
		local spec, perr = GH.Parse(input)
		if not spec then return false, perr end
		local ref = spec.Pin or spec.Ref
		if not ref then
			local ok, info = api(("/repos/%s/%s"):format(spec.User, spec.Repo))
			if not ok then return false, info end
			ref = info.default_branch or "main"
		end
		local ok, commit = api(("/repos/%s/%s/commits/%s"):format(spec.User, spec.Repo, ref))
		if not ok then return false, commit end
		local c = commit.commit or {}
		local pending = {
			Spec = spec, Sha = commit.sha, Ref = ref, Files = {},
			Date = c.committer and c.committer.date or nil,
			Message = tostring(c.message or ""):match("^[^\n]*"),
		}
		if spec.Kind == "file" then
			pending.Files = {spec.Path}
		else
			local okT, tree = api(("/repos/%s/%s/git/trees/%s?recursive=1"):format(spec.User, spec.Repo, commit.sha))
			if not okT then return false, tree end
			for _, e in ipairs(tree.tree or {}) do
				if e.type == "blob" and e.path:match("%.luau?$") and (not spec.Dir or e.path:sub(1, #spec.Dir) == spec.Dir) then
					table.insert(pending.Files, e.path)
				end
			end
			table.sort(pending.Files)
			pending.Truncated = tree.truncated == true
			if #pending.Files == 0 then return false, T("UI.GitHub.Err.NoLuaFiles") end
		end
		GH.Pending = pending
		local okS, errS = GH.SelectFile(pickDefault(pending.Files, spec.Repo))
		if not okS then return false, errS end
		ghFire("inspected")
		return true, pending
	end
	GH.Inspect = guarded("inspect", inspectInner)

	function GH.Clear()
		GH.Pending = nil
		ghFire("cleared")
	end

	-- Registro de confianza (repositorio + commit) y favoritos ------------------------------------------------
	function GH.Trusted() return Sources:get("trusted") or {} end
	function GH.IsTrusted(key, sha)
		local t = GH.Trusted()[key]
		return t ~= nil and type(t.commits) == "table" and t.commits[sha] ~= nil
	end
	function GH.Trust(key, sha, path)
		local all = GH.Trusted()
		local t = all[key] or {commits = {}, since = os.time()}
		t.commits = t.commits or {}
		t.commits[sha] = {path = path, at = os.time()}
		all[key] = t
		Sources:set("trusted", all)
	end
	function GH.Revoke(key, sha)
		local all = GH.Trusted()
		local t = all[key]
		if not t then return end
		if sha and t.commits then
			t.commits[sha] = nil
			if next(t.commits) == nil then all[key] = nil end
		else
			all[key] = nil
		end
		Sources:set("trusted", all)
	end

	function GH.Favorites() return Sources:get("favorites") or {} end
	function GH.AddFavorite(input)
		local spec, err = GH.Parse(input)
		if not spec then return false, err end
		local favs = GH.Favorites()
		for _, f in ipairs(favs) do
			if f == spec.Input then return true end
		end
		table.insert(favs, spec.Input) -- direccion ya limpia: nunca se guarda un token
		Sources:set("favorites", favs)
		return true
	end
	function GH.RemoveFavorite(input)
		local favs = GH.Favorites()
		for i = #favs, 1, -1 do
			if favs[i] == input then table.remove(favs, i) end
		end
		Sources:set("favorites", favs)
	end

	-- Autorizar e importar el archivo inspeccionado. Rechazo = no se guarda nada. ------------------------------
	local function versionLabel(rec)
		if rec.Version and rec.Version ~= "" then return "v" .. rec.Version end
		return tostring(rec.Current or "?"):sub(1, 7)
	end

	local function importInner()
		local p = GH.Pending
		if not p or not p.Source then return false, T("UI.GitHub.Err.InspectFirst") end
		if not Storage.Available then
			return false, T("UI.GitHub.Err.NoStorage", nil, table.concat(QBH.Missing, ", "))
		end
		local key = p.Spec.Key
		local meta = p.Meta
		local id = safeId("github/" .. p.Spec.User .. "/" .. p.Spec.Repo .. "/" .. (p.Path:gsub("%.luau?$", "")))
		local existing = MM.Modules[id]
		local replacing = existing ~= nil and existing.Current ~= nil and existing.Current ~= p.Sha
		local newLabel = (meta.Version ~= "" and ("v" .. meta.Version)) or p.Sha:sub(1, 7)

		if not GH.IsTrusted(key, p.Sha) then
			local summary = T("UI.GitHub.Auth.Body", nil, meta.Name, meta.Version ~= "" and ("v" .. meta.Version) or "", meta.Author, key, p.Sha:sub(1, 7))
			if replacing then summary = summary .. T("UI.GitHub.Auth.Replace", nil, versionLabel(existing)) end
			local choice = FUNCTIONS.ask(T("UI.GitHub.Auth.Title"), summary, {"UI.GitHub.Authorize", "UI.GitHub.Reject"})
			if choice ~= "UI.GitHub.Authorize" then
				Log.info("Import rejected: " .. key .. "@" .. p.Sha:sub(1, 7))
				return false, "rejected"
			end
			GH.Trust(key, p.Sha, p.Path)
		elseif replacing then
			-- commit ya autorizado, pero reemplaza un modulo importado: se pide confirmacion antes de sobrescribir
			local body = T("UI.GitHub.Replace.Body", nil, existing.Name, versionLabel(existing), newLabel)
			if not FUNCTIONS.confirm(T("UI.GitHub.Replace.Title"), body, "UI.GitHub.Replace") then
				return false, "rejected"
			end
		end

		local flat = id:gsub("/", "__")
		local file = ("Modules/Imported/%s@%s.lua"):format(flat, p.Sha:sub(1, 7))
		local okW, errW = Storage.Write(file, p.Source)
		if not okW then return false, T("UI.GitHub.Err.SaveFile", nil, tostring(errW)) end
		local jsonRel = "Modules/Imported/" .. flat .. ".json"
		local record = Storage.ReadJSON(jsonRel, nil)
		local versions = (type(record) == "table" and record.Versions) or {}
		local exists = false
		for _, v in ipairs(versions) do
			if v.Sha == p.Sha then exists = true v.File = file v.Hash = p.Hash end
		end
		if not exists then
			table.insert(versions, {Sha = p.Sha, File = file, Date = p.Date, Hash = p.Hash, ImportedAt = os.time()})
		end
		record = {
			ModuleId = id, Name = meta.Name, Author = meta.Author, Description = meta.Description, Version = meta.Version,
			Dependencies = meta.Dependencies,
			Origin = {User = p.Spec.User, Repo = p.Spec.Repo, Path = p.Path, Ref = p.Spec.Pin and p.Sha or p.Ref,
				Sha = p.Sha, Date = p.Date, Pinned = p.Spec.Pinned, Url = p.Url, Input = p.Spec.Input},
			Versions = versions, Current = p.Sha, ImportedAt = os.time(),
		}
		local okJ, errJ = Storage.WriteJSON(jsonRel, record)
		if not okJ then return false, T("UI.GitHub.Err.SaveMeta", nil, tostring(errJ)) end
		local wasLoaded = MM.Modules[id] and MM.Modules[id].Loaded
		local rec, rerr = MM.RegisterImported(record)
		if not rec then return false, rerr end
		if wasLoaded then MM.Reload(id) elseif rec.Enabled then task.spawn(MM.Load, id) end
		GH.Pending = nil
		ghFire("imported")
		return true, id
	end
	GH.Import = guarded("import", importInner)

	-- Cambios de version, actualizacion y rollback ----------------------------------------------------------------
	-- Solo se consulta (nunca se descarga ni se ejecuta nada): el usuario decide despues si actualiza.
	function GH.CheckUpdates()
		local found = {}
		for _, rec in ipairs(MM.List()) do
			local o = rec.Origin
			if rec.Kind == "imported" and o and not o.Pinned then
				local ok, commit = api(("/repos/%s/%s/commits/%s"):format(o.User, o.Repo, o.Ref))
				if ok and commit.sha and commit.sha ~= rec.Current then
					rec.UpdateAvailable = {Sha = commit.sha, Date = commit.commit and commit.commit.committer and commit.commit.committer.date}
					table.insert(found, rec)
				else
					rec.UpdateAvailable = nil
				end
				if not ok then Log.warn("Update check failed for " .. rec.Name .. ": " .. tostring(commit)) end
			end
		end
		if #found > 0 then MM.fire("updated", found[1]) end
		return found
	end

	-- Actualiza a la version nueva (el commit nuevo se vuelve a autorizar). Hace HTTP: usar dentro de task.spawn.
	GH.Update = guarded("update", function(id)
		local rec = MM.Modules[id]
		if not (rec and rec.Origin and rec.UpdateAvailable) then return false, T("UI.GitHub.Err.NoUpdate") end
		local o = rec.Origin
		local okI, err = inspectInner(("%s/%s:%s@%s"):format(o.User, o.Repo, o.Path, rec.UpdateAvailable.Sha))
		if not okI then return false, err end
		local okM, res = importInner()
		if okM then rec.UpdateAvailable = nil end
		return okM, res
	end)

	-- Vuelve a la version anterior conocida (los archivos de cada version se conservan).
	-- La interfaz debe pedir confirmacion antes de llamarla (cambia el codigo que se ejecuta).
	function GH.Rollback(id)
		local rec = MM.Modules[id]
		if not (rec and rec.Kind == "imported") then return false, T("UI.GitHub.Err.NotImported") end
		local prev
		for i, v in ipairs(rec.Versions) do
			if v.Sha == rec.Current and i > 1 then prev = rec.Versions[i - 1] end
		end
		if not prev then return false, T("UI.GitHub.Err.NoEarlier") end
		rec.Current, rec.Path = prev.Sha, prev.File
		rec.Origin.Sha, rec.Origin.Date = prev.Sha, prev.Date
		local flat = id:gsub("/", "__")
		local jsonRel = "Modules/Imported/" .. flat .. ".json"
		local record = Storage.ReadJSON(jsonRel, nil)
		if type(record) == "table" then
			record.Current = prev.Sha
			record.Origin = rec.Origin
			Storage.WriteJSON(jsonRel, record)
		end
		rec.Hash = prev.Hash
		MM.fire("updated", rec)
		if rec.Loaded then MM.Reload(id) end
		return true, prev.Sha
	end

	function GH.SetPinned(id, pinned)
		local rec = MM.Modules[id]
		if not (rec and rec.Origin) then return false end
		rec.Origin.Pinned = pinned and true or false
		local jsonRel = "Modules/Imported/" .. (id:gsub("/", "__")) .. ".json"
		local record = Storage.ReadJSON(jsonRel, nil)
		if type(record) == "table" and record.Origin then
			record.Origin.Pinned = rec.Origin.Pinned
			Storage.WriteJSON(jsonRel, record)
		end
		MM.fire("updated", rec)
		return true
	end
end

-- ============================================================================
-- [QBH v4.0.0] MODULOS OFICIALES (se descargan de GitHub y se cargan solos al iniciar)
--   1) Lista CERRADA de 12 direcciones fijas del repositorio oficial (no se acepta ninguna otra direccion).
--   2) Se descargan en paralelo (4 a la vez) SIN bloquear el arranque: el Hub aparece de inmediato y cada modulo se carga en
--      cuanto esta listo.
--   3) La copia descargada se guarda en Modules/Official/. Sin conexion (o si GitHub falla) se usa esa copia; el archivo solo se
--      reescribe cuando el contenido cambio. Una respuesta que no parece codigo (pagina de error, vacia) nunca reemplaza la copia.
--   4) Se registran en el Module Manager como tipo "official": usan la misma capa ODH, aislamiento y limpieza que cualquier
--      modulo; se pueden desactivar en la pestana Modules (se recuerda) pero no eliminar.
--   5) Si el codigo de un modulo cambio en GitHub y ya estaba cargado, se recarga solo.
-- ============================================================================
do
	local MM = QBH.ModuleManager
	local T = QBH.I18n.T
	local BASE = "https://raw.githubusercontent.com/1188studiooficial-hash/QueenBee-H-Oficial-Modules/refs/heads/main/"
	local FOLDER = "Modules/Official"
	local WORKERS = 4
	-- {archivo del repositorio (ya codificado para URL), nombre que se muestra}
	local FILES = {
		{"ASTROXD_GunCustomizer.lua", "ASTROXD Gun Customizer"},
		{"ASTROXD_KnifeCustomizer.lua", "ASTROXD Knife Customizer"},
		{"BetterODH%2B.lua", "BetterODH+"},
		{"BombJumpPlus_clean.lua", "Bomb Jump Plus"},
		{"FPS_PING_GOLD.lua", "FPS Ping Gold"},
		{"GunPlus.lua", "Gun Plus"},
		{"ShiftlockTexture.lua", "Shiftlock Texture"},
		{"Visuals%20v1.3.lua", "Visuals v1.3"},
		{"coils_local_plugin.lua", "Coils"},
		{"fe_animations.lua", "FE Animations"},
		{"random_murderer_odh.lua", "Random Murderer"},
		{"teddy_gold.lua", "Teddy Gold"},
	}
	local Official = {List = {}, Busy = false, LastStats = nil}
	QBH.Official = Official

	for _, def in ipairs(FILES) do
		local decoded = def[1]:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)
		decoded = decoded:gsub("%.luau?$", "")
		local safe = decoded:gsub("[^%w_%-%.]", "_") -- nombre de archivo y de Id sin caracteres raros ("BetterODH+" -> "BetterODH_")
		table.insert(Official.List, {
			Url = BASE .. def[1], File = FOLDER .. "/" .. safe .. ".lua", Id = "official/" .. safe, Name = def[2], Status = "pending",
		})
	end

	-- Una pagina de error de GitHub, una respuesta vacia o HTML no son un modulo.
	local function looksLikeLua(body)
		if type(body) ~= "string" or #body < 20 then return false end
		local head = body:sub(1, 300):lower()
		if head:find("<!doctype", 1, true) or head:find("<html", 1, true) or head:match("^%s*404: not found") then return false end
		return true
	end

	-- Descarga (o usa la copia), registra y carga UN modulo. Devuelve true si quedo listo, y de donde salio ("github" | "cache").
	local function process(entry)
		local rel = entry.File
		local cached = nil
		if Storage.FileExists(rel) then
			local okRead, src = Storage.Read(rel)
			if okRead and looksLikeLua(src) then cached = src end
		end
		local okNet, body, code = false, nil, 0
		if QBH.Capabilities.Http then okNet, body, code = QBH.HttpGet(entry.Url) end

		local src, from
		if okNet and looksLikeLua(body) then
			src, from = body, "github"
			if body ~= cached then Storage.Write(rel, body) end
		elseif cached then
			src, from = cached, "cache"
		else
			entry.Status = "failed"
			entry.Error = okNet and "the file does not look like a module" or (code > 0 and ("HTTP " .. code) or "no connection")
			Log.warn("Official module '" .. entry.Name .. "' not available: " .. entry.Error)
			return false
		end
		if not Storage.FileExists(rel) then
			entry.Status, entry.Error = "failed", "could not save the file"
			Log.warn("Official module '" .. entry.Name .. "': " .. entry.Error)
			return false
		end

		local meta = MM.ParseMetadata(src, entry.Name)
		local hash = MM.Hash(src)
		local prev = MM.Modules[entry.Id]
		local changed = prev ~= nil and prev.Hash ~= nil and prev.Hash ~= hash
		local rec = MM.Register({
			ModuleId = entry.Id, Name = meta.Name, Author = (meta.Author ~= "Unknown" and meta.Author) or "QueenBee H",
			Description = (meta.Description ~= "" and meta.Description) or T("UI.Official.Desc"),
			Version = meta.Version, Dependencies = meta.Dependencies, Kind = "official", Path = rel, Hash = hash,
		})
		if QBH.Compat then rec.Format = QBH.Compat.Detect(src) end
		entry.Status, entry.Error, entry.From, entry.Changed, entry.New = "ready", nil, from, changed, cached == nil

		if rec.Enabled then
			local okLoad, errLoad = true, nil
			if changed and rec.Loaded then
				okLoad, errLoad = MM.Reload(rec.ModuleId) -- el codigo cambio en GitHub: se aplica sin reiniciar
			elseif not rec.Loaded then
				okLoad, errLoad = MM.Load(rec.ModuleId)
			end
			if not okLoad then
				entry.Status, entry.Error = "error", tostring(errLoad)
				return false
			end
		end
		return true
	end

	-- Sincroniza todos. force = true cuando lo pide el usuario (siempre avisa al terminar). Devuelve false, motivo si no pudo empezar.
	function Official.Sync(force)
		if Official.Busy then return false, "busy" end
		if not Storage.Available then
			QBH.Notify(T("UI.Official.NoStorage"), QBH.Palette.Danger, "x", 8)
			return false, "nostorage"
		end
		Official.Busy = true
		local stats = {ready = 0, new = 0, changed = 0, failedNames = {}}
		local nextIndex = 1
		local function finish()
			Official.Busy = false
			Official.LastStats = stats
			if #stats.failedNames > 0 then
				QBH.Notify(T("UI.Official.Failed", nil, #stats.failedNames, table.concat(stats.failedNames, ", ")), QBH.Palette.Danger, "x", 9)
			elseif force or stats.new > 0 or stats.changed > 0 then
				QBH.Notify(T("UI.Official.Done", nil, stats.ready, stats.new + stats.changed), nil, "check", 5)
			end
		end
		local function worker()
			while true do
				local entry = Official.List[nextIndex]
				nextIndex += 1
				if not entry then return end
				local okCall, okEntry = pcall(process, entry)
				if not okCall then
					entry.Status, entry.Error = "error", tostring(okEntry)
					Log.error("Official module '" .. entry.Name .. "' failed: " .. tostring(okEntry))
				end
				if entry.Status == "ready" then
					stats.ready += 1
					if entry.New then stats.new += 1 elseif entry.Changed then stats.changed += 1 end
				else
					table.insert(stats.failedNames, entry.Name)
				end
			end
		end
		local active = math.min(WORKERS, #Official.List)
		for _ = 1, active do
			task.spawn(function()
				worker()
				active -= 1
				if active == 0 then finish() end
			end)
		end
		return true
	end

	-- Arranque: no espera a las descargas.
	function Official.Start()
		task.spawn(Official.Sync, false)
	end
end

-- ============================================================================
-- [QBH v2] PARTE 7c: Capa de compatibilidad de scripts (ODH Bridge)
-- Permite cargar con el Module Manager (Local / GitHub) dos formatos de script:
--   * "odh"        plugins escritos para ODH: usan odh_shared_plugins / shared.CreateTab / shared.Notify / shared.game_name.
--   * "standalone" LocalScripts independientes con su propia interfaz (ScreenGui propio, RunService, writefile...).
-- Cada modulo se ejecuta en su propio entorno (setfenv) que:
--   - registra las Instance.new que crea y las destruye al descargar el modulo,
--   - envuelve task.spawn/defer/delay (atribuye las pestanas al modulo aunque se creen tras un task.wait y cancela los hilos),
--   - desconecta al descargar las conexiones a eventos comunes (RunService, UserInputService, Players...) creadas por el modulo
--     (requiere getconnections + getfenv; sin ellos se omite este paso),
--   - redirige writefile/readfile/isfile/... a Modules/Data/<modulo>/ (los archivos antiguos en la raiz se siguen pudiendo leer),
--   - define `script` (un LocalScript vacio) para los scripts que lo consultan.
-- Ademas publica shared.game_name / odh_shared_plugins.game_name (los plugins de ODH comprueban el juego con eso).
-- v2: reutiliza los servicios del nucleo (menos locales en el chunk principal) y, al destruir el hub, cada modulo recibe
--     primero su OnUnload y despues la limpieza de su entorno (mismo orden que MM.Unload).
-- v3: Compat.Label traducible, Compat.Summary y comprobacion "isolation" para el Centro de Diagnostico. Los modulos ODH
--     siguen funcionando igual: shared.RegisterTranslations / Translate / GetLanguage son opcionales y no cambian la API existente.
-- ============================================================================
do
	local Compat = {State = {}}
	QBH.Compat = Compat

	local MarketplaceService = game:GetService("MarketplaceService")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local chunkEnv = nil
	if getfenv then
		local okEnv, e = pcall(getfenv, 1)
		if okEnv then chunkEnv = e end
	end

	QBH.I18n.Add("en", {
		["UI.Compat.Odh"] = "ODH plugin",
		["UI.Compat.Standalone"] = "Standalone script",
		["UI.Compat.Builtin"] = "Built-in",
		["UI.Compat.Unknown"] = "Unknown",
		["UI.Diagnostics.Check.isolation"] = "Module isolation",
	})
	QBH.I18n.Add("es", {
		["UI.Compat.Odh"] = "Plugin de ODH",
		["UI.Compat.Standalone"] = "Script independiente",
		["UI.Compat.Builtin"] = "Integrado",
		["UI.Compat.Unknown"] = "Desconocido",
		["UI.Diagnostics.Check.isolation"] = "Aislamiento de módulos",
	})

	local LABEL_IDS = {odh = {"UI.Compat.Odh", "ODH plugin"}, standalone = {"UI.Compat.Standalone", "Standalone script"},
		builtin = {"UI.Compat.Builtin", "Built-in"}}
	function Compat.Label(fmt)
		local entry = LABEL_IDS[fmt] or {"UI.Compat.Unknown", "Unknown"}
		return QBH.I18n.T(entry[1], entry[2])
	end

	-- Formato -----------------------------------------------------------------------------------------------
	function Compat.Detect(src)
		src = tostring(src or "")
		if src:find("odh_shared_plugins", 1, true) or src:find("shared.CreateTab", 1, true)
			or src:find("shared.Notify", 1, true) or src:find("QueenBeeH_API", 1, true) then
			return "odh"
		end
		return "standalone"
	end

	-- Nombre del juego (shared.game_name) ------------------------------------------------------------------
	local KNOWN_PLACES = {[142823291] = "Murder Mystery 2"}
	local KNOWN_UNIVERSES = {[66654135] = "Murder Mystery 2"}
	-- Heuristica de ultimo recurso (una copia modificada de MM2 tiene los mismos Remotes, por eso NO se usa antes del nombre del lugar)
	local function remotesGuess()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		if remotes and remotes:FindFirstChild("Gameplay") and remotes:FindFirstChild("Extras") then return "Murder Mystery 2" end
		return nil
	end

	-- Nombre del lugar en Roblox -> nombre que esperan los plugins de ODH
	local function normalizeName(name)
		local l = name:lower()
		if l:find("modded", 1, true) or l:find("mmv", 1, true) or l:find("murder mystery v", 1, true) then return "Murder Mystery Modded" end
		if l:find("murder mystery 2", 1, true) or l:find("mm2", 1, true) then return "Murder Mystery 2" end
		return name
	end

	local productName -- cache: string, o false si la consulta fallo
	local function fetchProductName()
		if productName == nil then
			local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
			productName = (ok and type(info) == "table" and type(info.Name) == "string" and info.Name) or false
		end
		return productName or nil
	end

	local function setGameName(name)
		API.game_name = name
		pcall(function() shared.game_name = name end)
	end

	-- Orden: valor manual (Settings > "Game name override") > lugar conocido > nombre del lugar en Roblox > Remotes.
	-- Es sincrono (puede tardar un instante la primera vez) para que los plugins vean el nombre correcto al cargar.
	function Compat.PublishGameName()
		local override = QBH.Settings:get("gameNameOverride")
		if type(override) == "string" and override ~= "" then setGameName(override) return end
		local known = KNOWN_PLACES[game.PlaceId] or KNOWN_UNIVERSES[game.GameId]
		if known then setGameName(known) return end
		local pn = fetchProductName()
		if pn then setGameName(normalizeName(pn)) return end
		setGameName(remotesGuess() or "Unknown")
	end

	local publish = Adapter.Publish
	function Adapter.Publish()
		publish()
		QBH.Safe("game_name", Compat.PublishGameName)
	end

	-- Archivos de cada modulo (sandbox en Modules/Data/<id>/) ----------------------------------------------------
	local function sandboxRel(id, path)
		path = tostring(path or ""):gsub("\\", "/")
		path = path:gsub("^%./", ""):gsub("^/+", ""):gsub("/+$", "")
		if path:find("..", 1, true) then return nil end
		local folder = "Modules/Data/" .. tostring(id):gsub("[^%w_%-%.]", "_")
		if path == "" then return folder end
		return folder .. "/" .. path
	end

	local function makeFileApi(id)
		local F = QBH.Capabilities.FileApi
		local api = {}
		local function need(path)
			local rel = sandboxRel(id, path)
			if not rel then error("invalid path: " .. tostring(path), 3) end
			return rel
		end
		function api.writefile(path, data)
			local ok, err = Storage.Write(need(path), data)
			if not ok then error(tostring(err), 2) end
		end
		function api.readfile(path)
			local rel = need(path)
			local ok, res = Storage.Read(rel)
			if ok then return res end
			-- archivo antiguo en la raiz del executor (se lee, pero las escrituras van a la carpeta del modulo)
			if F and F.isfile and F.readfile then
				local okF, exists = pcall(F.isfile, path)
				if okF and exists then
					local okR, body = pcall(F.readfile, path)
					if okR then return body end
				end
			end
			error("file not found: " .. tostring(path), 2)
		end
		function api.isfile(path)
			local rel = sandboxRel(id, path)
			if rel and Storage.FileExists(rel) then return true end
			if F and F.isfile then
				local ok, res = pcall(F.isfile, path)
				return ok and res == true
			end
			return false
		end
		function api.isfolder(path)
			local rel = sandboxRel(id, path)
			if rel and Storage.FolderExists(rel) then return true end
			if F and F.isfolder then
				local ok, res = pcall(F.isfolder, path)
				return ok and res == true
			end
			return false
		end
		function api.makefolder(path)
			local ok, err = Storage.CreateFolder(need(path))
			if not ok then error(tostring(err), 2) end
		end
		function api.appendfile(path, data)
			local rel = need(path)
			local ok, old = Storage.Read(rel)
			local good, err = Storage.Write(rel, (ok and old or "") .. tostring(data))
			if not good then error(tostring(err), 2) end
		end
		function api.delfile(path)
			Storage.Delete(need(path))
		end
		function api.listfiles(path)
			local out = {}
			local prefix = tostring(path or ""):gsub("\\", "/"):gsub("/+$", "")
			for _, item in ipairs(Storage.List(need(path))) do
				out[#out + 1] = (prefix ~= "" and prefix .. "/" or "") .. item.Name
			end
			return out
		end
		function api.getcustomasset(path, ...)
			local rel = sandboxRel(id, path)
			local real = rel and Storage.FileExists(rel) and Storage.Path(rel) or path
			local fn = getcustomasset or getsynasset
			if not fn then error("getcustomasset is unavailable in this executor", 2) end
			return fn(real, ...)
		end
		return api
	end

	-- Entorno del modulo ----------------------------------------------------------------------------------------------
	local weak = {__mode = "k"}

	local function buildEnv(rec, state)
		local id = rec.ModuleId
		local env = {}
		local base = QBH.Env

		-- Instancias creadas por el modulo
		local instances = state.instances
		env.Instance = setmetatable({
			new = function(class, parent)
				local obj = Instance.new(class, parent)
				instances[obj] = true
				return obj
			end,
		}, {__index = Instance})

		-- Hilos creados por el modulo (y atribucion de pestanas)
		local threads = state.threads
		local function owned(fn)
			if type(fn) ~= "function" then return fn end
			return function(...)
				Adapter.OwnerByThread[coroutine.running()] = id
				return fn(...)
			end
		end
		env.task = setmetatable({
			spawn = function(fn, ...)
				local th = task.spawn(owned(fn), ...)
				threads[th] = true
				return th
			end,
			defer = function(fn, ...)
				local th = task.defer(owned(fn), ...)
				threads[th] = true
				return th
			end,
			delay = function(t, fn, ...)
				local th = task.delay(t, owned(fn), ...)
				threads[th] = true
				return th
			end,
		}, {__index = task})

		-- script
		local okS, stub = pcall(function()
			local s = Instance.new("LocalScript")
			s.Name = tostring(rec.Name or id)
			return s
		end)
		if okS and stub then
			instances[stub] = true
			pcall(function()
				local lp = Players.LocalPlayer
				stub.Parent = lp and lp:FindFirstChildOfClass("PlayerScripts")
			end)
			env.script = stub
		end

		-- Archivos
		if Storage.Available and QBH.Settings:get("compatSandboxFiles") ~= false then
			for name, fn in pairs(makeFileApi(id)) do env[name] = fn end
			state.sandbox = true
		end

		if getgenv and type(base) == "table" then
			setmetatable(env, {__index = base})
		else
			setmetatable(env, {__index = function(_, k)
				local v = base and base[k]
				if v == nil and chunkEnv then v = chunkEnv[k] end
				return v
			end})
		end
		return env
	end

	-- Compilacion ----------------------------------------------------------------------------------------------------
	-- Devuelve la funcion lista para ejecutar (con su entorno) o nil, error.
	function Compat.Compile(rec, src)
		rec.Format = Compat.Detect(src)
		local compiled, err = loadstring(src, "=" .. rec.ModuleId)
		if not compiled then return nil, err end
		Compat.Cleanup(rec.ModuleId) -- una recarga empieza limpia
		local state = {instances = setmetatable({}, weak), threads = setmetatable({}, weak), format = rec.Format}
		Compat.State[rec.ModuleId] = state
		if type(setfenv) == "function" then
			state.env = buildEnv(rec, state)
			local ok, serr = pcall(setfenv, compiled, state.env)
			if not ok then
				state.env = nil
				Log.warn("Compat: setfenv failed for " .. rec.ModuleId .. " (" .. tostring(serr) .. "); running without isolation")
			end
		else
			Log.warn("Compat: this executor has no setfenv; " .. rec.ModuleId .. " runs without isolation (no automatic cleanup)")
		end
		rec.Isolated = state.env ~= nil
		return compiled
	end

	-- Conexiones del modulo a eventos comunes ------------------------------------------------------------------------
	local function commonSignals()
		local list = {}
		local function add(parent, name)
			local ok, sig = pcall(function() return parent[name] end)
			if ok and typeof(sig) == "RBXScriptSignal" then list[#list + 1] = sig end
		end
		for _, n in ipairs({"Heartbeat", "RenderStepped", "Stepped", "PreRender", "PreSimulation", "PostSimulation"}) do add(RunService, n) end
		for _, n in ipairs({"InputBegan", "InputChanged", "InputEnded", "TouchTap", "TouchStarted", "TouchMoved", "TouchEnded", "JumpRequest", "WindowFocused", "WindowFocusReleased"}) do add(UserInputService, n) end
		for _, n in ipairs({"PlayerAdded", "PlayerRemoving"}) do add(Players, n) end
		local lp = Players.LocalPlayer
		if lp then for _, n in ipairs({"CharacterAdded", "CharacterRemoving", "Chatted", "Idled"}) do add(lp, n) end end
		for _, n in ipairs({"DescendantAdded", "DescendantRemoving", "ChildAdded", "ChildRemoved"}) do add(workspace, n) end
		return list
	end

	local function disconnectModuleConnections(env)
		if not (getconnections and getfenv and env) then return 0 end
		local count = 0
		for _, sig in ipairs(commonSignals()) do
			local ok, conns = pcall(getconnections, sig)
			if ok and type(conns) == "table" then
				for _, c in ipairs(conns) do
					pcall(function()
						local fn = c.Function
						if type(fn) == "function" and getfenv(fn) == env then
							c:Disconnect()
							count += 1
						end
					end)
				end
			end
		end
		return count
	end

	-- Limpieza al descargar ----------------------------------------------------------------------------------------------
	function Compat.Cleanup(id)
		local state = Compat.State[id]
		if not state then return end
		Compat.State[id] = nil
		local me = coroutine.running()
		for th in pairs(state.threads) do
			if th ~= me then pcall(task.cancel, th) end
		end
		for th, owner in pairs(Adapter.OwnerByThread) do
			if owner == id and th ~= me then
				pcall(task.cancel, th)
				Adapter.OwnerByThread[th] = nil
			end
		end
		local conns = disconnectModuleConnections(state.env)
		local destroyed = 0
		for inst in pairs(state.instances) do
			pcall(function() inst:Destroy() end)
			destroyed += 1
		end
		Log.info(("Compat cleanup %s: %d instances, %d connections"):format(id, destroyed, conns))
	end

	-- [QBH v3] Resumen para el Centro de Diagnostico: que puede aislar este executor y cuantos modulos externos cargados
	-- corren aislados. Solo lee datos que el gestor ya conoce (no ejecuta ni descarga nada).
	function Compat.Summary()
		local info = {
			setfenv = type(setfenv) == "function", getfenv = type(getfenv) == "function",
			getconnections = type(getconnections) == "function", sandboxFiles = Storage.Available and QBH.Settings:get("compatSandboxFiles") ~= false,
			Loaded = 0, Isolated = 0, NotIsolated = {},
		}
		local mm = QBH.ModuleManager
		if mm then
			for _, rec in pairs(mm.Modules) do
				if rec.Loaded and rec.Kind ~= "builtin" then
					info.Loaded += 1
					if rec.Isolated then
						info.Isolated += 1
					else
						table.insert(info.NotIsolated, rec.Name)
					end
				end
			end
			table.sort(info.NotIsolated)
		end
		return info
	end

	local D = QBH.Diagnostics
	if D and D.RegisterCheck then
		D.RegisterCheck({id = "isolation", nameId = "UI.Diagnostics.Check.isolation", Run = function()
			local s = Compat.Summary()
			local data = {setfenv = s.setfenv, getfenv = s.getfenv, getconnections = s.getconnections, sandboxFiles = s.sandboxFiles,
				loaded = s.Loaded, isolated = s.Isolated}
			if not s.setfenv then
				return "warn", "this executor has no setfenv: external modules run without isolation or automatic cleanup", data
			end
			if #s.NotIsolated > 0 then
				local names = {}
				for i = 1, math.min(#s.NotIsolated, 4) do names[i] = s.NotIsolated[i] end
				local extra = #s.NotIsolated > 4 and (" +" .. (#s.NotIsolated - 4)) or ""
				return "warn", ("%d of %d external modules run without isolation: %s%s"):format(#s.NotIsolated, s.Loaded, table.concat(names, ", "), extra), data
			end
			if not s.getconnections then
				return "warn", "getconnections is unavailable: event connections of modules cannot be released automatically on unload", data
			end
			if s.Loaded == 0 then return "ok", "isolation available (no external modules loaded)", data end
			return "ok", ("%d of %d external modules run isolated"):format(s.Isolated, s.Loaded), data
		end})
	end

	-- Al destruir QueenBee H tambien se limpian los modulos con entorno propio
	local destroy = QBH.Destroy
	function QBH.Destroy(...)
		-- primero los OnUnload (el modulo aun conserva su entorno e instancias) y despues la limpieza; task.spawn evita que un
		-- hook que espere bloquee la destruccion del hub
		local mm = QBH.ModuleManager
		if mm then
			local hooks = mm.Hooks
			mm.Hooks = {}
			for id, list in pairs(hooks) do
				for _, hook in ipairs(list) do task.spawn(QBH.Safe, "OnUnload " .. tostring(id), hook) end
			end
		end
		for id in pairs(table.clone(Compat.State)) do pcall(Compat.Cleanup, id) end
		return destroy(...)
	end
end
-- ============================================================================
-- [QBH v2] PARTE 8: Pestanas integradas (Modules / GitHub / Settings)
-- Se construyen con la MISMA API publica (shared.CreateTab -> AddSection -> Add*), asi que prueban el adaptador.
-- Pertenecen al modulo interno "QBH" (siempre aparecen primero en la lista).
-- v2: la lista de modulos es incremental (solo se crea, actualiza o destruye la fila afectada; antes cada cambio destruia y
--     reconstruia toda la seccion) y Settings muestra la migracion de datos, la estructura de carpetas y el estado del rendimiento.
-- v3: todo el texto es traducible (ES/EN). Los nombres de los controles que ya existian se CONSERVAN en ingles (son los ids de
--     configuracion: asi los valores guardados siguen valiendo) y se traducen con un diccionario; los textos largos o con datos
--     usan IDs. Nuevo selector de idioma en Settings (sin reiniciar). Confirmaciones antes de eliminar un modulo, volver a una
--     version anterior, revocar confianza, quitar un favorito, importar un tema o restablecer datos.
-- ============================================================================
do
	-- [QBH v3] Este bloque va dentro de su propia funcion para no sumar sus locales a los del chunk principal (limite de 200).
	local function buildModulesGitHubSettingsTabs()
	local MM, GH = QBH.ModuleManager, QBH.GitHub
	local RED = QBH.Palette.Danger
	local T = QBH.I18n.T

	-- ---- Diccionario de esta parte: tr(clave, espanol, ingles). Si la clave es el texto original en ingles no hace falta el 3.º. ----
	local EN, ES = {}, {}
	local function tr(key, es, en)
		ES[key] = es
		EN[key] = en or key
	end

	-- Pestanas
	tr("UI.Tab.Modules", "Módulos", "Modules")
	tr("UI.Tab.GitHub", "GitHub", "GitHub")
	tr("UI.Tab.Settings", "Ajustes", "Settings")

	-- Modules
	tr("Module Manager", "Gestor de módulos")
	tr("Local, GitHub and built-in modules", "Módulos locales, de GitHub e integrados")
	tr("Local modules folder", "Carpeta de módulos locales")
	tr("Installed modules", "Módulos instalados")
	tr("Enabled", "Activado")
	tr("State", "Estado")
	tr("Details", "Detalles")
	tr("Reload", "Recargar")
	tr("Update", "Actualización")
	tr("Pin this version (skip update checks)", "Fijar esta versión (omitir la búsqueda de actualizaciones)")
	tr("Remove", "Eliminar")
	tr("Rescan local modules", "Reescanear módulos locales")
	tr("Check GitHub updates", "Buscar actualizaciones de GitHub")
	tr("UI.Mod.FolderBody", "%s\nColoca ahí archivos .lua y pulsa Reescanear.\nEncabezado opcional: Name:, Author:, Description:, Version:, Dependencies:",
		"%s\nDrop .lua files there and press Rescan.\nOptional header: Name:, Author:, Description:, Version:, Dependencies:")
	tr("UI.Mod.State.Error", "Error: %s", "Error: %s")
	tr("UI.Mod.State.Disabled", "Desactivado", "Disabled")
	tr("UI.Mod.State.Stale", "Cargado (el archivo cambió: recarga)", "Loaded (file changed: reload)")
	tr("UI.Mod.State.Loaded", "Cargado", "Loaded")
	tr("UI.Mod.State.Idle", "Activado (sin cargar)", "Enabled (not loaded)")
	tr("UI.Mod.Kind.builtin", "Integrado", "Built-in")
	tr("UI.Mod.Kind.local", "Local", "Local")
	tr("UI.Mod.Kind.imported", "Importado", "Imported")
	-- [QBH v4.0.0] Modulos oficiales
	tr("UI.Mod.Kind.official", "Oficial", "Official")
	tr("Update official modules", "Actualizar módulos oficiales")
	tr("UI.Official.Desc", "Módulo oficial de QueenBee H.", "Official QueenBee H module.")
	tr("UI.Official.Updating", "Actualizando módulos oficiales...", "Updating official modules...")
	tr("UI.Official.Busy", "Los módulos oficiales ya se están actualizando.", "Official modules are already updating.")
	tr("UI.Official.NoStorage", "Los módulos oficiales necesitan guardar archivos y este ejecutor no lo permite.", "Official modules need to save files and this executor does not allow it.")
	tr("UI.Official.Failed", "%d módulo(s) oficial(es) no se pudieron cargar: %s", "%d official module(s) could not be loaded: %s")
	tr("UI.Official.Done", "Módulos oficiales: %d listos (%d nuevos o actualizados)", "Official modules: %d ready (%d new or updated)")
	tr("UI.Mod.Author", "Autor: %s", "Author: %s")
	tr("UI.Mod.Type", "Tipo: %s   |   Id: %s", "Type: %s   |   Id: %s")
	tr("UI.Mod.Format", "Formato: %s", "Format: %s")
	tr("UI.Mod.FormatPending", "se detecta al cargar", "detected on load")
	tr("UI.Mod.Deps", "Dependencias: %s", "Dependencies: %s")
	tr("UI.Mod.Source", "Origen: %s/%s  %s", "Source: %s/%s  %s")
	tr("UI.Mod.Version", "Versión: %s  (%s)", "Version: %s  (%s)")
	tr("UI.Mod.UnknownDate", "fecha desconocida", "unknown date")
	tr("UI.Mod.UpdateTo", "Actualizar a %s", "Update to %s")
	tr("UI.Mod.RollbackTo", "Volver a %s", "Roll back to %s")
	tr("UI.Mod.RemoveTitle", "¿Eliminar módulo?", "Remove module?")
	tr("UI.Mod.RemoveBody", "%s se borrará del disco junto con sus valores guardados.", "%s will be deleted from disk together with its saved values.")
	tr("UI.Mod.Remove", "Eliminar", "Remove")
	tr("UI.Mod.RollbackTitle", "¿Volver a la versión anterior?", "Roll back to the previous version?")
	tr("UI.Mod.RollbackBody", "%s volverá a la versión %s. Cambia el código que se ejecuta; la versión actual se conserva en disco.",
		"%s will go back to version %s. This changes the code that runs; the current version stays on disk.")
	tr("UI.Mod.Rollback", "Volver", "Roll back")
	tr("UI.Mod.Updated", "%s actualizado", "%s updated")
	tr("UI.Mod.RolledBack", "%s volvió a %s", "%s rolled back to %s")
	tr("UI.Mod.Found", "%d módulo(s) local(es) encontrado(s)", "%d local module(s) found")
	tr("UI.Mod.Checking", "Buscando actualizaciones...", "Checking for updates...")
	tr("UI.Mod.Updates", "%d actualización(es) disponible(s)", "%d update(s) available")
	tr("UI.Mod.UpToDate", "Todo está actualizado", "Everything is up to date")
	tr("UI.Mod.Empty", "Aún no hay módulos. Añade archivos .lua a Modules/Local o importa uno desde GitHub.",
		"No modules yet. Add .lua files to Modules/Local or import one from GitHub.")

	-- GitHub
	tr("Add module from GitHub", "Añadir módulo desde GitHub")
	tr("Repository, raw URL, user/repo:file.lua or ...@commit (pinned)", "Repositorio, URL raw, usuario/repo:archivo.lua o ...@commit (fijado)")
	tr("github.com/user/repo  |  raw URL  |  user/repo:file.lua  |  ...@commit", "github.com/usuario/repo  |  URL raw  |  usuario/repo:archivo.lua  |  ...@commit")
	tr("Inspect", "Inspeccionar")
	tr("Status", "Estado")
	tr("Inspection", "Inspección")
	tr("Review everything before you authorize", "Revisa todo antes de autorizar")
	tr("Lua file", "Archivo Lua")
	tr("Repository", "Repositorio")
	tr("Commit", "Commit")
	tr("Trust", "Confianza")
	tr("Module", "Módulo")
	tr("Security scan", "Análisis de seguridad")
	tr("Code preview", "Vista previa del código")
	tr("Authorize & import", "Autorizar e importar")
	tr("Discard", "Descartar")
	tr("Favorite sources", "Fuentes favoritas")
	tr("Saved addresses you use often", "Direcciones guardadas que usas con frecuencia")
	tr("Saved sources", "Fuentes guardadas")
	tr("Save current address as favorite", "Guardar la dirección actual como favorita")
	tr("Remove selected favorite", "Quitar la favorita seleccionada")
	tr("Trusted sources", "Fuentes de confianza")
	tr("Repositories and commits you authorized", "Repositorios y commits que autorizaste")
	tr("Registry", "Registro")
	tr("Revoke trust for selected repository", "Revocar la confianza del repositorio seleccionado")
	tr("UI.GhTab.Idle", "Inactivo", "Idle")
	tr("UI.GhTab.Inspecting", "Inspeccionando...", "Inspecting...")
	tr("UI.GhTab.Ready", "Listo para revisar", "Ready to review")
	tr("UI.GhTab.Imported", "Importado", "Imported")
	tr("UI.GhTab.Wait", "Ya hay una operación en curso, espera un momento", "Already working, please wait")
	tr("UI.GhTab.ImportedOk", "Módulo importado y registrado", "Module imported and registered")
	tr("UI.GhTab.Pinned", " (fijado)", " (pinned)")
	tr("UI.GhTab.Authorized", "Commit ya autorizado", "Commit already authorized")
	tr("UI.GhTab.NotAuthorized", "Aún sin autorizar", "Not authorized yet")
	tr("UI.GhTab.Nothing", "Todavía no se ha inspeccionado nada.", "Nothing inspected yet.")
	tr("UI.GhTab.Name", "Nombre: %s", "Name: %s")
	tr("UI.GhTab.AuthorVer", "Autor: %s   |   v%s", "Author: %s   |   v%s")
	tr("UI.GhTab.File", "Archivo: %s  (%d líneas)", "File: %s  (%d lines)")
	tr("UI.GhTab.CommitMsg", "Commit: %s", "Commit: %s")
	tr("UI.GhTab.Large", "Nota: el repositorio es grande; la lista de archivos puede estar incompleta.", "Note: the repository is large; the file list may be incomplete.")
	tr("UI.GhTab.NoRisk", "No se detectaron patrones de riesgo. Es solo una revisión rápida: lee el código de todos modos.",
		"No risky patterns detected. This is only a quick check: still read the code.")
	tr("UI.GhTab.FavSaved", "Guardada en favoritas", "Saved to favorites")
	tr("UI.GhTab.FavRemoveTitle", "¿Quitar favorita?", "Remove favorite?")
	tr("UI.GhTab.FavRemoveBody", "Se quitará de tu lista:\n%s", "It will be removed from your list:\n%s")
	tr("UI.GhTab.FavRemove", "Quitar", "Remove")
	tr("UI.GhTab.RevokeTitle", "¿Revocar la confianza?", "Revoke trust?")
	tr("UI.GhTab.RevokeBody", "%s volverá a pedir autorización en cada commit. Los módulos ya importados no se borran.",
		"%s will ask for authorization again on every commit. Modules already imported are not deleted.")
	tr("UI.GhTab.Revoke", "Revocar", "Revoke")
	tr("UI.GhTab.Revoked", "Confianza revocada para %s", "Trust revoked for %s")
	tr("UI.GhTab.Commit1", "%s  (%d commit)", "%s  (%d commit)")
	tr("UI.GhTab.CommitN", "%s  (%d commits)", "%s  (%d commits)")
	tr("UI.GhTab.NoTrusted", "Todavía no se ha autorizado nada.", "Nothing authorized yet.")

	-- Settings
	tr("Language", "Idioma")
	tr("Changes apply immediately, without restarting", "Los cambios se aplican al instante, sin reiniciar")
	tr("Translations", "Traducciones")
	tr("Coverage", "Cobertura")
	tr("Reload language files", "Recargar archivos de idioma")
	tr("Export translation template", "Exportar plantilla de traducción")
	tr("UI.Set.LangBody", "Los textos salen del diccionario integrado, de los archivos de Language/Custom y de las traducciones que aportan los módulos. Si falta un texto se muestra el inglés o el texto original del módulo; nunca queda un rótulo vacío.",
		"Texts come from the built-in dictionary, from files in Language/Custom and from translations provided by modules. If a text is missing, English or the module's own text is shown; a label is never left empty.")
	tr("UI.Set.LangLoaded", "%d archivo(s) de idioma cargado(s), %d con error", "%d language file(s) loaded, %d failed")
	tr("UI.Set.TemplateSaved", "Plantilla guardada en %s", "Template saved to %s")
	tr("Theme", "Tema")
	tr("Colors are saved automatically", "Los colores se guardan automáticamente")
	tr("Accent color", "Color de acento")
	tr("Primary color", "Color primario")
	tr("Secondary color", "Color secundario")
	tr("Text color", "Color del texto")
	tr("Theme code (paste and press OK to import)", "Código de tema (pega y pulsa OK para importar)")
	tr("Export theme code", "Exportar código de tema")
	tr("Reset theme", "Restablecer tema")
	tr("UI.Set.ThemeImported", "Tema importado", "Theme imported")
	tr("UI.Set.ThemeInvalid", "Código de tema no válido: %s", "Invalid theme code: %s")
	tr("UI.Set.ThemeCopied", "Código de tema copiado al portapapeles", "Theme code copied to the clipboard")
	tr("UI.Set.ThemeInBox", "setclipboard no está disponible: el código está en la caja de arriba", "setclipboard is unavailable: the code is in the box above")
	tr("UI.Set.ImportThemeTitle", "¿Importar este tema?", "Import this theme?")
	tr("UI.Set.ImportThemeBody", "Reemplaza los colores actuales. Puedes volver al aspecto original desde Restablecer tema.",
		"This replaces the current colors. You can go back to the original look with Reset theme.")
	tr("UI.Set.Import", "Importar", "Import")
	tr("UI.Set.ResetThemeTitle", "¿Restablecer el tema?", "Reset the theme?")
	tr("UI.Set.ResetThemeBody", "Los colores vuelven a los valores originales.", "Colors go back to their original values.")
	tr("UI.Set.Reset", "Restablecer", "Reset")
	tr("Behavior", "Comportamiento")
	tr("Saved values fire callbacks on start", "Los valores guardados ejecutan su acción al iniciar")
	tr("What does this do?", "¿Qué hace esto?")
	tr("UI.Set.BehaviorBody", "Activado: un interruptor, control deslizante o desplegable restaurado desde tu configuración guardada ejecuta su acción una vez al iniciar (así las funciones vuelven activadas). Desactivado: los valores solo se restauran visualmente.",
		"When on, a toggle/slider/dropdown restored from your saved config calls its callback once at start (so features come back on). When off, values are restored visually only.")
	tr("Script compatibility", "Compatibilidad de scripts")
	tr("ODH plugins and standalone scripts", "Plugins de ODH y scripts independientes")
	tr("Save module files in their own folder", "Guardar los archivos de cada módulo en su propia carpeta")
	tr("Module files", "Archivos de módulos")
	tr("UI.Set.CompatBody", "Activado: writefile/readfile/isfile... que llame un módulo se redirigen a Modules/Data/<módulo>/ dentro de la carpeta de QueenBee H (los archivos antiguos en la raíz del executor se siguen pudiendo leer). Se aplica la próxima vez que cargue un módulo.",
		"When on, writefile/readfile/isfile... called by a module are redirected to Modules/Data/<module>/ inside the QueenBee H folder (old files in the executor root can still be read). Applies the next time a module loads.")
	tr("Game name override (ODH plugins check shared.game_name)", "Nombre de juego manual (los plugins de ODH comprueban shared.game_name)")
	tr("Current game name", "Nombre de juego actual")
	tr("Game name", "Nombre del juego")
	tr("UI.Set.GameBody", "Se detecta automáticamente (Murder Mystery 2 se reconoce). Escribe un nombre solo si un plugin de ODH se niega a cargar porque espera otro, por ejemplo Murder Mystery Modded. Vacío = automático.",
		"Detected automatically (Murder Mystery 2 is recognised). Type a name only if an ODH plugin refuses to load because it expects a different one, for example Murder Mystery Modded. Empty = automatic.")
	tr("UI.Set.GameSet", "shared.game_name = %s. Recarga el plugin para aplicarlo.", "shared.game_name = %s. Reload the plugin to apply it.")
	tr("System", "Sistema")
	tr("Persistent storage", "Almacenamiento persistente")
	tr("Available", "Disponible")
	tr("Unavailable", "No disponible")
	tr("HTTP requests", "Peticiones HTTP")
	tr("loadstring", "loadstring")
	tr("Data folder", "Carpeta de datos")
	tr("Folders", "Carpetas")
	tr("Nothing will be saved", "No se guardará nada")
	tr("UI.Set.MissingFns", "Funciones del executor que faltan: %s", "Missing executor functions: %s")
	tr("UI.Set.FoldersBody", "Config/   Modules/ (Local, Imported, BuiltIn, Data)   Settings/   Themes/ (Custom, Export, Import)   Profiles/   Backups/   Shortcuts/   Language/   Diagnostics/   MM2/   Cache/   Logs/",
		"Config/   Modules/ (Local, Imported, BuiltIn, Data)   Settings/   Themes/ (Custom, Export, Import)   Profiles/   Backups/   Shortcuts/   Language/   Diagnostics/   MM2/   Cache/   Logs/")
	tr("Previous data", "Datos anteriores")
	tr("Previous folder (kept untouched)", "Carpeta anterior (sin tocar)")
	tr("UI.Set.PrevBody", "%s\nAhí no se borró ni se modificó nada. Puedes eliminarla tú cuando compruebes que todo pasó bien.",
		"%s\nNothing was deleted or modified there. You can remove it yourself once you checked that everything came over.")
	tr("Check previous data again", "Comprobar de nuevo los datos anteriores")
	tr("UI.Set.Mig.NoStorage", "Almacenamiento no disponible", "Storage unavailable")
	tr("UI.Set.Mig.Failed", "%d/%d copiados, %d con error", "%d/%d copied, %d failed")
	tr("UI.Set.Mig.Copied", "%d copiados, %d conservados", "%d copied, %d kept")
	tr("UI.Set.Mig.Already", "Ya migrado", "Already migrated")
	tr("UI.Set.Mig.None", "Nada que migrar", "Nothing to migrate")
	tr("UI.Set.NoPrev", "No se encontró una carpeta de datos anterior", "No previous data folder found")
	tr("UI.Set.PrevFailed", "%d archivo(s) no se pudieron copiar (mira el registro)", "%d file(s) could not be copied (see the log)")
	tr("UI.Set.PrevDone", "%d copiados, %d ya presentes", "%d copied, %d already present")
	tr("UI.Set.NoStorage", "El almacenamiento persistente no está disponible", "Persistent storage is unavailable")
	tr("Performance", "Rendimiento")
	tr("Connections and animations", "Conexiones y animaciones")
	tr("Active connections", "Conexiones activas")
	tr("Frame loops", "Bucles por fotograma")
	tr("Running animations", "Animaciones en curso")
	tr("Background tasks", "Tareas en segundo plano")
	tr("Refresh statistics", "Actualizar estadísticas")
	tr("Automatic savings", "Ahorro automático")
	tr("UI.Set.PerfBody", "Con el panel cerrado, las animaciones y efectos de la interfaz se pausan (solo queda activo el icono minimizado). El ESP y bucles similares funcionan solo mientras su interruptor está activado, y las conexiones de un módulo se liberan al descargarlo.",
		"With the panel closed, interface animations and effects pause (only the minimized icon stays active). ESP and similar loops run only while their toggle is on, and a module's connections are released when it is unloaded.")
	tr("Save log now", "Guardar el registro ahora")
	tr("UI.Set.LogSaved", "Registro guardado en Logs/Errors.txt", "Log saved to Logs/Errors.txt")
	tr("UI.Set.LogNoStorage", "Almacenamiento no disponible: el registro no se guardó", "Storage unavailable: log not saved")
	tr("Reset saved control values", "Restablecer valores guardados de los controles")
	tr("UI.Set.ResetValuesTitle", "¿Restablecer los valores guardados?", "Reset saved values?")
	tr("UI.Set.ResetValuesBody", "Se olvidarán todos los interruptores, controles deslizantes, desplegables y colores guardados. Reinicia QueenBee H para aplicarlo. Tus perfiles y copias no se tocan.",
		"All saved toggles, sliders, dropdowns and colors will be forgotten. Restart QueenBee H to apply. Your profiles and backups are not touched.")
	tr("UI.Set.ValuesCleared", "Valores guardados borrados", "Saved values cleared")
	tr("Close QueenBee H", "Cerrar QueenBee H")
	tr("UI.Set.CloseTitle", "¿Cerrar QueenBee H?", "Close QueenBee H?")
	tr("UI.Set.CloseBody", "La interfaz se quitará. Ejecuta el script otra vez para recuperarla.", "The interface will be removed. Run the script again to bring it back.")
	tr("UI.Set.Close", "Cerrar", "Close")
	QBH.I18n.Add("en", EN)
	QBH.I18n.Add("es", ES)

	local onLang = {} -- funciones que rehacen texto dinamico al cambiar de idioma

	local function esc(s) return (tostring(s or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end
	local function short(sha) return tostring(sha or ""):sub(1, 7) end
	local function day(date)
		if not date then return T("UI.Mod.UnknownDate") end
		return (tostring(date):gsub("T", " "):gsub("Z", " UTC"))
	end
	local function fail(msg) QBH.Notify(tostring(msg), RED, "x", 7) end

	-- Crea una pestana del modulo interno "QBH". name = id (no cambia nunca); titleId = rotulo traducible del boton.
	local function newTab(name, titleId)
		local ok, tab = Adapter.RunAs("QBH", API.CreateTab, name)
		if not ok then
			Log.error("Could not create tab '" .. name .. "': " .. tostring(tab))
			return nil
		end
		tab.TitleId = titleId
		return tab
	end

	-- ========================================================================
	-- Pestana MODULES (Module Manager)
	-- ========================================================================
	local modulesTab = newTab("Modules", "UI.Tab.Modules")
	local actions = modulesTab:AddSection("Module Manager", "Local, GitHub and built-in modules")
	local folderP = actions:AddParagraph("Local modules folder", T("UI.Mod.FolderBody", nil, esc(QBH.Root .. "/Modules/Local")))
	table.insert(onLang, function() folderP:SetValue(T("UI.Mod.FolderBody", nil, esc(QBH.Root .. "/Modules/Local"))) end)

	local listSec = modulesTab:AddSection("Installed modules", nil)
	local emptyLabel = nil
	local refs = {} -- ModuleId -> {sig, state, toggle, folder}

	local function stateOf(rec)
		if rec.Error then return T("UI.Mod.State.Error", nil, rec.Error), "error" end
		if not rec.Enabled then return T("UI.Mod.State.Disabled"), "warn" end
		if rec.Loaded then
			if rec.Stale then return T("UI.Mod.State.Stale"), "warn" end
			return T("UI.Mod.State.Loaded"), "ok"
		end
		return T("UI.Mod.State.Idle"), "info"
	end

	-- La firma incluye el idioma: al cambiarlo las filas se rehacen con su texto traducido.
	local function sig(rec)
		return table.concat({
			tostring(rec.Current), tostring(rec.UpdateAvailable and rec.UpdateAvailable.Sha),
			tostring(rec.Origin and rec.Origin.Pinned), tostring(#(rec.Versions or {})), tostring(rec.Version), QBH.I18n.Current,
		}, "|")
	end

	local function buildModule(rec)
		local id = rec.ModuleId
		local version = (rec.Version or "") ~= "" and (" v" .. rec.Version) or ""
		local f = listSec:AddFolder(rec.Name .. version, false)
		local entry = {sig = sig(rec), folder = f}
		refs[id] = entry

		-- Enabled: el Module Manager es la fuente de verdad. AddToggle restaura/dispara valores guardados,
		-- por eso se ignora cualquier llamada cuyo estado no coincida con el valor actual del toggle.
		local tg
		tg = f:AddToggle("Enabled", function(state)
			if tg and state ~= tg.Value then return end
			MM.SetEnabled(id, state)
		end)
		tg:SetValue(rec.Enabled, true)
		entry.toggle = tg
		entry.state = f:AddStatus("State", stateOf(rec))

		local lines = {}
		if (rec.Description or "") ~= "" then table.insert(lines, esc(rec.Description)) end
		table.insert(lines, T("UI.Mod.Author", nil, esc(rec.Author)))
		table.insert(lines, T("UI.Mod.Type", nil, T("UI.Mod.Kind." .. rec.Kind, rec.Kind), esc(id)))
		if rec.Kind ~= "builtin" then
			table.insert(lines, T("UI.Mod.Format", nil, rec.Format and QBH.Compat.Label(rec.Format) or T("UI.Mod.FormatPending")))
		end
		if #rec.Dependencies > 0 then table.insert(lines, T("UI.Mod.Deps", nil, esc(table.concat(rec.Dependencies, ", ")))) end
		if rec.Origin then
			table.insert(lines, T("UI.Mod.Source", nil, esc(rec.Origin.User), esc(rec.Origin.Repo), esc(rec.Origin.Path)))
			table.insert(lines, T("UI.Mod.Version", nil, short(rec.Current), day(rec.Origin.Date)))
		end
		f:AddParagraph("Details", table.concat(lines, "\n"))

		f:AddButton("Reload", function()
			task.spawn(function()
				local ok, err = MM.Reload(id)
				if not ok then fail(rec.Name .. ": " .. tostring(err)) end
			end)
		end)

		if rec.Kind == "imported" and rec.Origin then
			if rec.UpdateAvailable then
				f:AddStatus("Update", ("%s  (%s)"):format(short(rec.UpdateAvailable.Sha), day(rec.UpdateAvailable.Date)), "warn")
				f:AddButton(T("UI.Mod.UpdateTo", nil, short(rec.UpdateAvailable.Sha)), function()
					task.spawn(function()
						-- GH.Update vuelve a pedir autorizacion del commit nuevo (y avisa de que reemplaza la version actual)
						local ok, res = GH.Update(id)
						if ok then
							QBH.Notify(T("UI.Mod.Updated", nil, rec.Name), nil, "check")
						elseif res ~= "rejected" then
							fail(res)
						end
					end)
				end)
			end
			for i, v in ipairs(rec.Versions or {}) do
				if v.Sha == rec.Current and i > 1 then
					local prevSha = rec.Versions[i - 1].Sha
					f:AddButton(T("UI.Mod.RollbackTo", nil, short(prevSha)), function()
						task.spawn(function()
							-- cambia el codigo que se ejecuta: siempre se confirma
							if not FUNCTIONS.confirm(T("UI.Mod.RollbackTitle"), T("UI.Mod.RollbackBody", nil, rec.Name, short(prevSha)), "UI.Mod.Rollback") then return end
							local ok, res = GH.Rollback(id)
							if ok then QBH.Notify(T("UI.Mod.RolledBack", nil, rec.Name, short(res)), nil, "check") else fail(res) end
						end)
					end)
				end
			end
			local pin
			pin = f:AddToggle("Pin this version (skip update checks)", function(state)
				if pin and state ~= pin.Value then return end
				GH.SetPinned(id, state)
			end)
			pin:SetValue(rec.Origin.Pinned == true, true)
		end

		if rec.Kind ~= "builtin" and rec.Kind ~= "official" then -- [QBH v4.0.0] los oficiales no se eliminan (se desactivan)
			f:AddButton("Remove", function()
				task.spawn(function()
					if FUNCTIONS.confirm(T("UI.Mod.RemoveTitle"), T("UI.Mod.RemoveBody", nil, rec.Name), "UI.Mod.Remove") then
						local ok, err = MM.Remove(id)
						if not ok then fail(err) end
					end
				end)
			end)
		end
	end

	local function dropRow(id)
		local e = refs[id]
		refs[id] = nil
		if e and e.folder and e.folder.Alive then e.folder:Destroy() end
	end

	-- Sincroniza las filas con el Module Manager: crea las que faltan, destruye las sobrantes, rehace SOLO las que cambiaron
	-- (version, actualizacion disponible, fijado, idioma) y reordena. Las demas filas no se tocan.
	local function syncList()
		local list = MM.List()
		local present = {}
		for _, rec in ipairs(list) do present[rec.ModuleId] = true end
		for id in pairs(table.clone(refs)) do
			if not present[id] then dropRow(id) end
		end
		for i, rec in ipairs(list) do
			local e = refs[rec.ModuleId]
			if e and e.sig ~= sig(rec) then
				dropRow(rec.ModuleId)
				e = nil
			end
			if not e then QBH.Safe("module row " .. rec.Name, buildModule, rec) end
			e = refs[rec.ModuleId]
			if e and e.folder.Control then e.folder.Control.Holder.LayoutOrder = i end
		end
		if #list == 0 then
			if not emptyLabel then
				emptyLabel = listSec:AddLabel("UI.Mod.Empty")
			end
		elseif emptyLabel then
			emptyLabel:Destroy()
			emptyLabel = nil
		end
	end

	local syncQueued = false
	local function queueSync()
		if syncQueued then return end
		syncQueued = true
		task.defer(function()
			syncQueued = false
			QBH.Safe("sync modules tab", syncList)
		end)
	end

	actions:AddButton("Rescan local modules", function()
		local n = MM.ScanLocal()
		task.spawn(MM.LoadAll)
		queueSync()
		QBH.Notify(T("UI.Mod.Found", nil, n), nil, "info")
	end)
	actions:AddButton("Check GitHub updates", function()
		task.spawn(function()
			QBH.Notify(T("UI.Mod.Checking"), nil, "info", 2)
			local found = GH.CheckUpdates()
			queueSync()
			if #found > 0 and QBH.Assistant then QBH.Assistant.Hint("update") end -- [QBH v3.1]
			QBH.Notify(#found > 0 and T("UI.Mod.Updates", nil, #found) or T("UI.Mod.UpToDate"), nil, #found > 0 and "info" or "check")
		end)
	end)
	-- [QBH v4.0.0] Vuelve a descargar los modulos oficiales (los que cambiaron en GitHub y estan cargados se recargan solos)
	actions:AddButton("Update official modules", function()
		task.spawn(function()
			local ok, why = QBH.Official.Sync(true)
			if ok then
				QBH.Notify(T("UI.Official.Updating"), nil, "info", 3)
			elseif why == "busy" then
				QBH.Notify(T("UI.Official.Busy"), nil, "info", 3)
			end
		end)
	end)

	MM.OnChanged(function(event, rec)
		if event == "added" or event == "removed" then queueSync() return end
		local e = rec and refs[rec.ModuleId]
		if not e then return end
		if sig(rec) ~= e.sig then queueSync() return end
		e.state:SetValue(stateOf(rec))
		e.toggle:SetValue(rec.Enabled, true)
	end)
	syncList()

	-- ========================================================================
	-- Pestana GITHUB (GitHub Manager)
	-- ========================================================================
	local ghTab = newTab("GitHub", "UI.Tab.GitHub")
	local uiReady = false -- ignora los callbacks que AddDropdown/AddTextBox disparan al restaurar valores guardados
	task.delay(0.5, function() uiReady = true end)

	local addSec = ghTab:AddSection("Add module from GitHub", "Repository, raw URL, user/repo:file.lua or ...@commit (pinned)")
	local inputBox, statusRow
	local statusCur = {v = "UI.GhTab.Idle", kind = "info", raw = false}

	-- Estado de la operacion: un ID de traduccion (se vuelve a traducir al cambiar de idioma) o un mensaje ya armado (raw).
	local function setStatus(v, kind, raw)
		statusCur = {v = v, kind = kind, raw = raw == true}
		statusRow:SetValue(statusCur.raw and v or T(v), kind)
	end

	local function inspect(input)
		if GH.Busy then QBH.Notify(T("UI.GhTab.Wait"), nil, "info", 2) return end
		setStatus("UI.GhTab.Inspecting", "info")
		task.spawn(function()
			local ok, res = GH.Inspect(input)
			if ok then
				setStatus("UI.GhTab.Ready", "ok")
			else
				setStatus(tostring(res), "error", true)
				fail(res)
			end
		end)
	end

	inputBox = addSec:AddTextBox("github.com/user/repo  |  raw URL  |  user/repo:file.lua  |  ...@commit", function(text)
		if uiReady then inspect(text) end
	end)
	addSec:AddButton("Inspect", function() inspect(inputBox.TextBox.Text) end)
	statusRow = addSec:AddStatus("Status", "UI.GhTab.Idle", "info")

	local inspSec = ghTab:AddSection("Inspection", "Review everything before you authorize")
	local suppress = false
	local fileDd = inspSec:AddDropdown("Lua file", {}, function(path)
		if suppress or not uiReady or not GH.Pending then return end
		task.spawn(function()
			local ok, err = GH.SelectFile(path)
			if not ok then fail(err) end
		end)
	end)
	local repoRow = inspSec:AddStatus("Repository", "-", "info")
	local commitRow = inspSec:AddStatus("Commit", "-", "info")
	local trustRow = inspSec:AddStatus("Trust", "-", "info")
	local metaP = inspSec:AddParagraph("Module", "UI.GhTab.Nothing")
	local scanP = inspSec:AddParagraph("Security scan", "-")
	local codeP = inspSec:AddParagraph("Code preview", "-")
	local importBtn = inspSec:AddButton("Authorize & import", function()
		task.spawn(function()
			-- GH.Import pide la autorizacion (y la confirmacion si reemplaza un modulo ya importado)
			local ok, res = GH.Import()
			if ok then
				setStatus("UI.GhTab.Imported", "ok")
				QBH.Notify(T("UI.GhTab.ImportedOk"), nil, "check")
			elseif res ~= "rejected" then
				setStatus(tostring(res), "error", true)
				fail(res)
			end
		end)
	end)
	inspSec:AddButton("Discard", function() GH.Clear() end)
	importBtn:SetEnabled(false)

	local function refreshInspection(p)
		if not p or not p.Source then
			repoRow:SetValue("-", "info")
			commitRow:SetValue("-", "info")
			trustRow:SetValue("-", "info")
			metaP:SetValue(T("UI.GhTab.Nothing"))
			scanP:SetValue("-")
			codeP:SetValue("-")
			importBtn:SetEnabled(false)
			return
		end
		local spec, meta = p.Spec, p.Meta
		repoRow:SetValue(spec.User .. "/" .. spec.Repo .. (spec.Pinned and T("UI.GhTab.Pinned") or ""), "info")
		commitRow:SetValue(short(p.Sha) .. "  " .. day(p.Date), "info")
		local trusted = GH.IsTrusted(spec.Key, p.Sha)
		trustRow:SetValue(trusted and T("UI.GhTab.Authorized") or T("UI.GhTab.NotAuthorized"), trusted and "ok" or "warn")

		local lines = {T("UI.GhTab.Name", nil, esc(meta.Name))}
		if (meta.Version or "") ~= "" then
			table.insert(lines, T("UI.GhTab.AuthorVer", nil, esc(meta.Author), esc(meta.Version)))
		else
			table.insert(lines, T("UI.Mod.Author", nil, esc(meta.Author)))
		end
		if (meta.Description or "") ~= "" then table.insert(lines, esc(meta.Description)) end
		if #meta.Dependencies > 0 then table.insert(lines, T("UI.Mod.Deps", nil, esc(table.concat(meta.Dependencies, ", ")))) end
		table.insert(lines, T("UI.GhTab.File", nil, esc(p.Path), p.Lines))
		if (p.Message or "") ~= "" then table.insert(lines, T("UI.GhTab.CommitMsg", nil, esc(p.Message))) end
		if p.Truncated then table.insert(lines, T("UI.GhTab.Large")) end
		metaP:SetValue(table.concat(lines, "\n"))

		if #p.Scan == 0 then
			scanP:SetValue(T("UI.GhTab.NoRisk"))
		else
			local out = {}
			-- cada hallazgo se vuelve a traducir por su Id (el idioma pudo cambiar con la vista abierta)
			for _, f in ipairs(p.Scan) do table.insert(out, ("\u{2022} %s  x%d"):format(f.Id and T(f.Id, f.Label) or f.Label, f.Count)) end
			scanP:SetValue(table.concat(out, "\n"))
		end
		codeP:SetValue(GH.Preview(p.Source, 2500))

		suppress = true
		fileDd:ChangeItems(p.Files)
		fileDd:Select(p.Path)
		suppress = false
		importBtn:SetEnabled(not GH.Busy)
	end

	local favSec = ghTab:AddSection("Favorite sources", "Saved addresses you use often")
	local favDd = favSec:AddDropdown("Saved sources", GH.Favorites(), function(value)
		if not uiReady then return end
		inputBox:SetValue(value, true)
		inspect(value)
	end)
	favSec:AddButton("Save current address as favorite", function()
		local ok, err = GH.AddFavorite(inputBox.TextBox.Text)
		if ok then
			favDd:ChangeItems(GH.Favorites())
			QBH.Notify(T("UI.GhTab.FavSaved"), nil, "check", 3)
		else
			fail(err)
		end
	end)
	favSec:AddButton("Remove selected favorite", function()
		local v = favDd:GetValue()
		if not v then return end
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.GhTab.FavRemoveTitle"), T("UI.GhTab.FavRemoveBody", nil, tostring(v)), "UI.GhTab.FavRemove") then return end
			GH.RemoveFavorite(v)
			favDd:ChangeItems(GH.Favorites())
		end)
	end)

	local refreshTrusted
	local trustSec = ghTab:AddSection("Trusted sources", "Repositories and commits you authorized")
	local trustP = trustSec:AddParagraph("Registry", "-")
	local trustDd = trustSec:AddDropdown("Repository", {}, function() end)
	trustSec:AddButton("Revoke trust for selected repository", function()
		local key = trustDd:GetValue()
		if not key then return end
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.GhTab.RevokeTitle"), T("UI.GhTab.RevokeBody", nil, tostring(key)), "UI.GhTab.Revoke") then return end
			GH.Revoke(key)
			QBH.Notify(T("UI.GhTab.Revoked", nil, tostring(key)), nil, "info", 3)
			refreshTrusted()
		end)
	end)

	function refreshTrusted()
		local all, keys, lines = GH.Trusted(), {}, {}
		for key in pairs(all) do table.insert(keys, key) end
		table.sort(keys)
		for _, key in ipairs(keys) do
			local n = 0
			for _ in pairs(all[key].commits or {}) do n += 1 end
			table.insert(lines, T(n == 1 and "UI.GhTab.Commit1" or "UI.GhTab.CommitN", nil, esc(key), n))
		end
		trustP:SetValue(#lines > 0 and table.concat(lines, "\n") or T("UI.GhTab.NoTrusted"))
		trustDd:ChangeItems(keys)
	end
	refreshTrusted()

	GH.OnChanged(function(event, p)
		if event == "busy" or event == "idle" then
			-- mientras hay una operacion en curso no se puede importar otra vez
			importBtn:SetEnabled(not GH.Busy and GH.Pending ~= nil and GH.Pending.Source ~= nil)
			return
		end
		if event == "imported" then
			refreshInspection(nil)
		elseif event == "cleared" then
			refreshInspection(nil)
			setStatus("UI.GhTab.Idle", "info")
		else
			refreshInspection(p)
		end
		refreshTrusted()
	end)
	MM.OnChanged(function(event)
		if event == "removed" then refreshTrusted() end
	end)
	table.insert(onLang, function()
		setStatus(statusCur.v, statusCur.kind, statusCur.raw)
		refreshInspection(GH.Pending)
		refreshTrusted()
	end)

	-- Lo usa el boton "+" del menu: abre la pestana e inspecciona la direccion
	QBH.GitHubUI = {
		Open = function(input)
			ghTab:Select()
			if input and tostring(input):match("%S") then
				inputBox:SetValue(input, true)
				inspect(input)
			end
		end,
	}

	-- ========================================================================
	-- Pestana SETTINGS (idioma, tema, comportamiento, estado del sistema)
	-- ========================================================================
	local setTab = newTab("Settings", "UI.Tab.Settings")

	-- ---- Idioma ----
	local langSec = setTab:AddSection("Language", "Changes apply immediately, without restarting")
	local langSuppress = false
	local langNames, langByName = {}, {}
	local function loadLangNames()
		langNames, langByName = {}, {}
		for _, it in ipairs(QBH.I18n.List()) do
			table.insert(langNames, it.name)
			langByName[it.name] = it.code
		end
	end
	loadLangNames()
	local langDd = langSec:AddDropdown("Language", langNames, function(value)
		if langSuppress or not uiReady then return end
		local code = langByName[value]
		if code and code ~= QBH.I18n.Current then QBH.I18n.SetLanguage(code) end
	end)
	local coverageRow = langSec:AddStatus("Coverage", "-", "info")
	local function syncLanguage()
		loadLangNames()
		langSuppress = true
		pcall(function()
			langDd:ChangeItems(langNames)
			langDd:Select(QBH.I18n.Languages[QBH.I18n.Current] or QBH.I18n.Current)
		end)
		langSuppress = false
		local c = QBH.I18n.Coverage(QBH.I18n.Current)
		coverageRow:SetValue(("%d / %d"):format(c.Translated, c.Total), c.Translated >= c.Total and "ok" or "warn")
	end
	-- la configuracion guardada puede restaurar el desplegable DESPUES de crearlo: se vuelve a sincronizar con el idioma real
	task.delay(0.8, syncLanguage)
	syncLanguage()
	table.insert(onLang, syncLanguage)
	langSec:AddParagraph("Translations", "UI.Set.LangBody")
	langSec:AddButton("Reload language files", function()
		task.spawn(function()
			local r = QBH.I18n.LoadFiles()
			syncLanguage()
			QBH.Notify(T("UI.Set.LangLoaded", nil, r.Loaded, r.Failed), nil, r.Failed > 0 and "x" or "check", 5)
		end)
	end)
	langSec:AddButton("Export translation template", function()
		task.spawn(function()
			local ok, res = QBH.I18n.ExportTemplate(QBH.I18n.Current)
			if ok then QBH.Notify(T("UI.Set.TemplateSaved", nil, tostring(res)), nil, "check", 6) else fail(res) end
		end)
	end)

	-- ---- Tema (colores rapidos; el editor completo esta en la pestana Appearance) ----
	local themeSec = setTab:AddSection("Theme", "Colors are saved automatically")
	local pickers, pendingColors = {}, {}
	local applyLater = debounce(0.1, function()
		local t = table.clone(Theme.colors)
		for k, v in pairs(pendingColors) do t[k] = v end
		pendingColors = {}
		Theme.apply(t)
	end)
	for _, def in ipairs({
		{"accentColor", "Accent color"}, {"primaryColor", "Primary color"},
		{"secondaryColor", "Secondary color"}, {"textColor", "Text color"},
	}) do
		local key = def[1]
		pickers[key] = themeSec:AddColorpicker(def[2], Theme.Default[key], function(color)
			pendingColors[key] = color
			applyLater()
		end)
	end
	local function syncPickers()
		for key, p in pairs(pickers) do p:SetRGBValue(Theme.colors[key], true) end
	end

	local codeBox
	codeBox = themeSec:AddTextBox("Theme code (paste and press OK to import)", function(text)
		if not uiReady or not text:match("%S") then return end
		task.spawn(function()
			-- importar reemplaza los colores actuales: se confirma primero
			if not FUNCTIONS.confirm(T("UI.Set.ImportThemeTitle"), T("UI.Set.ImportThemeBody"), "UI.Set.Import") then return end
			local ok, err = Theme.Import(text)
			if ok then
				syncPickers()
				QBH.Notify(T("UI.Set.ThemeImported"), nil, "check", 3)
			else
				fail(T("UI.Set.ThemeInvalid", nil, tostring(err)))
			end
		end)
	end)
	themeSec:AddButton("Export theme code", function()
		local code = Theme.Export()
		if type(setclipboard) == "function" and pcall(setclipboard, code) then
			QBH.Notify(T("UI.Set.ThemeCopied"), nil, "check", 3)
		else
			codeBox:SetValue(code, true)
			QBH.Notify(T("UI.Set.ThemeInBox"), nil, "info", 5)
		end
	end)
	themeSec:AddButton("Reset theme", function()
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.Set.ResetThemeTitle"), T("UI.Set.ResetThemeBody"), "UI.Set.Reset") then return end
			Theme.apply(Theme.Default)
			syncPickers()
		end)
	end)

	local behaviorSec = setTab:AddSection("Behavior")
	behaviorSec:AddToggle("Saved values fire callbacks on start", function(state)
		QBH.Settings:set("restoreFiresCallbacks", state)
	end, QBH.Settings:get("restoreFiresCallbacks") ~= false)
	behaviorSec:AddParagraph("What does this do?", "UI.Set.BehaviorBody")

	local compatSec = setTab:AddSection("Script compatibility", "ODH plugins and standalone scripts")
	compatSec:AddToggle("Save module files in their own folder", function(state)
		QBH.Settings:set("compatSandboxFiles", state)
	end, QBH.Settings:get("compatSandboxFiles") ~= false)
	compatSec:AddParagraph("Module files", "UI.Set.CompatBody")
	local gameBox
	gameBox = compatSec:AddTextBox("Game name override (ODH plugins check shared.game_name)", function(text)
		QBH.Settings:set("gameNameOverride", text)
		QBH.Compat.PublishGameName()
		QBH.Notify(T("UI.Set.GameSet", nil, tostring(API.game_name)), nil, "info", 6)
	end)
	compatSec:AddStatus("Current game name", tostring(API.game_name or "Unknown"), "info")
	compatSec:AddParagraph("Game name", "UI.Set.GameBody")

	local sysSec = setTab:AddSection("System", QBH.Name .. " v" .. QBH.Version)
	local caps = QBH.Capabilities
	sysSec:AddStatus("Persistent storage", Storage.Available and "Available" or "Unavailable", Storage.Available and "ok" or "error")
	if not Storage.Available then
		local missingP = sysSec:AddParagraph("Nothing will be saved", T("UI.Set.MissingFns", nil, esc(table.concat(QBH.Missing, ", "))))
		table.insert(onLang, function() missingP:SetValue(T("UI.Set.MissingFns", nil, esc(table.concat(QBH.Missing, ", ")))) end)
	end
	sysSec:AddStatus("HTTP requests", caps.Http and "Available" or "Unavailable", caps.Http and "ok" or "warn")
	sysSec:AddStatus("loadstring", caps.Loadstring and "Available" or "Unavailable", caps.Loadstring and "ok" or "warn")
	sysSec:AddParagraph("Data folder", esc(QBH.Root))
	sysSec:AddParagraph("Folders", "UI.Set.FoldersBody")

	local function migText(mg)
		if not Storage.Available then return T("UI.Set.Mig.NoStorage"), "warn" end
		if mg.Found then
			if mg.Failed > 0 then return T("UI.Set.Mig.Failed", nil, mg.Copied, mg.Total, mg.Failed), "error" end
			return T("UI.Set.Mig.Copied", nil, mg.Copied, mg.Skipped), "ok"
		end
		if mg.Already then return T("UI.Set.Mig.Already"), "ok" end
		return T("UI.Set.Mig.None"), "info"
	end
	local mg0 = Storage.Migration or {}
	local lastMig = mg0
	local migRow = sysSec:AddStatus("Previous data", migText(mg0))
	table.insert(onLang, function() migRow:SetValue(migText(lastMig)) end)
	if mg0.Found then
		local prevP = sysSec:AddParagraph("Previous folder (kept untouched)", T("UI.Set.PrevBody", nil, esc(mg0.Source)))
		table.insert(onLang, function() prevP:SetValue(T("UI.Set.PrevBody", nil, esc(mg0.Source))) end)
	end
	sysSec:AddButton("Check previous data again", function()
		task.spawn(function()
			if not Storage.Available then fail(T("UI.Set.NoStorage")) return end
			local r = Storage.Migrate(true) -- no pisa nada: solo copia lo que falte
			lastMig = r
			migRow:SetValue(migText(r))
			if not r.Found then
				QBH.Notify(T("UI.Set.NoPrev"), nil, "info", 4)
			elseif r.Failed > 0 then
				fail(T("UI.Set.PrevFailed", nil, r.Failed))
			else
				QBH.Notify(T("UI.Set.PrevDone", nil, r.Copied, r.Skipped), nil, "check", 4)
			end
		end)
	end)
	local perfSec = setTab:AddSection("Performance", "Connections and animations")
	local perfConns = perfSec:AddStatus("Active connections", "-", "info")
	local perfFrames = perfSec:AddStatus("Frame loops", "-", "info")
	local perfTweens = perfSec:AddStatus("Running animations", "-", "info")
	local perfTasks = perfSec:AddStatus("Background tasks", "-", "info")
	local function refreshPerf()
		local s = QBH.Perf.Stats()
		perfConns:SetValue(tostring(s.connections), "info")
		perfFrames:SetValue(tostring(s.frameConnections), s.frameConnections <= 2 and "ok" or "warn")
		perfTweens:SetValue(tostring(s.activeTweens), "info")
		perfTasks:SetValue(tostring(s.tasks), "info")
	end
	refreshPerf()
	perfSec:AddButton("Refresh statistics", refreshPerf)
	perfSec:AddParagraph("Automatic savings", "UI.Set.PerfBody")

	sysSec:AddButton("Save log now", function()
		Log.flush()
		QBH.Notify(Storage.Available and T("UI.Set.LogSaved") or T("UI.Set.LogNoStorage"), nil, "info", 3)
	end)
	sysSec:AddButton("Reset saved control values", function()
		task.spawn(function()
			if FUNCTIONS.confirm(T("UI.Set.ResetValuesTitle"), T("UI.Set.ResetValuesBody"), "UI.Set.Reset") then
				Config.Data.controls = {}
				Config.Save()
				QBH.Notify(T("UI.Set.ValuesCleared"), nil, "check", 4)
			end
		end)
	end)
	sysSec:AddButton("Close QueenBee H", function()
		task.spawn(function()
			if FUNCTIONS.confirm(T("UI.Set.CloseTitle"), T("UI.Set.CloseBody"), "UI.Set.Close") then
				if QBH.Assistant then pcall(QBH.Assistant.Goodbye) end -- [QBH v3.1] "Hasta luego"
				QBH.Destroy()
			end
		end)
	end)

	-- Un solo oyente de idioma para esta parte: rehace las filas de modulos y el texto dinamico registrado en onLang
	QBH.I18n.OnChanged(function()
		queueSync()
		for _, fn in ipairs(onLang) do QBH.Safe("language refresh", fn) end
	end)

	-- Las partes siguientes (pestanas nuevas) reutilizan estos ayudantes
	QBH.BuiltinTabs = {NewTab = newTab, Fail = fail, OnLang = onLang, Ready = function() return uiReady end}
	-- [QBH v3] fin de buildModulesGitHubSettingsTabs
	end
	buildModulesGitHubSettingsTabs()
end
-- ============================================================================
-- [QBH v3] PARTE 8b: Pestanas nuevas (1/2): PERFILES y APARIENCIA (editor de temas)
-- Codigo nuevo de la v3 (no existe en el original). Usa los mismos nucleos que el resto del hub (sin duplicar gestores):
--   QBH.Profiles (providers), QBH.Appearance, QBH.Theme / Theme.Lib, QBH.I18n y FUNCTIONS.confirm.
-- Reglas de esta parte:
--   * Los selectores (desplegables) solo SELECCIONAN; cada accion es un boton aparte y, si reemplaza o borra datos, pide
--     confirmacion antes (FUNCTIONS.confirm).
--   * Los callbacks que los controles disparan al restaurar valores guardados se ignoran (QBH.BuiltinTabs.Ready) y, pasado ese
--     instante, los controles se sincronizan con el estado REAL (perfil activo, apariencia, paleta).
--   * Los colores en vista previa NO se guardan solos: se guardan con "Keep these colors". Si una combinacion no se lee bien,
--     "Restore original appearance" o simplemente reiniciar vuelve a lo guardado.
--   * Un tema o perfil importado solo cambia ajustes: nunca ejecuta codigo.
-- ============================================================================
do
	-- [QBH v3] Este bloque tiene ~95 locales: va dentro de su propia funcion para no sumarse a los ~100 del chunk principal (limite de 200).
	local function buildProfileAppearanceTabs()
	local P, A, Lib = QBH.Profiles, QBH.Appearance, Theme.Lib
	local TB = QBH.BuiltinTabs
	local T = QBH.I18n.T
	local RED = QBH.Palette.Danger

	-- ---- Diccionario: tr(clave, espanol, ingles). Si la clave es el texto original en ingles no hace falta el 3.º. ----
	local EN, ES = {}, {}
	local function tr(key, es, en)
		ES[key] = es
		EN[key] = en or key
	end

	tr("UI.Tab.Profiles", "Perfiles", "Profiles")
	tr("UI.Tab.Appearance", "Apariencia", "Appearance")

	-- Motivos de error que devuelven los nucleos (texto en ingles -> ID). Se usa tambien en la Parte 8c.
	tr("UI.Reason.InvalidName", "Nombre no válido", "Invalid name")
	tr("UI.Reason.Reserved", "Nombre reservado", "Reserved name")
	tr("UI.Reason.ProfileExists", "Ya existe un perfil con ese nombre", "A profile with that name already exists")
	tr("UI.Reason.ProfileNotFound", "Perfil no encontrado", "Profile not found")
	tr("UI.Reason.BuiltinRO", "Los perfiles integrados son de solo lectura", "Built-in profiles are read-only")
	tr("UI.Reason.BuiltinNoDelete", "Los perfiles integrados no se pueden eliminar", "Built-in profiles cannot be deleted")
	tr("UI.Reason.Busy", "Hay otra operación en curso", "Another operation is in progress")
	tr("UI.Reason.InvalidJson", "El texto no es un JSON válido", "The text is not valid JSON")
	tr("UI.Reason.EmptyText", "El texto está vacío", "The text is empty")
	tr("UI.Reason.TooLarge", "El archivo es demasiado grande", "The file is too large")
	tr("UI.Reason.ThemeNotFound", "Tema no encontrado", "Theme not found")
	tr("UI.Reason.DefaultThemeDelete", "El tema original no se puede eliminar", "The default theme cannot be deleted")
	tr("UI.Reason.NoClipboard", "Este executor no puede copiar al portapapeles", "This executor cannot copy to the clipboard")
	-- Etiquetas de las secciones de un perfil y motivos de advertencia (informes de aplicar perfil / restaurar copia)
	tr("UI.Prof.Section.language", "Idioma", "Language")
	tr("UI.Prof.Section.theme", "Tema y colores", "Theme and colors")
	tr("UI.Prof.Section.appearance", "Apariencia", "Appearance")
	tr("UI.Prof.Section.controls", "Valores de controles", "Control values")
	tr("UI.Prof.Section.shortcuts", "Atajos", "Shortcuts")
	tr("UI.Prof.Section.floating", "Botones flotantes", "Floating buttons")
	tr("UI.Prof.Section.modules", "Módulos activados", "Enabled modules")
	tr("UI.Prof.Section.all", "General", "General")
	tr("UI.Prof.Reason.no_provider", "sección no disponible en esta versión (se omitió)", "section not available in this version (skipped)")
	tr("UI.Prof.Reason.error", "falló al aplicarse", "failed to apply")
	tr("UI.Prof.Reason.rejected", "rechazada por no ser válida", "rejected as invalid")
	tr("UI.Prof.Reason.pending", "módulos no instalados (se recuerda su estado)", "modules not installed (their state is remembered)")
	tr("UI.Prof.Reason.needs_manual_enable", "actívalos tú a mano", "enable them manually")
	tr("UI.Prof.Reason.failed", "no se pudo completar", "could not be completed")
	tr("UI.Prof.Reason.unknown_sections", "secciones desconocidas (se omitieron)", "unknown sections (skipped)")
	tr("UI.Prof.Reason.unavailable", "opciones o módulos no disponibles (se omitieron)", "unavailable options or modules (skipped)")

	-- Perfiles
	tr("Profiles", "Perfiles")
	tr("Save and switch complete setups", "Guarda y cambia entre configuraciones completas")
	tr("Active profile", "Perfil activo")
	tr("Profile", "Perfil")
	tr("Profile details", "Detalles del perfil")
	tr("Apply selected profile", "Aplicar el perfil seleccionado")
	tr("Save current settings into selected profile", "Guardar los ajustes actuales en el perfil seleccionado")
	tr("Quick presets", "Preajustes rápidos")
	tr("Preset: Default", "Preajuste: Predeterminado")
	tr("Preset: Performance", "Preajuste: Rendimiento")
	tr("Preset: Minimal", "Preajuste: Mínimo")
	tr("Preset: Custom", "Preajuste: Personalizado")
	tr("Manage profiles", "Gestionar perfiles")
	tr("New profile name", "Nombre del perfil nuevo")
	tr("Profile description", "Descripción del perfil")
	tr("Create profile from current settings", "Crear perfil con los ajustes actuales")
	tr("Duplicate selected profile", "Duplicar el perfil seleccionado")
	tr("Rename selected profile", "Renombrar el perfil seleccionado")
	tr("Update description of selected profile", "Actualizar la descripción del perfil seleccionado")
	tr("Reset selected profile", "Restablecer el perfil seleccionado")
	tr("Delete selected profile", "Eliminar el perfil seleccionado")
	tr("Auto-save the active profile", "Guardar automáticamente el perfil activo")
	tr("Share profiles", "Compartir perfiles")
	tr("Export selected profile to a file", "Exportar el perfil seleccionado a un archivo")
	tr("Copy selected profile as text", "Copiar el perfil seleccionado como texto")
	tr("Paste profile text to import", "Pega el texto de un perfil para importarlo")
	tr("Import from Profiles/Import folder", "Importar desde la carpeta Profiles/Import")
	tr("About sharing", "Sobre compartir")
	tr("Last applied profile report", "Informe del último perfil aplicado")
	tr("UI.Prof.ShareBody", "Los perfiles se exportan sin ajustes que parezcan credenciales y solo contienen ajustes (nunca código). Al importar o aplicar, los módulos u opciones que no existan en tu instalación se omiten y se avisa. Un perfil importado nunca reemplaza uno existente: se guarda aparte.",
		"Profiles are exported without settings that look like credentials and only contain settings (never code). When importing or applying, modules or options that do not exist in your installation are skipped with a warning. An imported profile never replaces an existing one: it is saved separately.")
	tr("UI.Prof.NoReport", "Todavía no se ha aplicado ningún perfil en esta sesión.", "No profile has been applied in this session yet.")
	tr("UI.Prof.Type.preset", "Preajuste integrado (solo lectura)", "Built-in preset (read-only)")
	tr("UI.Prof.Type.user", "Perfil de usuario", "User profile")
	tr("UI.Prof.Details", "%s\n%s\nActualizado: %s\nSecciones: %s", "%s\n%s\nUpdated: %s\nSections: %s")
	tr("UI.Prof.NoDesc", "(sin descripción)", "(no description)")
	tr("UI.Prof.ActiveVal", "%s", "%s")
	tr("UI.Prof.ApplyTitle", "¿Aplicar perfil?", "Apply profile?")
	tr("UI.Prof.ApplyBody", "Se aplicará «%s» y reemplazará tus ajustes actuales.", "\"%s\" will be applied and will replace your current settings.")
	tr("UI.Prof.ApplySaves", "\nAntes se guardará «%s».", "\n\"%s\" is saved first.")
	tr("UI.Prof.Apply", "Aplicar", "Apply")
	tr("UI.Prof.AppliedWarn", "Perfil aplicado: %s (con %d aviso(s), mira el informe)", "Profile applied: %s (with %d warning(s), see the report)")
	tr("UI.Prof.ReportOk", "Perfil «%s» aplicado.\nSecciones: %s\nSin avisos.", "Profile \"%s\" applied.\nSections: %s\nNo warnings.")
	tr("UI.Prof.ReportWarn", "Perfil «%s» aplicado.\nSecciones: %s\nAvisos:\n%s", "Profile \"%s\" applied.\nSections: %s\nWarnings:\n%s")
	tr("UI.Prof.CustomCreated", "Se creó el perfil Custom con tus ajustes actuales", "The Custom profile was created from your current settings")
	tr("UI.Prof.SaveTitle", "¿Guardar en el perfil?", "Save into the profile?")
	tr("UI.Prof.SaveBody", "El contenido de «%s» se reemplazará con tus ajustes actuales.", "The contents of \"%s\" will be replaced with your current settings.")
	tr("UI.Prof.Save", "Guardar", "Save")
	tr("UI.Prof.Saved", "Perfil guardado: %s", "Profile saved: %s")
	tr("UI.Prof.Created", "Perfil creado: %s", "Profile created: %s")
	tr("UI.Prof.OverwriteTitle", "¿Reemplazar el perfil?", "Replace the profile?")
	tr("UI.Prof.OverwriteBody", "Ya existe «%s». Se reemplazará su contenido con tus ajustes actuales.", "\"%s\" already exists. Its contents will be replaced with your current settings.")
	tr("UI.Prof.Replace", "Reemplazar", "Replace")
	tr("UI.Prof.Duplicated", "Perfil duplicado como %s", "Profile duplicated as %s")
	tr("UI.Prof.Renamed", "Perfil renombrado: %s", "Profile renamed: %s")
	tr("UI.Prof.DescUpdated", "Descripción actualizada", "Description updated")
	tr("UI.Prof.ResetTitle", "¿Restablecer el perfil?", "Reset the profile?")
	tr("UI.Prof.ResetBody", "El contenido de «%s» volverá a los valores por defecto (tema original y apariencia por defecto). No se borra ningún módulo.",
		"The contents of \"%s\" go back to the defaults (original theme and default appearance). No module is deleted.")
	tr("UI.Prof.Reset", "Restablecer", "Reset")
	tr("UI.Prof.ResetDone", "Perfil restablecido: %s", "Profile reset: %s")
	tr("UI.Prof.DeleteTitle", "¿Eliminar el perfil?", "Delete the profile?")
	tr("UI.Prof.DeleteBody", "«%s» se borrará del disco. Esta acción no se puede deshacer.", "\"%s\" will be deleted from disk. This cannot be undone.")
	tr("UI.Prof.Delete", "Eliminar", "Delete")
	tr("UI.Prof.Deleted", "Perfil eliminado: %s", "Profile deleted: %s")
	tr("UI.Prof.Exported", "Perfil exportado a %s", "Profile exported to %s")
	tr("UI.Prof.Copied", "Perfil copiado al portapapeles", "Profile copied to the clipboard")
	tr("UI.Prof.Imported", "Perfil importado: %s", "Profile imported: %s")
	tr("UI.Prof.ImportExists", "Ese perfil ya existe: %s (no se duplicó)", "That profile already exists: %s (not duplicated)")
	tr("UI.Prof.ImportFailed", "No se pudo importar el perfil: %s", "Could not import the profile: %s")
	tr("UI.Prof.Scan", "Importados %d, omitidos %d (ya existían), con error %d", "Imported %d, skipped %d (already present), failed %d")
	tr("UI.Prof.NeedName", "Escribe un nombre primero", "Type a name first")
	tr("UI.Prof.Pick", "Selecciona un perfil primero", "Select a profile first")
	tr("UI.Prof.Copy", "(copia)", "(copy)")

	-- Apariencia
	tr("Appearance", "Apariencia")
	tr("Visual settings, saved automatically", "Ajustes visuales, se guardan solos")
	tr("Window transparency (%)", "Transparencia de la ventana (%)")
	tr("UI scale (%)", "Escala de la interfaz (%)")
	tr("Animation speed", "Velocidad de animaciones")
	tr("Button style", "Estilo de botones")
	-- [QBH v4.0.0] Botones flotantes y animaciones del Hub
	tr("Floating button style", "Estilo de botones flotantes")
	tr("UI.App.Float.solid", "Sólido", "Solid")
	tr("UI.App.Float.outline", "Solo borde dorado", "Gold outline only")
	tr("Stop floating button border animation", "Detener la animación del borde de los botones flotantes")
	tr("Disable hub open/close animations", "Desactivar las animaciones de abrir y cerrar el Hub")
	tr("Disable hub drag animations", "Desactivar las animaciones de arrastre del Hub")
	tr("Stop hub border animation", "Detener la animación del borde del Hub") -- [QBH v4.0.1]
	tr("Stop minimized button border animation", "Detener la animación del borde del botón minimizado") -- [QBH v4.0.2]
	tr("Decorative effects", "Efectos decorativos")
	tr("Tab animations", "Animaciones de pestañas")
	tr("Window animations", "Animaciones de la ventana")
	tr("Button animations", "Animaciones de botones")
	tr("Minimal interface", "Interfaz mínima")
	tr("Performance mode", "Modo de rendimiento")
	tr("Restore original appearance", "Restaurar la apariencia original")
	tr("Reset appearance settings", "Restablecer los ajustes de apariencia")
	tr("About these options", "Sobre estas opciones")
	tr("UI.App.Body", "Cada interruptor hace solo lo que dice su nombre y se aplica al instante (al activarlo y al desactivarlo). «Animaciones de pestañas», «de la ventana» y «de botones» y los «Efectos decorativos» apagan cada grupo por separado; «Animaciones de la ventana» agrupa abrir/cerrar y arrastrar el Hub. «Desactivar las animaciones de abrir y cerrar el Hub» solo quita esas (abrir, cerrar, minimizar y expandir) y «Desactivar las animaciones de arrastre del Hub» solo quita las del arrastre (la ventana sigue al dedo o al ratón sin inclinarse ni encogerse). Los bordes dorados animados son tres independientes: «Detener la animación del borde del Hub» (la ventana abierta), «Detener la animación del borde del botón minimizado» (la esfera) y «Detener la animación del borde de los botones flotantes». La interfaz mínima y el modo de rendimiento son modos generales: también detienen los bordes del Hub y de la esfera, y el modo de rendimiento el de los botones flotantes. «Estilo de botones flotantes» cambia los botones que aparecen al mantener pulsado un control. «Restaurar la apariencia original» vuelve a los colores negro y dorado de QueenBee H y a los ajustes por defecto; «Restablecer los ajustes» no toca tus colores.",
		"Each switch does only what its name says and applies instantly (both when you turn it on and when you turn it off). \"Tab animations\", \"Window animations\", \"Button animations\" and \"Decorative effects\" turn each group off separately; \"Window animations\" covers opening/closing and dragging the Hub. \"Disable hub open/close animations\" removes only those (open, close, minimize and expand) and \"Disable hub drag animations\" removes only the drag ones (the window follows your finger or mouse without tilting or shrinking). The animated gold borders are three independent ones: \"Stop hub border animation\" (the open window), \"Stop minimized button border animation\" (the orb) and \"Stop floating button border animation\". Minimal interface and Performance mode are global modes: they also stop the Hub and orb borders, and Performance mode stops the floating buttons' border too. \"Floating button style\" changes the buttons that appear when you hold a control. \"Restore original appearance\" goes back to the black-and-gold colors of QueenBee H and the default settings; \"Reset appearance settings\" does not touch your colors.")
	tr("UI.App.Speed.slow", "Lenta", "Slow")
	tr("UI.App.Speed.normal", "Normal", "Normal")
	tr("UI.App.Speed.fast", "Rápida", "Fast")
	tr("UI.App.Speed.off", "Sin animación", "Off")
	tr("UI.App.Btn.default", "Predeterminado", "Default")
	tr("UI.App.Btn.compact", "Compacto", "Compact")
	tr("UI.App.Btn.rounded", "Redondeado", "Rounded")
	tr("UI.App.Btn.minimal", "Mínimo", "Minimal")
	tr("UI.App.Btn.outline", "Contorno", "Outline")
	tr("UI.App.RestoreTitle", "¿Restaurar la apariencia original?", "Restore the original appearance?")
	tr("UI.App.RestoreBody", "Se restauran los colores originales, la intensidad del dorado y todos los ajustes visuales. Tus temas guardados no se borran.",
		"Original colors, gold intensity and all visual settings are restored. Your saved themes are not deleted.")
	tr("UI.App.Restore", "Restaurar", "Restore")
	tr("UI.App.Restored", "Apariencia original restaurada", "Original appearance restored")
	tr("UI.App.ResetTitle", "¿Restablecer los ajustes de apariencia?", "Reset appearance settings?")
	tr("UI.App.ResetBody", "Escala, transparencia, animaciones y estilo de botones vuelven a sus valores por defecto. Los colores no cambian.",
		"Scale, transparency, animations and button style go back to their defaults. Colors do not change.")
	tr("UI.App.ResetDone", "Ajustes de apariencia restablecidos", "Appearance settings reset")

	-- Editor de temas
	tr("Theme editor", "Editor de temas")
	tr("Preview changes live, then keep or discard them", "Previsualiza los cambios al instante y luego consérvalos o descártalos")
	tr("Active theme", "Tema activo")
	tr("Preview", "Vista previa")
	tr("Readability", "Legibilidad")
	tr("Gold intensity (%)", "Intensidad del dorado (%)")
	tr("Background", "Fondo")
	tr("Panels", "Paneles")
	tr("Surfaces", "Superficies")
	tr("Buttons and borders", "Botones y bordes")
	tr("Main gold", "Dorado principal")
	tr("Deep gold", "Dorado profundo")
	tr("Pale gold", "Dorado pálido")
	tr("Text", "Texto")
	tr("Dim text", "Texto atenuado")
	tr("Danger", "Peligro")
	tr("Success", "Éxito")
	tr("Keep these colors", "Conservar estos colores")
	tr("Discard preview", "Descartar la vista previa")
	tr("Restore default colors", "Restaurar los colores originales")
	tr("Save as theme", "Guardar como tema")
	tr("Theme name", "Nombre del tema")
	tr("Theme description", "Descripción del tema")
	tr("Save current colors as a theme", "Guardar los colores actuales como tema")
	tr("Theme library", "Biblioteca de temas")
	tr("Saved themes", "Temas guardados")
	tr("Theme details", "Detalles del tema")
	tr("Apply selected theme", "Aplicar el tema seleccionado")
	tr("Duplicate selected theme", "Duplicar el tema seleccionado")
	tr("Delete selected theme", "Eliminar el tema seleccionado")
	tr("Export selected theme to a file", "Exportar el tema seleccionado a un archivo")
	tr("Copy selected theme as text", "Copiar el tema seleccionado como texto")
	tr("Paste theme text to import", "Pega el texto de un tema para importarlo")
	tr("Import from Themes/Import folder", "Importar desde la carpeta Themes/Import")
	tr("About shared themes", "Sobre los temas compartidos")
	tr("UI.Ed.ShareBody", "Un tema importado solo cambia colores y valores visuales: nunca ejecuta código. Se valida antes de guardarse y, si ya tienes uno idéntico, no se duplica.",
		"An imported theme only changes colors and visual values: it never runs code. It is validated before it is saved, and if you already have an identical one it is not duplicated.")
	tr("UI.Ed.Original", "Original", "Original")
	tr("UI.Ed.PreviewOn", "Sin guardar (se pierde al reiniciar)", "Not saved (lost on restart)")
	tr("UI.Ed.PreviewSaved", "Guardado", "Saved")
	tr("UI.Ed.ReadOk", "Buena (contraste %.1f:1)", "Good (%.1f:1 contrast)")
	tr("UI.Ed.ReadWarn", "Justa (contraste %.1f:1)", "Low (%.1f:1 contrast)")
	tr("UI.Ed.ReadBad", "Muy baja (contraste %.1f:1): usa «Restaurar los colores originales»", "Very low (%.1f:1 contrast): use \"Restore default colors\"")
	tr("UI.Ed.Kept", "Colores guardados", "Colors saved")
	tr("UI.Ed.Discarded", "Vista previa descartada", "Preview discarded")
	tr("UI.Ed.RestoreTitle", "¿Restaurar los colores originales?", "Restore the default colors?")
	tr("UI.Ed.RestoreBody", "Se vuelve al negro y dorado de QueenBee H y se guarda así. Tus temas guardados no se borran.",
		"Goes back to the black and gold of QueenBee H and saves it. Your saved themes are not deleted.")
	tr("UI.Ed.RestoreDone", "Colores originales restaurados", "Default colors restored")
	tr("UI.Ed.SaveExistsTitle", "¿Reemplazar el tema?", "Replace the theme?")
	tr("UI.Ed.SaveExistsBody", "Ya existe un tema llamado «%s». Se reemplazará con los colores actuales.", "A theme named \"%s\" already exists. It will be replaced with the current colors.")
	tr("UI.Ed.SaveThemeSaved", "Tema guardado: %s", "Theme saved: %s")
	tr("UI.Ed.ApplyTitle", "¿Aplicar el tema?", "Apply the theme?")
	tr("UI.Ed.ApplyBody", "Se aplicará «%s» y se guardará como tu tema activo. Los colores en vista previa se pierden.", "\"%s\" will be applied and saved as your active theme. Colors in preview are lost.")
	tr("UI.Ed.Apply", "Aplicar", "Apply")
	tr("UI.Ed.Applied", "Tema aplicado: %s", "Theme applied: %s")
	tr("UI.Ed.DupDone", "Tema duplicado como %s", "Theme duplicated as %s")
	tr("UI.Ed.DeleteTitle", "¿Eliminar el tema?", "Delete the theme?")
	tr("UI.Ed.DeleteBody", "«%s» se borrará del disco. Esta acción no se puede deshacer.", "\"%s\" will be deleted from disk. This cannot be undone.")
	tr("UI.Ed.Delete", "Eliminar", "Delete")
	tr("UI.Ed.Deleted", "Tema eliminado: %s", "Theme deleted: %s")
	tr("UI.Ed.Exported", "Tema exportado a %s", "Theme exported to %s")
	tr("UI.Ed.Copied", "Tema copiado al portapapeles", "Theme copied to the clipboard")
	tr("UI.Ed.Imported", "Tema importado: %s", "Theme imported: %s")
	tr("UI.Ed.ImportExists", "Ese tema ya existe: %s (no se duplicó)", "That theme already exists: %s (not duplicated)")
	tr("UI.Ed.ImportFailed", "No se pudo importar el tema: %s", "Could not import the theme: %s")
	tr("UI.Ed.Scan", "Importados %d, omitidos %d (ya existían), con error %d", "Imported %d, skipped %d (already present), failed %d")
	tr("UI.Ed.Details", "%s\nGuardado: %s", "%s\nSaved: %s")
	tr("UI.Ed.Pick", "Selecciona un tema primero", "Select a theme first")
	tr("UI.Ed.Copy", "(copia)", "(copy)")
	QBH.I18n.Add("en", EN)
	QBH.I18n.Add("es", ES)

	-- ---- Ayudantes compartidos (la Parte 8c los reutiliza con QBH.BuiltinTabs) ----
	local REASONS = {
		["invalid name"] = "UI.Reason.InvalidName", ["reserved name"] = "UI.Reason.Reserved",
		["a profile with that name already exists"] = "UI.Reason.ProfileExists", ["profile not found"] = "UI.Reason.ProfileNotFound",
		["built-in profiles are read-only"] = "UI.Reason.BuiltinRO", ["built-in profiles cannot be deleted"] = "UI.Reason.BuiltinNoDelete",
		["busy"] = "UI.Reason.Busy", ["invalid JSON"] = "UI.Reason.InvalidJson", ["empty text"] = "UI.Reason.EmptyText",
		["the profile is too large"] = "UI.Reason.TooLarge", ["the theme is too large"] = "UI.Reason.TooLarge",
		["the backup is too large"] = "UI.Reason.TooLarge", ["theme not found"] = "UI.Reason.ThemeNotFound",
		["the default theme cannot be deleted"] = "UI.Reason.DefaultThemeDelete",
	}
	local function why(reason)
		reason = tostring(reason)
		local id = REASONS[reason]
		return id and T(id, reason) or reason
	end
	local function esc(s) return (tostring(s or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end
	local function fail(msg) QBH.Notify(tostring(msg), RED, "x", 7) end
	local function dateText(ts)
		ts = tonumber(ts)
		return (ts and ts > 0) and os.date("%Y-%m-%d %H:%M", ts) or "-"
	end
	local function copyText(text)
		local clip = QBH.Capabilities.Clipboard
		if type(clip) ~= "function" then return false, why("this executor cannot copy to the clipboard") end
		local ok, err = pcall(clip, text)
		if not ok then return false, tostring(err) end
		return true
	end
	-- Lineas de un informe de advertencias {section, reason, count, detail}
	local function warnLines(list)
		local out = {}
		for _, w in ipairs(list or {}) do
			local sec = "?"
			if w.section then
				sec = QBH.I18n.Raw("UI.Prof.Section." .. w.section)
					or (w.section == "*" and T("UI.Prof.Section.all")) or QBH.Backups.SectionLabel(w.section)
			end
			local line = ("\u{2022} %s: %s"):format(esc(sec), T("UI.Prof.Reason." .. tostring(w.reason), tostring(w.reason)))
			if (tonumber(w.count) or 0) > 1 then line = line .. " (x" .. w.count .. ")" end
			if w.detail and tostring(w.detail) ~= "" then line = line .. " - " .. esc(w.detail) end
			table.insert(out, line)
		end
		return out
	end
	local function sectionNames(list)
		local out = {}
		for _, name in ipairs(list or {}) do
			table.insert(out, QBH.I18n.Raw("UI.Prof.Section." .. name) or QBH.Backups.SectionLabel(name))
		end
		return #out > 0 and table.concat(out, ", ") or "-"
	end
	TB.Why, TB.Esc, TB.DateText, TB.Copy, TB.WarnLines, TB.SectionNames = why, esc, dateText, copyText, warnLines, sectionNames
	TB.Tr = tr

	local onLang = TB.OnLang
	local function ready() return TB.Ready() end

	-- Etiquetas unicas para un desplegable: [etiqueta] = id (si dos elementos se llaman igual se añade el id)
	local function buildLabels(entries, labelOf)
		local labels, byLabel, byId, used = {}, {}, {}, {}
		for _, e in ipairs(entries) do
			local label = labelOf(e)
			if used[label] then label = label .. " [" .. e.id .. "]" end
			used[label] = true
			table.insert(labels, label)
			byLabel[label] = e.id
			byId[e.id] = label
		end
		return labels, byLabel, byId
	end

	-- ========================================================================
	-- Pestana PROFILES
	-- ========================================================================
	local profTab = TB.NewTab("Profiles", "UI.Tab.Profiles")
	local entries, labels, byLabel, byId = {}, {}, {}, {}
	local sel = {id = nil}
	local suppress = false
	local lastReport = nil

	local mainSec = profTab:AddSection("Profiles", "Save and switch complete setups")
	local activeRow = mainSec:AddStatus("Active profile", "-", "info")
	local profDd = mainSec:AddDropdown("Profile", {}, function(value)
		if suppress or not ready() then return end
		sel.id = byLabel[value]
		if TB.ProfRefreshDetails then TB.ProfRefreshDetails() end
	end)
	local detailsP = mainSec:AddParagraph("Profile details", "-")

	local function selected()
		local e = sel.id and entries[sel.id]
		if not e then fail(T("UI.Prof.Pick")) end
		return e
	end

	local function refreshDetails()
		local e = sel.id and entries[sel.id]
		if not e then detailsP:SetValue("-") return end
		local clean = P.Get(e.id)
		local sections = {}
		if clean and type(clean.data) == "table" then
			for name in pairs(clean.data) do table.insert(sections, name) end
			table.sort(sections)
		end
		detailsP:SetValue(T("UI.Prof.Details", nil, esc(e.name),
			(e.description and e.description ~= "") and esc(e.description) or T("UI.Prof.NoDesc"),
			e.builtin and T("UI.Prof.Type.preset") or dateText(e.updatedAt), sectionNames(sections)))
	end
	TB.ProfRefreshDetails = refreshDetails

	local function refreshProfiles()
		local list = P.List()
		entries = {}
		for _, p in ipairs(list) do entries[p.id] = p end
		labels, byLabel, byId = buildLabels(list, function(p) return p.name .. (p.active and "  \u{2713}" or "") end)
		if not (sel.id and byId[sel.id]) then sel.id = P.GetActive() end
		if not byId[sel.id] then sel.id = list[1] and list[1].id or nil end
		suppress = true
		profDd:ChangeItems(labels)
		if sel.id then profDd:Select(byId[sel.id]) end
		suppress = false
		local act = entries[P.GetActive()]
		activeRow:SetValue(act and act.name or P.GetActive(), "ok")
		refreshDetails()
	end

	local reportP -- se crea mas abajo
	local function showReport(report)
		lastReport = report
		if not reportP then return end
		if not report then reportP:SetValue(T("UI.Prof.NoReport")) return end
		local warns = warnLines(report.Warnings)
		if #warns == 0 then
			reportP:SetValue(T("UI.Prof.ReportOk", nil, esc(report.name), sectionNames(report.Sections)))
		else
			reportP:SetValue(T("UI.Prof.ReportWarn", nil, esc(report.name), sectionNames(report.Sections), table.concat(warns, "\n")))
		end
	end

	-- Aplicar: reemplaza los ajustes actuales, asi que se confirma (y se avisa de que el perfil activo se guarda antes).
	local function applyProfile(id)
		local e = entries[id]
		if not e and string.lower(tostring(id)) == "custom" then
			-- "Custom" todavia no existe: se crea con el estado actual (no reemplaza nada)
			local report, err = P.Apply("Custom")
			if report then
				QBH.Notify(T("UI.Prof.CustomCreated"), nil, "check", 4)
				showReport(report)
			else
				fail(why(err))
			end
			return
		end
		if not e then fail(T("UI.Prof.Pick")) return end
		local body = T("UI.Prof.ApplyBody", nil, e.name)
		if P.GetAutoSave() then
			local act = entries[P.GetActive()]
			if act and not act.builtin and act.id ~= id then body = body .. T("UI.Prof.ApplySaves", nil, act.name) end
		end
		if not FUNCTIONS.confirm(T("UI.Prof.ApplyTitle"), body, "UI.Prof.Apply") then return end
		local report, err = P.Apply(id)
		if not report then fail(why(err)) return end
		showReport(report)
		if #report.Warnings > 0 then
			QBH.Notify(T("UI.Prof.AppliedWarn", nil, report.name, #report.Warnings), nil, "info", 6)
		else
			QBH.Notify(T("UI.Profiles.Applied", nil, report.name), nil, "check", 3)
		end
	end

	mainSec:AddButton("Apply selected profile", function()
		task.spawn(function() local e = selected() if e then applyProfile(e.id) end end)
	end)
	mainSec:AddButton("Save current settings into selected profile", function()
		task.spawn(function()
			local e = selected()
			if not e then return end
			if e.builtin then fail(why("built-in profiles are read-only")) return end
			if not FUNCTIONS.confirm(T("UI.Prof.SaveTitle"), T("UI.Prof.SaveBody", nil, e.name), "UI.Prof.Save") then return end
			local ok, err = P.SaveCurrent(e.id)
			if ok then QBH.Notify(T("UI.Prof.Saved", nil, e.name), nil, "check", 3) else fail(why(err)) end
		end)
	end)

	local quickSec = profTab:AddSection("Quick presets")
	for _, def in ipairs({{"Preset: Default", "Default"}, {"Preset: Performance", "Performance"}, {"Preset: Minimal", "Minimal"}, {"Preset: Custom", "Custom"}}) do
		quickSec:AddButton(def[1], function() task.spawn(applyProfile, def[2]) end)
	end

	local manageSec = profTab:AddSection("Manage profiles")
	local nameBox = manageSec:AddTextBox("New profile name", function() end)
	local descBox = manageSec:AddTextBox("Profile description", function() end)
	local function typedName() return (nameBox.TextBox.Text or ""):match("^%s*(.-)%s*$") end

	manageSec:AddButton("Create profile from current settings", function()
		task.spawn(function()
			local name = typedName()
			if name == "" then fail(T("UI.Prof.NeedName")) return end
			local desc = descBox.TextBox.Text or ""
			local ok, res = P.Create(name, desc, {})
			if not ok and res == "a profile with that name already exists" then
				if not FUNCTIONS.confirm(T("UI.Prof.OverwriteTitle"), T("UI.Prof.OverwriteBody", nil, name), "UI.Prof.Replace") then return end
				ok, res = P.Create(name, desc, {overwrite = true})
			end
			if ok then
				sel.id = res
				nameBox:SetValue("", true)
				descBox:SetValue("", true)
				QBH.Notify(T("UI.Prof.Created", nil, name), nil, "check", 3)
			else
				fail(why(res))
			end
		end)
	end)
	manageSec:AddButton("Duplicate selected profile", function()
		task.spawn(function()
			local e = selected()
			if not e then return end
			local name = typedName()
			if name == "" then name = e.name .. " " .. T("UI.Prof.Copy") end
			local ok, res = P.Duplicate(e.id, name)
			if ok then
				sel.id = res
				nameBox:SetValue("", true)
				QBH.Notify(T("UI.Prof.Duplicated", nil, name), nil, "check", 3)
			else
				fail(why(res))
			end
		end)
	end)
	manageSec:AddButton("Rename selected profile", function()
		task.spawn(function()
			local e = selected()
			if not e then return end
			local name = typedName()
			if name == "" then fail(T("UI.Prof.NeedName")) return end
			local ok, res = P.Edit(e.id, {name = name})
			if ok then
				sel.id = res
				nameBox:SetValue("", true)
				QBH.Notify(T("UI.Prof.Renamed", nil, name), nil, "check", 3)
			else
				fail(why(res))
			end
		end)
	end)
	manageSec:AddButton("Update description of selected profile", function()
		task.spawn(function()
			local e = selected()
			if not e then return end
			local ok, res = P.Edit(e.id, {description = descBox.TextBox.Text or ""})
			if ok then QBH.Notify(T("UI.Prof.DescUpdated"), nil, "check", 3) else fail(why(res)) end
		end)
	end)
	manageSec:AddButton("Reset selected profile", function()
		task.spawn(function()
			local e = selected()
			if not e then return end
			if e.builtin then fail(why("built-in profiles are read-only")) return end
			if not FUNCTIONS.confirm(T("UI.Prof.ResetTitle"), T("UI.Prof.ResetBody", nil, e.name), "UI.Prof.Reset") then return end
			local ok, err = P.ResetProfile(e.id)
			if ok then QBH.Notify(T("UI.Prof.ResetDone", nil, e.name), nil, "check", 3) else fail(why(err)) end
		end)
	end)
	manageSec:AddButton("Delete selected profile", function()
		task.spawn(function()
			local e = selected()
			if not e then return end
			if e.builtin then fail(why("built-in profiles cannot be deleted")) return end
			if not FUNCTIONS.confirm(T("UI.Prof.DeleteTitle"), T("UI.Prof.DeleteBody", nil, e.name), "UI.Prof.Delete") then return end
			local ok, err = P.Delete(e.id)
			if ok then
				sel.id = nil
				QBH.Notify(T("UI.Prof.Deleted", nil, e.name), nil, "info", 3)
			else
				fail(why(err))
			end
		end)
	end)
	local autoToggle = manageSec:AddToggle("Auto-save the active profile", function(state)
		if not ready() then return end
		P.SetAutoSave(state)
	end, P.GetAutoSave())

	local shareSec = profTab:AddSection("Share profiles")
	shareSec:AddButton("Export selected profile to a file", function()
		task.spawn(function()
			local e = selected()
			if not e then return end
			local ok, res = P.Export(e.id)
			if ok then QBH.Notify(T("UI.Prof.Exported", nil, tostring(res)), nil, "check", 6) else fail(why(res)) end
		end)
	end)
	shareSec:AddButton("Copy selected profile as text", function()
		local e = selected()
		if not e then return end
		local text, err = P.ExportText(e.id)
		if not text then fail(why(err)) return end
		local ok, cerr = copyText(text)
		if ok then QBH.Notify(T("UI.Prof.Copied"), nil, "check", 3) else fail(cerr) end
	end)
	local importBox
	importBox = shareSec:AddTextBox("Paste profile text to import", function(text)
		if not ready() or not tostring(text):match("%S") then return end
		task.spawn(function()
			local ok, res, state = P.ImportText(text)
			if ok then
				importBox:SetValue("", true)
				QBH.Notify(state == "exists" and T("UI.Prof.ImportExists", nil, tostring(res)) or T("UI.Prof.Imported", nil, tostring(res)), nil, "check", 4)
			else
				fail(T("UI.Prof.ImportFailed", nil, why(res)))
			end
		end)
	end)
	shareSec:AddButton("Import from Profiles/Import folder", function()
		task.spawn(function()
			local r = P.ScanImport()
			QBH.Notify(T("UI.Prof.Scan", nil, r.Imported, r.Skipped, r.Failed), nil, r.Failed > 0 and "x" or "check", 6)
		end)
	end)
	shareSec:AddParagraph("About sharing", "UI.Prof.ShareBody")

	local reportSec = profTab:AddSection("Last applied profile report")
	reportP = reportSec:AddParagraph("Last applied profile report", T("UI.Prof.NoReport"))

	-- Los cambios de perfiles (crear, editar, aplicar...) y de idioma refrescan la lista (agrupados en un solo repintado)
	local refreshQueued = false
	local function queueRefresh()
		if refreshQueued then return end
		refreshQueued = true
		task.defer(function()
			refreshQueued = false
			QBH.Safe("refresh profiles", refreshProfiles)
		end)
	end
	P.OnChanged(queueRefresh)
	table.insert(onLang, function()
		refreshProfiles()
		showReport(lastReport)
	end)
	refreshProfiles()
	task.delay(0.8, function()
		pcall(function() autoToggle:SetValue(P.GetAutoSave(), true) end)
		refreshProfiles()
	end)

	-- ========================================================================
	-- Pestana APPEARANCE (ajustes visuales + editor de temas)
	-- ========================================================================
	local appTab = TB.NewTab("Appearance", "UI.Tab.Appearance")
	local syncing = false
	local ctl = {}

	local saveSoon = debounce(0.6, function() A.ApplySnapshot({}, false) end) -- guarda los ajustes visuales (no los colores)

	local function setApp(key, value)
		if syncing or not ready() then return end
		local ok, err = A.Set(key, value, true)
		if ok then saveSoon() else fail(why(err)) end
	end

	local SPEEDS = {"slow", "normal", "fast", "off"}
	local STYLES = {"default", "compact", "rounded", "minimal", "outline"}
	local function choiceLists(prefix, keys)
		local labelsOut, byLabelOut, byKey = {}, {}, {}
		for _, key in ipairs(keys) do
			local label = T(prefix .. key)
			table.insert(labelsOut, label)
			byLabelOut[label] = key
			byKey[key] = label
		end
		return labelsOut, byLabelOut, byKey
	end
	local speedLabels, speedByLabel, speedByKey = choiceLists("UI.App.Speed.", SPEEDS)
	local styleLabels, styleByLabel, styleByKey = choiceLists("UI.App.Btn.", STYLES)
	-- [QBH v4.0.0] estilo de los botones flotantes (una sola tabla para no gastar variables locales)
	local floatSet = {keys = {"solid", "outline"}}
	floatSet.labels, floatSet.byLabel, floatSet.byKey = choiceLists("UI.App.Float.", floatSet.keys)

	local visSec = appTab:AddSection("Appearance", "Visual settings, saved automatically")
	local v0 = A.GetAll()
	ctl.transparency = visSec:AddSlider("Window transparency (%)", 0, 60, math.floor(v0.windowTransparency * 100 + 0.5), function(v) setApp("windowTransparency", v / 100) end)
	ctl.scale = visSec:AddSlider("UI scale (%)", 70, 140, math.floor(v0.uiScale * 100 + 0.5), function(v) setApp("uiScale", v / 100) end)
	ctl.speed = visSec:AddDropdown("Animation speed", speedLabels, function(label)
		local key = speedByLabel[label]
		if key then setApp("animSpeed", key) end
	end)
	ctl.style = visSec:AddDropdown("Button style", styleLabels, function(label)
		local key = styleByLabel[label]
		if key then setApp("buttonStyle", key) end
	end)
	-- [QBH v4.0.0] Estilo de los botones flotantes (los que salen al mantener pulsado un control del Hub)
	ctl.floatStyle = visSec:AddDropdown("Floating button style", floatSet.labels, function(label)
		local key = floatSet.byLabel[label]
		if key then setApp("floatStyle", key) end
	end)
	for _, def in ipairs({
		{"effects", "Decorative effects"}, {"animTabs", "Tab animations"}, {"animWindow", "Window animations"},
		{"animButtons", "Button animations"}, {"minimalUI", "Minimal interface"}, {"performanceMode", "Performance mode"},
		-- [QBH v4.0.0] (activado = animacion desactivada)
		{"noFloatAnim", "Stop floating button border animation"}, {"noHubOpenAnim", "Disable hub open/close animations"},
		{"noHubDragAnim", "Disable hub drag animations"}, {"noHubBorderAnim", "Stop hub border animation"},
		{"noOrbBorderAnim", "Stop minimized button border animation"}, -- [QBH v4.0.2]
	}) do
		local key = def[1]
		ctl[key] = visSec:AddToggle(def[2], function(state) setApp(key, state) end, v0[key])
	end

	-- Lleva los controles al estado REAL (tras restaurar valores guardados, aplicar un perfil o una copia)
	local function syncAppearance()
		local all = A.GetAll()
		syncing = true
		pcall(function()
			ctl.transparency:SetValue(math.floor(all.windowTransparency * 100 + 0.5))
			ctl.scale:SetValue(math.floor(all.uiScale * 100 + 0.5))
			ctl.speed:ChangeItems(speedLabels)
			ctl.speed:Select(speedByKey[all.animSpeed])
			ctl.style:ChangeItems(styleLabels)
			ctl.style:Select(styleByKey[all.buttonStyle])
			ctl.floatStyle:ChangeItems(floatSet.labels) -- [QBH v4.0.0]
			ctl.floatStyle:Select(floatSet.byKey[all.floatStyle])
			for _, key in ipairs({"effects", "animTabs", "animWindow", "animButtons", "minimalUI", "performanceMode",
				"noFloatAnim", "noHubOpenAnim", "noHubDragAnim", "noHubBorderAnim", "noOrbBorderAnim"}) do
				ctl[key]:SetValue(all[key], true)
			end
		end)
		syncing = false
	end

	visSec:AddButton("Restore original appearance", function()
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.App.RestoreTitle"), T("UI.App.RestoreBody"), "UI.App.Restore") then return end
			A.RestoreOriginal()
			syncAppearance()
			if TB.SyncEditor then TB.SyncEditor() end
			QBH.Notify(T("UI.App.Restored"), nil, "check", 4)
		end)
	end)
	visSec:AddButton("Reset appearance settings", function()
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.App.ResetTitle"), T("UI.App.ResetBody"), "UI.App.Reset") then return end
			A.Reset()
			syncAppearance()
			QBH.Notify(T("UI.App.ResetDone"), nil, "check", 4)
		end)
	end)
	visSec:AddParagraph("About these options", "UI.App.Body")

	-- ---- Editor de temas ----
	local edSec = appTab:AddSection("Theme editor", "Preview changes live, then keep or discard them")
	local themeRow = edSec:AddStatus("Active theme", "-", "info")
	local previewRow = edSec:AddStatus("Preview", "-", "ok")
	local readRow = edSec:AddStatus("Readability", "-", "ok")
	local dirty = false
	local pickers = {}

	local function themeName()
		local n = Theme.Store:get("themeName")
		if type(n) ~= "string" or n == "" or n == "Default" then return T("UI.Themes.Default") end
		return n
	end

	local function lum(c)
		local function f(v) return v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4 end
		return 0.2126 * f(c.R) + 0.7152 * f(c.G) + 0.0722 * f(c.B)
	end
	local function contrast(a, b)
		local l1, l2 = lum(a), lum(b)
		if l1 < l2 then l1, l2 = l2, l1 end
		return (l1 + 0.05) / (l2 + 0.05)
	end

	local function refreshStatus()
		themeRow:SetValue(themeName(), "info")
		previewRow:SetValue(dirty and T("UI.Ed.PreviewOn") or T("UI.Ed.PreviewSaved"), dirty and "warn" or "ok")
		local pal = QBH.Palette
		local worst = math.huge
		for _, bg in ipairs({"Black", "Graphite", "Graphite2"}) do worst = math.min(worst, contrast(pal.Text, pal[bg])) end
		if worst >= 4.5 then readRow:SetValue(T("UI.Ed.ReadOk", nil, worst), "ok")
		elseif worst >= 3 then readRow:SetValue(T("UI.Ed.ReadWarn", nil, worst), "warn")
		else readRow:SetValue(T("UI.Ed.ReadBad", nil, worst), "error") end
	end

	local function syncEditor()
		syncing = true
		pcall(function()
			ctl.gold:SetValue(math.floor(Theme.GoldIntensity * 100 + 0.5))
			for key, picker in pairs(pickers) do picker:SetRGBValue(Theme.GetRoleColor(key), true) end
		end)
		syncing = false
		dirty = false
		refreshStatus()
	end
	TB.SyncEditor = syncEditor

	ctl.gold = edSec:AddSlider("Gold intensity (%)", 20, 150, math.floor(Theme.GoldIntensity * 100 + 0.5), function(v)
		if syncing or not ready() then return end
		Theme.SetGoldIntensity(v / 100, false) -- vista previa: no se guarda hasta pulsar "Keep these colors"
		dirty = true
		refreshStatus()
	end)

	local ROLES = {
		{"Black", "Background"}, {"Graphite", "Panels"}, {"Graphite2", "Surfaces"}, {"Graphite3", "Buttons and borders"},
		{"Gold", "Main gold"}, {"GoldDeep", "Deep gold"}, {"GoldPale", "Pale gold"}, {"Text", "Text"},
		{"TextDim", "Dim text"}, {"Danger", "Danger"}, {"Ok", "Success"},
	}
	local validRole = {}
	for _, key in ipairs(QBH.PaletteKeys) do validRole[key] = true end
	for _, def in ipairs(ROLES) do
		local key = def[1]
		if validRole[key] then
			pickers[key] = edSec:AddColorpicker(def[2], Theme.GetRoleColor(key), function(color)
				if syncing or not ready() then return end
				Theme.SetColor(key, color, false) -- vista previa inmediata, sin guardar
				dirty = true
				refreshStatus()
			end)
		end
	end

	edSec:AddButton("Keep these colors", function()
		Theme.SaveActivePalette()
		dirty = false
		refreshStatus()
		QBH.Notify(T("UI.Ed.Kept"), nil, "check", 3)
	end)
	edSec:AddButton("Discard preview", function()
		if not Theme.LoadActivePalette() then Theme.ResetPalette(false) end
		syncEditor()
		QBH.Notify(T("UI.Ed.Discarded"), nil, "info", 3)
	end)
	edSec:AddButton("Restore default colors", function()
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.Ed.RestoreTitle"), T("UI.Ed.RestoreBody"), "UI.App.Restore") then return end
			Theme.ResetPalette(true)
			Theme.Store:set("themeName", "Default")
			syncEditor()
			QBH.Notify(T("UI.Ed.RestoreDone"), nil, "check", 3)
		end)
	end)
	Theme.onChanged(function() refreshStatus() end)

	-- ---- Guardar y biblioteca de temas ----
	local saveSec = appTab:AddSection("Save as theme")
	local tNameBox = saveSec:AddTextBox("Theme name", function() end)
	local tDescBox = saveSec:AddTextBox("Theme description", function() end)
	local function typedTheme() return (tNameBox.TextBox.Text or ""):match("^%s*(.-)%s*$") end

	local libSec = appTab:AddSection("Theme library")
	local tEntries, tLabels, tByLabel, tById = {}, {}, {}, {}
	local tSel = {id = nil}
	local tSuppress = false
	local themeDd, themeP

	local function refreshThemes()
		local list = Lib.List()
		tEntries = {}
		for _, t in ipairs(list) do tEntries[t.id] = t end
		tLabels, tByLabel, tById = buildLabels(list, function(t) return t.nameId and T(t.nameId, t.name) or t.name end)
		if not (tSel.id and tById[tSel.id]) then tSel.id = "Default" end
		tSuppress = true
		themeDd:ChangeItems(tLabels)
		themeDd:Select(tById[tSel.id])
		tSuppress = false
		local e = tEntries[tSel.id]
		if e then
			local desc = (e.description and e.description ~= "") and esc(e.description) or T("UI.Prof.NoDesc")
			themeP:SetValue(T("UI.Ed.Details", nil, desc, e.builtin and T("UI.Ed.Original") or dateText(e.savedAt)))
		end
		refreshStatus()
	end

	themeDd = libSec:AddDropdown("Saved themes", {}, function(label)
		if tSuppress or not ready() then return end
		tSel.id = tByLabel[label]
		refreshThemes()
	end)
	themeP = libSec:AddParagraph("Theme details", "-")

	local function pickedTheme()
		local e = tSel.id and tEntries[tSel.id]
		if not e then fail(T("UI.Ed.Pick")) end
		return e
	end
	local function themeLabel(e) return e.nameId and T(e.nameId, e.name) or e.name end

	saveSec:AddButton("Save current colors as a theme", function()
		task.spawn(function()
			local name = typedTheme()
			if name == "" then fail(T("UI.Prof.NeedName")) return end
			local stem = Util.cleanName(name)
			local exists = false
			for _, t in ipairs(Lib.List()) do
				if not t.builtin and t.id:lower() == stem:lower() then exists = true end
			end
			if exists and not FUNCTIONS.confirm(T("UI.Ed.SaveExistsTitle"), T("UI.Ed.SaveExistsBody", nil, name), "UI.Prof.Replace") then return end
			local ok, res = Lib.Save(name, tDescBox.TextBox.Text or "")
			if ok then
				tSel.id = res
				tNameBox:SetValue("", true)
				tDescBox:SetValue("", true)
				dirty = false
				refreshThemes()
				QBH.Notify(T("UI.Ed.SaveThemeSaved", nil, name), nil, "check", 3)
			else
				fail(why(res))
			end
		end)
	end)

	libSec:AddButton("Apply selected theme", function()
		task.spawn(function()
			local e = pickedTheme()
			if not e then return end
			if not FUNCTIONS.confirm(T("UI.Ed.ApplyTitle"), T("UI.Ed.ApplyBody", nil, themeLabel(e)), "UI.Ed.Apply") then return end
			local ok, err = Lib.Load(e.id, true)
			if ok then
				syncEditor()
				QBH.Notify(T("UI.Ed.Applied", nil, themeLabel(e)), nil, "check", 3)
			else
				fail(why(err))
			end
		end)
	end)
	libSec:AddButton("Duplicate selected theme", function()
		task.spawn(function()
			local e = pickedTheme()
			if not e then return end
			local name = typedTheme()
			if name == "" then name = themeLabel(e) .. " " .. T("UI.Ed.Copy") end
			local ok, res = Lib.Duplicate(e.id, name)
			if ok then
				tSel.id = res
				tNameBox:SetValue("", true)
				refreshThemes()
				QBH.Notify(T("UI.Ed.DupDone", nil, name), nil, "check", 3)
			else
				fail(why(res))
			end
		end)
	end)
	libSec:AddButton("Delete selected theme", function()
		task.spawn(function()
			local e = pickedTheme()
			if not e then return end
			if e.builtin then fail(why("the default theme cannot be deleted")) return end
			if not FUNCTIONS.confirm(T("UI.Ed.DeleteTitle"), T("UI.Ed.DeleteBody", nil, themeLabel(e)), "UI.Ed.Delete") then return end
			local ok, err = Lib.Delete(e.id)
			if ok then
				tSel.id = "Default"
				refreshThemes()
				QBH.Notify(T("UI.Ed.Deleted", nil, themeLabel(e)), nil, "info", 3)
			else
				fail(why(err))
			end
		end)
	end)
	libSec:AddButton("Export selected theme to a file", function()
		task.spawn(function()
			local e = pickedTheme()
			if not e then return end
			local ok, res = Lib.Export(e.id)
			if ok then QBH.Notify(T("UI.Ed.Exported", nil, tostring(res)), nil, "check", 6) else fail(why(res)) end
		end)
	end)
	libSec:AddButton("Copy selected theme as text", function()
		local e = pickedTheme()
		if not e then return end
		local text, err = Lib.ExportText(e.id)
		if not text then fail(why(err)) return end
		local ok, cerr = copyText(text)
		if ok then QBH.Notify(T("UI.Ed.Copied"), nil, "check", 3) else fail(cerr) end
	end)
	local tImportBox
	tImportBox = libSec:AddTextBox("Paste theme text to import", function(text)
		if not ready() or not tostring(text):match("%S") then return end
		task.spawn(function()
			local ok, res, state = Lib.ImportText(text)
			if ok then
				tImportBox:SetValue("", true)
				tSel.id = res
				refreshThemes()
				QBH.Notify(state == "exists" and T("UI.Ed.ImportExists", nil, tostring(res)) or T("UI.Ed.Imported", nil, tostring(res)), nil, "check", 4)
			else
				fail(T("UI.Ed.ImportFailed", nil, why(res)))
			end
		end)
	end)
	libSec:AddButton("Import from Themes/Import folder", function()
		task.spawn(function()
			local r = Lib.ScanImport()
			refreshThemes()
			QBH.Notify(T("UI.Ed.Scan", nil, r.Imported, r.Skipped, r.Failed), nil, r.Failed > 0 and "x" or "check", 6)
		end)
	end)
	libSec:AddParagraph("About shared themes", "UI.Ed.ShareBody")

	-- Sincronizacion con el estado real (perfil aplicado, copia restaurada, idioma) y primer pintado
	A.OnChanged(function() if not syncing then task.defer(syncAppearance) end end)
	table.insert(onLang, function()
		speedLabels, speedByLabel, speedByKey = choiceLists("UI.App.Speed.", SPEEDS)
		styleLabels, styleByLabel, styleByKey = choiceLists("UI.App.Btn.", STYLES)
		floatSet.labels, floatSet.byLabel, floatSet.byKey = choiceLists("UI.App.Float.", floatSet.keys) -- [QBH v4.0.0]
		syncAppearance()
		refreshThemes()
	end)
	P.OnChanged(function(event)
		if event == "applied" then task.defer(function() syncAppearance() syncEditor() refreshThemes() end) end
	end)
	QBH.Backups.OnChanged(function(event)
		if event == "restored" then task.defer(function() syncAppearance() syncEditor() refreshThemes() end) end
	end)
	refreshThemes()
	task.delay(0.8, function()
		syncAppearance()
		syncEditor()
		refreshThemes()
	end)
	-- [QBH v3] fin de la funcion que agrupa las pestanas Profiles / Appearance / Themes
	end
	buildProfileAppearanceTabs()
end
-- ============================================================================
-- [QBH v3] PARTE 8c: Pestanas nuevas (2/2): COPIAS DE SEGURIDAD, DIAGNOSTICO y ATAJOS
-- Codigo nuevo de la v3. Mismo patron que la Parte 8b: los desplegables solo seleccionan, cada accion es un boton, todo lo que
-- reemplaza o borra datos pide confirmacion (FUNCTIONS.confirm) y los callbacks de restauracion se ignoran hasta QBH.BuiltinTabs.Ready().
--   * Copias: restaurar SIEMPRE muestra el contenido, pide confirmacion, crea antes una copia "pre-restore", valida el archivo y
--     enseña un informe. Un archivo de formato mas nuevo se muestra como "no compatible" y no se toca.
--   * Diagnostico: solo lectura por defecto; el informe se revisa en pantalla ANTES de copiarlo o exportarlo (sin credenciales,
--     sin nombre de jugador y sin URL).
--   * Atajos: solo PC (opcion para desactivarlos en movil), captura de la siguiente tecla y deteccion de conflictos.
-- ============================================================================
do
	-- [QBH v3] Este bloque va dentro de su propia funcion para no sumar sus locales a los del chunk principal (limite de 200).
	local function buildBackupsDiagnosticsTabs()
	local B, D, S = QBH.Backups, QBH.Diagnostics, QBH.Shortcuts
	local TB = QBH.BuiltinTabs
	local T = QBH.I18n.T
	local why, esc, dateText, copyText, warnLines, sectionNames = TB.Why, TB.Esc, TB.DateText, TB.Copy, TB.WarnLines, TB.SectionNames
	local fail, onLang, ready = TB.Fail, TB.OnLang, TB.Ready

	local EN, ES = {}, {}
	local function tr(key, es, en)
		ES[key] = es
		EN[key] = en or key
	end

	tr("UI.Tab.Backups", "Copias", "Backups")
	tr("UI.Tab.Diagnostics", "Diagnóstico", "Diagnostics")
	tr("UI.Tab.Shortcuts", "Atajos", "Shortcuts")

	-- ---- Copias de seguridad ----
	tr("Backups", "Copias de seguridad")
	tr("Protect your settings, profiles and themes", "Protege tus ajustes, perfiles y temas")
	tr("Last automatic backup", "Última copia automática")
	tr("Backup name", "Nombre de la copia")
	tr("Create backup now", "Crear copia ahora")
	tr("Automatic backups", "Copias automáticas")
	tr("Saved in the background while you play", "Se guardan en segundo plano mientras juegas")
	tr("Enable automatic backups", "Activar copias automáticas")
	tr("Backup interval (minutes)", "Intervalo entre copias (minutos)")
	tr("Automatic backups to keep", "Copias automáticas que se conservan")
	tr("Include in backups", "Incluir en las copias")
	tr("Choose what goes into a backup", "Elige qué entra en una copia")
	tr("UI.Backups.Section.localModules", "Archivos de módulos locales (tu código .lua)", "Local module files (your .lua code)")
	tr("Saved backups", "Copias guardadas")
	tr("Backup", "Copia")
	tr("Backup contents", "Contenido de la copia")
	tr("Restore selected backup", "Restaurar la copia seleccionada")
	tr("Export selected backup to a file", "Exportar la copia seleccionada a un archivo")
	tr("Delete selected backup", "Eliminar la copia seleccionada")
	tr("Refresh backup list", "Actualizar la lista de copias")
	tr("Paste backup text to import", "Pega el texto de una copia para importarla")
	tr("Import from Backups/Import folder", "Importar desde la carpeta Backups/Import")
	tr("Last restore report", "Informe de la última restauración")
	tr("About backups", "Sobre las copias")
	tr("UI.Bk.AboutBody", "Las copias nunca incluyen credenciales. Los archivos de módulos locales están excluidos por defecto porque son tu código y pueden contener datos tuyos: inclúyelos solo si quieres. Antes de restaurar se guarda siempre una copia «pre-restore» de lo que se va a reemplazar. Una copia importada se guarda aparte y no se restaura sola.",
		"Backups never include credentials. Local module files are excluded by default because they are your own code and may contain your data: include them only if you want to. Before restoring, a \"pre-restore\" copy of whatever will be replaced is always saved. An imported backup is saved separately and is never restored on its own.")
	tr("UI.Bk.Never", "nunca", "never")
	tr("UI.Bk.Reason.manual", "manual", "manual")
	tr("UI.Bk.Reason.auto", "automática", "automatic")
	tr("UI.Bk.Reason.pre-restore", "antes de restaurar", "before restore")
	tr("UI.Bk.Incompatible", "no compatible", "not compatible")
	tr("UI.Bk.Contents", "%s\nCreada: %s  (QueenBee H %s)\nOrigen: %s\nContenido: %s%s", "%s\nCreated: %s  (QueenBee H %s)\nOrigin: %s\nContents: %s%s")
	tr("UI.Bk.Converted", "\nConvertida desde un formato anterior.", "\nConverted from an older format.")
	tr("UI.Bk.Unknown", "\nSecciones no reconocidas (se omitirán): %s", "\nSections not recognized (they will be skipped): %s")
	tr("UI.Bk.NotCompat", "Esta copia no se puede restaurar: %s", "This backup cannot be restored: %s")
	tr("UI.Bk.NoPick", "Selecciona una copia primero", "Select a backup first")
	tr("UI.Bk.CreatedOk", "Copia creada: %s (%d secciones, %s)", "Backup created: %s (%d sections, %s)")
	tr("UI.Bk.RestoreTitle", "¿Restaurar la copia?", "Restore the backup?")
	tr("UI.Bk.RestoreBody", "«%s»\nCreada: %s\nContenido: %s\nAntes se guarda una copia de tu estado actual.",
		"\"%s\"\nCreated: %s\nContents: %s\nA copy of your current state is saved first.")
	tr("UI.Bk.Restore", "Restaurar", "Restore")
	tr("UI.Bk.RestoredOk", "Copia restaurada: %s", "Backup restored: %s")
	tr("UI.Bk.RestoredWarn", "Copia restaurada con %d aviso(s): mira el informe", "Backup restored with %d warning(s): see the report")
	tr("UI.Bk.ReportOk", "Restaurada «%s».\nSecciones: %s\nTu estado anterior se guardó como: %s\nSin avisos.",
		"Restored \"%s\".\nSections: %s\nYour previous state was saved as: %s\nNo warnings.")
	tr("UI.Bk.ReportWarn", "Restaurada «%s».\nSecciones: %s\nTu estado anterior se guardó como: %s\nAvisos:\n%s",
		"Restored \"%s\".\nSections: %s\nYour previous state was saved as: %s\nWarnings:\n%s")
	tr("UI.Bk.NoReport", "Todavía no se ha restaurado ninguna copia en esta sesión.", "No backup has been restored in this session yet.")
	tr("UI.Bk.DeleteTitle", "¿Eliminar la copia?", "Delete the backup?")
	tr("UI.Bk.DeleteBody", "«%s» se borrará del disco. Esta acción no se puede deshacer.", "\"%s\" will be deleted from disk. This cannot be undone.")
	tr("UI.Bk.Delete", "Eliminar", "Delete")
	tr("UI.Bk.Deleted", "Copia eliminada: %s", "Backup deleted: %s")
	tr("UI.Bk.Exported", "Copia exportada a %s", "Backup exported to %s")
	tr("UI.Bk.Imported", "Copia importada: %s", "Backup imported: %s")
	tr("UI.Bk.ImportExists", "Esa copia ya existe: %s (no se duplicó)", "That backup already exists: %s (not duplicated)")
	tr("UI.Bk.ImportFailed", "No se pudo importar la copia: %s", "Could not import the backup: %s")
	tr("UI.Bk.Scan", "Importadas %d, omitidas %d (ya existían), con error %d", "Imported %d, skipped %d (already present), failed %d")
	tr("UI.Bk.Refreshed", "Lista de copias actualizada", "Backup list refreshed")
	tr("UI.Bk.Interval", "Cada %d min, se conservan %d", "Every %d min, keeping %d")
	-- Motivos de error de las copias (texto en ingles -> traduccion)
	tr("UI.Bk.R.Nothing", "No hay nada que copiar con las exclusiones actuales", "Nothing to back up with the current exclusions")
	tr("UI.Bk.R.NotCreated", "El archivo de la copia no se creó", "The backup file was not created")
	tr("UI.Bk.R.NotFound", "Copia no encontrada", "Backup not found")
	tr("UI.Bk.R.NoSections", "No hay secciones que restaurar", "No sections to restore")
	tr("UI.Bk.R.PreFail", "No se pudo crear la copia previa a la restauración", "Could not create the pre-restore backup")
	tr("UI.Bk.R.Newer", "El formato de la copia es más nuevo que esta versión", "The backup format is newer than this version")
	tr("UI.Bk.R.Unreadable", "El archivo no se puede leer", "The file cannot be read")

	-- ---- Diagnostico ----
	tr("Diagnostics", "Diagnóstico")
	tr("Check that everything works", "Comprueba que todo funciona")
	tr("Include storage write test", "Incluir la prueba de escritura en disco")
	tr("Include network test", "Incluir la prueba de red")
	tr("Run diagnostics", "Ejecutar diagnóstico")
	tr("Overall result", "Resultado general")
	tr("Check results", "Resultado de las comprobaciones")
	tr("Report", "Informe")
	tr("Review it before you share it", "Revísalo antes de compartirlo")
	tr("Report preview", "Vista previa del informe")
	tr("Copy report", "Copiar el informe")
	tr("Export report to a file", "Exportar el informe a un archivo")
	tr("About reports", "Sobre los informes")
	tr("UI.Dg.AboutBody", "Por defecto el diagnóstico solo lee. La prueba de escritura usa archivos temporales y borra únicamente lo que creó; la prueba de red hace una sola petición GET sin datos personales. El informe no contiene credenciales, nombre de jugador ni URLs: revísalo aquí antes de copiarlo o exportarlo.",
		"By default the diagnostics only read. The write test uses temporary files and deletes only what it created; the network test makes a single GET request with no personal data. The report contains no credentials, player name or URLs: review it here before you copy or export it.")
	tr("UI.Dg.Idle", "Sin ejecutar", "Not run yet")
	tr("UI.Dg.Running", "Ejecutando...", "Running...")
	tr("UI.Dg.Busy", "El diagnóstico ya se está ejecutando", "Diagnostics are already running")
	tr("UI.Dg.Counts", "%d correctas, %d advertencia(s), %d error(es), %d no disponible(s)", "%d OK, %d warning(s), %d error(s), %d unavailable")
	tr("UI.Dg.NoResults", "Todavía no se ha ejecutado el diagnóstico.", "The diagnostics have not been run yet.")
	tr("UI.Dg.NoReport", "Ejecuta primero el diagnóstico", "Run the diagnostics first")
	tr("UI.Dg.Copied", "Informe copiado al portapapeles", "Report copied to the clipboard")
	tr("UI.Dg.CopyFailed", "%s. Usa «Exportar el informe a un archivo».", "%s. Use \"Export report to a file\" instead.")
	tr("UI.Dg.Exported", "Informe guardado en %s", "Report saved to %s")
	tr("UI.Dg.Truncated", "... (recortado aquí; el informe copiado o exportado está completo)", "... (shortened here; the copied or exported report is complete)")

	-- ---- Atajos ----
	tr("Shortcuts", "Atajos")
	tr("Keyboard shortcuts (PC only)", "Atajos de teclado (solo PC)")
	tr("Shortcuts status", "Estado de los atajos")
	tr("Enable keyboard shortcuts", "Activar los atajos de teclado")
	tr("Disable shortcuts on mobile", "Desactivar los atajos en móvil")
	tr("Edit shortcuts", "Editar atajos")
	tr("Action", "Acción")
	tr("Current shortcut", "Atajo actual")
	tr("Change shortcut (press the new key)", "Cambiar atajo (pulsa la tecla nueva)")
	tr("Remove shortcut", "Quitar el atajo")
	tr("Restore default shortcut", "Restaurar el atajo por defecto")
	tr("Restore all default shortcuts", "Restaurar todos los atajos por defecto")
	tr("All shortcuts", "Todos los atajos")
	tr("Shortcut rules", "Reglas de los atajos")
	tr("UI.Sc.RulesBody", "Los atajos llaman a las mismas acciones que los botones de la interfaz. Las letras y los números necesitan Ctrl, Alt o Shift (para no chocar con el movimiento); Escape, Tab y «/» están reservadas por Roblox; las teclas F1-F12, Insert, Inicio y similares pueden ir solas, y una tecla modificadora como RightShift también. Mientras escribes en una caja de texto los atajos no se disparan. Al cambiar un atajo, pulsa Escape para cancelar.",
		"Shortcuts run the same actions as the interface controls. Letters and digits need Ctrl, Alt or Shift (so they do not clash with movement); Escape, Tab and \"/\" are reserved by Roblox; F1-F12, Insert, Home and similar keys can be used alone, and so can a modifier key like RightShift. Shortcuts do not fire while you type in a text box. While changing a shortcut, press Escape to cancel.")
	tr("UI.Sc.Status.active", "Activos", "Active")
	tr("UI.Sc.Status.disabled", "Desactivados", "Disabled")
	tr("UI.Sc.Status.no_keyboard", "Sin teclado en este dispositivo", "No keyboard on this device")
	tr("UI.Sc.Status.mobile_disabled", "Desactivados en móvil", "Disabled on mobile")
	tr("UI.Sc.Press", "Pulsa la tecla nueva... (Esc cancela)", "Press the new key... (Esc cancels)")
	tr("UI.Sc.Timeout", "No se pulsó ninguna tecla", "No key was pressed")
	tr("UI.Sc.None", "ninguno", "none")
	tr("UI.Sc.Default", "(por defecto)", "(default)")
	tr("UI.Sc.Custom", "(personalizado)", "(custom)")
	tr("UI.Sc.Conflict", "conflicto con «%s»", "conflicts with \"%s\"")
	tr("UI.Sc.Changed", "Atajo de «%s»: %s", "Shortcut for \"%s\": %s")
	tr("UI.Sc.ConflictTitle", "Atajo ya en uso", "Shortcut already in use")
	tr("UI.Sc.ConflictBody", "%s ya lo usa «%s». ¿Asignarlo a «%s»? «%s» se quedará sin atajo.", "%s is already used by \"%s\". Assign it to \"%s\" instead? \"%s\" will have no shortcut.")
	tr("UI.Sc.Reassign", "Reasignar", "Reassign")
	tr("UI.Sc.Removed", "Atajo quitado: %s", "Shortcut removed: %s")
	tr("UI.Sc.Restored", "Atajo restaurado: %s", "Shortcut restored: %s")
	tr("UI.Sc.RestoredAll", "Todos los atajos vuelven a sus valores por defecto", "All shortcuts are back to their defaults")
	tr("UI.Sc.RestoreAllTitle", "¿Restaurar todos los atajos?", "Restore all shortcuts?")
	tr("UI.Sc.RestoreAllBody", "Se perderán tus atajos personalizados y volverán los de fábrica.", "Your custom shortcuts will be lost and the factory ones come back.")
	tr("UI.Sc.RestoreAll", "Restaurar", "Restore")
	tr("UI.Sc.HubTitle", "¿Quitar este atajo?", "Remove this shortcut?")
	tr("UI.Sc.HubBody", "Sin un atajo para «%s» solo podrás abrir el hub con la esfera. ¿Quitarlo de todos modos?", "Without a shortcut for \"%s\" you can only open the hub with the sphere. Remove it anyway?")
	tr("UI.Sc.Remove", "Quitar", "Remove")
	tr("UI.Sc.NoPick", "Selecciona una acción primero", "Select an action first")
	tr("UI.Sc.R.invalid", "Atajo no válido", "Invalid shortcut")
	tr("UI.Sc.R.unknown", "Tecla desconocida", "Unknown key")
	tr("UI.Sc.R.reserved", "Tecla reservada por Roblox", "Key reserved by Roblox")
	tr("UI.Sc.R.modifier", "Necesita un modificador (Ctrl, Alt o Shift)", "Needs a modifier (Ctrl, Alt or Shift)")
	QBH.I18n.Add("en", EN)
	QBH.I18n.Add("es", ES)

	-- ---- Ayudantes ----
	local function labelsFor(list, labelOf)
		local labels, byLabel, byId, used = {}, {}, {}, {}
		for _, e in ipairs(list) do
			local label = labelOf(e)
			if used[label] then label = label .. " [" .. e.id .. "]" end
			used[label] = true
			table.insert(labels, label)
			byLabel[label] = e.id
			byId[e.id] = label
		end
		return labels, byLabel, byId
	end
	local function queued(fn, name)
		local pending = false
		return function()
			if pending then return end
			pending = true
			task.defer(function()
				pending = false
				QBH.Safe(name, fn)
			end)
		end
	end
	local BK_REASONS = {
		["nothing to back up"] = "UI.Bk.R.Nothing", ["the backup file was not created"] = "UI.Bk.R.NotCreated",
		["backup not found"] = "UI.Bk.R.NotFound", ["no sections to restore"] = "UI.Bk.R.NoSections",
	}
	local function bwhy(reason)
		reason = tostring(reason)
		local id = BK_REASONS[reason]
		if id then return T(id, reason) end
		if reason:sub(1, 36) == "could not create the pre-restore bac" then return T("UI.Bk.R.PreFail") .. ": " .. reason:gsub("^.-: ", "") end
		if reason:find("newer", 1, true) then return T("UI.Bk.R.Newer") end
		if reason == "unreadable" then return T("UI.Bk.R.Unreadable") end
		return why(reason)
	end
	local function sectionList(info)
		local out = {}
		for _, s in ipairs(info.Sections or {}) do table.insert(out, ("%s (%s)"):format(s.label, tostring(s.count))) end
		return #out > 0 and table.concat(out, ", ") or "-"
	end

	-- ========================================================================
	-- Pestana BACKUPS
	-- ========================================================================
	local bTab = TB.NewTab("Backups", "UI.Tab.Backups")
	local bEntries, bLabels, bByLabel, bById = {}, {}, {}, {}
	local bSel = {id = nil}
	local bSuppress = false
	local bDd, contentsP, reportP, lastRow, lastRestore

	local mainSec = bTab:AddSection("Backups", "Protect your settings, profiles and themes")
	lastRow = mainSec:AddStatus("Last automatic backup", "-", "info")
	local nameBox = mainSec:AddTextBox("Backup name", function() end)
	mainSec:AddButton("Create backup now", function()
		task.spawn(function()
			local name = (nameBox.TextBox.Text or ""):match("^%s*(.-)%s*$")
			local ok, id, info = B.Create(name ~= "" and name or nil, {reason = "manual"})
			if ok then
				nameBox:SetValue("", true)
				bSel.id = id
				local n = 0
				for _ in pairs(info and info.sections or {}) do n += 1 end
				QBH.Notify(T("UI.Bk.CreatedOk", nil, tostring(id), n, Util.formatBytes(info and info.bytes or 0)), nil, "check", 5)
			else
				fail(bwhy(id))
			end
		end)
	end)

	local autoSec = bTab:AddSection("Automatic backups", "Saved in the background while you play")
	local bs0 = B.GetSettings()
	local autoTg = autoSec:AddToggle("Enable automatic backups", function(state)
		if not ready() then return end
		B.SetAuto(state)
	end, bs0.auto)
	local intervalSl = autoSec:AddSlider("Backup interval (minutes)", 5, 720, bs0.intervalMin, function(v)
		if ready() then B.SetInterval(v) end
	end)
	local keepSl = autoSec:AddSlider("Automatic backups to keep", 1, 30, bs0.keep, function(v)
		if ready() then B.SetKeep(v) end
	end)

	local exclSec = bTab:AddSection("Include in backups", "Choose what goes into a backup")
	local exclToggles = {}
	for _, name in ipairs(B.Order) do
		exclToggles[name] = exclSec:AddToggle("UI.Backups.Section." .. name, function(state)
			if ready() then B.SetExclude(name, not state) end
		end, not bs0.exclude[name])
	end

	local function syncSettings()
		local s = B.GetSettings()
		pcall(function()
			autoTg:SetValue(s.auto, true)
			intervalSl:SetValue(s.intervalMin)
			keepSl:SetValue(s.keep)
			for name, tg in pairs(exclToggles) do tg:SetValue(not s.exclude[name], true) end
		end)
		lastRow:SetValue(s.lastAuto and dateText(s.lastAuto) or T("UI.Bk.Never"), s.auto and "ok" or "info")
	end

	local listSec = bTab:AddSection("Saved backups")
	bDd = listSec:AddDropdown("Backup", {}, function(label)
		if bSuppress or not ready() then return end
		bSel.id = bByLabel[label]
		if TB.BkDetails then TB.BkDetails() end
	end)
	contentsP = listSec:AddParagraph("Backup contents", "-")

	local function reasonLabel(reason) return T("UI.Bk.Reason." .. tostring(reason), tostring(reason)) end
	local function showDetails()
		local e = bSel.id and bEntries[bSel.id]
		if not e then contentsP:SetValue("-") return end
		if not e.compatible then
			contentsP:SetValue(T("UI.Bk.NotCompat", nil, bwhy(e.note or "unreadable")))
			return
		end
		local info = B.Inspect(e.id)
		if not info then contentsP:SetValue(T("UI.Bk.NotCompat", nil, "?")) return end
		contentsP:SetValue(T("UI.Bk.Contents", nil, esc(info.name), dateText(info.createdAt), esc(info.qbhVersion or "?"),
			reasonLabel(info.reason), sectionList(info),
			(info.converted and T("UI.Bk.Converted") or "") .. ((info.Unknown and #info.Unknown > 0) and T("UI.Bk.Unknown", nil, esc(table.concat(info.Unknown, ", "))) or "")))
	end
	TB.BkDetails = showDetails

	local function refreshBackups(forceRead)
		local list = B.List(forceRead)
		bEntries = {}
		for _, e in ipairs(list) do bEntries[e.id] = e end
		bLabels, bByLabel, bById = labelsFor(list, function(e)
			local label = ("%s  %s  (%s)"):format(dateText(e.createdAt), e.name, reasonLabel(e.reason))
			if not e.compatible then label = "\u{26A0} " .. e.name .. "  (" .. T("UI.Bk.Incompatible") .. ")" end
			return label
		end)
		if not (bSel.id and bById[bSel.id]) then bSel.id = list[1] and list[1].id or nil end
		bSuppress = true
		bDd:ChangeItems(bLabels)
		if bSel.id then bDd:Select(bById[bSel.id]) end
		bSuppress = false
		showDetails()
		syncSettings()
	end

	local function picked()
		local e = bSel.id and bEntries[bSel.id]
		if not e then fail(T("UI.Bk.NoPick")) end
		return e
	end

	local function showRestore(report)
		lastRestore = report
		if not reportP then return end
		if not report then reportP:SetValue(T("UI.Bk.NoReport")) return end
		local warns = warnLines(report.Warnings)
		local pre = tostring(report.PreRestore or "-")
		if #warns == 0 then
			reportP:SetValue(T("UI.Bk.ReportOk", nil, esc(report.name), sectionNames(report.Restored), pre))
		else
			reportP:SetValue(T("UI.Bk.ReportWarn", nil, esc(report.name), sectionNames(report.Restored), pre, table.concat(warns, "\n")))
		end
	end

	listSec:AddButton("Restore selected backup", function()
		task.spawn(function()
			local e = picked()
			if not e then return end
			if not e.compatible then fail(T("UI.Bk.NotCompat", nil, bwhy(e.note or "unreadable"))) return end
			local info, err = B.Inspect(e.id)
			if not info then fail(bwhy(err)) return end
			local body = T("UI.Bk.RestoreBody", nil, info.name, dateText(info.createdAt), sectionList(info))
			if #body > 330 then body = body:sub(1, 327) .. "..." end
			-- 1) se muestra el contenido y se confirma; 2) B.Restore crea la copia previa, valida y aplica seccion por seccion
			if not FUNCTIONS.confirm(T("UI.Bk.RestoreTitle"), body, "UI.Bk.Restore") then return end
			local report, rerr = B.Restore(e.id)
			if not report then fail(bwhy(rerr)) return end
			showRestore(report)
			if #report.Warnings > 0 then
				QBH.Notify(T("UI.Bk.RestoredWarn", nil, #report.Warnings), nil, "info", 7)
			else
				QBH.Notify(T("UI.Bk.RestoredOk", nil, report.name), nil, "check", 4)
			end
		end)
	end)
	listSec:AddButton("Export selected backup to a file", function()
		task.spawn(function()
			local e = picked()
			if not e then return end
			local ok, res = B.Export(e.id)
			if ok then QBH.Notify(T("UI.Bk.Exported", nil, tostring(res)), nil, "check", 6) else fail(bwhy(res)) end
		end)
	end)
	listSec:AddButton("Delete selected backup", function()
		task.spawn(function()
			local e = picked()
			if not e then return end
			if not FUNCTIONS.confirm(T("UI.Bk.DeleteTitle"), T("UI.Bk.DeleteBody", nil, e.name), "UI.Bk.Delete") then return end
			local ok, err = B.Delete(e.id)
			if ok then
				bSel.id = nil
				QBH.Notify(T("UI.Bk.Deleted", nil, e.name), nil, "info", 3)
			else
				fail(bwhy(err))
			end
		end)
	end)
	listSec:AddButton("Refresh backup list", function()
		refreshBackups(true)
		QBH.Notify(T("UI.Bk.Refreshed"), nil, "info", 2)
	end)
	local importBox
	importBox = listSec:AddTextBox("Paste backup text to import", function(text)
		if not ready() or not tostring(text):match("%S") then return end
		task.spawn(function()
			local ok, res, state = B.ImportText(text) -- queda en Backups; NO se restaura sola
			if ok then
				importBox:SetValue("", true)
				QBH.Notify(state == "exists" and T("UI.Bk.ImportExists", nil, tostring(res)) or T("UI.Bk.Imported", nil, tostring(res)), nil, "check", 4)
			else
				fail(T("UI.Bk.ImportFailed", nil, bwhy(res)))
			end
		end)
	end)
	listSec:AddButton("Import from Backups/Import folder", function()
		task.spawn(function()
			local r = B.ScanImport()
			QBH.Notify(T("UI.Bk.Scan", nil, r.Imported, r.Skipped, r.Failed), nil, r.Failed > 0 and "x" or "check", 6)
		end)
	end)

	local repSec = bTab:AddSection("Last restore report")
	reportP = repSec:AddParagraph("Last restore report", T("UI.Bk.NoReport"))
	repSec:AddParagraph("About backups", "UI.Bk.AboutBody")

	local refreshB = queued(function() refreshBackups(false) end, "refresh backups")
	B.OnChanged(refreshB)
	table.insert(onLang, function()
		refreshBackups(false)
		showRestore(lastRestore)
	end)
	refreshBackups(false)
	task.delay(0.8, function() refreshBackups(false) end)

	-- ========================================================================
	-- Pestana DIAGNOSTICS
	-- ========================================================================
	local dTab = TB.NewTab("Diagnostics", "UI.Tab.Diagnostics")
	local runSec = dTab:AddSection("Diagnostics", "Check that everything works")
	local writeTg = runSec:AddToggle("Include storage write test", function() end, false)
	local netTg = runSec:AddToggle("Include network test", function() end, false)
	local overallRow = runSec:AddStatus("Overall result", "UI.Dg.Idle", "info")
	local resultsP = runSec:AddParagraph("Check results", T("UI.Dg.NoResults"))
	local repSec2 = dTab:AddSection("Report", "Review it before you share it")
	local previewP = repSec2:AddParagraph("Report preview", "-")

	local KIND = {ok = "ok", warn = "warn", error = "error", na = "info"}
	local HEX_INFO = "6EA5FF"
	local function stateHex(state)
		local c = (state == "ok" and QBH.Palette.Ok) or (state == "warn" and QBH.Palette.Gold) or (state == "error" and QBH.Palette.Danger)
		return c and c:ToHex() or HEX_INFO
	end

	local function renderReport(report)
		if not report then
			resultsP:SetValue(T("UI.Dg.NoResults"))
			previewP:SetValue("-")
			return
		end
		local lines = {}
		for _, r in ipairs(report.Results) do
			table.insert(lines, ("<font color=\"#%s\">[%s]</font> %s: %s"):format(stateHex(r.state), esc(D.StateLabel(r.state)),
				esc(T(r.nameId or "", r.id)), esc(r.detail)))
		end
		resultsP:SetValue(table.concat(lines, "\n"))
		overallRow:SetValue(("%s  -  %s"):format(D.StateLabel(report.overall),
			T("UI.Dg.Counts", nil, report.Counts.ok, report.Counts.warn, report.Counts.error, report.Counts.na)), KIND[report.overall] or "info")
		local text = D.ReportText(report)
		if text then
			local cut = #text > 3500
			previewP:SetValue(esc(text:sub(1, 3500)) .. (cut and ("\n" .. T("UI.Dg.Truncated")) or ""))
		end
	end

	runSec:AddButton("Run diagnostics", function()
		local opts = {writeTests = writeTg.Value == true, network = netTg.Value == true}
		local started, reason = D.Run(opts, function(report) renderReport(report) end)
		if not started then
			QBH.Notify(reason == "busy" and T("UI.Dg.Busy") or why(reason), nil, "info", 3)
			return
		end
		overallRow:SetValue(T("UI.Dg.Running"), "info")
	end)
	repSec2:AddButton("Copy report", function()
		if not D.Last then fail(T("UI.Dg.NoReport")) return end
		local ok, err = D.Copy(D.Last)
		if ok then
			QBH.Notify(T("UI.Dg.Copied"), nil, "check", 3)
		else
			fail(T("UI.Dg.CopyFailed", nil, why(err)))
		end
	end)
	repSec2:AddButton("Export report to a file", function()
		task.spawn(function()
			if not D.Last then fail(T("UI.Dg.NoReport")) return end
			local ok, res = D.Export(D.Last)
			if ok then QBH.Notify(T("UI.Dg.Exported", nil, tostring(res)), nil, "check", 6) else fail(why(res)) end
		end)
	end)
	repSec2:AddParagraph("About reports", "UI.Dg.AboutBody")
	table.insert(onLang, function()
		if D.Last then renderReport(D.Last) else overallRow:SetValue(T("UI.Dg.Idle"), "info") end
	end)
	if D.Last then renderReport(D.Last) end

	-- ========================================================================
	-- Pestana SHORTCUTS
	-- ========================================================================
	local sTab = TB.NewTab("Shortcuts", "UI.Tab.Shortcuts")
	local sSec = sTab:AddSection("Shortcuts", "Keyboard shortcuts (PC only)")
	local statusRow = sSec:AddStatus("Shortcuts status", "-", "info")
	local enableTg, mobileTg
	enableTg = sSec:AddToggle("Enable keyboard shortcuts", function(state)
		if ready() then S.SetEnabled(state) end
	end, S.Enabled)
	mobileTg = sSec:AddToggle("Disable shortcuts on mobile", function(state)
		if ready() then S.SetMobileDisabled(state) end
	end, S.MobileDisabled)

	local editSec = sTab:AddSection("Edit shortcuts")
	local rows, sLabels, sByLabel, sById = {}, {}, {}, {}
	local sSel = {id = nil}
	local sSuppress = false
	local actionDd, comboRow, allP

	local function comboText(row)
		return row.combo and S.Format(row.combo) or T("UI.Sc.None")
	end

	local function refreshShortcuts()
		local list = S.List()
		rows = {}
		for _, row in ipairs(list) do rows[row.id] = row end
		table.sort(list, function(a, b)
			if a.category ~= b.category then return a.category < b.category end
			return a.name < b.name
		end)
		sLabels, sByLabel, sById = labelsFor(list, function(row) return row.name end)
		if not (sSel.id and sById[sSel.id]) then sSel.id = list[1] and list[1].id or nil end
		sSuppress = true
		actionDd:ChangeItems(sLabels)
		if sSel.id then actionDd:Select(sById[sSel.id]) end
		sSuppress = false
		local row = sSel.id and rows[sSel.id]
		comboRow:SetValue(row and (comboText(row) .. "  " .. (row.isDefault and T("UI.Sc.Default") or T("UI.Sc.Custom"))) or "-",
			(row and row.conflictWith) and "warn" or "info")
		local lines = {}
		for _, r in ipairs(list) do
			local line = ("\u{2022} %s - %s %s"):format(esc(r.name), esc(comboText(r)), r.isDefault and T("UI.Sc.Default") or T("UI.Sc.Custom"))
			if r.conflictWith and rows[r.conflictWith] then line = line .. "  \u{26A0} " .. T("UI.Sc.Conflict", nil, esc(rows[r.conflictWith].name)) end
			table.insert(lines, line)
		end
		allP:SetValue(#lines > 0 and table.concat(lines, "\n") or "-")
		local st = S.Status()
		statusRow:SetValue(T("UI.Sc.Status." .. (st.Active and "active" or tostring(st.Reason)), tostring(st.Reason)), st.Active and "ok" or "warn")
		pcall(function()
			enableTg:SetValue(S.Enabled, true)
			mobileTg:SetValue(S.MobileDisabled, true)
		end)
	end

	actionDd = editSec:AddDropdown("Action", {}, function(label)
		if sSuppress or not ready() then return end
		sSel.id = sByLabel[label]
		refreshShortcuts()
	end)
	comboRow = editSec:AddStatus("Current shortcut", "-", "info")

	local function swhy(reason)
		reason = tostring(reason)
		if reason == "invalid shortcut" then return T("UI.Sc.R.invalid") end
		if reason == "unknown key" then return T("UI.Sc.R.unknown") end
		if reason == "reserved by Roblox" then return T("UI.Sc.R.reserved") end
		if reason:find("needs a modifier", 1, true) then return T("UI.Sc.R.modifier") end
		return why(reason)
	end
	local function pickedRow()
		local row = sSel.id and rows[sSel.id]
		if not row then fail(T("UI.Sc.NoPick")) end
		return row
	end

	-- Captura la proxima tecla (sin bloquear): Escape cancela y a los 10 s caduca. Los atajos del hub y los Keybind no se
	-- disparan mientras se captura. Un conflicto se resuelve con una confirmacion antes de quitarle la tecla a la otra accion.
	editSec:AddButton("Change shortcut (press the new key)", function()
		local row = pickedRow()
		if not row then return end
		local id = row.id
		comboRow:SetValue(T("UI.Sc.Press"), "info")
		S.Capture(function(combo, reason)
			if not combo then
				refreshShortcuts()
				if reason == "timeout" then QBH.Notify(T("UI.Sc.Timeout"), nil, "info", 3) end
				return
			end
			task.spawn(function()
				local ok, err, other = S.Set(id, combo)
				if not ok and err == "conflict" then
					local otherRow = rows[other]
					local body = T("UI.Sc.ConflictBody", nil, S.Format(combo), otherRow and otherRow.name or tostring(other), row.name, otherRow and otherRow.name or tostring(other))
					if FUNCTIONS.confirm(T("UI.Sc.ConflictTitle"), body, "UI.Sc.Reassign") then
						ok, err = S.Set(id, combo, {force = true})
					else
						refreshShortcuts()
						return
					end
				end
				if ok then
					QBH.Notify(T("UI.Sc.Changed", nil, row.name, S.Format(combo)), nil, "check", 3)
				else
					fail(swhy(err))
				end
				refreshShortcuts()
			end)
		end, 10)
	end)
	editSec:AddButton("Remove shortcut", function()
		task.spawn(function()
			local row = pickedRow()
			if not row then return end
			if row.id == "hub.toggle" and not FUNCTIONS.confirm(T("UI.Sc.HubTitle"), T("UI.Sc.HubBody", nil, row.name), "UI.Sc.Remove") then return end
			S.Clear(row.id)
			QBH.Notify(T("UI.Sc.Removed", nil, row.name), nil, "info", 3)
		end)
	end)
	editSec:AddButton("Restore default shortcut", function()
		local row = pickedRow()
		if not row then return end
		S.Reset(row.id)
		QBH.Notify(T("UI.Sc.Restored", nil, row.name), nil, "check", 3)
	end)
	editSec:AddButton("Restore all default shortcuts", function()
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.Sc.RestoreAllTitle"), T("UI.Sc.RestoreAllBody"), "UI.Sc.RestoreAll") then return end
			S.ResetAll()
			QBH.Notify(T("UI.Sc.RestoredAll"), nil, "check", 3)
		end)
	end)

	local allSec = sTab:AddSection("All shortcuts")
	allP = allSec:AddParagraph("All shortcuts", "-")
	allSec:AddParagraph("Shortcut rules", "UI.Sc.RulesBody")

	local refreshS = queued(refreshShortcuts, "refresh shortcuts")
	S.OnChanged(refreshS)
	table.insert(onLang, refreshShortcuts)
	refreshShortcuts()
	task.delay(0.8, refreshShortcuts)
	-- [QBH v3] fin de buildBackupsDiagnosticsTabs
	end
	buildBackupsDiagnosticsTabs()
end
-- ============================================================================
-- [QBH v3.1 / v4.0.0] PARTE 8d (NUEVA): Pestana "Auri Asistent" (configuracion de Auri)
-- Va justo ANTES de "PARTE 9: Ventana (abrir/cerrar)". Usa QBH.BuiltinTabs (Parte 8b) y QBH.Assistant (Parte 4d).
--   * Todos los controles escriben en los ajustes propios de la asistente (Assistant/Settings.json) a traves de QBH.Assistant.Set;
--     los callbacks que se disparan al restaurar valores guardados se ignoran (TB.Ready) y despues los controles se sincronizan con
--     el estado REAL (tambien cuando cambia un ajuste desde un atajo, una copia de seguridad o un perfil).
--   * v4.0.0: se llama "Auri Asistent"; Caricia (5 niveles) y Married (4 niveles) con su progreso; movimiento; posicion por tipo de
--     sprite; notificaciones con su propio ajuste de posicion, tamano, sprite y texto (con vista previa); Easter eggs.
-- ============================================================================
do
	local function buildAssistantTab()
	local A, TB = QBH.Assistant, QBH.BuiltinTabs
	if not (A and TB) then return end
	local S = A.Settings
	local T = QBH.I18n.T
	local fail, onLang, ready = TB.Fail, TB.OnLang, TB.Ready

	-- ---- Diccionario: tr(clave, espanol, ingles). Si la clave es el texto original en ingles no hace falta el 3.º. ----
	local EN, ES = {}, {}
	local function tr(key, es, en)
		ES[key] = es
		EN[key] = en or key
	end

	tr("UI.Tab.Assistant", "Auri Asistent", "Auri Asistent")
	-- Seccion principal
	tr("Assistant", "Auri Asistent", "Auri Asistent")
	tr("Your helper: reacts to what you do and to what happens in the game", "Tu ayudante: reacciona a lo que haces y a lo que pasa en el juego")
	tr("Enable assistant", "Activar la asistente")
	tr("Assistant status", "Estado de la asistente")
	tr("Assistant size (%)", "Tamaño de la asistente (%)")
	tr("Test the assistant", "Probar la asistente")
	tr("Sprite movement", "Movimiento de los sprites")
	tr("Movement amount (%)", "Intensidad del movimiento (%)")
	tr("UI.Asst.StateOn", "Activa", "On")
	tr("UI.Asst.StateOff", "Desactivada: solo se muestran Welcome y Loading", "Off: only Welcome and Loading are shown")
	tr("UI.Asst.StateText", "Activa, sin imágenes (este executor no puede guardar ni abrir archivos): usa globos de texto",
		"On, but without images (this executor cannot save or open files): text bubbles are used")
	tr("UI.Asst.IsOff", "La asistente está desactivada", "The assistant is off")
	-- Caricia y Married
	tr("Caricia and Married", "Caricia y Married")
	tr("Each tap adds up: after enough taps she reaches the next level", "Cada pulsación suma: con suficientes pulsaciones sube de nivel")
	tr("Pet by tapping the assistant", "Acariciar tocando a la asistente")
	tr("Show the Caricia and Married sprites", "Mostrar los sprites de Caricia y Married")
	tr("Pet the assistant", "Caricia")
	tr("Married", "Married")
	tr("Taps per Caricia level", "Pulsaciones por nivel de Caricia")
	tr("Taps per Married level", "Pulsaciones por nivel de Married")
	tr("Caricia progress", "Progreso de Caricia")
	tr("Married progress", "Progreso de Married")
	tr("Reset Caricia and Married progress", "Reiniciar el progreso de Caricia y Married")
	tr("UI.Asst.LevelInfo", "Nivel %d/%d · %d/%d pulsaciones", "Level %d/%d · %d/%d taps")
	tr("UI.Asst.LevelMax", "Nivel %d/%d (máximo) · la siguiente pulsación reinicia", "Level %d/%d (max) · the next tap restarts")
	tr("UI.Asst.PetOff", "La asistente o sus sprites de caricia están desactivados", "The assistant or her caricia sprites are off")
	tr("UI.Asst.ProgressReset", "Progreso reiniciado", "Progress reset")
	tr("About Caricia and Married", "Sobre Caricia y Married")
	tr("UI.Asst.PetBody",
		"Cada pulsación del botón (o cada toque a la asistente, en Caricia) suma al contador, que se guarda en el disco. Cada cierto número de pulsaciones pasa al siguiente nivel: Caricia llega hasta el nivel 5 y Married hasta el 4. Con el último nivel alcanzado, la siguiente pulsación reinicia el ciclo. Las pulsaciones por nivel se ajustan arriba.",
		"Each press of the button (or each tap on the assistant, for Caricia) adds to a counter that is saved on disk. After a set number of presses she moves up a level: Caricia goes up to level 5 and Married up to 4. Once the last level is reached, the next press restarts the cycle. The presses per level can be adjusted above.")
	-- Posicion
	tr("Position", "Posición")
	tr("Drag the assistant and lock it where you like", "Arrastra a la asistente y bloquéala donde quieras")
	tr("Lock position", "Bloquear la posición")
	tr("Clicks go through her when locked", "Los clics la atraviesan si está bloqueada")
	tr("Opacity (%)", "Opacidad (%)")
	tr("Different position for each sprite type", "Una posición distinta para cada tipo de sprite")
	tr("Position to move", "Posición a mover")
	tr("Move mode (preview)", "Modo mover (vista previa)")
	tr("Reset position", "Restablecer la posición")
	tr("Current position", "Posición actual")
	tr("UI.Asst.Pos.All", "Todos los sprites (general)", "All sprites (general)")
	tr("UI.Asst.Pos.Int", "Interacciones", "Interactions")
	tr("UI.Asst.Pos.Rea", "Reacciones del juego", "Game reactions")
	tr("UI.Asst.Pos.Pet", "Caricia y Married", "Caricia and Married")
	tr("UI.Asst.Pos.Egg", "Easter eggs", "Easter eggs")
	tr("UI.Asst.PosText", "X %d%%  -  Y %d%%", "X %d%%  -  Y %d%%")
	tr("UI.Asst.PosReset", "Posición restablecida", "Position reset")
	tr("UI.Asst.Unlock", "Desbloquea la posición primero", "Unlock the position first")
	tr("UI.Asst.PosNote",
		"Loading y Welcome siempre salen en el centro de la pantalla. Con «una posición distinta para cada tipo» activado, elige abajo qué posición mueves en modo mover; si está desactivado, todos los sprites comparten la general. Las notificaciones tienen su propia posición, más abajo.",
		"Loading and Welcome always appear in the center of the screen. With \"a different position for each type\" on, pick below which position you move in move mode; when it is off, all sprites share the general one. Notifications have their own position, further down.")
	tr("About positions", "Sobre las posiciones")
	-- Notificaciones
	tr("Notifications", "Notificaciones")
	tr("Swap the Hub notifications for the assistant's", "Cambia las notificaciones del Hub por las de la asistente")
	tr("Assistant notifications", "Notificaciones de la asistente")
	tr("Other notifications: Custom sprite with text", "Las demás notificaciones: sprite Custom con texto")
	tr("Module on / off notifications", "Notificaciones de módulo activado / desactivado")
	tr("Warning and error notifications", "Notificaciones de advertencia y error")
	tr("Success notifications", "Notificaciones de operación exitosa")
	tr("Sprite duration (s)", "Duración del sprite (s)")
	tr("About notifications", "Sobre las notificaciones")
	tr("UI.Asst.NotifyBody",
		"Con las notificaciones de la asistente activadas, los avisos del Hub salen arriba con ella: errores, advertencias, éxito y activar o desactivar módulos usan su propio sprite (con el detalle en un globo de texto); el resto, incluidas las actualizaciones, sale con el sprite Custom y el texto. Cada clase se puede apagar por separado: entonces sale la notificación normal del Hub. Mientras el Hub arranca se usan las notificaciones normales.",
		"With the assistant's notifications on, Hub alerts come out at the top through her: errors, warnings, success and turning modules on or off use their own sprite (with the detail in a text bubble); everything else, updates included, uses the Custom sprite and the text. Each kind can be turned off separately: then the normal Hub notification is used. While the Hub is starting up, normal notifications are used.")
	tr("Notification layout", "Diseño de la notificación")
	tr("Where the notification appears and how its sprite and text are placed", "Dónde sale la notificación y cómo se colocan su sprite y su texto")
	tr("Preview notification", "Vista previa de la notificación")
	tr("Notification position X (%)", "Posición X de la notificación (%)")
	tr("Notification position Y (%)", "Posición Y de la notificación (%)")
	tr("Notification size (%)", "Tamaño de la notificación (%)")
	tr("Notification sprite offset X", "Desplazamiento X del sprite de la notificación")
	tr("Notification sprite offset Y", "Desplazamiento Y del sprite de la notificación")
	tr("Notification text offset X", "Desplazamiento X del texto de la notificación")
	tr("Notification text offset Y", "Desplazamiento Y del texto de la notificación")
	tr("Notification text size", "Tamaño del texto de la notificación")
	tr("Reset notification layout", "Restablecer el diseño de la notificación")
	tr("UI.Asst.NotifyLayoutReset", "Diseño de la notificación restablecido", "Notification layout reset")
	-- Interacciones
	tr("Interactions", "Interacciones")
	tr("She reacts while you move around the Hub", "Reacciona mientras te mueves por el Hub")
	tr("React to toggles", "Reaccionar a los interruptores")
	tr("React to sliders", "Reaccionar a los sliders")
	tr("React to module changes", "Reaccionar al cambiar de módulo")
	tr("Get bored when the Hub sits idle", "Aburrirse si no tocas el Hub")
	tr("Time between reactions (s)", "Tiempo entre reacciones (s)")
	-- Reacciones
	tr("Reactions", "Reacciones")
	tr("She watches the game like a spectator (also outside the Hub)", "Mira el juego como espectadora (también fuera del Hub)")
	tr("React to your death", "Reaccionar a tu muerte")
	tr("React to nearby eliminations", "Reaccionar a eliminaciones cercanas")
	tr("React to the murderer nearby", "Reaccionar al asesino cerca")
	tr("React when a round starts", "Reaccionar al iniciar la partida")
	tr("React when a round ends", "Reaccionar al terminar la partida")
	tr("Elimination radius (studs)", "Radio de eliminación (studs)")
	tr("Danger radius (studs)", "Radio de peligro (studs)")
	tr("About reactions", "Sobre las reacciones")
	tr("UI.Asst.ReactBody",
		"Las reacciones funcionan también con el Hub cerrado. «Asesino cerca» detecta a quien lleve la herramienta Knife dentro del radio; «partida iniciada / terminada» sigue el temporizador de ronda de Murder Mystery 2 (RoundTimerPart). En otros juegos solo se usan tu muerte y las eliminaciones cercanas.",
		"Reactions also work with the Hub closed. \"Murderer nearby\" detects whoever carries the Knife tool inside the radius; \"round started / ended\" follows the Murder Mystery 2 round timer (RoundTimerPart). In other games only your death and nearby eliminations are used.")
	-- Easter eggs
	tr("Easter eggs", "Easter eggs")
	tr("Special sprites that appear under certain conditions", "Sprites especiales que aparecen bajo ciertas condiciones")
	tr("Queen showing off (open and close the Hub)", "Reina presumida (entrar y salir del Hub)")
	tr("VIP Auri (open and close the Hub)", "Auri VIP (entrar y salir del Hub)")
	tr("Detective Auri (switch modules too much)", "Auri detective (cambiar de módulo demasiado)")
	tr("About easter eggs", "Sobre los Easter eggs")
	tr("UI.Asst.EggBody",
		"Si entras y sales del Hub varias veces seguidas (minimizarlo o ocultarlo) puede salir la reina presumida o Auri VIP: se elige una al azar entre las que tengas activadas. Si cambias de módulo demasiadas veces seguidas sale Auri detective. Cada una tiene su propio tiempo de espera para no repetirse.",
		"If you open and close the Hub several times in a row (minimizing or hiding it), the showing-off queen or VIP Auri can appear: one is picked at random among the ones you have on. If you switch modules too many times in a row, detective Auri appears. Each one has its own wait time so they do not repeat.")
	-- Cache
	tr("Sprite cache", "Caché de sprites")
	tr("Sprites are downloaded once and then read from disk", "Los sprites se descargan una vez y después se leen del disco")
	tr("Cache status", "Estado de la caché")
	tr("Preload sprites in the background", "Precargar los sprites en segundo plano")
	tr("Download all sprites now", "Descargar todos los sprites ahora")
	tr("Clear sprite cache", "Borrar la caché de sprites")
	tr("About the cache", "Sobre la caché")
	tr("UI.Asst.CacheInfo", "%d de %d sprites guardados (%s). Esta sesión: %d desde disco, %d descargados",
		"%d of %d sprites saved (%s). This session: %d from disk, %d downloaded")
	tr("UI.Asst.CacheNoImages", "Sin imágenes: falta soporte de archivos o getcustomasset", "No images: file support or getcustomasset is missing")
	tr("UI.Asst.CacheBody",
		"Cada sprite se descarga de GitHub una sola vez y se guarda en PointSaveData/QueenBeeH/Assistant/Cache. Después solo se lee del disco: no hay más descargas ni procesos extra. Si una versión nueva cambia un sprite, solo ese se descarga otra vez, y los sprites de versiones anteriores que ya no se usan se borran solos. Borrar la caché no borra tus ajustes ni tu progreso.",
		"Each sprite is downloaded from GitHub only once and saved in PointSaveData/QueenBeeH/Assistant/Cache. After that it is only read from disk: no more downloads or extra work. If a new version changes a sprite, only that one is downloaded again, and sprites from older versions that are no longer used are deleted on their own. Clearing the cache does not delete your settings or your progress.")
	tr("UI.Asst.CacheStart", "Descargando los sprites en segundo plano...", "Downloading the sprites in the background...")
	tr("UI.Asst.CacheBusy", "Ya se están descargando los sprites", "The sprites are already being downloaded")
	tr("UI.Asst.CacheDone", "Sprites listos: %d de %d", "Sprites ready: %d of %d")
	tr("UI.Asst.CacheNoSupport", "Este executor no puede guardar imágenes", "This executor cannot save images")
	tr("UI.Asst.ClearTitle", "¿Borrar la caché de sprites?", "Clear the sprite cache?")
	tr("UI.Asst.ClearBody", "Se borran los sprites guardados en el disco; se volverán a descargar cuando hagan falta. Tus ajustes no cambian.",
		"The sprites saved on disk are deleted; they will be downloaded again when needed. Your settings do not change.")
	tr("UI.Asst.Clear", "Borrar", "Clear")
	tr("UI.Asst.Cleared", "Caché borrada: %d archivo(s)", "Cache cleared: %d file(s)")
	-- Restablecer
	tr("Reset assistant settings", "Restablecer los ajustes de la asistente")
	tr("UI.Asst.ResetTitle", "¿Restablecer la asistente?", "Reset the assistant?")
	tr("UI.Asst.ResetBody", "Todos los ajustes de la asistente vuelven a sus valores por defecto (activada, tamaño 100%, posiciones iniciales, notificaciones...). La caché y el progreso de Caricia y Married no se tocan.",
		"All the assistant's settings go back to their defaults (on, size 100%, starting positions, notifications...). The cache and the Caricia and Married progress are not touched.")
	tr("UI.Asst.Reset", "Restablecer", "Reset")
	tr("UI.Asst.ResetDone", "Ajustes de la asistente restablecidos", "Assistant settings reset")
	QBH.I18n.Add("en", EN)
	QBH.I18n.Add("es", ES)

	-- ---- Pestana ----
	local tab = TB.NewTab("Assistant", "UI.Tab.Assistant")
	local syncing = false
	local ctl = {}

	local function set(key, value)
		if syncing or not ready() then return end
		A.Set(key, value)
	end
	local function toggle(sec, key, name)
		ctl[key] = sec:AddToggle(name, function(state) set(key, state) end, S[key])
	end
	local function slider(sec, key, name, min, max)
		ctl[key] = sec:AddSlider(name, min, max, S[key], function(v) set(key, v) end)
	end
	-- slider en porcentaje para ajustes guardados como fraccion (0-1)
	local PERCENT_KEYS = {"NotifyPosX", "NotifyPosY"}
	local function percentSlider(sec, key, name)
		ctl[key] = sec:AddSlider(name, 0, 100, math.floor(S[key] * 100 + 0.5), function(v) set(key, v / 100) end)
	end

	-- Principal
	local mainSec = tab:AddSection("Assistant", "Your helper: reacts to what you do and to what happens in the game")
	toggle(mainSec, "Enabled", "Enable assistant")
	local statusRow = mainSec:AddStatus("Assistant status", "-", "info")
	slider(mainSec, "Size", "Assistant size (%)", 50, 200)
	slider(mainSec, "Opacity", "Opacity (%)", 20, 100)
	toggle(mainSec, "Motion", "Sprite movement")
	slider(mainSec, "MotionAmount", "Movement amount (%)", 25, 200)
	mainSec:AddButton("Test the assistant", function()
		if not A.Test() then fail(T("UI.Asst.IsOff")) end
	end)

	-- Caricia y Married (con niveles)
	local petSec = tab:AddSection("Caricia and Married", "Each tap adds up: after enough taps she reaches the next level")
	toggle(petSec, "PetSprites", "Show the Caricia and Married sprites")
	toggle(petSec, "ClickPet", "Pet by tapping the assistant")
	local petRow = petSec:AddStatus("Caricia progress", "-", "info")
	local marryRow = petSec:AddStatus("Married progress", "-", "info")
	local refreshPet
	petSec:AddButton("Pet the assistant", function()
		if not A.Pet() then fail(T("UI.Asst.PetOff")) end
		refreshPet()
	end)
	petSec:AddButton("Married", function()
		if not A.Marry() then fail(T("UI.Asst.PetOff")) end
		refreshPet()
	end)
	slider(petSec, "PetStep", "Taps per Caricia level", 2, 20)
	slider(petSec, "MarryStep", "Taps per Married level", 2, 20)
	petSec:AddButton("Reset Caricia and Married progress", function()
		A.ResetProgress()
		refreshPet()
		QBH.Notify(T("UI.Asst.ProgressReset"), nil, "check", 3)
	end)
	petSec:AddParagraph("About Caricia and Married", "UI.Asst.PetBody")

	-- Posicion y bloqueo
	local GROUP_KEYS = {"", "Int", "Rea", "Pet", "Egg"} -- "" = general
	local groupLabels, groupByLabel, groupByKey = {}, {}, {}
	local function buildGroupLabels()
		groupLabels, groupByLabel, groupByKey = {}, {}, {}
		for _, key in ipairs(GROUP_KEYS) do
			local label = T("UI.Asst.Pos." .. (key == "" and "All" or key))
			table.insert(groupLabels, label)
			groupByLabel[label] = key
			groupByKey[key] = label
		end
	end
	buildGroupLabels()

	local posSec = tab:AddSection("Position", "Drag the assistant and lock it where you like")
	toggle(posSec, "Locked", "Lock position")
	toggle(posSec, "ClickThrough", "Clicks go through her when locked")
	toggle(posSec, "PosPerType", "Different position for each sprite type")
	ctl.EditGroup = posSec:AddDropdown("Position to move", groupLabels, function(label)
		if syncing or not ready() then return end
		local key = groupByLabel[label]
		if key ~= nil then A.SetEditGroup(key) end
	end)
	ctl.Edit = posSec:AddToggle("Move mode (preview)", function(state)
		if syncing or not ready() then return end
		if state and S.Locked then
			fail(T("UI.Asst.Unlock"))
			pcall(function() ctl.Edit:SetValue(false, true) end)
			return
		end
		A.SetEditMode(state)
	end, false)
	posSec:AddButton("Reset position", function()
		A.ResetPosition()
		QBH.Notify(T("UI.Asst.PosReset"), nil, "check", 3)
	end)
	local posRow = posSec:AddStatus("Current position", "-", "info")
	posSec:AddParagraph("About positions", "UI.Asst.PosNote")

	-- Notificaciones
	local notSec = tab:AddSection("Notifications", "Swap the Hub notifications for the assistant's")
	toggle(notSec, "Notify", "Assistant notifications")
	toggle(notSec, "NotifyModules", "Module on / off notifications")
	toggle(notSec, "NotifyAlerts", "Warning and error notifications")
	toggle(notSec, "NotifySuccess", "Success notifications")
	toggle(notSec, "NotifyGeneric", "Other notifications: Custom sprite with text")
	slider(notSec, "Duration", "Sprite duration (s)", 2, 10)
	notSec:AddParagraph("About notifications", "UI.Asst.NotifyBody")

	local layoutSec = tab:AddSection("Notification layout", "Where the notification appears and how its sprite and text are placed")
	ctl.NotifyPreview = layoutSec:AddToggle("Preview notification", function(state)
		if syncing or not ready() then return end
		A.NotifyPreview(state)
	end, false)
	percentSlider(layoutSec, "NotifyPosX", "Notification position X (%)")
	percentSlider(layoutSec, "NotifyPosY", "Notification position Y (%)")
	slider(layoutSec, "NotifySize", "Notification size (%)", 50, 200)
	slider(layoutSec, "NotifySpriteX", "Notification sprite offset X", -300, 300)
	slider(layoutSec, "NotifySpriteY", "Notification sprite offset Y", -300, 300)
	slider(layoutSec, "NotifyTextX", "Notification text offset X", -300, 300)
	slider(layoutSec, "NotifyTextY", "Notification text offset Y", -300, 300)
	slider(layoutSec, "NotifyTextSize", "Notification text size", 10, 24)
	layoutSec:AddButton("Reset notification layout", function()
		A.ResetNotifyLayout()
		QBH.Notify(T("UI.Asst.NotifyLayoutReset"), nil, "check", 3)
	end)

	-- Interacciones
	local intSec = tab:AddSection("Interactions", "She reacts while you move around the Hub")
	toggle(intSec, "IntToggles", "React to toggles")
	toggle(intSec, "IntSliders", "React to sliders")
	toggle(intSec, "IntModules", "React to module changes")
	toggle(intSec, "IntBored", "Get bored when the Hub sits idle")
	slider(intSec, "Cooldown", "Time between reactions (s)", 0, 10)

	-- Reacciones del juego
	local reaSec = tab:AddSection("Reactions", "She watches the game like a spectator (also outside the Hub)")
	toggle(reaSec, "ReDeath", "React to your death")
	toggle(reaSec, "ReElim", "React to nearby eliminations")
	toggle(reaSec, "ReDanger", "React to the murderer nearby")
	toggle(reaSec, "ReStart", "React when a round starts")
	toggle(reaSec, "ReEnd", "React when a round ends")
	slider(reaSec, "ElimRadius", "Elimination radius (studs)", 20, 150)
	slider(reaSec, "DangerRadius", "Danger radius (studs)", 10, 100)
	reaSec:AddParagraph("About reactions", "UI.Asst.ReactBody")

	-- Easter eggs
	local eggSec = tab:AddSection("Easter eggs", "Special sprites that appear under certain conditions")
	toggle(eggSec, "EggQueen", "Queen showing off (open and close the Hub)")
	toggle(eggSec, "EggVip", "VIP Auri (open and close the Hub)")
	toggle(eggSec, "EggDetective", "Detective Auri (switch modules too much)")
	eggSec:AddParagraph("About easter eggs", "UI.Asst.EggBody")

	-- Cache de sprites
	local cacheSec = tab:AddSection("Sprite cache", "Sprites are downloaded once and then read from disk")
	local cacheRow = cacheSec:AddStatus("Cache status", "-", "info")
	toggle(cacheSec, "Prefetch", "Preload sprites in the background")

	local refreshInfo
	cacheSec:AddButton("Download all sprites now", function()
		if not A.CanShowImages then
			fail(T("UI.Asst.CacheNoSupport"))
			return
		end
		A.ForgetFailures()
		local started = A.Prefetch(function(got, total)
			refreshInfo()
			QBH.Notify(T("UI.Asst.CacheDone", nil, got, total), nil, got == total and "check" or "info", 4)
		end, 0.1)
		QBH.Notify(T(started and "UI.Asst.CacheStart" or "UI.Asst.CacheBusy"), nil, "info", 3)
	end)
	cacheSec:AddButton("Clear sprite cache", function()
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.Asst.ClearTitle"), T("UI.Asst.ClearBody"), "UI.Asst.Clear") then return end
			local n = A.CacheClear()
			refreshInfo()
			QBH.Notify(T("UI.Asst.Cleared", nil, n), nil, "check", 4)
		end)
	end)
	cacheSec:AddParagraph("About the cache", "UI.Asst.CacheBody")

	-- Restablecer
	tab:AddSection("Reset assistant settings", ""):AddButton("Reset assistant settings", function()
		task.spawn(function()
			if not FUNCTIONS.confirm(T("UI.Asst.ResetTitle"), T("UI.Asst.ResetBody"), "UI.Asst.Reset") then return end
			A.SetEditMode(false)
			A.NotifyPreview(false)
			A.SetEditGroup(nil)
			A.ResetSettings()
			QBH.Notify(T("UI.Asst.ResetDone"), nil, "check", 3)
		end)
	end)

	-- ---- Sincronizacion con el estado real ----
	refreshInfo = function()
		local info = A.CacheInfo()
		if info.Images then
			cacheRow:SetValue(T("UI.Asst.CacheInfo", nil, info.Cached, info.Total, Util.formatBytes(info.Bytes), info.Hits, info.Downloads),
				info.Cached == info.Total and "ok" or "info")
		else
			cacheRow:SetValue(T("UI.Asst.CacheNoImages"), "warn")
		end
	end

	local function petText(kind)
		local level, n, step, max = A.PetStatus(kind)
		if level >= max then return T("UI.Asst.LevelMax", nil, max, max), "ok" end
		return T("UI.Asst.LevelInfo", nil, level, max, n - level * step, step), "info"
	end
	refreshPet = function()
		local text, kind = petText("pet")
		petRow:SetValue(text, kind)
		text, kind = petText("married")
		marryRow:SetValue(text, kind)
	end
	A.OnProgress = function() if not A.Destroyed then refreshPet() end end -- tocar a la asistente tambien actualiza el progreso

	local function refreshStatus()
		if not S.Enabled then
			statusRow:SetValue(T("UI.Asst.StateOff"), "warn")
		elseif not A.CanShowImages then
			statusRow:SetValue(T("UI.Asst.StateText"), "warn")
		else
			statusRow:SetValue(T("UI.Asst.StateOn"), "ok")
		end
		-- la posicion que se mueve ahora: la de su tipo (con "una posicion por tipo") o la general
		local group = (S.PosPerType and A.EditGroup) or nil
		local kx, ky = group and ("PosX_" .. group) or "PosX", group and ("PosY_" .. group) or "PosY"
		posRow:SetValue(T("UI.Asst.PosText", nil, math.floor(S[kx] * 100 + 0.5), math.floor(S[ky] * 100 + 0.5)), "info")
		refreshPet()
	end

	local TOGGLE_KEYS = {
		"Enabled", "Locked", "ClickThrough", "PosPerType", "Motion", "ClickPet", "PetSprites",
		"Notify", "NotifyGeneric", "NotifyModules", "NotifyAlerts", "NotifySuccess",
		"IntToggles", "IntSliders", "IntModules", "IntBored", "ReDeath", "ReElim", "ReDanger", "ReStart", "ReEnd",
		"EggQueen", "EggVip", "EggDetective", "Prefetch",
	}
	local SLIDER_KEYS = {
		"Size", "Opacity", "Duration", "Cooldown", "MotionAmount", "ElimRadius", "DangerRadius", "PetStep", "MarryStep",
		"NotifySize", "NotifySpriteX", "NotifySpriteY", "NotifyTextX", "NotifyTextY", "NotifyTextSize",
	}

	local function sync()
		syncing = true
		pcall(function()
			for _, key in ipairs(TOGGLE_KEYS) do
				if ctl[key].Value ~= S[key] then ctl[key]:SetValue(S[key], true) end
			end
			for _, key in ipairs(SLIDER_KEYS) do
				if ctl[key].Value ~= S[key] then ctl[key]:SetValue(S[key]) end
			end
			for _, key in ipairs(PERCENT_KEYS) do
				local want = math.floor(S[key] * 100 + 0.5)
				if ctl[key].Value ~= want then ctl[key]:SetValue(want) end
			end
			if ctl.Edit.Value ~= (A.EditMode == true) then ctl.Edit:SetValue(A.EditMode == true, true) end
			if ctl.NotifyPreview.Value ~= (A.NotifyPreviewOn == true) then ctl.NotifyPreview:SetValue(A.NotifyPreviewOn == true, true) end
			-- el desplegable de posiciones se vuelve a rellenar (el idioma pudo cambiar) y muestra la posicion que se mueve
			buildGroupLabels()
			ctl.EditGroup:ChangeItems(groupLabels)
			ctl.EditGroup:Select(groupByKey[A.EditGroup or ""])
		end)
		syncing = false
		refreshStatus()
		refreshInfo()
	end

	local queued = false
	A.OnChanged(function()
		if queued then return end
		queued = true
		task.defer(function()
			queued = false
			if not A.Destroyed then sync() end
		end)
	end)
	table.insert(onLang, sync)
	task.delay(0.8, sync) -- tras restaurar los valores guardados de los controles
	-- fin de buildAssistantTab
	end
	buildAssistantTab()
end

-- ============================================================================
-- [QBH v2] PARTE 9: Ventana (abrir/cerrar), esfera de minimizar y dialogo "+"
-- Original: CloseOpen 7143-7443 (resortes, minimizar a esfera, parallax), Animator 7121, AutoSetup 7444 (vacio),
--           Add/Cancel 7041-7120 y "+" 7499 (ahora llaman a QBH.GitHubUI.Open).
-- v2: SIN boton flotante (_QBHToggle eliminado): la ventana se abre y se cierra con la esfera (minimizar / expandir) o con
--     Alt izquierdo + Y. Rendimiento: los resortes de la ventana duermen cuando todo esta en reposo (antes 1 RenderStepped
--     permanente), el parallax es una tarea ui = true (solo con el panel abierto), el borde animado solo gira mientras la
--     ventana es visible y Perf.SetUiActive se actualiza al abrir / minimizar / ocultar.
-- v3: * Atajos: el hub se controla con QBH.Actions (hub.toggle = RightShift, hub.toggle.alt = Alt+Y como el original,
--       search.open = Ctrl+K, profiles.open = Ctrl+P, modules.reload = Ctrl+R). El boton y el atajo llaman a la MISMA funcion.
--     * Apariencia: appliers de uiScale, windowTransparency, minimalUI y performanceMode, y las categorias de animacion "window"
--       y "effects" (con la animacion apagada la ventana cambia al instante y el borde deja de girar).
--     * Buscador rapido (Ctrl+K): pestanas, acciones, modulos y perfiles.
--     * QBH.Menu.OpenTab(nombre | pestana): muestra el hub, lo expande y abre esa pestana.
-- Todo vive dentro de do...end para no gastar locals del chunk. Expone QBH.Menu.
-- ============================================================================
do
	-- [QBH v3] Este bloque va dentro de su propia funcion para no sumar sus locales a los del chunk principal (limite de 200).
	local function buildWindowAndSearch()
	local menu = Converted["_Menu"]
	local closeArea = Converted["_CloseArea"]
	local orbLayer = Converted["_CanvasGroup"] -- capa que se ve cuando la ventana esta minimizada (esfera)
	local opener = Converted["_Opener"]
	local menuScale = Converted["_UIScale3"]
	local area = Converted["_Area"]
	local list = Converted["_List"]
	local closeLabel = Converted["_TextLabel5"] -- texto de ayuda dentro de CloseArea
	local dialog = Converted["_AddCustomModule"]
	local dialogBox = Converted["_TextBox1"]
	local A = QBH.Appearance
	local T = QBH.I18n.T

	QBH.I18n.Add("en", {
		["UI.Win.NeedAddress"] = "Write a GitHub address first",
		["UI.Win.NoGitHub"] = "GitHub Manager is not available",
		["UI.Win.Reload.Done"] = "Modules: %d reloaded, %d loaded, %d failed",
		["UI.Win.Reload.None"] = "Modules are up to date",
		["UI.Search.Placeholder"] = "Search tabs, actions, modules and profiles...",
		["UI.Search.Tab"] = "Tab", ["UI.Search.Action"] = "Action", ["UI.Search.Module"] = "Module", ["UI.Search.Profile"] = "Profile",
		["UI.Search.Empty"] = "No results",
		["UI.Actions.HubToggleAlt"] = "Show / hide the hub (alternative)",
	})
	QBH.I18n.Add("es", {
		["UI.Win.NeedAddress"] = "Escribe primero una dirección de GitHub",
		["UI.Win.NoGitHub"] = "El gestor de GitHub no está disponible",
		["UI.Win.Reload.Done"] = "Módulos: %d recargados, %d cargados, %d con error",
		["UI.Win.Reload.None"] = "Los módulos están al día",
		["UI.Search.Placeholder"] = "Busca pestañas, acciones, módulos y perfiles...",
		["UI.Search.Tab"] = "Pestaña", ["UI.Search.Action"] = "Acción", ["UI.Search.Module"] = "Módulo", ["UI.Search.Profile"] = "Perfil",
		["UI.Search.Empty"] = "Sin resultados",
		["UI.Actions.HubToggleAlt"] = "Mostrar / ocultar el hub (alternativo)",
	})

	-- [fix emblema] El nombre, la descripcion y el emblema del encabezado cuelgan del Menu (no de la lista): al minimizar a
	-- esfera de 60 px se desbordaban y se veia el texto "QueenBee H" fuera del circulo. Se ocultan mientras esta minimizada.
	-- [QBH v3] La descripcion tambien se oculta con la interfaz minima (minimalUI).
	local headerOn, minimal, perfMode = true, false, false
	local function paintHeader()
		Converted["_HubName"].Visible = headerOn
		Converted["_HubEmblem"].Visible = headerOn
		Converted["_HubDesc"].Visible = headerOn and not minimal
	end
	local function setHeaderVisible(on)
		headerOn = on and true or false
		paintHeader()
	end

	-- [fix emblema] Carga robusta de la imagen (esfera + encabezado). Si el ID no carga directo (p. ej. es un Decal) se resuelve
	-- a la imagen real con game:GetObjects; si nada funciona, la esfera muestra "QB" dorado en vez de quedar vacia y se avisa en el log.
	do
		local EMBLEM_ID = "rbxassetid://111888999648239"
		local orbImg, headImg = Converted["_ImageLabel"], Converted["_HubEmblem"]
		local glyph = Instance.new("TextLabel")
		glyph.Name = "EmblemFallback"
		glyph.AnchorPoint = Vector2.new(0.5, 0.5)
		glyph.Position = UDim2.fromScale(0.5, 0.5)
		glyph.Size = UDim2.fromScale(0.8, 0.8)
		glyph.BackgroundTransparency = 1
		glyph.Font = Enum.Font.GothamBlack
		glyph.Text = "QB"
		glyph.TextColor3 = QBH.Palette.Gold
		glyph.TextScaled = true
		glyph.ZIndex = 3
		glyph.Visible = false
		glyph.Parent = orbLayer
		orbImg.Image, headImg.Image = EMBLEM_ID, EMBLEM_ID
		task.spawn(function()
			-- La esfera vive en una capa oculta: una imagen que no se dibuja nunca marca IsLoaded, asi que se mide el resultado
			-- real de la descarga (AssetFetchStatus) en vez de la propiedad IsLoaded.
			local function preload(url)
				local fetched = false
				pcall(function()
					game:GetService("ContentProvider"):PreloadAsync({url}, function(_, status)
						if status == Enum.AssetFetchStatus.Success then fetched = true end
					end)
				end)
				return fetched
			end
			local chosen = EMBLEM_ID
			local ok = preload(chosen)
			if not ok then
				-- [v4.0.0] "UI Icon V2": imagen principal 111888999648239; si no carga, se resuelve tambien el Decal 88544866839038
				local got, objs = pcall(function() return game:GetObjects(EMBLEM_ID) end)
				if type(objs) ~= "table" then objs = {} end
				local gotAlt, objsAlt = pcall(function() return game:GetObjects("rbxassetid://88544866839038") end)
				if gotAlt and type(objsAlt) == "table" then
					for _, o in ipairs(objsAlt) do objs[#objs + 1] = o end
				end
				got = got or gotAlt
				if got and type(objs) == "table" then
					for _, o in ipairs(objs) do
						local url
						local okTex, tex = pcall(function() return o.Texture end)
						if okTex and type(tex) == "string" and tex ~= "" then url = tex end
						if not url then
							local okImg, img = pcall(function() return o.Image end)
							if okImg and type(img) == "string" and img ~= "" then url = img end
						end
						if url and not ok then
							chosen = url
							ok = preload(url)
						end
						pcall(function() o:Destroy() end)
					end
				end
			end
			if ok then
				orbImg.Image, headImg.Image = chosen, chosen
				glyph.Visible = false
			else
				-- No se pudo confirmar la descarga: no se oculta nada. Se comprueba lo que de verdad se ve cuando la esfera
				-- se muestre por primera vez (ahi IsLoaded si es fiable) y solo entonces se muestra el "QB" de respaldo.
				local watcher
				watcher = orbLayer:GetPropertyChangedSignal("Visible"):Connect(function()
					if not orbLayer.Visible then return end
					watcher:Disconnect()
					task.delay(1.5, function()
						if orbImg.IsLoaded then return end
						orbImg.Image = ""
						glyph.Visible = true
						Log.warn("Emblem rbxassetid://111888999648239 did not render on the minimized orb (is it an Image asset, public and approved?). Showing the QB fallback.")
					end)
				end)
			end
		end)
	end

	local OPEN_W, OPEN_H = 441, 268
	local ORB = 60

	-- [QBH v3] Las animaciones de la ventana respetan Apariencia: con la categoria "window" apagada (o la velocidad en "sin
	-- animacion") el cambio es instantaneo (un tween de 0 s: los llamadores siguen recibiendo un Tween con .Completed).
	local function tween(obj, time, props, style, dir)
		local d = QBH.Perf.AnimAllowed("window") and QBH.Perf.AnimTime(time) or 0
		local t = TweenService:Create(obj, TweenInfo.new(d, style or Enum.EasingStyle.Cubic, dir or Enum.EasingDirection.Out), props)
		t:Play()
		return t
	end

	-- [QBH v4.0.0] Abrir/cerrar el Hub y arrastrarlo se pueden desactivar por separado (Apariencia). Sin animacion el cambio es
	-- instantaneo (tween de 0 s, para que quien lo llame siga recibiendo un Tween con .Completed).
	-- [QBH v4.0.2] Cada una lee su interruptor directamente de Apariencia (sin categorias copiadas): "Desactivar las animaciones de abrir y
	-- cerrar el Hub" solo afecta a abrir/cerrar/minimizar/expandir y "Desactivar las animaciones de arrastre del Hub" solo al arrastre.
	-- "Animaciones de la ventana" (grupo) y la velocidad "sin animacion" apagan las dos.
	local function hubOpenAnim()
		local Ap = QBH.Appearance
		return QBH.Perf.Anim.TimeScale > 0 and Ap.Get("animWindow") ~= false and Ap.Get("noHubOpenAnim") ~= true
	end
	local function hubDragAnim()
		local Ap = QBH.Appearance
		return QBH.Perf.Anim.TimeScale > 0 and Ap.Get("animWindow") ~= false and Ap.Get("noHubDragAnim") ~= true
	end
	local function tweenHub(obj, time, props, style, dir)
		local d = hubOpenAnim() and QBH.Perf.AnimTime(time) or 0
		local t = TweenService:Create(obj, TweenInfo.new(d, style or Enum.EasingStyle.Cubic, dir or Enum.EasingDirection.Out), props)
		t:Play()
		return t
	end

	-- ------------------------------------------------------------------------
	-- Utilidades: Bezier cuadratico (el original solo usa 3 puntos) y resorte propio
	-- ------------------------------------------------------------------------
	local Bezier = {}
	Bezier.__index = Bezier
	function Bezier.new(p0, p1, p2) return setmetatable({p0, p1, p2}, Bezier) end
	function Bezier:Get(t)
		local u = 1 - t
		return u * u * self[1] + 2 * u * t * self[2] + t * t * self[3]
	end
	function Bezier:GetPath(step)
		local n = math.floor(1 / step + 1e-9)
		local pts = table.create(n + 1)
		for i = 0, n do pts[i + 1] = self:Get(i * step) end
		if n * step < 1 - 1e-9 then
			-- igual que el original: si el ultimo punto queda cerca de 1 se reemplaza, si no se agrega
			pts[#pts + ((1 - n * step) < step * 0.5 and 0 or 1)] = self:Get(1)
		end
		return pts
	end

	-- Resorte: x'' + damping * x' + (constant / mass) * (x - goal) = 0 (misma ecuacion que el modulo Spring original)
	local Spring = {}
	Spring.__index = Spring
	-- eps = tolerancia de reposo (en las unidades del resorte). Spring.OnWake despierta la tarea que los avanza.
	function Spring.new(mass, damping, constant, offset, velocity, goal, eps)
		return setmetatable({Mass = mass, Damping = damping, Constant = constant, Offset = offset or 0, Velocity = velocity or 0, Goal = goal or 0, Eps = eps or 0.05}, Spring)
	end
	function Spring:SetGoal(g)
		if g == self.Goal then return end
		self.Goal = g
		if Spring.OnWake then Spring.OnWake() end
	end
	function Spring:AtRest()
		return math.abs(self.Goal - self.Offset) < self.Eps and math.abs(self.Velocity) < self.Eps * 10
	end
	function Spring:Step(dt)
		local steps = math.max(1, math.ceil(dt * 240))
		local h = dt / steps
		local k = self.Constant / self.Mass
		for _ = 1, steps do
			self.Velocity += (k * (self.Goal - self.Offset) - self.Damping * self.Velocity) * h
			self.Offset += self.Velocity * h
		end
	end

	local function rootOrigin()
		local ok, p = pcall(function() return Root.AbsolutePosition end)
		return ok and p or Vector2.zero
	end

	-- Mantiene un UDim2 dentro de la pantalla (el arrastre con CallbackOnly no limita nada)
	local function clampPos(pos)
		local vp = Root.AbsoluteSize
		if vp.X <= 0 or vp.Y <= 0 then return pos end
		local x = math.clamp(pos.X.Scale * vp.X + pos.X.Offset, 0, vp.X)
		local y = math.clamp(pos.Y.Scale * vp.Y + pos.Y.Offset, 0, vp.Y)
		return UDim2.new(pos.X.Scale, x - pos.X.Scale * vp.X, pos.Y.Scale, y - pos.Y.Scale * vp.Y)
	end

	-- ------------------------------------------------------------------------
	-- [QBH v3] Escala de la interfaz. El UIScale del menu ya lo usan las animaciones (abrir, arrastrar, dialogo "+"), asi que la
	-- escala del usuario se MULTIPLICA en cada una (curScale) en vez de reemplazarlo. Nunca supera lo que cabe en la pantalla.
	-- ------------------------------------------------------------------------
	local userScale = A.Values.uiScale or 1
	local function curScale()
		local vp = Root.AbsoluteSize
		local s = userScale
		if vp.X > 0 and vp.Y > 0 then
			s = math.min(s, (vp.X - 16) / OPEN_W, (vp.Y - 16) / OPEN_H)
		end
		return math.max(s, 0.5)
	end

	-- ------------------------------------------------------------------------
	-- Estado inicial de la ventana (equivale al Init original)
	-- ------------------------------------------------------------------------
	local startPos = menu.Position
	menu.Visible = false
	orbLayer.Visible = false
	orbLayer.GroupTransparency = 1
	orbLayer.Interactable = true -- el original lo activa al terminar Init; sin esto el boton Opener no recibe clics
	Converted["_TextLabel4"].Visible = false
	Converted["_ImageLabel"].Visible = true

	-- borde animado del menu (Animator 7121): solo gira mientras la ventana es visible (abierta o minimizada en esfera)
	local spin = TweenService:Create(Converted["_UIGradient4"], TweenInfo.new(10, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), {Rotation = -180})
	QBH.Track(Root.Destroying:Connect(function() spin:Cancel() end))

	local function areaCorner()
		local c = area:FindFirstChildWhichIsA("UICorner")
		if not c then c = Instance.new("UICorner") c.Parent = area end
		return c
	end

	-- ------------------------------------------------------------------------
	-- Resortes de posicion / tamano / rotacion (CloseOpen original)
	-- ------------------------------------------------------------------------
	local MenuPosXScale = Spring.new(0.7, 30, 160, startPos.X.Scale, 0, startPos.X.Scale, 1e-4)
	local MenuPosYScale = Spring.new(0.7, 45, 190, startPos.Y.Scale, 0, startPos.Y.Scale, 1e-4)
	local MenuPosXOffset = Spring.new(0.7, 30, 160, 0, 0, 0)
	local MenuPosYOffset = Spring.new(0.7, 45, 190, 0, 0, 0)
	local MenuSizeX = Spring.new(1, 25, 120, OPEN_W, 0, OPEN_W)
	local MenuSizeY = Spring.new(1, 25, 120, OPEN_H, 0, OPEN_H)
	local MenuRotation = Spring.new(1, 18, 100, 0, 0, 0)

	local shown = false
	local minimized = false
	local dialogOpen = false -- dialogo "+" abierto
	local openerDraggable = false -- true mientras esta minimizada (la esfera se puede arrastrar)
	local textHidden = false
	local closing -- tween que desvanece la capa de la esfera al expandir
	local lastPos = startPos
	local closedLastPos = UDim2.fromScale(0.5, 0.1)
	local parallax = Vector2.zero -- cuanto parallax esta sumado a las metas de posicion
	local dragScaled = false

	-- El "panel abierto" para el Performance Manager es la ventana visible y NO minimizada (la esfera no cuenta).
	local function updateUiState()
		QBH.Perf.SetUiActive(shown and not minimized)
	end
	updateUiState() -- la ventana empieza oculta: los efectos de UI quedan suspendidos hasta mostrarla

	local function setSpringPosGoal(u)
		parallax = Vector2.zero
		MenuPosXScale:SetGoal(u.X.Scale)
		MenuPosYScale:SetGoal(u.Y.Scale)
		MenuPosXOffset:SetGoal(u.X.Offset)
		MenuPosYOffset:SetGoal(u.Y.Offset)
	end
	local function setSpringSizeGoal(w, h)
		MenuSizeX:SetGoal(w)
		MenuSizeY:SetGoal(h)
	end
	local function goalPos() -- meta actual sin el parallax
		return UDim2.new(MenuPosXScale.Goal, MenuPosXOffset.Goal - parallax.X, MenuPosYScale.Goal, MenuPosYOffset.Goal - parallax.Y)
	end

	local cam = workspace.CurrentCamera
	local lastLook = cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1)
	local uiOffset = Vector2.zero
	local function normalizeAngle(a)
		while a > math.pi do a -= 2 * math.pi end
		while a <= -math.pi do a += 2 * math.pi end
		return a
	end

	-- [QBH v3] Efectos decorativos: el borde animado y el parallax solo se usan con la categoria "effects" activa y sin interfaz
	-- minima ni modo de rendimiento.
	local function effectsOn()
		return QBH.Perf.AnimAllowed("effects") and not minimal and not perfMode
	end
	-- [QBH v4.0.1] El giro del borde del Hub tiene su PROPIO interruptor (Apariencia > "Detener la animacion del borde del Hub") y ya no
	-- depende de los efectos decorativos ni de la velocidad de animacion; solo el modo de rendimiento y la interfaz minima lo apagan.
	Adapter.UiScaleObj = menuScale -- [QBH v4.0.1] para el reajuste de textos (ancho real sin la escala de la ventana)
	-- [QBH v4.0.2] Un solo borde, dos interruptores: con el Hub abierto manda "Detener la animacion del borde del Hub"; minimizado (esfera)
	-- manda "Detener la animacion del borde del boton minimizado". Ninguno depende de las animaciones de abrir/cerrar ni de arrastre.
	local function borderOn()
		local Ap = QBH.Appearance
		local stopped
		if minimized then stopped = Ap.Get("noOrbBorderAnim") == true else stopped = Ap.Get("noHubBorderAnim") == true end
		return not stopped and not minimal and not perfMode
	end
	local function refreshSpin()
		if shown and borderOn() then spin:Play() else spin:Pause() end
	end
	local function resetParallax()
		if parallax ~= Vector2.zero then setSpringPosGoal(goalPos()) end -- devuelve la ventana a su sitio sin el desplazamiento
		uiOffset = Vector2.zero
	end

	-- Resortes de la ventana: UNA tarea de Perf que avanza los 7 resortes y duerme cuando todos estan en reposo; cualquier
	-- cambio de meta (SetGoal) la despierta. Con la ventana quieta no se ejecuta nada por frame.
	-- [QBH v3] Con la animacion de la ventana apagada los resortes saltan a su meta (sin rebote).
	local springs = {MenuPosXScale, MenuPosYScale, MenuPosXOffset, MenuPosYOffset, MenuSizeX, MenuSizeY, MenuRotation}
	Spring.OnWake = function() QBH.Perf.Resume("QBH.Window") end
	QBH.Perf.Add("QBH.Window", function(dt)
		if not shown then
			QBH.Perf.Suspend("QBH.Window")
			return
		end
		dt = math.min(dt, 0.1)
		-- [QBH v4.0.2] Los resortes solo saltan a su meta si NO hay ninguna animacion de ventana (ni de abrir/cerrar ni de arrastre); antes
		-- bastaba con apagar "Animaciones de la ventana" y el arrastre quedaba sin animacion aunque su interruptor estuviera en "no".
		local instant = not (hubOpenAnim() or hubDragAnim())
		local rest = true
		for _, s in ipairs(springs) do
			if instant then s.Offset, s.Velocity = s.Goal, 0 else s:Step(dt) end
			if not s:AtRest() then rest = false end
		end
		if rest then
			for _, s in ipairs(springs) do s.Offset, s.Velocity = s.Goal, 0 end
		end
		menu.Position = UDim2.new(MenuPosXScale.Offset, MenuPosXOffset.Offset, MenuPosYScale.Offset, MenuPosYOffset.Offset)
		menu.Size = UDim2.fromOffset(math.max(MenuSizeX.Offset, 1), math.max(MenuSizeY.Offset, 1))
		menu.Rotation = MenuRotation.Offset
		MenuRotation:SetGoal(0)
		if rest then QBH.Perf.Suspend("QBH.Window") end
	end, {event = "RenderStepped", suspended = true})

	-- [QBH v4.0.0] Salta los resortes a su meta (sin deslizar ni rebotar) y despierta la tarea para que dibuje el resultado.
	-- snapPos = solo la posicion (arrastrar); snapAll = posicion, tamano e inclinacion (abrir / cerrar).
	local function snapPos()
		for _, s in ipairs({MenuPosXScale, MenuPosYScale, MenuPosXOffset, MenuPosYOffset}) do s.Offset, s.Velocity = s.Goal, 0 end
		QBH.Perf.Resume("QBH.Window")
	end
	local function snapAll()
		for _, s in ipairs(springs) do s.Offset, s.Velocity = s.Goal, 0 end
		QBH.Perf.Resume("QBH.Window")
	end

	-- Parallax con la camara: efecto de UI (ui = true), solo con el panel abierto. Solo toca las metas cuando el desplazamiento
	-- cambia de verdad; al reanudarse se descarta el movimiento de camara acumulado mientras estaba suspendido.
	QBH.Perf.OnUiState(function(active)
		if active then
			local c = workspace.CurrentCamera
			if c then lastLook = c.CFrame.LookVector end
			uiOffset = Vector2.zero
		end
	end)
	QBH.Perf.Add("QBH.Parallax", function()
		local camera = workspace.CurrentCamera
		if not camera then return end
		local look = camera.CFrame.LookVector
		local dYaw = normalizeAngle(math.atan2(look.X, look.Z) - math.atan2(lastLook.X, lastLook.Z))
		local dPitch = math.asin(math.clamp(look.Y, -1, 1)) - math.asin(math.clamp(lastLook.Y, -1, 1))
		lastLook = look
		if not effectsOn() then return end -- [QBH v3] sin efectos no hay parallax
		local target = Vector2.new(dYaw * 15, dPitch * 15)
		uiOffset = uiOffset:Lerp(target, 0.2)
		if uiOffset.Magnitude < 0.02 and target.Magnitude < 0.02 then uiOffset = Vector2.zero end
		if not shown or openerDraggable then return end
		if uiOffset ~= parallax then
			MenuPosXOffset:SetGoal(MenuPosXOffset.Goal - parallax.X + uiOffset.X)
			MenuPosYOffset:SetGoal(MenuPosYOffset.Goal - parallax.Y + uiOffset.Y)
			parallax = uiOffset
		end
	end, {event = "RenderStepped", ui = true})

	local function hideCloseText()
		if textHidden then return end
		textHidden = true
		tween(closeLabel, 1, {TextTransparency = 1, BackgroundTransparency = 1})
	end

	-- ------------------------------------------------------------------------
	-- Minimizar a esfera / expandir
	-- ------------------------------------------------------------------------
	local function collapse(thrown) -- thrown = vector de velocidad si se lanzo la ventana
		hideCloseText()
		minimized = true
		refreshSpin() -- [QBH v4.0.2] la esfera usa su propio interruptor de borde
		if QBH.Assistant then QBH.Assistant.OnHubClose() end -- [QBH v3.1] cerrar el Hub (minimizarlo a la esfera)
		if not thrown then lastPos = goalPos() end
		tweenHub(menu, 2, {AnchorPoint = Vector2.new(0.5, 0.5)}) -- [QBH v4.0.0] tweenHub / hubOpenAnim: respetan "Desactivar animaciones de abrir y cerrar"
		if thrown and hubOpenAnim() then
			local here = menu.Position
			local far = Vector3.new(here.X.Offset + thrown.X * 10, here.Y.Offset + thrown.Y * 10, 0)
			local curve = Bezier.new(Vector3.new(here.X.Offset, here.Y.Offset, 0), far, Vector3.new(closedLastPos.X.Offset, closedLastPos.Y.Offset, 0))
			local pts = curve:GetPath(0.5)
			local mid = pts[math.ceil(#pts / 2)]
			setSpringPosGoal(UDim2.new(closedLastPos.X.Scale, mid.X, closedLastPos.Y.Scale, mid.Y))
			setSpringSizeGoal(ORB - thrown.Y * 2, ORB - thrown.Y * 2)
			task.wait(0.1)
			if not minimized then return end -- se expandio durante la espera
		end
		setSpringPosGoal(closedLastPos)
		setSpringSizeGoal(ORB, ORB)
		if not hubOpenAnim() then
			list.Visible = false -- [QBH v4.0.1] la lista no debe medirse con el ancho de la esfera
			snapAll() -- [QBH v4.0.0] se minimiza al instante
		end
		areaCorner().CornerRadius = UDim.new(0, 16)
		task.delay(thrown and 0.25 or 0.05, function() if minimized then list.Visible = false end end)
		orbLayer.Visible = true
		setHeaderVisible(false) -- [fix emblema] el texto del encabezado no debe verse fuera de la esfera
		openerDraggable = true
		if closing then closing:Cancel() closing = nil end
		tweenHub(orbLayer, 0.5, {GroupTransparency = 0})
		updateUiState() -- minimizada: los efectos del panel se suspenden (la esfera sigue activa)
	end

	local function expand()
		minimized = false
		refreshSpin() -- [QBH v4.0.2] vuelve a mandar el interruptor del borde del Hub
		if QBH.Assistant then QBH.Assistant.OnHubOpen() end -- [QBH v4.0.0] Hub abierto de nuevo (para "aburrida")
		setHeaderVisible(true) -- [fix emblema]
		updateUiState()
		tweenHub(menu, 0.5, {AnchorPoint = Vector2.new(0.5, 0)})
		local from = Vector3.new(closedLastPos.X.Offset, closedLastPos.Y.Offset, 0)
		local to = Vector3.new(lastPos.X.Offset, lastPos.Y.Offset, 0)
		local curve = Bezier.new(from, Vector3.new((from.X + to.X) / 2, to.Y + math.abs(to.Y - from.Y) * 2.5 * -math.sign(from.Y - to.Y), 0), to)
		local pts = curve:GetPath(0.2)
		if not hubOpenAnim() then pts = {} setSpringPosGoal(lastPos) end -- [QBH v4.0.0] sin animacion: va directo a su sitio, sin la curva
		task.spawn(function()
			for i, p in ipairs(pts) do
				if minimized or not shown then return end
				local a = i / #pts
				setSpringPosGoal(UDim2.new(
					closedLastPos.X.Scale + (lastPos.X.Scale - closedLastPos.X.Scale) * a, p.X,
					closedLastPos.Y.Scale + (lastPos.Y.Scale - closedLastPos.Y.Scale) * a, p.Y))
				task.wait() task.wait()
			end
		end)
		setSpringSizeGoal(OPEN_W, OPEN_H)
		if not hubOpenAnim() then snapAll() end -- [QBH v4.0.0] se expande al instante
		openerDraggable = false
		areaCorner().CornerRadius = UDim.new(0, 0)
		if hubOpenAnim() then
			list.Visible = true
			task.delay(0.9, function() -- [QBH v4.0.1] red de seguridad al terminar la animacion
				if not minimized and shown then Adapter.RelayoutIfStale(area) end
			end)
		else
			-- [QBH v4.0.1] el tamano salta de golpe: la lista (y sus textos) se muestra cuando la ventana ya mide lo normal y despues se reajustan
			task.spawn(function()
				RunService.RenderStepped:Wait()
				RunService.RenderStepped:Wait()
				if minimized then return end
				list.Visible = true
				Adapter.Relayout(area)
			end)
		end
		closing = tweenHub(orbLayer, 0.5, {GroupTransparency = 1})
		local mine = closing
		mine.Completed:Once(function()
			if closing == mine and not minimized then orbLayer.Visible = false end
		end)
	end

	-- Evita que soltar un arrastre cuente como clic (la esfera y la barra superior son a la vez "asa" y boton)
	local function dragGuard(handle)
		-- moved: lo consume el clic (wasDrag). everMoved: lo lee DragEnded. Asi el resultado no depende de que evento llegue primero.
		local g = {moved = false, everMoved = false, origin = nil}
		QBH.Track(handle.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				g.moved, g.everMoved, g.origin = false, false, nil
			end
		end))
		function g.note(pos)
			g.origin = g.origin or pos
			local dx, dy = pos.X.Offset - g.origin.X.Offset, pos.Y.Offset - g.origin.Y.Offset
			if dx * dx + dy * dy > 64 then g.moved, g.everMoved = true, true end
		end
		function g.wasDrag()
			local m = g.moved
			g.moved = false
			return m
		end
		return g
	end

	local barGuard = dragGuard(closeArea)
	local orbGuard = dragGuard(opener)

	local MenuDrag = DraggableObject.new(closeArea, menu, false, true)
	MenuDrag.DragStarted = function() barGuard.origin = nil end
	MenuDrag.Dragged = function(pos)
		if minimized then return end
		pos = clampPos(pos)
		barGuard.note(pos)
		if barGuard.everMoved then
			if not hubDragAnim() then -- [QBH v4.0.0] sin animacion de arrastre: sigue al dedo/raton directo, sin inclinarse ni encogerse
				setSpringPosGoal(pos)
				snapPos()
				return
			end
			local delta = pos - goalPos()
			MenuRotation:SetGoal(math.clamp(delta.X.Offset * 0.5, -25, 25))
			setSpringPosGoal(pos)
			if not dragScaled then
				dragScaled = true
				tween(menuScale, 0.6, {Scale = 0.95 * curScale()})
			end
		end
	end
	MenuDrag.DragEnded = function(vel)
		dragScaled = false
		if not dialogOpen then tween(menuScale, 0.6, {Scale = curScale()}) end
		if not barGuard.everMoved then return end
		if minimized then return end
		if math.abs(vel.Y) > 10 then
			task.spawn(collapse, vel)
		else
			lastPos = goalPos()
		end
	end
	MenuDrag:Enable()

	local OrbDrag = DraggableObject.new(opener, menu, false, true)
	OrbDrag.DragStarted = function() orbGuard.origin = nil end
	OrbDrag.Dragged = function(pos)
		if not openerDraggable then return end
		pos = clampPos(pos)
		orbGuard.note(pos)
		closedLastPos = pos
		setSpringPosGoal(pos)
		if not hubDragAnim() then snapPos() end -- [QBH v4.0.0] el boton minimizado tambien sigue directo
	end
	OrbDrag:Enable()

	QBH.Track(closeArea.MouseButton1Click:Connect(function()
		if barGuard.wasDrag() or minimized then return end
		collapse(nil)
	end))
	QBH.Track(opener.MouseButton1Click:Connect(function()
		if orbGuard.wasDrag() or not minimized then return end
		expand()
	end))

	-- ------------------------------------------------------------------------
	-- Dialogo "+" (anadir modulo de GitHub): Add / Cancel / "+" de la lista
	-- ------------------------------------------------------------------------
	local function closeDialog()
		dialogOpen = false
		tween(menuScale, 1, {Scale = curScale()}, Enum.EasingStyle.Quad)
		tween(dialog, 1, {Position = UDim2.fromScale(0.5, -0.5)}, Enum.EasingStyle.Quad)
		dialogBox:ReleaseFocus()
	end
	local function openDialog()
		if dialogOpen then return end
		closePopup()
		dialogOpen = true
		tween(menuScale, 0.6, {Scale = 0.9 * curScale()}, Enum.EasingStyle.Quad)
		tween(dialog, 0.6, {Position = UDim2.fromScale(0.5, 0.5)}, Enum.EasingStyle.Quad)
	end
	local function submitDialog()
		local text = dialogBox.Text
		if not text:match("%S") then
			QBH.Notify(T("UI.Win.NeedAddress"), nil, "info", 3)
			return
		end
		closeDialog()
		dialogBox.Text = ""
		if QBH.GitHubUI then
			QBH.GitHubUI.Open(text)
		else
			QBH.Notify(T("UI.Win.NoGitHub"), QBH.Palette.Danger, "x", 5)
		end
	end
	QBH.Track(Converted["_AddCustomModule1"].MouseButton1Click:Connect(openDialog))
	QBH.Track(Converted["_Add"].MouseButton1Click:Connect(submitDialog))
	QBH.Track(Converted["_Cancel"].MouseButton1Click:Connect(closeDialog))
	QBH.Track(dialogBox.FocusLost:Connect(function(enter) if enter and dialogOpen then submitDialog() end end))

	-- ------------------------------------------------------------------------
	-- Mostrar / ocultar la ventana completa
	-- ------------------------------------------------------------------------
	local firstShow = true
	local showToken = 0
	local function setShown(on)
		on = on and true or false
		if on == shown then return end
		shown = on
		if QBH.Assistant then QBH.Assistant.OnHubVisible(on) end -- [QBH v3.1] Welcome al aparecer, Adios al ocultarse
		updateUiState()
		showToken += 1
		local token = showToken
		closePopup()
		if on then
			if firstShow then
				firstShow = false
				-- [QBH v4.0.0] con las animaciones de abrir/cerrar desactivadas no cae desde arriba
				if hubOpenAnim() then MenuPosYScale.Offset, MenuPosYScale.Velocity = -0.6, 0 end -- entra cayendo desde arriba, como el original
			end
			menuScale.Scale = hubOpenAnim() and 0.01 or curScale()
			menu.Visible = true
			if borderOn() then spin:Play() end
			QBH.Perf.Resume("QBH.Window") -- despierta los resortes (la ventana acaba de aparecer)
			tweenHub(menuScale, 0.45, {Scale = curScale()}, Enum.EasingStyle.Back)
			task.delay(0.8, function() -- [QBH v4.0.1] red de seguridad: textos medidos con un ancho viejo
				if shown and not minimized and token == showToken then Adapter.RelayoutIfStale(area) end
			end)
		else
			if dialogOpen then closeDialog() end
			if not hubOpenAnim() then
				-- [QBH v4.0.1] sin animacion no se pasa por la escala 0.01: medir los textos con esa escala dejaba columnas estrechas al volver a mostrar
				menu.Visible = false
				spin:Pause()
				return
			end
			local t = tweenHub(menuScale, 0.2, {Scale = 0.01}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			t.Completed:Once(function()
				if token == showToken and not shown then
					menu.Visible = false
					spin:Pause()
				end
			end)
		end
	end

	QBH.Menu = {
		Show = function() setShown(true) end,
		Hide = function() setShown(false) end,
		-- Sin boton flotante: Toggle muestra la ventana si estaba oculta; si no, la minimiza a esfera o la expande
		Toggle = function()
			if not shown then setShown(true) elseif minimized then expand() else collapse(nil) end
		end,
		IsShown = function() return shown end,
		Minimize = function() if shown and not minimized then collapse(nil) end end,
		Expand = function() if shown and minimized then expand() end end,
	}

	-- [QBH v3] Muestra el hub, lo expande y abre una pestana (por nombre de una pestana interna o por el objeto de la pestana).
	function QBH.Menu.OpenTab(which)
		local tab = which
		if type(which) == "string" then
			tab = nil
			for _, t in ipairs(Adapter.Tabs) do
				if t.OwnerId == "QBH" and t.Name == which then tab = t break end
			end
		end
		if not shown then setShown(true) elseif minimized then expand() end
		if type(tab) == "table" then Adapter.SelectTab(tab) end
		return type(tab) == "table"
	end

	-- ------------------------------------------------------------------------
	-- v2: el boton flotante _QBHToggle de la v1 ya no existe. La ventana se abre y se cierra con la esfera (minimizar / expandir).
	-- Si cambia el tamano de pantalla (rotar el movil) con la ventana minimizada, la esfera se mantiene visible.
	-- [QBH v3] Ademas la escala de la interfaz se recalcula (nunca mayor que lo que cabe en pantalla).
	-- ------------------------------------------------------------------------
	local function applyScale()
		if shown and not dialogOpen and not dragScaled then menuScale.Scale = curScale() end
	end
	QBH.Track(Root:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		applyScale()
		if not minimized then return end
		local vp = Root.AbsoluteSize
		if vp.X <= 0 or vp.Y <= 0 then return end
		local m = ORB / 2 + 6
		local x = math.clamp(closedLastPos.X.Scale * vp.X + closedLastPos.X.Offset, m, vp.X - m)
		local y = math.clamp(closedLastPos.Y.Scale * vp.Y + closedLastPos.Y.Offset, m, vp.Y - m)
		closedLastPos = UDim2.new(closedLastPos.X.Scale, x - closedLastPos.X.Scale * vp.X, closedLastPos.Y.Scale, y - closedLastPos.Y.Scale * vp.Y)
		setSpringPosGoal(closedLastPos)
	end))

	-- ------------------------------------------------------------------------
	-- [QBH v3] Appliers de Apariencia (se ejecutan al registrarlos con el valor guardado y en cada cambio)
	-- ------------------------------------------------------------------------
	A.RegisterApplier("uiScale", function(v)
		userScale = tonumber(v) or 1
		applyScale()
	end)

	-- Transparencia: se aplica sobre el valor ORIGINAL de cada marco (si una plantilla ya era transparente se queda igual).
	local transFrames = {}
	for _, f in ipairs({menu, area, list}) do
		table.insert(transFrames, {obj = f, base = f.BackgroundTransparency})
	end
	A.RegisterApplier("windowTransparency", function(v)
		v = tonumber(v) or 0
		for _, e in ipairs(transFrames) do
			if e.obj.Parent then e.obj.BackgroundTransparency = e.base + (1 - e.base) * v end
		end
	end)

	-- Interfaz minima: sin descripcion en el encabezado, sin borde animado y sin parallax.
	A.RegisterApplier("minimalUI", function(v)
		minimal = v == true
		paintHeader()
		refreshSpin()
		resetParallax()
	end)
	-- Modo de rendimiento: sin borde animado ni parallax; otros modulos pueden leer QBH.Perf.ReducedEffects para recortar efectos.
	A.RegisterApplier("performanceMode", function(v)
		perfMode = v == true
		QBH.Perf.ReducedEffects = perfMode
		refreshSpin()
		resetParallax()
	end)
	-- Efectos decorativos y velocidad de animacion: el borde y el parallax siguen a la categoria "effects"
	-- (el applier integrado de la Parte 5 ya cambio la categoria cuando este se ejecuta)
	local function onEffects()
		refreshSpin()
		resetParallax()
	end
	A.RegisterApplier("effects", onEffects)
	A.RegisterApplier("animSpeed", onEffects)
	A.RegisterApplier("noHubBorderAnim", function() refreshSpin() end) -- [QBH v4.0.1]
	A.RegisterApplier("noOrbBorderAnim", function() refreshSpin() end) -- [QBH v4.0.2]

	-- ------------------------------------------------------------------------
	-- [QBH v3] Buscador rapido (Ctrl+K): pestanas, acciones, modulos y perfiles. No depende de que el hub este visible.
	-- ------------------------------------------------------------------------
	local MM, Profiles = QBH.ModuleManager, QBH.Profiles
	local search = {open = false, buttons = {}}

	local function esc(s) return (tostring(s or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end

	local function collectResults(query)
		local q = tostring(query or ""):lower():match("^%s*(.-)%s*$")
		local out = {}
		local function add(kind, label, run)
			label = tostring(label or "")
			local at = q == "" and 1 or label:lower():find(q, 1, true)
			if at then table.insert(out, {kind = kind, label = label, run = run, rank = at == 1 and 0 or 1}) end
		end
		for _, tab in ipairs(Adapter.Tabs) do
			if not tab.Hidden then add("Tab", QBH.I18n.Tr(tab.TitleId or tab.Name, tab.OwnerId), function() QBH.Menu.OpenTab(tab) end) end
		end
		for _, def in ipairs(QBH.Actions.List()) do
			if not def.Hidden and def.Id ~= "search.open" then
				add("Action", QBH.I18n.Tr(def.Name or def.Id), function() QBH.Actions.Run(def.Id) end)
			end
		end
		for _, rec in ipairs(MM.List()) do add("Module", rec.Name, function() QBH.Menu.OpenTab("Modules") end) end
		for _, p in ipairs(Profiles.List()) do add("Profile", p.name, function() QBH.Menu.OpenTab("Profiles") end) end
		local ORDER = {Tab = 1, Action = 2, Module = 3, Profile = 4}
		table.sort(out, function(a, b)
			if a.rank ~= b.rank then return a.rank < b.rank end
			if a.kind ~= b.kind then return ORDER[a.kind] < ORDER[b.kind] end
			return a.label:lower() < b.label:lower()
		end)
		return out
	end

	local function closeSearch()
		if not search.open then return end
		search.open = false
		search.frame.Visible = false
		search.box:ReleaseFocus()
	end

	local function renderSearch()
		for _, b in ipairs(search.buttons) do b:Destroy() end
		search.buttons = {}
		local pal = QBH.Palette
		local items = collectResults(search.box.Text)
		search.items = items
		search.empty.Visible = #items == 0
		search.empty.Text = T("UI.Search.Empty")
		for i = 1, math.min(#items, 8) do
			local item = items[i]
			local btn = mk("TextButton", {
				Name = "Result", LayoutOrder = i, Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = pal.Graphite2, BorderSizePixel = 0,
				AutoButtonColor = true, Text = ("<font color=\"#%s\">%s</font>   %s"):format(pal.Gold:ToHex(), esc(T("UI.Search." .. item.kind)), esc(item.label)),
				RichText = true, Font = Enum.Font.Montserrat, TextSize = 13, TextColor3 = pal.Text, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 61,
			}, search.frame)
			corner(btn, 6)
			mk("UIPadding", {PaddingLeft = UDim.new(0, 10)}, btn)
			QBH.Track(btn.MouseButton1Click:Connect(function()
				closeSearch()
				task.defer(item.run)
			end), "search")
			table.insert(search.buttons, btn)
		end
	end

	local function buildSearch()
		if search.frame then return end
		local pal = QBH.Palette
		local frame = mk("Frame", {
			Name = "QBHSearch", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 56), Size = UDim2.fromOffset(340, 0),
			AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = pal.Graphite, BorderSizePixel = 0, Visible = false, ZIndex = 60,
		}, Root)
		corner(frame, 10)
		mk("UIStroke", {Color = pal.Gold, Thickness = 1, Transparency = 0.3}, frame)
		mk("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, frame)
		mk("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, frame)
		local box = mk("TextBox", {
			Name = "Query", LayoutOrder = 0, Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = pal.Graphite2, BorderSizePixel = 0, Text = "",
			ClearTextOnFocus = false, Font = Enum.Font.Montserrat, TextSize = 14, TextColor3 = pal.Text, PlaceholderColor3 = pal.TextDim,
			TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 61,
		}, frame)
		corner(box, 8)
		mk("UIPadding", {PaddingLeft = UDim.new(0, 10)}, box)
		QBH.I18n.Bind(box, "PlaceholderText", "UI.Search.Placeholder", nil, "Search...")
		local empty = mk("TextLabel", {
			Name = "Empty", LayoutOrder = 99, Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Font = Enum.Font.Montserrat,
			TextSize = 13, TextColor3 = pal.TextDim, Text = "", Visible = false, ZIndex = 61,
		}, frame)
		search.frame, search.box, search.empty = frame, box, empty
		QBH.Track(box:GetPropertyChangedSignal("Text"):Connect(function() if search.open then renderSearch() end end), "search")
		QBH.Track(box.FocusLost:Connect(function(enter)
			if enter and search.open and search.items and search.items[1] then
				local item = search.items[1]
				closeSearch()
				task.defer(item.run)
			end
		end), "search")
		-- Escape cierra el buscador aunque la caja de texto tenga el foco
		QBH.Track(UserInputService.InputBegan:Connect(function(input)
			if search.open and input.KeyCode == Enum.KeyCode.Escape then closeSearch() end
		end), "search")
	end

	local function toggleSearch()
		buildSearch()
		if search.open then closeSearch() return end
		local pal = QBH.Palette
		search.frame.BackgroundColor3 = pal.Graphite
		search.box.BackgroundColor3, search.box.TextColor3 = pal.Graphite2, pal.Text
		search.open = true
		search.frame.Visible = true
		search.box.Text = ""
		renderSearch()
		-- la tecla del atajo no debe quedar escrita en la caja: se enfoca y se vacia un instante despues
		task.delay(0.05, function()
			if not search.open then return end
			search.box:CaptureFocus()
			task.wait(0.05)
			if search.open then search.box.Text = "" end
		end)
	end
	-- el buscador se cierra si el hub se destruye y se actualiza al cambiar el idioma
	QBH.I18n.OnChanged(function() if search.open then renderSearch() end end)

	-- ------------------------------------------------------------------------
	-- [QBH v3] Acciones del hub (el boton y el atajo ejecutan la misma funcion; los atajos se editan en la pestana Shortcuts)
	-- ------------------------------------------------------------------------
	local reloading = false
	local function reloadModules()
		if reloading then return end
		reloading = true
		task.spawn(function()
			local okScan = pcall(MM.ScanLocal)
			local reloaded, loaded, failed = 0, 0, 0
			if okScan then
				for _, rec in ipairs(MM.List()) do
					if rec.Kind ~= "builtin" and rec.Enabled then
						if rec.Loaded and rec.Stale then
							-- solo se recargan los que CAMBIARON en disco (los demas conservan su estado)
							local ok = MM.Reload(rec.ModuleId)
							rec.Stale = nil
							if ok then reloaded += 1 else failed += 1 end
						elseif not rec.Loaded then
							local ok = MM.Load(rec.ModuleId)
							if ok then loaded += 1 else failed += 1 end
						end
					end
				end
			end
			reloading = false
			if reloaded + loaded + failed == 0 then
				QBH.Notify(T("UI.Win.Reload.None"), nil, "check", 3)
			else
				QBH.Notify(T("UI.Win.Reload.Done", nil, reloaded, loaded, failed), nil, failed > 0 and "x" or "check", 4)
			end
		end)
	end

	QBH.Actions.Register("hub.toggle", {
		Name = "UI.Actions.HubToggle", Category = "UI.Actions.CategoryGeneral", Run = function() QBH.Menu.Toggle() end,
	})
	-- Atajo del original (Alt + Y): se conserva como una accion aparte para poder cambiarlo o quitarlo sin perder RightShift
	QBH.Actions.Register("hub.toggle.alt", {
		Name = "UI.Actions.HubToggleAlt", Category = "UI.Actions.CategoryGeneral", Default = {Key = "Y", Alt = true},
		Run = function() QBH.Menu.Toggle() end,
	})
	QBH.Actions.Register("search.open", {
		Name = "UI.Actions.SearchOpen", Category = "UI.Actions.CategoryGeneral", Run = toggleSearch,
	})
	QBH.Actions.Register("profiles.open", {
		Name = "UI.Actions.ProfilesOpen", Category = "UI.Actions.CategoryGeneral", Run = function() QBH.Menu.OpenTab("Profiles") end,
	})
	QBH.Actions.Register("modules.reload", {
		Name = "UI.Actions.ModulesReload", Category = "UI.Actions.CategoryGeneral", Run = reloadModules,
	})
	table.insert(QBH.DestroyHooks, function() closeSearch() end)
	-- [QBH v3] fin de buildWindowAndSearch
	end
	buildWindowAndSearch()
end
-- ============================================================================
-- [QBH v2] PARTE 10a: Murder Mystery 2 (modulo interno): ESP, prediccion y circulo FOV
-- Original: Murder Mystery 2 5273-6800 (reescrito con la API shared.CreateTab -> AddSection -> Add*), ESPIndicator 2811
-- (reemplazado por un ESP propio y compacto), miniFling minificado (reescrito legible), Init 4813 (arranque).
-- Se registra con MM.RegisterBuiltin: aparece en la pestana Modules y se puede desactivar/recargar como cualquier modulo.
-- Eliminado por no servir: Auto-shoot y Coin magnet (sin interfaz en el original), motor de prediccion AI de YARHM
-- (red inexistente; sustituido por un predictor propio con auto-calibracion opcional), "Ignore knife throws (doesn't work)", Flee the Facility / Universal / Forsaken / FlyUtility.
-- v2 (rendimiento, sin cambiar ninguna funcion de MM2): los lazos por frame del modulo pasan al Performance Manager (QBH.Perf):
--   ESP     -> tarea "QBH.MM2.ESP"   (RenderStepped) solo corre mientras hay entradas; sin flechas revisa a 4 Hz
--   Historial de jugadores -> "QBH.MM2.Track" (Heartbeat) solo registra si el predictor / cuchillo / auto-calibracion estan activos
--   Circulo FOV -> "QBH.MM2.FOV" (RenderStepped, en la Parte 10b) solo mientras el circulo existe
--   El estado de la calibracion en pantalla solo se refresca con el panel abierto.
-- v3 (QueenBee H 3.0.0):
--   * Textos nuevos por ID (QBH.I18n.Add, claves "MM2.*") en ingles y espanol; los nombres de los controles siguen siendo los
--     literales ingleses (son los ids de configuracion) y se traducen con API.RegisterTranslations al construir la interfaz.
--   * Prediccion de CUCHILLO independiente (X.KS / KS): su propio conjunto de ajustes, adaptado de la prediccion de la pistola,
--     guardado en MM2/KnifePrediction.json (carpeta propia, JSON validado y limitado a rangos; nunca ejecuta nada).
--   * Estado de las funciones nuevas (Gun Wallbang, doble cuchillo, doble pistola) en la tabla X: run() esta cerca del limite
--     de 200 locales de Lua, asi que cada sistema nuevo vive dentro de tablas.
--   * Modo de rendimiento: con QBH.Perf.ReducedEffects las flechas del ESP se actualizan a 20 Hz en vez de cada frame.
-- ============================================================================
do
	local MM = QBH.ModuleManager
	local RED = Color3.fromRGB(235, 70, 70)
	local ARROW_IMAGE = "rbxassetid://97136202386756"
	local T = QBH.I18n.T

	-- [QBH v3] Textos de MM2 por ID (avisos, dialogos y estados). Los nombres de los controles se traducen mas abajo.
	QBH.I18n.Add("en", {
		["MM2.NotMM2.Title"] = "Not MM2",
		["MM2.NotMM2.Desc"] = "Looks like this game isn't Murder Mystery 2. Load the module anyway?",
		["MM2.NotMM2.Load"] = "Load",
		["MM2.NotMM2.No"] = "No",
		["MM2.Say.Disabled"] = "MM2 module disabled. Turn it on from the Modules tab if you change your mind.",
		["MM2.Say.AutocalOff"] = "Auto-calibration disabled after repeated errors (see console).",
		["MM2.Status.Off"] = "Off",
		["MM2.Status.Ready"] = "Ready (%d tests)",
		["MM2.Status.Learning"] = "Learning %d/%d",
		["MM2.Status.NoData"] = "No data yet",
		["MM2.Status.Learned"] = "window %.2f  accel %.2f",
		["MM2.Status.LearnedErr"] = "  |  err %.2f vs %.2f",
		["MM2.Status.Shots"] = "%d kills / %d shots",
	})
	QBH.I18n.Add("es", {
		["MM2.NotMM2.Title"] = "No es MM2",
		["MM2.NotMM2.Desc"] = "Parece que este juego no es Murder Mystery 2. ¿Cargar el módulo de todos modos?",
		["MM2.NotMM2.Load"] = "Cargar",
		["MM2.NotMM2.No"] = "No",
		["MM2.Say.Disabled"] = "Módulo MM2 desactivado. Actívalo desde la pestaña Modules si cambias de opinión.",
		["MM2.Say.AutocalOff"] = "Autocalibración desactivada tras errores repetidos (revisa la consola).",
		["MM2.Status.Off"] = "Apagado",
		["MM2.Status.Ready"] = "Listo (%d pruebas)",
		["MM2.Status.Learning"] = "Aprendiendo %d/%d",
		["MM2.Status.NoData"] = "Sin datos aún",
		["MM2.Status.Learned"] = "ventana %.2f  accel %.2f",
		["MM2.Status.LearnedErr"] = "  |  error %.2f vs %.2f",
		["MM2.Status.Shots"] = "%d bajas / %d disparos",
	})

	-- ------------------------------------------------------------------------
	-- ESP compacto: Highlight + etiqueta + flecha en el borde de la pantalla cuando el objetivo esta fuera de vista
	-- ------------------------------------------------------------------------
	local ESP = {}
	ESP.__index = ESP

	function ESP.new()
		local gui = Instance.new("ScreenGui")
		gui.Name = "QBH_ESP"
		gui.IgnoreGuiInset = true
		gui.ResetOnSpawn = false
		gui.DisplayOrder = 5
		local ok = pcall(function() gui.Parent = Root.Parent end)
		if not ok or not gui.Parent then gui.Parent = game:GetService("CoreGui") end
		local self = setmetatable({Gui = gui, Groups = {}, HasArrow = false, NextCheck = 0}, ESP)
		-- v2: sin RenderStepped permanente. Tarea de Perf en pausa: Add la despierta y _update la duerme al quedarse sin entradas
		self.Task = QBH.Perf.Add("QBH.MM2.ESP", function() self:_update() end, {event = "RenderStepped", suspended = true})
		return self
	end

	local function destroyEntry(e)
		for _, inst in ipairs(e.Instances) do pcall(function() inst:Destroy() end) end
		e.Dead = true
	end

	-- opts: Group, Color, Label (texto), Arrow (bool), ArrowSize (px)
	function ESP:Add(target, opts)
		local group = opts.Group or "default"
		local list = self.Groups[group]
		if not list then
			list = {}
			self.Groups[group] = list
		end
		local color = opts.Color or Color3.new(1, 1, 0)
		local e = {Target = target, Instances = {}, Dead = false}

		local hl = Instance.new("Highlight")
		hl.Adornee = target
		hl.FillColor, hl.OutlineColor = color, color
		hl.FillTransparency, hl.OutlineTransparency = 0.7, 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Parent = self.Gui
		table.insert(e.Instances, hl)

		if opts.Label then
			local bb = Instance.new("BillboardGui")
			bb.Adornee = target
			bb.AlwaysOnTop = true
			bb.Size = UDim2.fromOffset(120, 24)
			bb.StudsOffset = Vector3.new(0, 3, 0)
			bb.MaxDistance = math.huge
			bb.Parent = self.Gui
			local text = Instance.new("TextLabel")
			text.Size = UDim2.fromScale(1, 1)
			text.BackgroundTransparency = 1
			text.Font = Enum.Font.GothamBold
			text.TextScaled = true
			text.Text = opts.Label
			text.TextColor3 = color
			text.TextStrokeTransparency = 0.4
			text.Parent = bb
			table.insert(e.Instances, bb)
		end

		if opts.Arrow then
			local size = opts.ArrowSize or 40
			local arrow = Instance.new("ImageLabel")
			arrow.AnchorPoint = Vector2.new(0.5, 0.5)
			arrow.Size = UDim2.fromOffset(size, size)
			arrow.BackgroundTransparency = 1
			arrow.Image = ARROW_IMAGE
			arrow.ImageColor3 = color
			arrow.Visible = false
			arrow.Parent = self.Gui
			e.Arrow = arrow
			table.insert(e.Instances, arrow)
		end

		table.insert(list, e)
		if opts.Arrow then self.HasArrow = true end
		self.NextCheck = 0
		if QBH.Perf.Tasks["QBH.MM2.ESP"] == self.Task then QBH.Perf.Resume("QBH.MM2.ESP") end
		return e
	end

	function ESP:RemoveGroup(name)
		local list = self.Groups[name]
		if not list then return end
		for _, e in ipairs(list) do destroyEntry(e) end
		self.Groups[name] = nil
	end

	function ESP:Clear()
		for name in pairs(table.clone(self.Groups)) do self:RemoveGroup(name) end
	end

	function ESP:_update()
		-- sin flechas solo hace falta comprobar que los objetivos sigan existiendo: 4 veces por segundo bastan
		-- [QBH v3] con el modo de rendimiento (QBH.Perf.ReducedEffects) las flechas tambien se actualizan solo a 20 Hz
		local now = os.clock()
		if now < self.NextCheck and (not self.HasArrow or QBH.Perf.ReducedEffects) then return end
		self.NextCheck = now + (self.HasArrow and 0.05 or 0.25)
		local hasArrow = false
		local cam = workspace.CurrentCamera
		for name, list in pairs(self.Groups) do
			for i = #list, 1, -1 do
				local e = list[i]
				if e.Dead or not e.Target.Parent then -- el objetivo desaparecio (personaje muerto, objeto recogido)
					destroyEntry(e)
					table.remove(list, i)
				elseif e.Arrow and cam then
					hasArrow = true
					local target = e.Target
					local pos = target:IsA("Model") and target:GetPivot().Position or target.Position
					local _, onScreen = cam:WorldToViewportPoint(pos)
					if onScreen then
						e.Arrow.Visible = false
					else
						local vp = cam.ViewportSize
						local rel = cam.CFrame:PointToObjectSpace(pos)
						local dir = Vector2.new(rel.X, -rel.Y)
						dir = dir.Magnitude > 1e-4 and dir.Unit or Vector2.new(0, -1)
						local half = vp / 2 - Vector2.new(50, 50)
						local k = math.min(half.X / math.max(math.abs(dir.X), 1e-4), half.Y / math.max(math.abs(dir.Y), 1e-4))
						local p = vp / 2 + dir * k
						e.Arrow.Position = UDim2.fromOffset(p.X, p.Y)
						e.Arrow.Rotation = math.deg(math.atan2(dir.X, -dir.Y))
						e.Arrow.Visible = true
					end
				end
			end
			if #list == 0 then self.Groups[name] = nil end
		end
		self.HasArrow = hasArrow
		if next(self.Groups) == nil then QBH.Perf.Suspend("QBH.MM2.ESP") end -- nada que dibujar: la tarea duerme hasta el proximo Add
	end

	function ESP:Destroy()
		if QBH.Perf.Tasks["QBH.MM2.ESP"] == self.Task then QBH.Perf.Remove("QBH.MM2.ESP") end
		self.Task = nil
		self:Clear()
		pcall(function() self.Gui:Destroy() end)
	end

	-- ------------------------------------------------------------------------
	-- Modulo Murder Mystery 2
	-- ------------------------------------------------------------------------
	local function run()
		local localplayer = Players.LocalPlayer
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local alive = true
		local conns, cleanups = {}, {}

		local function say(text, color, icon, duration) QBH.Notify(text, color, icon, duration) end
		local function connect(signal, fn)
			local c = signal:Connect(fn)
			table.insert(conns, c)
			return c
		end
		-- Todo callback de la UI corre en su propio hilo y con captura de errores
		local function act(label, fn)
			return function(...)
				local args = table.pack(...)
				task.spawn(QBH.Safe, "MM2 " .. label, fn, table.unpack(args, 1, args.n))
			end
		end

		API.OnUnload(function()
			alive = false
			for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
			for _, fn in ipairs(cleanups) do pcall(fn) end
		end)

		-- ¿Es realmente MM2? (el original pregunta si no existe la carpeta Remotes)
		local remotes = ReplicatedStorage:WaitForChild("Remotes", 5)
		local playerData = {}
		if not remotes then
			local choice = FUNCTIONS.ask(T("MM2.NotMM2.Title"), T("MM2.NotMM2.Desc"), {"MM2.NotMM2.Load", "MM2.NotMM2.No"})
			if choice ~= "MM2.NotMM2.Load" then
				say(T("MM2.Say.Disabled"), RED, "x", 6)
				MM.SetEnabled("builtin/mm2", false)
				return
			end
		else
			local gameplay = remotes:WaitForChild("Gameplay", 5)
			local changed = gameplay and gameplay:WaitForChild("PlayerDataChanged", 5)
			if changed then
				connect(changed.OnClientEvent, function(data)
					playerData = type(data) == "table" and data or {}
					if QBH.MM2 then QBH.MM2.QueueReload() end
				end)
			end
		end

		-- --------------------------------------------------------------------
		-- Roles y utilidades
		-- --------------------------------------------------------------------
		local function hasTool(player, toolName)
			local backpack = player:FindFirstChildOfClass("Backpack")
			if backpack and backpack:FindFirstChild(toolName) then return true end
			return player.Character ~= nil and player.Character:FindFirstChild(toolName) ~= nil
		end

		local function findRole(toolName, roleName, skipMe)
			for _, p in ipairs(Players:GetPlayers()) do
				if not (skipMe and p == localplayer) and hasTool(p, toolName) then return p end
			end
			for name, data in pairs(playerData) do
				if type(data) == "table" and data.Role == roleName then
					local p = Players:FindFirstChild(name)
					if p and not (skipMe and p == localplayer) then return p end
				end
			end
			return nil
		end
		local function findMurderer() return findRole("Knife", "Murderer") end
		local function findSheriff() return findRole("Gun", "Sheriff") end
		local function findSheriffNotMe() return findRole("Gun", "Sheriff", true) end

		local function isMap(o) return o:FindFirstChild("CoinContainer") ~= nil and o:FindFirstChild("Spawns") ~= nil end
		local function getMap()
			for _, o in ipairs(workspace:GetChildren()) do
				if isMap(o) then return o end
			end
			return nil
		end

		local function rootOf(player)
			local char = player and player.Character
			return char and char:FindFirstChild("HumanoidRootPart")
		end

		local function findNearestPlayer()
			local mine = rootOf(localplayer)
			if not mine then return nil end
			local best, bestDist = nil, math.huge
			for _, p in ipairs(Players:GetPlayers()) do
				local r = p ~= localplayer and rootOf(p)
				if r then
					local d = (mine.Position - r.Position).Magnitude
					if d < bestDist then best, bestDist = p, d end
				end
			end
			return best
		end

		-- Equipa una herramienta del Backpack y la devuelve (nil si no la tienes)
		local function equip(toolName)
			local char = localplayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not hum then return nil end
			local tool = char:FindFirstChild(toolName)
			if tool then return tool end
			local backpack = localplayer:FindFirstChildOfClass("Backpack")
			tool = backpack and backpack:FindFirstChild(toolName)
			if not tool then return nil end
			hum:EquipTool(tool)
			return char:WaitForChild(toolName, 2)
		end

		local function handPosition()
			local char = localplayer.Character
			local hand = char and (char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm") or char:FindFirstChild("HumanoidRootPart"))
			return hand and hand.Position
		end

		-- --------------------------------------------------------------------
		-- Estado de las funciones
		-- --------------------------------------------------------------------
		local playerESP, gunESP, trapESP, hideMyESP = false, false, false, false
		local shootOffset, pingMult = 2.8, 1
		local instakill, autoKnife, autoGetGun, killAura = false, false, false, false
		local timerOn, timerLabel = false, nil

		-- [QBH v3] Estado de las funciones nuevas. Una sola variable local (run() esta cerca del limite de 200 locales de Lua);
		-- cada sistema vive en su propia sub-tabla y sus funciones se anaden como campos mas abajo.
		--   wall   = Gun Wallbang / Piercer Bullet (SIN PROBAR en partidas reales)
		--   dknife = doble cuchillo (modelo duplicado en la otra mano)    dgun = doble pistola
		local X = {
			wall = {on = false},
			dknife = {on = false, raise = true, anims = true},
			dgun = {on = false, raise = true, anims = true},
			fm = {power = 50, busyUntil = 0}, -- Fling Me: potencia (slider) y hasta cuando el Anti-fling queda en pausa
			-- Shoot Flick: on = detector activo, fovOn/fovRadius/wall = comprobaciones, humanize/level = flick natural y su duracion,
			-- debug = avisos de por que no hubo flick, frozen = borde del FOV quieto, count = botones enlazados, token = escaneo vigente
			fl = {on = false, fovOn = false, fovRadius = 150, wall = false, humanize = false, level = 1, debug = true, frozen = false,
				flicking = false, lastPress = 0, clicks = 0, count = 0, token = 0},
		}

		local esp = ESP.new()
		table.insert(cleanups, function() esp:Destroy() end)

		-- --------------------------------------------------------------------
		-- Prediccion de posicion
		-- Reemplaza al motor "AI" de YARHM (llamaba a una red externa que no existe) por un predictor propio:
		--   1) historial por jugador (Heartbeat)      2) velocidad filtrada (EMA) + aceleracion medida
		--   3) compensacion de latencia               4) saltos / gravedad
		--   5) comprobacion de paredes (raycast)      +) "intencion": hacia donde empuja MoveDirection
		-- Si el predictor esta apagado o aun no tiene datos del objetivo, se usa la formula lineal original.
		-- --------------------------------------------------------------------
		local SP = {
			on = true, mode = "Exact", autocal = false, influence = 0.7,
			window = 0.5, smoothing = 0.7, accelW = 0, intentW = 1,
			latencyW = 1, refPing = 80, jumpW = 1, wallCheck = true, wallMargin = 1.5,
		}
		local SP_DEFAULTS = table.clone(SP)
		local MIN_SAMPLES = 40 -- evaluaciones necesarias para fiarse de lo aprendido
		local TAU = 0.08 -- constante de tiempo con la que un personaje alcanza la velocidad que pide MoveDirection

		-- --------------------------------------------------------------------
		-- [QBH v3] Prediccion de CUCHILLO independiente (KS)
		-- Adaptada de los ajustes de la prediccion de la pistola (SP): historial, aceleracion, intencion, latencia, saltos y
		-- paredes, pero con valores PROPIOS para el cuchillo (vuela a ~100 studs/s y tarda en llegar, la bala es instantanea).
		-- Con "independent" apagado el cuchillo usa los ajustes de la pistola como en la v2.
		-- Lo unico que se comparte con la pistola es el seguimiento del jugador (el historial de posiciones y su suavizado de
		-- velocidad, que es un dato del jugador y no un ajuste) y, en modo Guided, lo aprendido por la auto-calibracion.
		-- Persistencia: MM2/KnifePrediction.json (JSON con version de formato; se valida y se limita a los rangos de los
		-- sliders; nunca contiene codigo ejecutable). Es la fuente de verdad al arrancar: los controles de la interfaz se
		-- sincronizan con este archivo despues de construirse. Va en la carpeta MM2 (la incluyen las copias de seguridad).
		-- --------------------------------------------------------------------
		local KS = {
			format = 1,
			file = Storage.Paths.MM2 .. "/KnifePrediction.json",
			v = {
				independent = true, mode = "Exact", influence = 0.7,
				window = 0.5, accelW = 0, intentW = 1, latencyW = 1, refPing = 80, jumpW = 1,
				wallCheck = true, wallMargin = 1.5, lead = 1,
			},
			ranges = {
				influence = {0, 1}, window = {0.2, 1.5}, accelW = {0, 1.5}, intentW = {0, 1.5}, latencyW = {0, 2},
				refPing = {0, 300}, jumpW = {0, 1.5}, wallMargin = {0, 5}, lead = {0.5, 1.5},
			},
			dirty = false, token = 0, warned = false,
		}
		KS.defaults = table.clone(KS.v)

		-- Devuelve solo los campos validos de `data` (tipo correcto, numeros finitos y dentro de rango).
		function KS.sanitize(data)
			local clean = {}
			if type(data) ~= "table" then return clean end
			for key, def in pairs(KS.defaults) do
				local val, kind = data[key], type(def)
				if kind == "number" then
					if type(val) == "number" and val == val and val ~= math.huge and val ~= -math.huge then
						local r = KS.ranges[key]
						clean[key] = r and math.clamp(val, r[1], r[2]) or val
					end
				elseif kind == "boolean" then
					if type(val) == "boolean" then clean[key] = val end
				elseif kind == "string" then
					if key == "mode" and (val == "Exact" or val == "Guided") then clean[key] = val end
				end
			end
			return clean
		end

		-- Lee MM2/KnifePrediction.json (si existe). Un archivo ilegible o de una version futura se ignora con un aviso.
		function KS.load()
			if not Storage.FileExists(KS.file) then return false end
			local data = Storage.ReadJSON(KS.file, nil)
			if type(data) ~= "table" or type(data.settings) ~= "table" then
				Log.warn("MM2/KnifePrediction.json is not valid (using default knife prediction settings)")
				return false
			end
			if (tonumber(data.format) or 1) > KS.format then
				Log.warn("MM2/KnifePrediction.json was written by a newer QueenBee H (using default knife prediction settings)")
				return false
			end
			for key, val in pairs(KS.sanitize(data.settings)) do KS.v[key] = val end
			return true
		end

		-- Escribe el archivo si hubo cambios. Falla en silencio (un solo aviso): sin almacenamiento el cuchillo sigue funcionando.
		function KS.flush()
			if not KS.dirty then return true end
			KS.dirty = false
			local data = {format = KS.format, kind = "mm2-knife-prediction", version = QBH.Version, settings = table.clone(KS.v)}
			local ok, err = Storage.WriteJSON(KS.file, data)
			if not ok and not KS.warned then
				KS.warned = true
				Log.warn("Could not save MM2/KnifePrediction.json: " .. tostring(err))
			end
			return ok
		end

		-- Guardado diferido: los sliders disparan muchos cambios seguidos y solo se escribe el ultimo.
		function KS.queue()
			KS.dirty = true
			KS.token += 1
			local mine = KS.token
			task.delay(0.6, function()
				if alive and mine == KS.token then KS.flush() end
			end)
		end

		-- Cambia un ajuste (validado). Devuelve true si el valor quedo aplicado.
		function KS.set(key, value)
			if KS.defaults[key] == nil then return false end
			local clean = KS.sanitize({[key] = value})
			if clean[key] == nil then return false end
			if KS.v[key] ~= clean[key] then
				KS.v[key] = clean[key]
				KS.queue()
			end
			return true
		end

		function KS.reset()
			for key, val in pairs(KS.defaults) do KS.v[key] = val end
			KS.queue()
		end

		KS.load()
		do
			local hook = function() KS.flush() end
			table.insert(QBH.FlushHooks, hook)
			table.insert(cleanups, function()
				KS.flush()
				local i = table.find(QBH.FlushHooks, hook)
				if i then table.remove(QBH.FlushHooks, i) end
			end)
		end

		-- Controles de la interfaz que el motor actualiza (se asignan al construir la interfaz)
		local autocalToggle, calStatus, learnStatus, shotStatus, sliderRefs, aimStatus, knifeModeText
		local KP -- (v2) declarado aqui para que la tarea de historial lea KP.on; se rellena mas abajo (opciones del cuchillo)

		-- Aprendizaje (auto-calibracion): window y accel "aprendidos". Se guardan entre sesiones.
		local learnedSaved = QBH.Settings:get("mm2Learned")
		if type(learnedSaved) ~= "table" then learnedSaved = {} end
		local cal = {
			window = tonumber(learnedSaved.window) or SP.window,
			accel = tonumber(learnedSaved.accel) or SP.accelW,
			n = tonumber(learnedSaved.n) or 0,
			bestErr = nil, sliderErr = nil, dirty = false,
		}
		local WINDOWS = {0.2, 0.35, 0.5, 0.75, 1.0}
		local ACCELS = {0, 0.25, 0.5, 0.75, 1.0, 1.25}
		local scores, pending, lastSnap = {}, {}, 0

		local function resetScores()
			scores = {}
			for wi = 1, #WINDOWS do
				for ai = 1, #ACCELS do scores[(wi - 1) * #ACCELS + ai] = {err = 0, n = 0} end
			end
			scores.slider = {err = 0, n = 0}
			cal.bestErr, cal.sliderErr = nil, nil
		end
		resetScores()
		local function isReady() return cal.n >= MIN_SAMPLES end

		-- Historial por jugador -----------------------------------------------------------------------
		local trackers = {}
		QBH.Perf.Add("QBH.MM2.Track", function()
			-- v2: si ninguna funcion que usa prediccion esta activa no se registra nada (antes corria siempre)
			if not (SP.on or SP.autocal or (KP and KP.on)) then
				if next(trackers) ~= nil then table.clear(trackers) end
				return
			end
			local now = os.clock()
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= localplayer then
					local root = rootOf(p)
					if root then
						local tr = trackers[p]
						if not tr then
							tr = {samples = {}, v = Vector3.zero}
							trackers[p] = tr
						end
						local pos = root.Position
						local last = tr.last
						if last then
							local dt = now - last.t
							if dt > 0.5 or (pos - last.pos).Magnitude > 50 then -- hueco largo o teletransporte: reiniciar
								tr.samples, tr.v, last = {}, Vector3.zero, nil
							elseif dt > 0.001 then
								local alpha = 1 - SP.smoothing ^ (dt * 60)
								tr.v = tr.v + ((pos - last.pos) / dt - tr.v) * alpha
							end
						end
						local sample = {t = now, pos = pos, v = tr.v}
						tr.last = sample
						local list = tr.samples
						list[#list + 1] = sample
						while #list > 2 and now - list[1].t > 2 do table.remove(list, 1) end
					else
						trackers[p] = nil
					end
				end
			end
		end, {event = "Heartbeat"})
		table.insert(cleanups, function() QBH.Perf.Remove("QBH.MM2.Track") end)
		connect(Players.PlayerRemoving, function(p) trackers[p] = nil end)

		-- Aceleracion horizontal medida: (v_ahora - v_hace window/2) / tiempo transcurrido
		local function estimateAccel(tr, now, window)
			local ref
			for i = #tr.samples, 1, -1 do
				if tr.samples[i].t <= now - window * 0.5 then ref = tr.samples[i] break end
			end
			if not ref then return Vector3.zero end
			local span = now - ref.t
			if span < 0.05 then return Vector3.zero end
			local a = (tr.v - ref.v) / span
			a = Vector3.new(a.X, 0, a.Z)
			if a.Magnitude > 100 then a = a.Unit * 100 end
			return a
		end

		-- Foto del estado del objetivo (nil si aun no hay datos fiables)
		local function snapshot(player, window)
			local tr = trackers[player]
			local char = player and player.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local root = rootOf(player)
			if not (tr and tr.last and hum and root and #tr.samples >= 4) then return nil end
			local now = os.clock()
			if now - tr.last.t > 0.25 or now - tr.samples[1].t < 0.12 then return nil end
			local v = tr.v
			local md = hum.MoveDirection
			return {
				tr = tr, now = now, root = root, v = v, vh = Vector3.new(v.X, 0, v.Z),
				a = estimateAccel(tr, now, window), air = hum.FloorMaterial == Enum.Material.Air,
				md = Vector3.new(md.X, 0, md.Z), walk = hum.WalkSpeed,
			}
		end

		-- Desplazamiento esperado tras T segundos
		local function displacement(s, a, T, accelW, intentW, jumpW)
			local vh = s.vh
			local t = T
			local acc = a * accelW
			if acc.Magnitude > 0.01 and vh.Magnitude > 0.1 then
				local apar = acc:Dot(vh.Unit)
				if apar < -0.01 then t = math.min(T, vh.Magnitude / -apar) end -- frenando: se detiene, no retrocede
			end
			local d = vh * t + acc * (0.5 * t * t)
			if intentW > 0 and s.walk > 0 then
				d = d + (s.md * s.walk - vh) * (intentW * (T - TAU * (1 - math.exp(-T / TAU))))
			end
			local maxD = math.max(s.walk, 16) * 1.5 * T + 1
			if d.Magnitude > maxD then d = d.Unit * maxD end
			local dy = 0
			if s.air then dy = math.max((s.v.Y * T - 0.5 * workspace.Gravity * T * T) * jumpW, -6) end
			return d + Vector3.new(0, dy, 0)
		end

		-- Horizonte de prediccion: offset/9 s (equivale al avance lineal original a 16 studs/s) +- latencia
		local function horizon(offset)
			local T = offset / 9 + SP.latencyW * (localplayer:GetNetworkPing() - SP.refPing / 1000)
			return math.clamp(T, 0.02, 1)
		end

		-- [QBH v3] check / margin opcionales: la pistola usa SP (como antes) y el cuchillo pasa sus propios valores (KS).
		local function wallClamp(origin, predicted, check, margin)
			if check == nil then check = SP.wallCheck end
			if not check then return predicted end
			if margin == nil then margin = SP.wallMargin end
			local dir = predicted - origin
			local dist = dir.Magnitude
			if dist < 0.1 then return predicted end
			local exclude = {}
			for _, p in ipairs(Players:GetPlayers()) do
				if p.Character then exclude[#exclude + 1] = p.Character end
			end
			local params = RaycastParams.new()
			params.FilterType = Enum.RaycastFilterType.Exclude
			params.FilterDescendantsInstances = exclude
			params.RespectCanCollide = true
			local hit = workspace:Raycast(origin, dir, params)
			if not hit then return predicted end
			return origin + dir.Unit * math.max(0, hit.Distance - margin)
		end

		-- Parametros efectivos. Exact: exactamente los sliders. Guided: los sliders se acercan a lo aprendido
		-- (influencia 0 = sliders, 1 = aprendido); sin datos aprendidos equivale a Exact.
		local function effectiveParams()
			local w, a = SP.window, SP.accelW
			if SP.mode == "Guided" and isReady() then
				w = w + (cal.window - w) * SP.influence
				a = a + (cal.accel - a) * SP.influence
			end
			return w, a
		end

		local function basicPosition(target, offset)
			local char = target and target.Character
			local torso = char and (char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart"))
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not torso or not hum then return nil end
			local pingMs = localplayer:GetNetworkPing() * 1000
			local scaled = offset * (1 + pingMs * (pingMult - 1) * 0.01)
			return torso.Position + (torso.AssemblyLinearVelocity * Vector3.new(0.75, 0.5, 0.75)) * (scaled / 15) + hum.MoveDirection * scaled
		end

		local function smartPosition(target, offset)
			local w, a = effectiveParams()
			local s = snapshot(target, w)
			if not s then return nil end
			local char = target.Character
			local torso = char:FindFirstChild("UpperTorso") or s.root
			local origin = torso.Position
			local d = displacement(s, s.a, horizon(offset), a, SP.intentW, SP.jumpW)
			return wallClamp(origin, origin + d)
		end

		local function predictedPosition(target, offset)
			if SP.on then
				local ok, p = pcall(smartPosition, target, offset)
				if ok and p then return p end
			end
			return basicPosition(target, offset)
		end

		-- Auto-calibracion: backtesting continuo -------------------------------------------------------
		-- Cada 0.1 s se guarda una foto del objetivo en movimiento; T segundos despues se compara cada combinacion
		-- (ventana x peso de aceleracion) con donde esta de verdad. Solo aprende window y accel: el avance
		-- (offset) no es observable desde aqui (depende del retraso real del servidor), asi que sigue siendo manual.
		local function positionAt(tr, t)
			local list = tr.samples
			if #list < 2 or t < list[1].t or t > list[#list].t then return nil end
			for i = #list, 2, -1 do
				local b, a = list[i], list[i - 1]
				if a.t <= t then
					local f = (t - a.t) / math.max(b.t - a.t, 1e-4)
					return a.pos:Lerp(b.pos, f)
				end
			end
			return nil
		end

		local function calibrationTarget()
			local m = findMurderer()
			if m and m ~= localplayer and rootOf(m) then return m end
			return findNearestPlayer()
		end

		local function ewma(entry, err)
			if entry.n == 0 then entry.err = err else entry.err = entry.err + (err - entry.err) * 0.03 end
			entry.n = entry.n + 1
		end

		local function scorePending(now)
			local i = 1
			while i <= #pending do
				local rec = pending[i]
				if now >= rec.due then
					table.remove(pending, i)
					local tr = trackers[rec.player]
					local actual = tr and positionAt(tr, rec.due)
					if actual then
						for wi = 1, #WINDOWS do
							for ai = 1, #ACCELS do
								local p = rec.base + displacement(rec.s, rec.accs[wi], rec.T, ACCELS[ai], SP.intentW, SP.jumpW)
								ewma(scores[(wi - 1) * #ACCELS + ai], (p - actual).Magnitude)
							end
						end
						local p = rec.base + displacement(rec.s, rec.accSlider, rec.T, SP.accelW, SP.intentW, SP.jumpW)
						ewma(scores.slider, (p - actual).Magnitude)
						cal.n = cal.n + 1
						cal.dirty = true
					end
				else
					i = i + 1
				end
			end
			-- mejor candidato -> mover lo aprendido hacia el
			if cal.n >= 5 then
				local bestIdx, bestErr
				for idx = 1, #WINDOWS * #ACCELS do
					local e = scores[idx]
					if e.n >= MIN_SAMPLES and (not bestErr or e.err < bestErr) then bestIdx, bestErr = idx, e.err end
				end
				if bestIdx then
					local wi, ai = math.floor((bestIdx - 1) / #ACCELS) + 1, (bestIdx - 1) % #ACCELS + 1
					cal.window = cal.window + (WINDOWS[wi] - cal.window) * 0.15
					cal.accel = cal.accel + (ACCELS[ai] - cal.accel) * 0.15
					cal.bestErr = bestErr
					cal.sliderErr = scores.slider.n >= MIN_SAMPLES and scores.slider.err or nil
				end
			end
		end

		local function calibrateStep()
			local now = os.clock()
			scorePending(now)
			if now - lastSnap < 0.1 or #pending >= 20 then return end
			local target = calibrationTarget()
			if not target then return end
			local s = snapshot(target, SP.window)
			if not s or s.vh.Magnitude < 3 then return end
			lastSnap = now
			local T = horizon(shootOffset)
			local accs = {}
			for wi, w in ipairs(WINDOWS) do accs[wi] = estimateAccel(s.tr, now, w) end
			pending[#pending + 1] = {
				player = target, s = s, T = T, due = now + T, accs = accs, accSlider = s.a,
				base = (target.Character:FindFirstChild("UpperTorso") or s.root).Position,
			}
		end

		local function saveLearned()
			if not cal.dirty then return end
			cal.dirty = false
			QBH.Settings:set("mm2Learned", {window = cal.window, accel = cal.accel, n = math.min(cal.n, 100000)})
		end
		table.insert(cleanups, saveLearned)

		-- Estadisticas de disparos (solo informativas): un disparo cuenta como baja si el objetivo muere o desaparece en 1.2 s
		local shots = {total = 0, kills = 0, open = {}}
		local function logShot(target)
			if not target then return end
			shots.total = shots.total + 1
			shots.open[#shots.open + 1] = {player = target, t = os.clock()}
		end
		local function resolveShots(now)
			for i = #shots.open, 1, -1 do
				local rec = shots.open[i]
				local hum = rec.player.Character and rec.player.Character:FindFirstChildOfClass("Humanoid")
				local dead = (not hum) or hum.Health <= 0 or rec.player.Parent == nil
				if dead then
					shots.kills = shots.kills + 1
					table.remove(shots.open, i)
				elseif now - rec.t > 1.2 then
					table.remove(shots.open, i)
				end
			end
		end

		-- [QBH v3] Los estados se arman con textos por ID (se actualizan al cambiar el idioma en el siguiente refresco de 0.5 s)
		local function refreshStatus()
			if calStatus then
				local text, kind
				if not SP.autocal then text, kind = T("MM2.Status.Off"), "info"
				elseif isReady() then text, kind = T("MM2.Status.Ready", nil, cal.n), "ok"
				else text, kind = T("MM2.Status.Learning", nil, cal.n, MIN_SAMPLES), "warn" end
				calStatus:SetValue(text, kind)
			end
			if learnStatus then
				if cal.n == 0 then
					learnStatus:SetValue(T("MM2.Status.NoData"), "info")
				else
					local text = T("MM2.Status.Learned", nil, cal.window, cal.accel)
					if cal.bestErr and cal.sliderErr then
						text = text .. T("MM2.Status.LearnedErr", nil, cal.bestErr, cal.sliderErr)
					end
					learnStatus:SetValue(text, isReady() and "ok" or "info")
				end
			end
			if shotStatus then
				shotStatus:SetValue(T("MM2.Status.Shots", nil, shots.kills, shots.total), "info")
			end
			if aimStatus and knifeModeText then
				local text, kind = knifeModeText()
				aimStatus:SetValue(text, kind)
			end
		end

		do
			local fails, statusAt, saveAt = 0, 0, os.clock()
			task.spawn(function()
				while alive do
					task.wait(0.1)
					local now = os.clock()
					if SP.autocal then
						local ok, err = pcall(calibrateStep)
						if ok then
							fails = 0
						else
							fails = fails + 1
							warn("[QBH] MM2 calibration:", err)
							if fails >= 3 then
								SP.autocal = false
								if autocalToggle then autocalToggle:SetValue(false) end
								say(T("MM2.Say.AutocalOff"), RED, "x")
							end
						end
					end
					pcall(resolveShots, now)
					if now - statusAt >= 0.5 and QBH.Perf.UiActive then statusAt = now pcall(refreshStatus) end
					if now - saveAt >= 10 then saveAt = now pcall(saveLearned) end
				end
			end)
		end
		-- --------------------------------------------------------------------
		-- Opciones de Gun / Knife: wall check, jugadores como obstaculo, FOV "closest to aim", prediccion del cuchillo
		-- --------------------------------------------------------------------
		local UIS = game:GetService("UserInputService")
		local TweenService = game:GetService("TweenService")

		-- [QBH v3] Textos por ID de esta parte (modo de apuntado, etiquetas del ESP y avisos de la partida)
		QBH.I18n.Add("en", {
			["MM2.Aim.Nearest"] = "Nearest overall",
			["MM2.Aim.Shift"] = "Shift lock: closest to aim",
			["MM2.Aim.Free"] = "Free: nearest in FOV",
			["MM2.ESP.Murderer"] = "Murderer",
			["MM2.ESP.Gun"] = "Dropped gun!",
			["MM2.ESP.Trap"] = "Trap",
			["MM2.Say.MapLoaded"] = "Map has loaded, waiting for roles...",
			["MM2.Say.ESPReloaded"] = "Player ESP reloaded.",
			["MM2.Say.GameEnded"] = "Game ended, removing Player ESPs.",
			["MM2.Say.GunGrabbed"] = "Gun grabbed.",
			["MM2.Say.GunDropped"] = "Gun has been dropped! Find a yellow highlight.",
			["MM2.Say.GunTaken"] = "Someone has taken the dropped gun.",
			["MM2.Say.Hero"] = "The hero is %s.",
			["MM2.Say.TrapPlaced"] = "Murderer has placed a trap!",
		})
		QBH.I18n.Add("es", {
			["MM2.Aim.Nearest"] = "Más cercano en general",
			["MM2.Aim.Shift"] = "Shift lock: más cercano a la mira",
			["MM2.Aim.Free"] = "Libre: más cercano en el FOV",
			["MM2.ESP.Murderer"] = "Asesino",
			["MM2.ESP.Gun"] = "¡Arma caída!",
			["MM2.ESP.Trap"] = "Trampa",
			["MM2.Say.MapLoaded"] = "El mapa cargó, esperando los roles...",
			["MM2.Say.ESPReloaded"] = "ESP de jugadores recargado.",
			["MM2.Say.GameEnded"] = "La partida terminó, quitando los ESP de jugadores.",
			["MM2.Say.GunGrabbed"] = "Arma recogida.",
			["MM2.Say.GunDropped"] = "¡Se cayó el arma! Busca el resaltado amarillo.",
			["MM2.Say.GunTaken"] = "Alguien recogió el arma caída.",
			["MM2.Say.Hero"] = "El héroe es %s.",
			["MM2.Say.TrapPlaced"] = "¡El asesino puso una trampa!",
		})

		-- GO = opciones de la pistola | KP = opciones del cuchillo
		local GO = {quick = false, holster = 40, wall = false, players = false}
		KP = {
			on = true, speed = 100, boostOn = false, boost = 25, straight = true,
			wall = false, players = false, aim = false, fov = 150, show = false, frozen = false,
		}

		local function headPosition()
			local char = localplayer.Character
			local head = char and char:FindFirstChild("Head")
			return head and head.Position
		end

		-- ¿Hay algo entre `from` y `to`? Devuelve (bloqueado, "wall" | "player").
		-- wallOn: cuentan las paredes. playersOn: tambien cuentan los demas jugadores (el objetivo y tu personaje nunca bloquean).
		-- Sin playersOn el rayo ignora a todos los personajes, asi un jugador no tapa una pared que haya detras.
		local function lineBlocked(from, to, targetChar, wallOn, playersOn)
			if not (wallOn or playersOn) then return false end
			local dir = to - from
			if dir.Magnitude < 0.5 then return false end
			local mine = localplayer.Character
			local exclude = {}
			if mine then exclude[#exclude + 1] = mine end
			if targetChar then exclude[#exclude + 1] = targetChar end
			if not playersOn then
				for _, p in ipairs(Players:GetPlayers()) do
					local c = p.Character
					if c and c ~= mine and c ~= targetChar then exclude[#exclude + 1] = c end
				end
			end
			local params = RaycastParams.new()
			params.FilterType = Enum.RaycastFilterType.Exclude
			params.FilterDescendantsInstances = exclude
			params.RespectCanCollide = true
			local hit = workspace:Raycast(from, dir, params)
			if not hit then return false end
			local model = hit.Instance:FindFirstAncestorOfClass("Model")
			if model and model:FindFirstChildOfClass("Humanoid") then return playersOn, "player" end
			return wallOn, "wall"
		end

		-- Shift lock: raton bloqueado al centro (PC) o rotacion relativa a la camara (boton de shift lock en movil).
		-- En primera persona el raton tambien se bloquea, por eso se exige que la camara este separada de la cabeza.
		local function isShiftlock()
			local cam = workspace.CurrentCamera
			local char = localplayer.Character
			local head = char and char:FindFirstChild("Head")
			if not (cam and head) then return false end
			local locked = UIS.MouseBehavior == Enum.MouseBehavior.LockCenter
			if not locked then
				local ok, rot = pcall(function() return UserSettings():GetService("UserGameSettings").RotationType end)
				locked = ok and rot == Enum.RotationType.CameraRelative
			end
			if not locked then return false end
			return (cam.CFrame.Position - head.Position).Magnitude > 1.2
		end

		-- Objetivo del cuchillo.
		--  "closest to aim" apagado: el jugador mas cercano (comportamiento original).
		--  Encendido: solo jugadores vivos dentro del FOV (circulo centrado en la pantalla). Con shift lock se elige el mas
		--  cercano a la mira (distancia en pantalla); sin shift lock, el mas cercano a ti dentro del FOV.
		-- requireFov = true fuerza el modo FOV (lo usa el circulo de vista previa).
		local function pickKnifeTarget(requireFov)
			if not (KP.aim or requireFov) then return findNearestPlayer() end
			local cam = workspace.CurrentCamera
			local mine = rootOf(localplayer)
			if not (cam and mine) then return nil end
			local center = cam.ViewportSize / 2
			local shift = isShiftlock()
			local origin = headPosition() or mine.Position
			local best, bestScore
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= localplayer then
					local root = rootOf(p)
					local hum = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
					if root and hum and hum.Health > 0 then
						local v = cam:WorldToViewportPoint(root.Position)
						if v.Z > 0 then
							local screenDist = (Vector2.new(v.X, v.Y) - center).Magnitude
							if screenDist <= KP.fov then
								local score = shift and screenDist or (root.Position - mine.Position).Magnitude
								if (not bestScore or score < bestScore)
									and not lineBlocked(origin, root.Position, p.Character, KP.wall, KP.players) then
									best, bestScore = p, score
								end
							end
						end
					end
				end
			end
			return best
		end

		-- 1.0 si el objetivo corre en linea recta; baja hacia 0 si cambio de rumbo en los ultimos 0.4 s
		local function straightness(s)
			local list = s.tr.samples
			local ref
			for i = #list, 1, -1 do
				if list[i].t <= s.now - 0.4 then ref = list[i] break end
			end
			if not ref then return 1 end
			local v0 = Vector3.new(ref.v.X, 0, ref.v.Z)
			if v0.Magnitude < 3 or s.vh.Magnitude < 3 then return 1 end
			return math.max(v0.Unit:Dot(s.vh.Unit), 0)
		end

		-- [QBH v3] Parametros efectivos de la prediccion del CUCHILLO.
		--   independent = true : sus propios ajustes (KS.v). En modo Guided se acercan a lo aprendido por la auto-calibracion
		--                        (influence 0 = sliders, 1 = aprendido); sin datos aprendidos equivale a Exact.
		--   independent = false: los ajustes de la pistola (SP), exactamente como en la v2.
		-- "lead" escala el avance calculado (1 = sin cambios).
		function KS.params()
			local v = KS.v
			if not v.independent then
				local w, a = effectiveParams()
				return {window = w, accel = a, intent = SP.intentW, latency = SP.latencyW, refPing = SP.refPing, jump = SP.jumpW,
					wall = SP.wallCheck, margin = SP.wallMargin, lead = 1}
			end
			local w, a = v.window, v.accelW
			if v.mode == "Guided" and isReady() then
				w = w + (cal.window - w) * v.influence
				a = a + (cal.accel - a) * v.influence
			end
			return {window = w, accel = a, intent = v.intentW, latency = v.latencyW, refPing = v.refPing, jump = v.jumpW,
				wall = v.wallCheck, margin = v.wallMargin, lead = v.lead}
		end

		-- Punto de apuntado del cuchillo. A diferencia de la pistola (instantanea) el proyectil tarda distancia/velocidad en llegar
		-- (~100 studs/s: unas 6 veces mas rapido que caminar a 16), asi que el tiempo de vuelo depende de la distancia al punto
		-- donde estara el objetivo; se resuelve iterando. Devuelve el punto y el tiempo de vuelo; nil si no hay datos.
		-- [QBH v3] Usa KS.params(): con "independent" encendido el cuchillo tiene sus propios ajustes de prediccion.
		local function knifeAim(target, from)
			local fallback = function() return predictedPosition(target, shootOffset + 1) end
			if not KP.on then return fallback() end
			local P = KS.params()
			local s = snapshot(target, P.window)
			if not s then return fallback() end
			local torso = target.Character:FindFirstChild("UpperTorso") or s.root
			local origin = torso.Position
			local speed = math.max(KP.speed, 20)
			local latency = math.clamp(P.latency * (localplayer:GetNetworkPing() - P.refPing / 1000), -0.1, 0.5)
			local k = P.lead
			if KP.boostOn then k = k * (1 + KP.boost / 100) end
			if KP.straight then k = k * (0.6 + 0.4 * straightness(s)) end
			local d, T = Vector3.zero, 0
			for _ = 1, 3 do
				T = math.clamp((origin + d - from).Magnitude / speed + latency, 0.02, 1.5)
				d = displacement(s, s.a, T, P.accel, P.intent, P.jump)
				d = Vector3.new(d.X * k, d.Y, d.Z * k)
			end
			return wallClamp(origin, origin + d, P.wall, P.margin), T
		end

		-- Circulo del FOV (borde dorado animado; el relleno y el punto pasan a verde cuando hay un objetivo valido) -----
		local COLOR_IDLE, COLOR_HIT = Color3.fromRGB(212, 175, 55), Color3.fromRGB(60, 255, 120)
		local GOLD = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 78, 18)),
			ColorSequenceKeypoint.new(0.18, Color3.fromRGB(184, 134, 11)),
			ColorSequenceKeypoint.new(0.34, Color3.fromRGB(232, 190, 70)),
			ColorSequenceKeypoint.new(0.46, Color3.fromRGB(255, 243, 176)),
			ColorSequenceKeypoint.new(0.52, Color3.fromRGB(255, 252, 225)),
			ColorSequenceKeypoint.new(0.60, Color3.fromRGB(226, 178, 56)),
			ColorSequenceKeypoint.new(0.78, Color3.fromRGB(150, 105, 20)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 78, 18)),
		})
		local fov = {nextPick = 0}

		-- [QBH v3] El borde animado se detiene con "Freeze FOV border" o con el modo de rendimiento (QBH.Perf.ReducedEffects).
		local function applyFovAnimation()
			local paused = KP.frozen or QBH.Perf.ReducedEffects == true
			fov.paused = paused
			for _, tw in ipairs({fov.tween, fov.tween2}) do
				if tw then pcall(function() if paused then tw:Pause() else tw:Play() end end) end
			end
		end

		local function destroyFov()
			for _, tw in ipairs({fov.tween, fov.tween2}) do
				if tw then pcall(function() tw:Cancel() end) end
			end
			if fov.gui then pcall(function() fov.gui:Destroy() end) end
			fov.gui, fov.circle, fov.marker, fov.tween, fov.tween2, fov.target = nil, nil, nil, nil, nil, nil
			QBH.Perf.Suspend("QBH.MM2.FOV")
		end
		table.insert(cleanups, destroyFov)

		local function createFov()
			destroyFov()
			local gui = Instance.new("ScreenGui")
			gui.Name = "QBH_FOV"
			gui.ResetOnSpawn = false
			gui.IgnoreGuiInset = true -- mismo espacio que WorldToViewportPoint
			gui.DisplayOrder = 999
			gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			pcall(function() gui.ScreenInsets = Enum.ScreenInsets.None end)

			local circle = Instance.new("Frame")
			circle.Name = "Zone"
			circle.AnchorPoint = Vector2.new(0.5, 0.5)
			circle.Position = UDim2.fromScale(0.5, 0.5)
			circle.Size = UDim2.fromOffset(KP.fov * 2, KP.fov * 2)
			circle.BackgroundColor3 = COLOR_IDLE
			circle.BackgroundTransparency = 0.95
			circle.BorderSizePixel = 0
			circle.Parent = gui
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(1, 0)
			corner.Parent = circle

			local ring = Instance.new("UIStroke")
			ring.Thickness = 3
			ring.Color = Color3.new(1, 1, 1)
			ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			ring.Parent = circle
			local gradient = Instance.new("UIGradient")
			gradient.Color = GOLD
			gradient.Parent = ring
			fov.tween = TweenService:Create(gradient, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})

			local inner = Instance.new("Frame")
			inner.AnchorPoint = Vector2.new(0.5, 0.5)
			inner.Position = UDim2.fromScale(0.5, 0.5)
			inner.Size = UDim2.new(1, -16, 1, -16)
			inner.BackgroundTransparency = 1
			inner.BorderSizePixel = 0
			inner.Parent = circle
			local innerCorner = Instance.new("UICorner")
			innerCorner.CornerRadius = UDim.new(1, 0)
			innerCorner.Parent = inner
			local innerStroke = Instance.new("UIStroke")
			innerStroke.Thickness = 1.5
			innerStroke.Color = Color3.new(1, 1, 1)
			innerStroke.Transparency = 0.15
			innerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			innerStroke.Parent = inner
			local innerGradient = Instance.new("UIGradient")
			innerGradient.Color = GOLD
			innerGradient.Rotation = 360
			innerGradient.Parent = innerStroke
			fov.tween2 = TweenService:Create(innerGradient, TweenInfo.new(4.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 0})

			local marker = Instance.new("Frame")
			marker.AnchorPoint = Vector2.new(0.5, 0.5)
			marker.Size = UDim2.fromOffset(12, 12)
			marker.BackgroundColor3 = COLOR_IDLE
			marker.BorderSizePixel = 0
			marker.Visible = false
			marker.Parent = gui
			local markerCorner = Instance.new("UICorner")
			markerCorner.CornerRadius = UDim.new(1, 0)
			markerCorner.Parent = marker

			local ok = pcall(function() gui.Parent = Root.Parent end)
			if not ok or not gui.Parent then gui.Parent = game:GetService("CoreGui") end
			fov.gui, fov.circle, fov.marker = gui, circle, marker
			QBH.Perf.Resume("QBH.MM2.FOV")
			applyFovAnimation()
		end

		local function setFovSize(value)
			KP.fov = value
			if fov.circle then fov.circle.Size = UDim2.fromOffset(value * 2, value * 2) end
		end

		-- ============================================================================
		-- [QBH v2] PARTE 10b (continuacion del modulo MM2): circulo FOV, ESP, grab gun / Gun aura, Disable coins, Anti-fling,
		-- acciones de combate, fling, bucles de fondo y la interfaz (hasta "Reset smart settings"). Original 7285-8123.
		-- v2: FOV, Gun aura y el Heartbeat del Anti-fling pasan a tareas de Perf (se crean al activar y se quitan al apagar).
		-- ============================================================================

		-- v2: tarea de Perf (RenderStepped) que solo corre mientras existe el circulo (createFov la reanuda, destroyFov la pausa)
		QBH.Perf.Add("QBH.MM2.FOV", function()
			if not fov.gui then QBH.Perf.Suspend("QBH.MM2.FOV") return end
			local now = os.clock()
			if now >= fov.nextPick then
				fov.nextPick = now + 0.1 -- el calculo (con raycasts) corre a 10 Hz; el punto se mueve cada frame
				local ok, picked = pcall(pickKnifeTarget, true)
				fov.target = ok and picked or nil
				-- [QBH v3] el modo de rendimiento puede cambiar con el circulo ya creado: se revisa a 10 Hz
				if fov.paused ~= (KP.frozen or QBH.Perf.ReducedEffects == true) then applyFovAnimation() end
			end
			local root = rootOf(fov.target)
			local cam = workspace.CurrentCamera
			if root and cam then
				local v = cam:WorldToViewportPoint(root.Position)
				if v.Z > 0 then
					fov.marker.Position = UDim2.fromOffset(v.X, v.Y)
					fov.marker.BackgroundColor3 = COLOR_HIT
					fov.marker.Visible = true
					fov.circle.BackgroundColor3 = COLOR_HIT
					return
				end
			end
			fov.marker.Visible = false
			fov.circle.BackgroundColor3 = COLOR_IDLE
		end, {event = "RenderStepped", suspended = true})
		table.insert(cleanups, function() QBH.Perf.Remove("QBH.MM2.FOV") end)

		knifeModeText = function()
			if not KP.aim then return T("MM2.Aim.Nearest"), "info" end
			if isShiftlock() then return T("MM2.Aim.Shift"), "ok" end
			return T("MM2.Aim.Free"), "warn"
		end

		-- --------------------------------------------------------------------
		-- ESP de jugadores / arma caida / trampas
		-- --------------------------------------------------------------------
		local function reloadESP()
			if not playerESP then return end
			esp:RemoveGroup("players")
			local murderer, sheriff = findMurderer(), findSheriff()
			for _, p in ipairs(Players:GetPlayers()) do
				local char = p.Character
				if char and not (p == localplayer and hideMyESP) then
					if p == murderer then
						esp:Add(char, {Group = "players", Color = Color3.new(1, 0, 0.0156863), Label = T("MM2.ESP.Murderer"), Arrow = true, ArrowSize = 40})
					elseif p == sheriff then
						esp:Add(char, {Group = "players", Color = Color3.new(0, 0.6, 1)})
					else
						esp:Add(char, {Group = "players", Color = Color3.new(0, 1, 0.0313725)})
					end
				end
			end
		end

		local reloadQueued = false
		local function queueReload()
			if reloadQueued then return end
			reloadQueued = true
			task.delay(0.3, function()
				reloadQueued = false
				if alive then reloadESP() end
			end)
		end
		QBH.MM2 = {QueueReload = queueReload}
		table.insert(cleanups, function() QBH.MM2 = nil end)

		local function watchPlayer(p)
			connect(p.CharacterAdded, function() task.delay(1, queueReload) end)
		end
		for _, p in ipairs(Players:GetPlayers()) do watchPlayer(p) end
		connect(Players.PlayerAdded, watchPlayer)

		local function addGunESP(drop)
			esp:Add(drop, {Group = "gun", Color = Color3.new(0.952941, 1, 0.0745098), Label = T("MM2.ESP.Gun"), Arrow = true, ArrowSize = 40})
		end
		local function addTrapESP(trap)
			esp:Add(trap, {Group = "trap", Color = Color3.new(1, 0, 0.0156863), Label = T("MM2.ESP.Trap")})
		end
		local function isTrap(o)
			return o.Name == "Trap" and o:IsA("BasePart") and (o.Parent:IsA("Folder") or o.Parent:IsA("Model"))
		end

		-- Recoge el arma caida y vuelve a donde estabas (espera maximo 3 s a que entre al Backpack)
		local function grabGun(drop)
			local char = localplayer.Character
			local backpack = localplayer:FindFirstChildOfClass("Backpack")
			if not char or not backpack or not drop.Parent then return false end
			local previous = char:GetPivot()
			local got = false
			local c = backpack.ChildAdded:Connect(function() got = true end)
			char:PivotTo(drop:GetPivot())
			local started = tick()
			repeat task.wait() until got or tick() - started > 3
			c:Disconnect()
			char:PivotTo(previous)
			return got
		end

		-- --------------------------------------------------------------------
		-- Grab gun por toque (sistema de NTP, optimizado) + Gun aura
		-- Sin escaneos del workspace: el arma caida se detecta por eventos (DescendantAdded / DescendantRemoving).
		-- --------------------------------------------------------------------
		local fireTouch = type(firetouchinterest) == "function" and firetouchinterest or nil
		local gunDrop = nil -- arma caida actual (nil si no hay ninguna)
		local gunAura, gunAuraRadius = false, 20
		local auraConn, auraNext, grabbing = nil, 0, false

		do -- arma que ya estuviera en el suelo al cargar el modulo (una sola busqueda)
			local existing = workspace:FindFirstChild("GunDrop", true)
			if existing and existing:IsA("BasePart") then gunDrop = existing end
		end

		local function hasGunNow() return hasTool(localplayer, "Gun") end

		local function touchDrop(drop)
			local root = rootOf(localplayer)
			if not (fireTouch and root and drop and drop.Parent) then return false end
			pcall(fireTouch, root, drop, 0)
			pcall(fireTouch, root, drop, 1)
			return true
		end

		-- Toca el GunDrop hasta tener el arma, hasta que desaparezca o hasta agotar el tiempo
		local function grabGunTouch(drop, maxTime)
			if grabbing then return hasGunNow() end
			grabbing = true
			local deadline = os.clock() + (maxTime or 2)
			while alive and drop.Parent and not hasGunNow() and os.clock() < deadline do
				if not touchDrop(drop) then break end
				task.wait(0.1)
			end
			grabbing = false
			return hasGunNow()
		end

		-- Punto de entrada: toque si el ejecutor tiene firetouchinterest; si no, el metodo antiguo por teletransporte
		local function grabDroppedGun(drop)
			drop = drop or gunDrop
			if not (drop and drop.Parent) then return false end
			if hasGunNow() then return true end
			if not fireTouch then return grabGun(drop) end
			return grabGunTouch(drop, 2)
		end

		-- Gun aura: la tarea de Perf solo existe mientras el aura esta activa Y hay un arma en el suelo (coste cero el resto del tiempo)
		local function stopAura()
			if auraConn then QBH.Perf.Remove("QBH.MM2.Aura") auraConn = nil end
		end

		local function startAura()
			if (auraConn and not auraConn.dead) or not (gunAura and gunDrop) then return end
			auraConn = QBH.Perf.Add("QBH.MM2.Aura", function()
				local drop = gunDrop
				if not (gunAura and drop and drop.Parent) then stopAura() return end
				local now = os.clock()
				if now < auraNext or grabbing then return end
				local root = rootOf(localplayer)
				if not root or hasGunNow() then return end
				if (root.Position - drop.Position).Magnitude <= gunAuraRadius then
					auraNext = now + 0.1
					touchDrop(drop)
				end
			end, {event = "Heartbeat", interval = 0.05})
		end
		table.insert(cleanups, stopAura)

		-- --------------------------------------------------------------------
		-- Disable coins (referencia: AFP): elimina las monedas en TU cliente para reducir la carga.
		-- [QBH v3.2] Reescrito. Antes solo vaciaba el CoinContainer del mapa y no quitaba las monedas que el cliente crea fuera de el.
		--   1) Al activarlo recorre el workspace una vez (por tandas, sin congelar el juego) y borra toda moneda: cualquier objeto
		--      cuyo nombre empiece por "coin" (Coin, Coin_Server, CoinVisual...) o que cuelgue directamente de un CoinContainer.
		--   2) Mientras esta activo, un unico DescendantAdded borra las nuevas en cuanto aparecen (cada ronda y cada mapa).
		--   3) Antes de destruir una moneda la oculta (Transparency 1, sin colision ni toque) por si el borrado fallara.
		--   4) Avisa cuantas monedas borro (si son 0 te lo dice: asi sabes si las monedas viven en otro sitio).
		-- Solo afecta a lo que ve tu cliente. Al apagarlo no vuelven las monedas ya borradas hasta la proxima ronda.
		-- --------------------------------------------------------------------
		local coinsOff = false
		local CN = {conn = nil, removed = 0, token = 0}

		local function ownedByPlayer(o) -- una pieza de un personaje (accesorio llamado "Coin...") no es una moneda del mapa
			local a = o.Parent
			while a and a ~= workspace do
				if Players:GetPlayerFromCharacter(a) then return true end
				a = a.Parent
			end
			return false
		end

		local function isCoin(o)
			if o.Name == "CoinContainer" then return false end
			local parent = o.Parent
			if parent and parent.Name == "CoinContainer" then return true end
			if not (o:IsA("BasePart") or o:IsA("Model")) then return false end
			return string.lower(string.sub(o.Name, 1, 4)) == "coin"
		end

		local function killCoin(o)
			if o:IsA("BasePart") then
				pcall(function() o.Transparency, o.CanTouch, o.CanCollide, o.CanQuery = 1, false, false, false end)
			end
			pcall(o.Destroy, o)
			CN.removed += 1
		end

		local function setCoinsOff(state)
			coinsOff = state
			CN.token += 1
			if CN.conn then CN.conn:Disconnect() CN.conn = nil end
			if not state then return end
			CN.removed = 0
			local token = CN.token
			CN.conn = workspace.DescendantAdded:Connect(function(o)
				if isCoin(o) and not ownedByPlayer(o) then killCoin(o) end
			end)
			task.spawn(function() -- barrido unico de lo que ya existe, por tandas
				local list = workspace:GetDescendants()
				for i = 1, #list do
					if not alive or CN.token ~= token then return end
					local o = list[i]
					if o.Parent and isCoin(o) and not ownedByPlayer(o) then killCoin(o) end
					if i % 2500 == 0 then task.wait() end
				end
				if alive and coinsOff and CN.token == token then
					say(CN.removed > 0 and T("MM2.Say.CoinsCleared", nil, CN.removed) or T("MM2.Say.CoinsNone"))
				end
			end)
		end
		table.insert(cleanups, function() setCoinsOff(false) end)

		-- --------------------------------------------------------------------
		-- Anti-fling (defensivo, solo afecta a tu propio cliente):
		--  1) Stepped: quita la colision de las piezas de los demas jugadores para que no puedan empujarte fisicamente.
		--  2) Heartbeat: si tu personaje sale con velocidad imposible (empujon / giro enorme), anula la velocidad y te devuelve
		--     a la ultima posicion segura (la de hace ~0.25 s).
		-- Se pausa solo mientras tu propio Fling Me esta activo (X.fm.busyUntil), para no estorbarlo.
		-- Es una defensa de mejor esfuerzo: no puede garantizar proteccion contra todas las variantes.
		-- v2: el Heartbeat es la tarea de Perf "QBH.MM2.AntiFling"; Stepped sigue siendo una conexion directa (Perf no ofrece Stepped).
		-- --------------------------------------------------------------------
		local AF = {maxSpeed = 100, maxUp = 100, maxSpin = 50}
		local antiFling = false
		local afSteppedConn, afBeatConn
		local afParts, afChanged = {}, {} -- afParts[Player] = {piezas}; afChanged[pieza] = true (colision que quitamos)
		local afSafe, afPrev, afSafeAt, afRoot, afRefreshAt = nil, nil, 0, nil, 0

		local function flingBusy()
			return os.clock() < X.fm.busyUntil
		end

		local function afRestoreCollisions()
			for part in pairs(afChanged) do
				if part.Parent then part.CanCollide = true end
			end
			table.clear(afChanged)
		end

		local function afRefresh()
			for part in pairs(afChanged) do
				if not part.Parent then afChanged[part] = nil end
			end
			table.clear(afParts)
			for _, p in ipairs(Players:GetPlayers()) do
				local char = p ~= localplayer and p.Character
				if char then
					local list = {}
					for _, part in ipairs(char:GetChildren()) do
						if part:IsA("BasePart") then list[#list + 1] = part end
					end
					afParts[p] = list
				end
			end
		end

		local function afStepped()
			if flingBusy() then
				if next(afChanged) then afRestoreCollisions() end
				return
			end
			for _, list in pairs(afParts) do
				for i = 1, #list do
					local part = list[i]
					if part.CanCollide then
						part.CanCollide = false
						afChanged[part] = true
					end
				end
			end
		end

		local function afBeat()
			local now = os.clock()
			if now >= afRefreshAt then
				afRefreshAt = now + 0.5
				afRefresh()
			end
			local char = localplayer.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if not root then afRoot = nil return end
			if root ~= afRoot then afRoot, afSafe, afPrev = root, nil, nil end
			if flingBusy() then afSafe, afPrev = nil, nil return end
			local v = root.AssemblyLinearVelocity
			local horizontal = math.sqrt(v.X * v.X + v.Z * v.Z)
			if horizontal > AF.maxSpeed or v.Y > AF.maxUp or root.AssemblyAngularVelocity.Magnitude > AF.maxSpin then
				root.AssemblyLinearVelocity = Vector3.zero
				root.AssemblyAngularVelocity = Vector3.zero
				local back = afPrev or afSafe
				if back then root.CFrame = back end
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then
					hum.PlatformStand = false
					hum:ChangeState(Enum.HumanoidStateType.GettingUp)
				end
			elseif now - afSafeAt >= 0.25 then
				afSafeAt, afPrev, afSafe = now, afSafe, root.CFrame
			end
		end

		local function setAntiFling(state)
			antiFling = state
			if afSteppedConn then afSteppedConn:Disconnect() afSteppedConn = nil end
			if afBeatConn then QBH.Perf.Remove("QBH.MM2.AntiFling") afBeatConn = nil end
			if state then
				afRefreshAt = 0
				afSteppedConn = RunService.Stepped:Connect(afStepped)
				afBeatConn = QBH.Perf.Add("QBH.MM2.AntiFling", afBeat, {event = "Heartbeat"})
			else
				afRestoreCollisions()
				table.clear(afParts)
			end
		end
		table.insert(cleanups, function() setAntiFling(false) end)

		connect(workspace.ChildAdded, function(ch)
			if playerESP and isMap(ch) then
				say(T("MM2.Say.MapLoaded"))
				local started = tick()
				repeat task.wait(1) until not alive or findMurderer() or tick() - started > 60
				if alive then
					reloadESP()
					say(T("MM2.Say.ESPReloaded"))
				end
			end
		end)

		connect(workspace.ChildRemoved, function(ch)
			if playerESP and isMap(ch) then
				say(T("MM2.Say.GameEnded"))
				playerData = {}
				esp:Clear()
			end
		end)

		connect(workspace.DescendantAdded, function(ch)
			local name = ch.Name
			if name == "GunDrop" then
				if ch:IsA("BasePart") then
					gunDrop = ch
					startAura()
					if autoGetGun then
						task.spawn(function()
							if grabDroppedGun(ch) then say(T("MM2.Say.GunGrabbed")) end
						end)
					end
				end
				if gunESP then
					addGunESP(ch)
					say(T("MM2.Say.GunDropped"))
				end
			elseif trapESP and isTrap(ch) then
				ch.Transparency = 0
				addTrapESP(ch)
				say(T("MM2.Say.TrapPlaced"))
			end
		end)

		connect(workspace.DescendantRemoving, function(ch)
			local name = ch.Name
			if name == "GunDrop" then
				if ch == gunDrop then
					gunDrop = nil
					stopAura()
				end
				if gunESP then
					esp:RemoveGroup("gun")
					say(T("MM2.Say.GunTaken"))
					task.spawn(function()
						task.wait(1)
						local hero = findSheriff()
						if hero then say(T("MM2.Say.Hero", nil, hero.DisplayName)) end
						queueReload()
					end)
				end
			end
		end)
		-- --------------------------------------------------------------------
		-- Acciones de combate
		-- --------------------------------------------------------------------
		-- [QBH v3] Textos por ID de las acciones de combate, fling y funciones nuevas
		QBH.I18n.Add("en", {
			["MM2.Say.NotSheriff"] = "You're not sheriff/hero.",
			["MM2.Say.NoTarget"] = "No murderer (or sheriff) to shoot.",
			["MM2.Say.NoRoot"] = "Could not find the murderer's HumanoidRootPart.",
			["MM2.Say.CharNotReady"] = "Your character is not ready.",
			["MM2.Say.NoPredictMurderer"] = "Could not predict the murderer's position.",
			["MM2.Say.ShotPlayer"] = "Shot cancelled: another player is in the way.",
			["MM2.Say.ShotWall"] = "Shot cancelled: the target is behind a wall.",
			["MM2.Say.NoGun"] = "You don't have the gun..?",
			["MM2.Say.NoShootRemote"] = "The gun has no Shoot remote (the game may have changed).",
			["MM2.Say.Throwing"] = "Already throwing the knife...",
			["MM2.Say.NotMurderer"] = "You're not murderer.",
			["MM2.Say.NoFovPlayer"] = "No player inside the aim FOV.",
			["MM2.Say.NoPlayer"] = "Can't find a player!?",
			["MM2.Say.NoPredictPlayer"] = "Could not predict the player's position.",
			["MM2.Say.ThrowPlayer"] = "Throw cancelled: another player is in the way.",
			["MM2.Say.ThrowWall"] = "Throw cancelled: the target is behind a wall.",
			["MM2.Say.NoKnife"] = "You don't have the knife..?",
			["MM2.Say.NoKnifeRemote"] = "The knife has no KnifeThrown remote (the game may have changed).",
			["MM2.Say.ThrowCancelled"] = "Throw cancelled: the knife was put away.",
			["MM2.Say.Waiting"] = "Waiting for the murderer to be in view...",
			["MM2.Say.InvalidChar"] = "You're not a valid character.",
			["MM2.Say.NoPivot"] = "Can't find the player's pivot.",
			["MM2.Say.CoinsCleared"] = "Coins deleted: %d.",
			["MM2.Say.CoinsNone"] = "No coins found yet. They will be deleted as they appear.",
			["MM2.Help.SpeedGlitch"] = "Speed glitch raises your WalkSpeed to 16 + the slider value while you are in the air (jumping or falling) and leaves it at 16 on the ground. Sideways only: it only applies while you move to the sides. Auto works by itself. Legit shows a round SG button that you can drag anywhere: tap it to turn the glitch on (green border; it also plays the selected emote) and tap it again to turn it off. Choose Custom and type an animation ID to use your own emote. If both are on, the automatic one is used.",
			["MM2.Say.WallUntested"] = "Gun Wallbang is UNTESTED: it depends on how the server validates the shot. If it does nothing, turn it off.",
			["MM2.Say.DupUntested"] = "Double weapon is a visual effect that is UNTESTED; other players may not see it.",
			["MM2.Say.DupCopied"] = "Copied to the clipboard.",
		})
		QBH.I18n.Add("es", {
			["MM2.Say.NotSheriff"] = "No eres el sheriff/héroe.",
			["MM2.Say.NoTarget"] = "No hay asesino (ni sheriff) al que disparar.",
			["MM2.Say.NoRoot"] = "No se encontró el HumanoidRootPart del asesino.",
			["MM2.Say.CharNotReady"] = "Tu personaje no está listo.",
			["MM2.Say.NoPredictMurderer"] = "No se pudo predecir la posición del asesino.",
			["MM2.Say.ShotPlayer"] = "Disparo cancelado: hay otro jugador en medio.",
			["MM2.Say.ShotWall"] = "Disparo cancelado: el objetivo está detrás de una pared.",
			["MM2.Say.NoGun"] = "¿No tienes la pistola..?",
			["MM2.Say.NoShootRemote"] = "La pistola no tiene el remote Shoot (puede que el juego haya cambiado).",
			["MM2.Say.Throwing"] = "Ya estás lanzando el cuchillo...",
			["MM2.Say.NotMurderer"] = "No eres el asesino.",
			["MM2.Say.NoFovPlayer"] = "No hay ningún jugador dentro del FOV de apuntado.",
			["MM2.Say.NoPlayer"] = "¡No se encuentra ningún jugador!",
			["MM2.Say.NoPredictPlayer"] = "No se pudo predecir la posición del jugador.",
			["MM2.Say.ThrowPlayer"] = "Lanzamiento cancelado: hay otro jugador en medio.",
			["MM2.Say.ThrowWall"] = "Lanzamiento cancelado: el objetivo está detrás de una pared.",
			["MM2.Say.NoKnife"] = "¿No tienes el cuchillo..?",
			["MM2.Say.NoKnifeRemote"] = "El cuchillo no tiene el remote KnifeThrown (puede que el juego haya cambiado).",
			["MM2.Say.ThrowCancelled"] = "Lanzamiento cancelado: se guardó el cuchillo.",
			["MM2.Say.Waiting"] = "Esperando a que el asesino esté a la vista...",
			["MM2.Say.InvalidChar"] = "No eres un personaje válido.",
			["MM2.Say.NoPivot"] = "No se encuentra el pivote del jugador.",
			["MM2.Say.CoinsCleared"] = "Monedas borradas: %d.",
			["MM2.Say.CoinsNone"] = "Aún no hay monedas. Se borrarán según aparezcan.",
			["MM2.Help.SpeedGlitch"] = "El speed glitch sube tu WalkSpeed a 16 + el valor del slider mientras estás en el aire (saltando o cayendo) y lo deja en 16 en el suelo. Solo de lado: solo se aplica cuando te mueves hacia los lados. El automático funciona solo. El legit muestra un botón redondo SG que puedes arrastrar a cualquier parte: púlsalo para activar el glitch (borde verde; también reproduce el emote elegido) y púlsalo otra vez para apagarlo. Elige Custom y escribe un ID de animación para usar tu propio emote. Si los dos están activos, manda el automático.",
			["MM2.Say.WallUntested"] = "Gun Wallbang está SIN PROBAR: depende de cómo el servidor valide el disparo. Si no hace nada, apágalo.",
			["MM2.Say.DupUntested"] = "El arma doble es un efecto visual SIN PROBAR; otros jugadores pueden no verlo.",
			["MM2.Say.DupCopied"] = "Copiado al portapapeles.",
		})

		-- Guarda el arma (modo "quick draw"): solo si la sacamos nosotros
		local function holster(tool)
			local char = localplayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum and tool and tool.Parent == char then pcall(function() hum:UnequipTools() end) end
		end

		-- --------------------------------------------------------------------
		-- [QBH v3] Gun Wallbang / Piercer Bullet  (SIN PROBAR)
		-- La bala del Shoot sale desde el origen que se le manda (el modo instakill ya la pone junto al objetivo). Con Wallbang
		-- el origen se coloca de modo que no haya paredes, puertas, cajas ni jugadores entre el origen y el objetivo:
		--   "At target"            origen pegado al objetivo (como instakill, ignora todo, incluso jugadores)
		--   "Near target"          origen a `back` studs del objetivo en la linea hacia ti
		--   "Past last obstacle"   origen justo despues de la ultima pared que hay entre tu y el objetivo (mas natural; otros
		--                          jugadores que queden en el tramo restante si pueden bloquear la bala)
		-- No sabemos como valida el servidor la distancia o el origen, asi que puede no hacer nada o ser detectado.
		-- Todo es una tabla (X.wall): run() esta cerca del limite de 200 locales.
		-- --------------------------------------------------------------------
		X.wall.mode, X.wall.back, X.wall.margin, X.wall.warned = "At target", 2, 0.5, false

		-- Argumentos del remote Shoot para la bala perforadora. hrp = HumanoidRootPart del objetivo.
		function X.wall.args(from, aim, hrp)
			local mode = X.wall.mode
			if mode == "At target" then
				return {CFrame.new(hrp.Position + Vector3.new(0, 1, 0)), CFrame.new(hrp.Position)}, hrp.Position
			end
			local delta = hrp.Position - from
			if delta.Magnitude < 1 then return {CFrame.new(from), CFrame.new(aim)}, aim end
			local unit = delta.Unit
			local origin
			if mode == "Near target" then
				origin = hrp.Position - unit * math.clamp(X.wall.back, 0.5, 6)
			else -- "Past last obstacle": el rayo sale del objetivo hacia ti y la primera pared que toca es la ultima antes del objetivo
				local exclude = {}
				for _, p in ipairs(Players:GetPlayers()) do
					if p.Character then exclude[#exclude + 1] = p.Character end
				end
				local params = RaycastParams.new()
				params.FilterType = Enum.RaycastFilterType.Exclude
				params.FilterDescendantsInstances = exclude
				params.RespectCanCollide = true
				local hit = workspace:Raycast(hrp.Position, from - hrp.Position, params)
				origin = hit and (hit.Position + unit * math.clamp(X.wall.margin, 0.1, 3)) or from
			end
			return {CFrame.new(origin), CFrame.new(aim)}, aim
		end

		-- --------------------------------------------------------------------
		-- [QBH v3 / v4.0.0] Arma doble: doble cuchillo (X.dknife) y doble pistola (X.dgun)  (SIN PROBAR, efecto visual)
		--  * Modelo: copia visual de la herramienta (solo piezas, mallas y texturas; sin scripts ni sonidos) soldada a la otra
		--    mano en posicion espejo. Es local: otros jugadores pueden no verla. v4.0.0: se puede ROTAR (X/Y/Z, grados) y MOVER
		--    (X/Y/Z, centesimas de stud) respecto a la mano en vivo; los valores por defecto estan en X.dup.preset.
		--  * raise: sube el/los brazo(s) girando la articulacion del hombro (C0) alrededor del hombro. Cuchillo = el otro brazo;
		--    pistola = los dos brazos. El angulo es ajustable.
		--  * anims: copia en espejo, cada frame, el movimiento del brazo derecho (hombro, codo, muneca) al izquierdo, y tambien el
		--    movimiento de las piezas del arma respecto a la mano derecha.
		--  v4.0.0 (reparado):
		--    - brazo y animaciones se reimponen en RenderStepped Y en Heartbeat: el juego puede reescribir la animacion entre los
		--      dos, y el hombro (C0) se vuelve a fijar cada frame si algo lo cambia;
		--    - vigilante (cada 0.5 s): si la herramienta esta en la mano pero el efecto no (o el modelo/articulaciones
		--      desaparecieron) se reconstruye solo; si ya no esta, se limpia;
		--    - la herramienta se reconoce por su nombre exacto ("Knife" / "Gun") o, si el juego la llama distinto, por contener
		--      "knife" / "gun";
		--    - Clone() devuelve nil con piezas no archivables: se activa Archivable un instante para copiarlas;
		--    - boton de diagnostico (X.dup.report) que dice que parte falla.
		-- --------------------------------------------------------------------
		X.dup = {
			defs = {
				dknife = {tool = "Knife", word = "knife", sides = {"Left"}},
				dgun = {tool = "Gun", word = "gun", sides = {"Left", "Right"}},
			},
			kinds = {"dknife", "dgun"},
			visual = {SpecialMesh = true, BlockMesh = true, CylinderMesh = true, FileMesh = true, Decal = true, Texture = true, SurfaceAppearance = true},
			conns = {},
			lastCheck = 0,
			-- Ajuste por defecto del modelo en la otra mano: rot = grados X/Y/Z, pos = centesimas de stud X/Y/Z (respecto a la mano).
			-- Configuracion nativa (elegida por el usuario): rot, pos, angle (angulo del brazo), raise (levantar el otro brazo), anims (copiar animaciones).
			preset = {
				dknife = {rot = {0, 0, 0}, pos = {0, 0, 0}, angle = 80, raise = true, anims = true},
				dgun = {rot = {180, 160, 0}, pos = {-10, -40, -50}, angle = 80, raise = true, anims = true},
			},
		}
		for _, kind in ipairs(X.dup.kinds) do
			local st, pre = X[kind], X.dup.preset[kind]
			st.angle, st.active, st.pairs, st.raised, st.parts, st.info = pre.angle, false, {}, {}, {}, ""
			st.rot, st.pos = {pre.rot[1], pre.rot[2], pre.rot[3]}, {pre.pos[1], pre.pos[2], pre.pos[3]}
			st.off = CFrame.new()
		end

		-- Espejo respecto al plano YZ: M * cf * M con M = diag(-1, 1, 1)
		function X.dup.mirror(cf)
			local x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22 = cf:GetComponents()
			return CFrame.new(-x, y, z, r00, -r01, -r02, -r10, r11, r12, -r20, r21, r22)
		end

		function X.dup.hand(char, side)
			return char:FindFirstChild(side .. "Hand") or char:FindFirstChild(side .. " Arm")
		end

		-- Articulaciones del brazo en orden hombro, codo, muneca (R15) o solo hombro (R6)
		function X.dup.joints(char, side)
			local out = {}
			for _, j in ipairs({"Shoulder", "Elbow", "Wrist"}) do
				local m = char:FindFirstChild(side .. j, true) or char:FindFirstChild(side .. " " .. j, true)
				if m and m:IsA("Motor6D") then out[#out + 1] = m end
			end
			return out
		end

		-- La herramienta en la mano: nombre exacto ("Knife" / "Gun") o la primera cuyo nombre contenga "knife" / "gun"
		function X.dup.matches(name, kind)
			local def = X.dup.defs[kind]
			return name == def.tool or name:lower():find(def.word, 1, true) ~= nil
		end

		function X.dup.findTool(char, kind)
			local exact = char:FindFirstChild(X.dup.defs[kind].tool)
			if exact and exact:IsA("Tool") then return exact end
			for _, ch in ipairs(char:GetChildren()) do
				if ch:IsA("Tool") and X.dup.matches(ch.Name, kind) then return ch end
			end
			return nil
		end

		-- Ajuste del modelo: primero se mueve (X/Y/Z) y se gira (X/Y/Z) sobre la mano, luego va la posicion espejo de la pieza
		function X.dup.offset(kind)
			local st = X[kind]
			return CFrame.new(st.pos[1] / 100, st.pos[2] / 100, st.pos[3] / 100)
				* CFrame.Angles(math.rad(st.rot[1]), math.rad(st.rot[2]), math.rad(st.rot[3]))
		end

		-- Aplica el ajuste a las soldaduras ya creadas, en vivo y sin reconstruir
		function X.dup.refit(kind)
			local st = X[kind]
			st.off = X.dup.offset(kind)
			if not st.active then return end
			for _, p in ipairs(st.parts) do
				if p.weld.Parent then p.weld.C0 = st.off * p.base end
			end
		end

		-- C0 del hombro girado `deg` grados hacia delante alrededor del propio hombro. El C0 original se guarda en un atributo,
		-- asi nunca se confunde el valor ya girado con el original. Devuelve el C0 girado.
		function X.dup.raisedC0(m, deg)
			local base = m:GetAttribute("QBH_OrigC0")
			if typeof(base) ~= "CFrame" then
				base = m.C0
				m:SetAttribute("QBH_OrigC0", base)
			end
			local pivot = CFrame.new(base.Position)
			return pivot * CFrame.Angles(math.rad(deg), 0, 0) * pivot:Inverse() * base
		end

		-- Cambia el angulo de los brazos ya levantados (se aplica en el siguiente frame)
		function X.dup.reangle(kind)
			local st = X[kind]
			for _, r in ipairs(st.raised) do
				if r.m.Parent then r.goal = X.dup.raisedC0(r.m, st.angle) end
			end
		end

		function X.dup.clear(kind)
			local st = X[kind]
			st.active = false
			if st.folder then
				pcall(function() st.folder:Destroy() end)
				st.folder = nil
			end
			for _, r in ipairs(st.raised) do
				if r.m.Parent then
					local base = r.m:GetAttribute("QBH_OrigC0")
					if typeof(base) == "CFrame" then r.m.C0 = base end
					r.m:SetAttribute("QBH_OrigC0", nil)
				end
			end
			st.raised, st.pairs, st.parts, st.tool, st.right = {}, {}, {}, nil, nil
		end

		function X.dup.build(kind)
			local st, def = X[kind], X.dup.defs[kind]
			X.dup.clear(kind)
			st.info = ""
			if not (alive and st.on) then return end
			local char = localplayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not (hum and hum.Health > 0) then st.info = "no character" return end
			local tool = X.dup.findTool(char, kind)
			if not tool then st.info = "tool not in hand" return end
			local right, left = X.dup.hand(char, "Right"), X.dup.hand(char, "Left")
			if not (right and left) then st.info = "hands not found" return end
			st.off = X.dup.offset(kind)

			-- 1) modelo duplicado en la otra mano (maximo 12 piezas)
			local folder = Instance.new("Folder")
			folder.Name = "QBH_Dup_" .. def.tool
			for _, part in ipairs(tool:GetDescendants()) do
				if part:IsA("BasePart") and #st.parts < 12 then
					local wasArchivable = part.Archivable
					part.Archivable = true -- Clone() devuelve nil con piezas no archivables
					local c = part:Clone()
					part.Archivable = wasArchivable
					if c then
						for _, child in ipairs(c:GetChildren()) do
							if not X.dup.visual[child.ClassName] then child:Destroy() end
						end
						c.Anchored, c.CanCollide, c.CanQuery, c.CanTouch, c.Massless = false, false, false, false, true
						local rel = right.CFrame:ToObjectSpace(part.CFrame)
						local base = X.dup.mirror(rel)
						local w = Instance.new("Weld")
						w.Part0, w.Part1 = left, c
						w.C0 = st.off * base
						c.Parent = folder
						w.Parent = c
						st.parts[#st.parts + 1] = {src = part, weld = w, base = base, rel = rel}
					end
				end
			end
			folder.Parent = char
			st.folder, st.tool, st.right = folder, tool, right

			-- 2) brazos levantados (opcional): el hombro se gira y se vuelve a fijar cada frame (X.dup.frame)
			if st.raise then
				for _, side in ipairs(def.sides) do
					local shoulder = X.dup.joints(char, side)[1]
					if shoulder then
						st.raised[#st.raised + 1] = {m = shoulder, goal = X.dup.raisedC0(shoulder, st.angle)}
					end
				end
			end

			-- 3) copia en espejo del movimiento del brazo derecho al izquierdo (opcional)
			if st.anims then
				local rJ, lJ = X.dup.joints(char, "Right"), X.dup.joints(char, "Left")
				for i, src in ipairs(rJ) do
					if lJ[i] then st.pairs[#st.pairs + 1] = {src = src, dst = lJ[i]} end
				end
			end
			st.info = string.format("tool=%s, model parts=%d, raised arms=%d, mirrored joints=%d", tool.Name, #st.parts, #st.raised, #st.pairs)
			st.active = true
		end

		-- Cada frame, en RenderStepped y en Heartbeat: reimpone el brazo levantado y la pose copiada (solo si hay un arma doble activa)
		function X.dup.frame()
			if not (X.dknife.on or X.dgun.on) then return end
			local now = os.clock()
			if now - X.dup.lastCheck > 0.5 then
				X.dup.lastCheck = now
				X.dup.heal()
			end
			for _, kind in ipairs(X.dup.kinds) do
				local st = X[kind]
				if st.active and st.on then
					for _, r in ipairs(st.raised) do
						if r.m.Parent and r.m.C0 ~= r.goal then r.m.C0 = r.goal end
					end
					if st.anims then
						for _, pr in ipairs(st.pairs) do
							if pr.src.Parent and pr.dst.Parent then pr.dst.Transform = X.dup.mirror(pr.src.Transform) end
						end
						-- piezas del arma que se mueven respecto a la mano derecha (p. ej. un cargador o el gatillo)
						local right = st.right
						if right and right.Parent then
							local handCF = right.CFrame
							for _, p in ipairs(st.parts) do
								if p.src.Parent and p.weld.Parent then
									local rel = handCF:ToObjectSpace(p.src.CFrame)
									if rel ~= p.rel then
										p.rel = rel
										p.base = X.dup.mirror(rel)
										p.weld.C0 = st.off * p.base
									end
								end
							end
						end
					end
				end
			end
		end

		-- Vigilante: reconstruye si la herramienta esta en la mano pero el efecto no (o algo desaparecio); limpia si ya no esta
		function X.dup.heal()
			local char = localplayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local alivePlayer = hum ~= nil and hum.Health > 0
			for _, kind in ipairs(X.dup.kinds) do
				local st = X[kind]
				if st.on then
					local tool = alivePlayer and X.dup.findTool(char, kind) or nil
					if st.active then
						local stale = not tool or tool ~= st.tool or not (st.folder and st.folder.Parent)
						if not stale then
							for _, r in ipairs(st.raised) do
								if not r.m.Parent then stale = true break end
							end
						end
						if stale then
							if tool then X.dup.build(kind) else X.dup.clear(kind) end
						end
					elseif tool and os.clock() - (st.lastTry or 0) > 1.5 then
						st.lastTry = os.clock()
						X.dup.build(kind)
					end
				end
			end
		end

		-- Texto de diagnostico: que encontro y si lo que se escribe se mantiene
		function X.dup.report()
			local lines = {}
			local char = localplayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum then
				local rj, lj = X.dup.joints(char, "Right"), X.dup.joints(char, "Left")
				lines[#lines + 1] = string.format("rig %s | joints R=%d L=%d | hands R=%s L=%s", hum.RigType.Name, #rj, #lj,
					tostring(X.dup.hand(char, "Right") ~= nil), tostring(X.dup.hand(char, "Left") ~= nil))
			else
				lines[#lines + 1] = "no character"
			end
			for _, kind in ipairs(X.dup.kinds) do
				local st = X[kind]
				local line = string.format("%s: on=%s active=%s | %s", kind, tostring(st.on), tostring(st.active), st.info ~= "" and st.info or "-")
				if st.active then
					local raisedOk, mirrorOk = 0, 0
					for _, r in ipairs(st.raised) do
						if r.m.C0 == r.goal then raisedOk += 1 end
					end
					for _, pr in ipairs(st.pairs) do
						if pr.dst.Transform == X.dup.mirror(pr.src.Transform) then mirrorOk += 1 end
					end
					line ..= string.format(" | arm C0 holds %d/%d, pose matches %d/%d, model in character=%s", raisedOk, #st.raised,
						mirrorOk, #st.pairs, tostring(st.folder ~= nil and st.folder.Parent ~= nil))
				end
				lines[#lines + 1] = line
			end
			return table.concat(lines, "\n")
		end

		-- Vigila el personaje: al equipar la herramienta se arma el efecto; al guardarla o morir se limpia
		function X.dup.attach(char)
			for _, c in ipairs(X.dup.conns) do pcall(function() c:Disconnect() end) end
			table.clear(X.dup.conns)
			for _, kind in ipairs(X.dup.kinds) do X.dup.clear(kind) end
			if not char then return end
			table.insert(X.dup.conns, char.ChildAdded:Connect(function(ch)
				if not ch:IsA("Tool") then return end
				for kind in pairs(X.dup.defs) do
					if X.dup.matches(ch.Name, kind) then task.delay(0.15, X.dup.build, kind) end -- espera a que el juego suelde la herramienta
				end
			end))
			table.insert(X.dup.conns, char.ChildRemoved:Connect(function(ch)
				if not ch:IsA("Tool") then return end
				for kind in pairs(X.dup.defs) do
					if X[kind].tool == ch then X.dup.clear(kind) end
				end
			end))
			for _, kind in ipairs(X.dup.kinds) do X.dup.build(kind) end -- la herramienta puede estar ya en la mano
		end

		-- Cambia un ajuste del arma doble y la reconstruye. Devuelve true si el efecto esta activo.
		function X.dup.set(kind, key, value)
			X[kind][key] = value
			if key == "on" and value and not X.dup.warned then
				X.dup.warned = true
				say(T("MM2.Say.DupUntested"), nil, "info", 6)
			end
			X.dup.build(kind)
			return X[kind].active
		end

		connect(localplayer.CharacterAdded, function(char)
			task.spawn(function()
				char:WaitForChild("Humanoid", 5)
				if alive then X.dup.attach(char) end
			end)
		end)
		connect(RunService.RenderStepped, X.dup.frame)
		connect(RunService.Heartbeat, X.dup.frame)
		X.dup.attach(localplayer.Character)
		table.insert(cleanups, function()
			for _, c in ipairs(X.dup.conns) do pcall(function() c:Disconnect() end) end
			for _, kind in ipairs(X.dup.kinds) do X.dup.clear(kind) end
		end)

		local function shootTarget()
			if findSheriff() ~= localplayer then say(T("MM2.Say.NotSheriff")) return end
			local target = findMurderer() or findSheriffNotMe()
			if not target then say(T("MM2.Say.NoTarget")) return end
			local hrp = rootOf(target)
			if not hrp then say(T("MM2.Say.NoRoot")) return end
			local from = handPosition()
			if not from then say(T("MM2.Say.CharNotReady")) return end

			-- 1) calcular el disparo (prediccion sin cambios) 2) wall check 3) sacar, disparar y (opcional) guardar
			-- [QBH v3] Con Gun Wallbang (X.wall.on) el origen se coloca segun su modo y no se cancela por paredes ni jugadores
			local args, aimPoint
			local pierce = X.wall.on
			if pierce then
				local aim = predictedPosition(target, shootOffset) or hrp.Position
				args, aimPoint = X.wall.args(from, aim, hrp)
				if not X.wall.warned then
					X.wall.warned = true
					say(T("MM2.Say.WallUntested"), nil, "info", 6)
				end
			elseif instakill then
				aimPoint = hrp.Position
				args = {CFrame.new(hrp.Position + Vector3.new(0, 1, 0)), CFrame.new(hrp.Position)}
			else
				local aim = predictedPosition(target, shootOffset)
				if not aim then say(T("MM2.Say.NoPredictMurderer")) return end
				aimPoint = aim
				args = {CFrame.new(from), CFrame.new(aim)}
			end
			if not pierce and (GO.wall or GO.players) then
				local blocked, kind = lineBlocked(headPosition() or from, aimPoint, target.Character, GO.wall, GO.players)
				if blocked then
					say(T(kind == "player" and "MM2.Say.ShotPlayer" or "MM2.Say.ShotWall"))
					return
				end
			end

			local char = localplayer.Character
			local wasHeld = char ~= nil and char:FindFirstChild("Gun") ~= nil
			local gun = equip("Gun")
			if not gun then say(T("MM2.Say.NoGun")) return end
			local shoot = gun:FindFirstChild("Shoot") or gun:WaitForChild("Shoot", 2)
			if not shoot then
				if GO.quick and not wasHeld then holster(gun) end
				say(T("MM2.Say.NoShootRemote"), RED, "x")
				return
			end
			shoot:FireServer(unpack(args))
			logShot(target)
			if GO.quick and not wasHeld then
				task.delay(math.max(GO.holster, 0) / 1000, holster, gun) -- el remote ya salio; se guarda unos ms despues
			end
		end

		-- Animaciones del lanzamiento: ThrowCharge (carga, ~1.00 s) -> se lanza -> ThrowKnife (~0.80 s).
		-- Se usan las Animation del propio cuchillo (Knife.KnifeClient) y, si el juego las cambia de sitio, los IDs capturados.
		-- Todo va en la tabla KA (una sola variable local: la funcion run() esta cerca del limite de 200 locales de Lua).
		local KA = {
			on = true, busy = false, cache = setmetatable({}, {__mode = "k"}), -- cache: animator -> {charge = track, throw = track}
			def = {
				charge = {name = "ThrowCharge", id = 81146367372181, length = 1.0034},
				throw = {name = "ThrowKnife", id = 107903992266327, length = 0.7968},
			},
		}

		-- Carga (una vez por Animator) la animacion "charge" o "throw". nil si no se pudo cargar.
		function KA.track(knife, key)
			local char = localplayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local animator = hum and (hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 1))
			if not animator then return nil end
			local tracks = KA.cache[animator]
			if not tracks then
				tracks = {}
				KA.cache[animator] = tracks
			end
			if tracks[key] then return tracks[key] end
			local def = KA.def[key]
			local own = knife and knife:FindFirstChild(def.name, true)
			local id = (own and own:IsA("Animation") and own.AnimationId ~= "") and own.AnimationId or ("rbxassetid://" .. def.id)
			local anim = Instance.new("Animation")
			anim.AnimationId = id
			local ok, track = pcall(animator.LoadAnimation, animator, anim)
			if not ok or not track then return nil end
			track.Looped = false
			tracks[key] = track
			return track
		end

		-- Reproduce una animacion y devuelve (track, instante de inicio); nil si no esta disponible.
		function KA.play(knife, key, fade)
			local track = KA.track(knife, key)
			if not track then return nil end
			local t0 = os.clock()
			track:Play(fade or 0.1)
			return track, t0
		end

		-- Reproduce la carga y espera lo que dura. Devuelve (true, track) al terminar; (false) si se cancelo
		-- (cuchillo guardado, personaje muerto o modulo descargado). Sin animacion disponible devuelve (true) y se lanza como antes.
		function KA.charge(knife)
			local track, t0 = KA.play(knife, "charge")
			if not track then return true end
			local char = localplayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local len = KA.def.charge.length
			repeat
				task.wait()
				if track.Length > 0 then
					len = track.Length
				elseif os.clock() - t0 > 0.6 then -- la animacion no cargo: no se retrasa el lanzamiento
					track:Stop(0)
					return true
				end
				if not alive or not hum or hum.Health <= 0 or knife.Parent ~= char then
					track:Stop(0.1)
					return false
				end
			until os.clock() - t0 >= len
			return true, track
		end

		table.insert(cleanups, function()
			for _, tracks in pairs(KA.cache) do
				for _, t in pairs(tracks) do pcall(function() t:Stop(0) end) end
			end
		end)

		local function knifeThrow(silent)
			if KA.busy then
				if not silent then say(T("MM2.Say.Throwing")) end
				return
			end
			KA.busy = true
			local ok, err = pcall(function()
				local function fail(msg) if not silent then say(msg) end end
				if findMurderer() ~= localplayer then fail(T("MM2.Say.NotMurderer")) return end

				-- Objetivo, punto de apuntado y comprobaciones. Con animacion se repite al terminar la carga: el objetivo se movio
				-- durante ese segundo, asi que la prediccion se calcula siempre en el momento exacto del lanzamiento.
				local function plan(prev)
					local target = prev
					local prevRoot = target and rootOf(target)
					local prevHum = target and target.Character and target.Character:FindFirstChildOfClass("Humanoid")
					if not (prevRoot and prevHum and prevHum.Health > 0) then target = pickKnifeTarget() end
					if not target then fail(T(KP.aim and "MM2.Say.NoFovPlayer" or "MM2.Say.NoPlayer")) return end
					local targetRoot = rootOf(target)
					if not targetRoot then fail(T("MM2.Say.NoPlayer")) return end
					local from = handPosition()
					if not from then return end
					local aim = knifeAim(target, from)
					if not aim then fail(T("MM2.Say.NoPredictPlayer")) return end
					if KP.wall or KP.players then
						local blocked, kind = lineBlocked(headPosition() or from, aim, target.Character, KP.wall, KP.players)
						if blocked then
							fail(T(kind == "player" and "MM2.Say.ThrowPlayer" or "MM2.Say.ThrowWall"))
							return
						end
					end
					return target, targetRoot, from, aim
				end

				local target, targetRoot, from, aim = plan(nil)
				if not target then return end
				local knife = equip("Knife")
				if not knife then fail(T("MM2.Say.NoKnife")) return end
				local events = knife:WaitForChild("Events", 2)
				local thrown = events and events:WaitForChild("KnifeThrown", 2)
				if not thrown then fail(T("MM2.Say.NoKnifeRemote")) return end

				-- 1) animacion de carga: el cuchillo no sale hasta que termina
				local chargeTrack
				if KA.on then
					local done
					done, chargeTrack = KA.charge(knife)
					if not done then fail(T("MM2.Say.ThrowCancelled")) return end
					if findMurderer() ~= localplayer then
						if chargeTrack then chargeTrack:Stop(0.1) end
						fail(T("MM2.Say.NotMurderer"))
						return
					end
					target, targetRoot, from, aim = plan(target) -- prediccion con los datos de ahora
					if not target then
						if chargeTrack then chargeTrack:Stop(0.1) end
						return
					end
				end

				-- 2) lanzamiento (misma prediccion y mismas opciones de siempre)
				thrown:FireServer(CFrame.new(from), CFrame.new(aim))

				-- 3) animacion de lanzamiento, en el mismo instante en que sale el cuchillo
				if KA.on then
					if chargeTrack then chargeTrack:Stop(0.05) end
					KA.play(knife, "throw", 0.05)
				end
			end)
			KA.busy = false
			if not ok then error(err, 0) end
		end

		local delayedConn
		local function delayedShoot()
			if findSheriff() ~= localplayer then say(T("MM2.Say.NotSheriff")) return end
			local target = findMurderer() or findSheriffNotMe()
			if not target then say(T("MM2.Say.NoTarget")) return end
			if delayedConn then delayedConn:Disconnect() end
			say(T("MM2.Say.Waiting"))
			local started = tick()
			delayedConn = RunService.Stepped:Connect(function()
				if not alive or tick() - started > 60 then
					if delayedConn then delayedConn:Disconnect() delayedConn = nil end
					return
				end
				local char, tchar = localplayer.Character, target.Character
				local root, troot = rootOf(localplayer), rootOf(target)
				if not (char and tchar and root and troot) then return end
				local origin = root.Position
				local direction = (Vector3.new(troot.Position.X, origin.Y, troot.Position.Z) - origin).Unit * 1000
				local params = RaycastParams.new()
				params.FilterType = Enum.RaycastFilterType.Exclude
				params.FilterDescendantsInstances = {char}
				local hit = workspace:Raycast(origin, direction, params)
				if hit and hit.Instance:IsDescendantOf(tchar) then
					delayedConn:Disconnect()
					delayedConn = nil
					task.spawn(QBH.Safe, "MM2 delayed shoot", shootTarget)
				end
			end)
		end
		table.insert(cleanups, function() if delayedConn then delayedConn:Disconnect() end end)

		-- Teletransporta a un jugador frente a ti y lo ancla (como el original)
		local function pullPlayer(player, distance)
			local mine, theirs = rootOf(localplayer), rootOf(player)
			if not (mine and theirs) then return false end
			theirs.Anchored = true
			theirs.CFrame = mine.CFrame + mine.CFrame.LookVector * distance
			return true
		end

		local function stab()
			local knife = localplayer.Character and localplayer.Character:FindFirstChild("Knife")
			local remote = knife and knife:FindFirstChild("Stab")
			if remote then remote:FireServer("Slash") end
		end

		local function killClosest()
			if findMurderer() ~= localplayer then say(T("MM2.Say.NotMurderer")) return end
			if not equip("Knife") then say(T("MM2.Say.NoKnife")) return end
			local nearest = findNearestPlayer()
			if not nearest then say(T("MM2.Say.NoPlayer")) return end
			if not rootOf(localplayer) then say(T("MM2.Say.InvalidChar")) return end
			if not pullPlayer(nearest, 2) then say(T("MM2.Say.NoPivot")) return end
			task.wait(0.1)
			stab()
		end

		-- --------------------------------------------------------------------
		-- Bucles de fondo (se detienen al descargar el modulo)
		-- --------------------------------------------------------------------
		task.spawn(function() -- lanzamiento automatico de cuchillo
			while alive do
				task.wait(1.5)
				if autoKnife then task.spawn(QBH.Safe, "MM2 auto knife", knifeThrow, true) end -- en su propio hilo: la carga no frena el ritmo de 1.5 s
			end
		end)

		task.spawn(function() -- kill aura (el original tenia el interruptor invertido)
			while alive do
				task.wait(0.1)
				if killAura and findMurderer() == localplayer then
					local mine = rootOf(localplayer)
					if mine and equip("Knife") then
						for _, p in ipairs(Players:GetPlayers()) do
							local r = p ~= localplayer and rootOf(p)
							if r and (r.Position - mine.Position).Magnitude < 7 then
								pullPlayer(p, 2)
								task.wait(0.1)
								stab()
								break
							end
						end
					end
				end
			end
		end)

		local function clock(seconds)
			if type(seconds) ~= "number" or seconds < 0 then return "" end
			seconds = math.floor(seconds)
			return string.format("%dm %ds", seconds // 60, seconds % 60)
		end
		task.spawn(function() -- temporizador de ronda
			while alive do
				task.wait(0.5)
				if timerOn and timerLabel then
					local part = workspace:FindFirstChild("RoundTimerPart")
					timerLabel.Text = clock(part and part:GetAttribute("Time"))
				end
			end
		end)
		table.insert(cleanups, function() if timerLabel then timerLabel:Destroy() timerLabel = nil end end)

		local function setTimer(state)
			timerOn = state
			if state and not timerLabel then
				timerLabel = Instance.new("TextLabel")
				timerLabel.BackgroundTransparency = 1
				timerLabel.TextColor3 = Color3.new(1, 1, 1)
				timerLabel.TextStrokeTransparency = 0.5
				timerLabel.TextScaled = true
				timerLabel.Font = Enum.Font.Montserrat
				timerLabel.AnchorPoint = Vector2.new(0.5, 0.5)
				timerLabel.Position = UDim2.fromScale(0.5, 0.15)
				timerLabel.Size = UDim2.fromOffset(200, 35)
				timerLabel.Parent = Root
			elseif not state and timerLabel then
				timerLabel:Destroy()
				timerLabel = nil
			end
		end
		-- --------------------------------------------------------------------
		-- [QBH v3.2] Botones flotantes y Speed Glitch (referencias: BindableButtons de FLINGME.lua y Speed_Glitch.txt)
		--   * Botones flotantes (X.btn): botones redondos arrastrables sobre la pantalla, con el borde dorado del Hub. Un toque
		--     sin arrastrar ejecuta su accion; arrastrandolos se colocan donde quieras y la posicion queda guardada en
		--     MM2/Buttons.json. Los usan el Speed Glitch legit (aqui) y Fling Me (Parte 3).
		--   * Speed Glitch (X.sg): mientras estas en el aire (saltando o cayendo) sube WalkSpeed a 16 + el valor del slider y en el
		--     suelo lo deja en 16. "Solo de lado" lo aplica unicamente cuando te mueves hacia los lados.
		--       - Automatico: se activa con el toggle y funciona solo.
		--       - Legit: boton flotante "SG"; al pulsarlo se activa (borde verde), reproduce el emote elegido y aplica el glitch.
		--     Cada uno es una tarea de Perf (Heartbeat) que solo existe mientras esta activo. Se vuelve a 16 al apagarlo.
		--   La referencia solo funcionaba en movil (comprobaba TouchEnabled); aqui funciona en cualquier plataforma.
		-- --------------------------------------------------------------------
		do
			local PAL = QBH.Palette
			local B = {items = {}, conns = {}, screen = nil, drag = nil, store = Storage.KV(Storage.Paths.MM2 .. "/Buttons.json")}
			X.btn = B

			local function viewport()
				local sg = B.screen
				local v = sg and sg.AbsoluteSize or Vector2.new(0, 0)
				if v.X < 50 or v.Y < 50 then
					local cam = workspace.CurrentCamera
					v = cam and cam.ViewportSize or Vector2.new(1280, 720)
				end
				return v
			end

			local function sideOf(item) return math.clamp(item.scale, 0.04, 0.3) * viewport().Y end

			-- Coloca el centro del boton (fraccion de la pantalla) sin dejarlo salir de ella.
			local function place(item, fx, fy)
				local vp, half = viewport(), sideOf(item) / 2
				item.frame.Position = UDim2.fromOffset(
					math.clamp(fx * vp.X, half, math.max(half, vp.X - half)),
					math.clamp(fy * vp.Y, half, math.max(half, vp.Y - half)))
			end

			local function resize(item)
				local side = sideOf(item)
				local vp = viewport()
				item.frame.Size = UDim2.fromOffset(side, side)
				item.label.TextSize = math.clamp(math.floor(side * 0.3), 9, 24)
				place(item, item.frame.Position.X.Offset / vp.X, item.frame.Position.Y.Offset / vp.Y)
			end

			local function ensureScreen()
				if B.screen and B.screen.Parent then return B.screen end
				local sg = Instance.new("ScreenGui")
				sg.Name = "QBHMM2Buttons"
				sg.DisplayOrder = 6
				sg.IgnoreGuiInset = true
				sg.ResetOnSpawn = false
				sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				if QBH.Capabilities.ProtectGui then pcall(QBH.Capabilities.ProtectGui, sg) end
				sg.Parent = QBH_ResolveGuiParent()
				B.screen = sg
				-- un solo par de conexiones para arrastrar cualquier boton
				table.insert(B.conns, UserInputService.InputChanged:Connect(function(input)
					local d = B.drag
					if not d or (input ~= d.input and input.UserInputType ~= Enum.UserInputType.MouseMovement) then return end
					local delta = Vector2.new(input.Position.X, input.Position.Y) - d.start
					if delta.Magnitude > 7 then d.moved = true end
					if d.moved then
						local vp = viewport()
						place(d.item, (d.origin.X + delta.X) / vp.X, (d.origin.Y + delta.Y) / vp.Y)
					end
				end))
				table.insert(B.conns, UserInputService.InputEnded:Connect(function(input)
					local d = B.drag
					if not d then return end
					local mouse = input.UserInputType == Enum.UserInputType.MouseButton1 and d.input.UserInputType == Enum.UserInputType.MouseButton1
					if input ~= d.input and not mouse then return end
					B.drag = nil
					local item = d.item
					if d.moved then
						local vp = viewport()
						pcall(function() B.store:set(item.id, {x = item.frame.Position.X.Offset / vp.X, y = item.frame.Position.Y.Offset / vp.Y}) end)
					elseif item.click and item.frame.Parent then
						task.spawn(QBH.Safe, "MM2 button " .. item.id, item.click)
					end
				end))
				return sg
			end

			-- Crea (o actualiza) un boton flotante. scale = tamano como fraccion del alto de la pantalla (0.11 por defecto).
			function B.add(id, text, onClick, scale)
				local item = B.items[id]
				if item then
					item.click = onClick
					return item
				end
				local sg = ensureScreen()
				local n = 0
				for _ in pairs(B.items) do n += 1 end
				local frame = Instance.new("Frame")
				frame.Name = id
				frame.AnchorPoint = Vector2.new(0.5, 0.5)
				frame.BackgroundColor3 = PAL.Black
				frame.BorderSizePixel = 0
				frame.Active = true
				frame.Parent = sg
				local corner = Instance.new("UICorner")
				corner.CornerRadius = UDim.new(1, 0)
				corner.Parent = frame
				local stroke = Instance.new("UIStroke")
				stroke.Color = PAL.Gold
				stroke.Thickness = 2.5
				stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				stroke.Parent = frame
				local label = Instance.new("TextLabel")
				label.Size = UDim2.fromScale(0.86, 0.86)
				label.Position = UDim2.fromScale(0.5, 0.5)
				label.AnchorPoint = Vector2.new(0.5, 0.5)
				label.BackgroundTransparency = 1
				label.Font = Enum.Font.GothamBold
				label.Text = text
				label.TextColor3 = PAL.Text
				label.TextWrapped = true
				label.Parent = frame
				item = {id = id, frame = frame, stroke = stroke, label = label, scale = scale or 0.11, click = onClick}
				B.items[id] = item
				local saved = B.store:get(id)
				local fx = type(saved) == "table" and tonumber(saved.x) or (0.1 + (n % 8) * 0.1)
				local fy = type(saved) == "table" and tonumber(saved.y) or (0.9 - math.floor(n / 8) * 0.15)
				item.frame.Size = UDim2.fromOffset(sideOf(item), sideOf(item))
				place(item, fx, fy)
				resize(item)
				frame.InputBegan:Connect(function(input)
					local t = input.UserInputType
					if (t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch) or B.drag then return end
					B.drag = {item = item, input = input, start = Vector2.new(input.Position.X, input.Position.Y),
						origin = Vector2.new(frame.Position.X.Offset, frame.Position.Y.Offset), moved = false}
				end)
				return item
			end

			function B.remove(id)
				local item = B.items[id]
				if not item then return end
				B.items[id] = nil
				if B.drag and B.drag.item == item then B.drag = nil end
				pcall(function() item.frame:Destroy() end)
				if next(B.items) == nil then B.clear() end
			end

			function B.setScale(id, scale)
				local item = B.items[id]
				if not item then return end
				item.scale = scale
				resize(item)
			end

			function B.setActive(id, on) -- borde verde mientras esta activo
				local item = B.items[id]
				if item then item.stroke.Color = on and Color3.fromRGB(0, 200, 90) or PAL.Gold end
			end

			function B.clear()
				for _, c in ipairs(B.conns) do pcall(function() c:Disconnect() end) end
				table.clear(B.conns)
				table.clear(B.items)
				B.drag = nil
				if B.screen then pcall(function() B.screen:Destroy() end) end
				B.screen = nil
			end

			-- ---- Speed Glitch ----
			local SG = {
				base = 16,
				auto = {on = false, side = false, speed = 0},
				legit = {active = false, side = false, speed = 0, size = 0.11, emote = nil, custom = nil, pick = nil},
			}
			X.sg = SG
			local EMOTES = {Moonwalk = "79127989560307", Yungblud = "15610015346", ["Bouncy Twirl"] = "14353423348", ["Flex Walk"] = "15506506103"}

			local function humRoot()
				local char = localplayer.Character
				return char and char:FindFirstChildOfClass("Humanoid"), char and char:FindFirstChild("HumanoidRootPart")
			end

			local function applyGlitch(cfg)
				local hum, root = humRoot()
				if not (hum and root) then return end
				local state = hum:GetState()
				local target = SG.base
				if state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.Jumping then
					if not cfg.side or math.abs(hum.MoveDirection:Dot(root.CFrame.RightVector)) > 0.5 then target = SG.base + cfg.speed end
				end
				if hum.WalkSpeed ~= target then hum.WalkSpeed = target end
			end

			local function restoreSpeed()
				local hum = humRoot()
				if hum and hum.WalkSpeed ~= SG.base then hum.WalkSpeed = SG.base end
			end

			function SG.setAuto(state)
				SG.auto.on = state
				if state then
					QBH.Perf.Add("QBH.MM2.AutoSG", function() applyGlitch(SG.auto) end, {event = "Heartbeat"})
				else
					QBH.Perf.Remove("QBH.MM2.AutoSG")
					if not SG.legit.active then restoreSpeed() end
				end
			end

			local function playEmote(id)
				local hum = humRoot()
				if not (hum and id) then return end
				local ok = pcall(function() hum:PlayEmoteAndGetAnimTrackById(tonumber(id) or id) end)
				if not ok then
					pcall(function()
						local anim = Instance.new("Animation")
						anim.AnimationId = "rbxassetid://" .. id
						local host = hum:FindFirstChildOfClass("Animator") or hum
						host:LoadAnimation(anim):Play()
					end)
				end
			end

			-- Pulsar el boton "SG": activa / desactiva el glitch legit (y reproduce el emote elegido al activarlo).
			function SG.legitToggle()
				local L = SG.legit
				L.active = not L.active
				B.setActive("sg_bind", L.active)
				if L.active then
					playEmote(L.emote)
					QBH.Perf.Add("QBH.MM2.LegitSG", function()
						if not SG.auto.on then applyGlitch(L) end -- si el automatico esta encendido manda el automatico
					end, {event = "Heartbeat"})
				else
					QBH.Perf.Remove("QBH.MM2.LegitSG")
					if not SG.auto.on then restoreSpeed() end
				end
			end

			function SG.setLegitButton(state)
				if state then
					B.add("sg_bind", "SG", SG.legitToggle, SG.legit.size)
				else
					if SG.legit.active then SG.legitToggle() end
					B.remove("sg_bind")
				end
			end

			function SG.setLegitSize(fraction)
				SG.legit.size = fraction
				B.setScale("sg_bind", fraction)
			end

			local function refreshEmote()
				local L = SG.legit
				L.emote = (L.pick == "Custom") and L.custom or EMOTES[L.pick]
			end
			function SG.pickEmote(name) -- dropdown "Legit SG: emote"
				SG.legit.pick = name
				refreshEmote()
			end
			function SG.setCustom(text) -- caja "Legit SG: custom emote ID" (solo digitos)
				SG.legit.custom = tostring(text or ""):match("%d+")
				refreshEmote()
			end

			table.insert(cleanups, function()
				SG.setAuto(false)
				if SG.legit.active then SG.legitToggle() end
				B.clear()
			end)
		end

		-- --------------------------------------------------------------------
		-- [QBH v3.2] Fling Me (referencia: FLINGME.lua) integrado con el Anti-fling
		--   Lanza TU PROPIO personaje en una direccion aleatoria con giro (solo afecta a tu cliente). Se dispara con el boton
		--   flotante "FLING" (X.btn, arrastrable) que se muestra desde "Performance and protection". La potencia (1-100) es el slider.
		--   Integracion con el Anti-fling: mientras dura tu lanzamiento (X.fm.busyUntil) el Anti-fling se pausa solo y no lo
		--   cancela ni te devuelve a la posicion anterior; al terminar vuelve a proteger con normalidad.
		-- --------------------------------------------------------------------
		do
			local FM = X.fm
			local FLING_WINDOW = 1.2 -- segundos que el Anti-fling queda en pausa tras cada lanzamiento

			function FM.fire()
				local char = localplayer.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if not (root and hum) then return end
				local power = FM.power
				local angle = math.random() * math.pi * 2
				local direction = Vector3.new(math.cos(angle), math.random(40, 100) / 100, math.sin(angle)).Unit
				local launch = power * 12
				local spin = math.max(1, math.floor(power * 10))
				local function randomSpin()
					return Vector3.new(math.random(-spin, spin), math.random(-spin, spin), math.random(-spin, spin))
				end
				FM.busyUntil = os.clock() + FLING_WINDOW
				hum:ChangeState(Enum.HumanoidStateType.FallingDown)
				root.AssemblyLinearVelocity += direction * launch
				root.AssemblyAngularVelocity = randomSpin()
				task.spawn(function()
					for _ = 1, 4 do
						task.wait(0.05)
						if not root.Parent then return end
						root.AssemblyAngularVelocity = randomSpin()
					end
				end)
			end

			function FM.setButton(state) -- toggle "Fling me bind button"
				if state then
					X.btn.add("flingme", "FLING", FM.fire, 0.11)
				else
					X.btn.remove("flingme")
				end
			end

			table.insert(cleanups, function()
				FM.busyUntil = 0
				X.btn.remove("flingme")
			end)
		end

		-- --------------------------------------------------------------------
		-- [QBH v3.2] Shoot Flick (plugin "Shoot Murderer Detector + Flick" integrado de forma nativa)
		--   * Detector: enlaza el boton "Shoot Murderer" del juego (por nombre o por texto) en el PlayerGui. Usa un evento
		--     DescendantAdded + un escaneo inicial por pedazos (cede el frame cada 200 objetos) + un rescan lento de respaldo.
		--     La version original tambien miraba CoreGui y gethui(); aqui NO, para no enlazar por error nada del propio Hub.
		--   * Murderer: se mantiene en cache (X.fl.root) con findRole("Knife", "Murderer") cada 1.5 s; el clic nunca espera a la red.
		--   * Flick (RenderStepped, prioridad de camara + 1):
		--       - Humanize APAGADO = igual que el plugin: la camara apunta al Murderer de inmediato, se queda 1 frame y vuelve.
		--       - Humanize ENCENDIDO = movimiento natural: pequena reaccion al azar, avance con curva suave (ease-out) con un error
		--         de punteria que se reduce hasta cero, pausa breve y regreso suave a la vista original. La duracion del avance es
		--         0.045 s x el valor del slider (1 = la mas corta). Con valores altos el disparo puede salir antes de que llegue.
		--   * FOV check, Wall check y el circulo FOV visible, como en el plugin (borde dorado animado; se detiene con "Freeze").
		-- --------------------------------------------------------------------
		do
			local TweenService = game:GetService("TweenService")
			local FL = X.fl
			local K = {
				button = "Shoot Murderer", hold = 1, debounce = 0.15, step = "QBHFlickStep",
				priority = Enum.RenderPriority.Camera.Value + 1,
				idle = Color3.fromRGB(212, 175, 55), inside = Color3.fromRGB(60, 255, 120), outside = Color3.fromRGB(255, 70, 70),
			}
			K.target = string.lower(K.button)
			local bound, binds, V = {}, {}, {nextLook = 0}

			function FL.note(text) -- avisos de "por que no hubo flick" (toggle "Flick messages")
				if FL.debug then say(text) end
			end

			function FL.updateStats()
				if FL.status then pcall(function() FL.status:SetValue(tostring(FL.clicks), "info") end) end
			end

			function FL.refreshMurderer()
				local p = findRole("Knife", "Murderer", true)
				local hum = p and p.Character and p.Character:FindFirstChildOfClass("Humanoid")
				FL.root = (p and hum and hum.Health > 0) and rootOf(p) or nil
			end

			function FL.murdererRoot()
				local r = FL.root
				if r and r.Parent then return r end
				FL.refreshMurderer()
				return FL.root
			end

			-- ---- comprobaciones ----
			-- ¿El Murderer esta dentro del circulo FOV (centro de la pantalla)? Devuelve (dentro, distancia en pixeles)
			function FL.insideFov(cam, root)
				local v = cam:WorldToViewportPoint(root.Position)
				if v.Z <= 0 then return false, math.huge end -- detras de la camara = fuera
				local d = (Vector2.new(v.X, v.Y) - cam.ViewportSize / 2).Magnitude
				return d <= FL.fovRadius, d
			end

			-- ¿Hay una pared entre tu personaje y el Murderer? (ignora a todos los personajes y las partes sin colision)
			function FL.behindWall(root)
				local char = localplayer.Character
				local part = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
				local origin = part and part.Position or workspace.CurrentCamera.CFrame.Position
				local ignore = {root.Parent}
				for _, p in ipairs(Players:GetPlayers()) do
					if p.Character then ignore[#ignore + 1] = p.Character end
				end
				local params = RaycastParams.new()
				params.FilterType = Enum.RaycastFilterType.Exclude
				params.FilterDescendantsInstances = ignore
				params.RespectCanCollide = true
				return workspace:Raycast(origin, root.Position - origin, params) ~= nil
			end

			-- ---- flick ----
			function FL.stopStep()
				pcall(function() RunService:UnbindFromRenderStep(K.step) end)
				FL.flicking = false
			end

			local function easeOut(u) return 1 - (1 - math.clamp(u, 0, 1)) ^ 3 end
			local function easeInOut(u) return -(math.cos(math.pi * math.clamp(u, 0, 1)) - 1) / 2 end

			function FL.start(cam, root)
				FL.flicking = true
				local old = cam.CFrame
				if not FL.humanize then
					-- identico al plugin: apunta ya, mantiene K.hold frames y vuelve
					local aim = CFrame.lookAt(old.Position, root.Position)
					cam.CFrame = aim
					local frame = 0
					RunService:BindToRenderStep(K.step, K.priority, function()
						frame += 1
						if frame <= K.hold then
							cam.CFrame = aim
						else
							cam.CFrame = old
							FL.stopStep()
						end
					end)
					return
				end
				-- Humanize
				local glide = 0.045 * FL.level                       -- tiempo en llegar al Murderer
				local back = math.max(0.05, glide * 0.6)              -- tiempo en volver
				local delay = math.random() * 0.03                    -- reaccion
				local hold = 0.03 + math.random() * 0.03              -- pausa apuntando
				local dist = (root.Position - old.Position).Magnitude
				local miss = (Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5)).Unit * math.clamp(dist * 0.02, 0.3, 2.5)
				local rot = old.Rotation
				local t0 = os.clock()
				RunService:BindToRenderStep(K.step, K.priority, function()
					if not root.Parent then FL.stopStep() return end
					local t = os.clock() - t0
					local g = math.clamp((t - delay) / glide, 0, 1)   -- progreso del avance
					local w
					if t < delay then
						w = 0
					elseif t < delay + glide then
						w = easeOut(g)
					elseif t < delay + glide + hold then
						w = 1
					elseif t < delay + glide + hold + back then
						w = 1 - easeInOut((t - delay - glide - hold) / back)
					else
						cam.CFrame = CFrame.new(cam.CFrame.Position) * rot
						FL.stopStep()
						return
					end
					local pos = cam.CFrame.Position
					local aim = CFrame.lookAt(pos, root.Position + miss * (1 - g))
					cam.CFrame = CFrame.new(pos) * rot:Lerp(aim.Rotation, w)
				end)
			end

			function FL.fire()
				if FL.flicking then return end
				local root = FL.murdererRoot()
				if not root then say(T("MM2.Say.FlickNoMurderer")) return end
				local cam = workspace.CurrentCamera
				if not cam then return end
				if FL.wall and FL.behindWall(root) then FL.note(T("MM2.Say.FlickWall")) return end
				if FL.fovOn then
					local inside, dist = FL.insideFov(cam, root)
					if inside then FL.note(T("MM2.Say.FlickInside", nil, math.floor(dist), math.floor(FL.fovRadius))) return end
				end
				FL.start(cam, root)
			end

			function FL.onPressed()
				if not FL.on then return end
				local now = os.clock()
				if now - FL.lastPress < K.debounce then return end
				FL.lastPress = now
				FL.clicks += 1
				local ok, err = pcall(FL.fire)
				if not ok then
					FL.stopStep()
					warn("[QBH MM2 Flick] " .. tostring(err))
				end
				task.spawn(FL.updateStats)
			end

			-- ---- detector del boton ----
			local function matches(gui)
				if gui.Name == K.button then return true end
				if gui:IsA("TextButton") or gui:IsA("TextLabel") then
					local raw = gui.Text
					if #raw < 14 or #raw > 80 then return false end -- "Shoot Murderer" mide 14; con RichText algo mas
					local text = raw:gsub("<[^>]+>", ""):gsub("^%s+", ""):gsub("%s+$", "")
					return string.lower(text) == K.target
				end
				return false
			end

			local function bindButton(target)
				if bound[target] then return end
				bound[target] = true
				FL.count += 1
				if target:IsA("GuiButton") then binds[#binds + 1] = target.Activated:Connect(FL.onPressed) end
				-- respaldo: cualquier GuiObject (por si el juego no usa Activated); el antirrebote evita el doble disparo
				binds[#binds + 1] = target.InputBegan:Connect(function(input)
					local t = input.UserInputType
					if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then FL.onPressed() end
				end)
				binds[#binds + 1] = target.Destroying:Connect(function()
					if bound[target] then
						bound[target] = nil
						FL.count -= 1
					end
				end)
				say(T("MM2.Say.FlickBound", nil, target.Name))
			end

			local function tryBind(gui)
				if not gui.Parent or not matches(gui) then return end
				bindButton(gui:IsA("GuiButton") and gui or gui:FindFirstAncestorWhichIsA("GuiButton") or gui)
			end

			function FL.scan(token)
				local pg = localplayer:FindFirstChildOfClass("PlayerGui")
				if not pg then return end
				local ok, list = pcall(pg.GetDescendants, pg)
				if not ok then return end
				for i, gui in ipairs(list) do
					if not FL.on or token ~= FL.token then return end
					if gui:IsA("GuiObject") then tryBind(gui) end
					if i % 200 == 0 then task.wait() end -- cede el frame para evitar bajones
				end
			end

			function FL.reset() -- desconecta todo (sin avisos)
				FL.on = false
				FL.token += 1
				for _, c in ipairs(binds) do pcall(function() c:Disconnect() end) end
				table.clear(binds)
				table.clear(bound)
				FL.count = 0
				QBH.Perf.Remove("QBH.MM2.FlickScan")
				QBH.Perf.Remove("QBH.MM2.FlickRescan")
				FL.stopStep()
				FL.root = nil
			end

			function FL.setEnabled(state) -- toggle "Enable flick"
				if state == FL.on then return end
				FL.reset()
				if not state then
					say(T("MM2.Say.FlickOff"))
					return
				end
				FL.on = true
				local pg = localplayer:FindFirstChildOfClass("PlayerGui")
				if pg then
					binds[#binds + 1] = pg.DescendantAdded:Connect(function(inst)
						if FL.on and inst:IsA("GuiObject") and (FL.count == 0 or inst.Name == K.button) then task.defer(tryBind, inst) end
					end)
				end
				task.spawn(QBH.Safe, "MM2 flick scan", FL.scan, FL.token)
				QBH.Perf.Add("QBH.MM2.FlickRescan", function()
					if FL.count == 0 then task.spawn(QBH.Safe, "MM2 flick rescan", FL.scan, FL.token) end -- con el boton ya enlazado no hace falta
				end, {event = "Heartbeat", interval = 20})
				QBH.Perf.Add("QBH.MM2.FlickScan", function() FL.refreshMurderer() end, {event = "Heartbeat", interval = 1.5})
				FL.refreshMurderer()
				say(T("MM2.Say.FlickOn"))
			end

			-- ---- circulo FOV visible ----
			-- Borde dorado metalico animado. Relleno y punto: verde = Murderer DENTRO (sin flick) | rojo = FUERA (hace flick) | dorado = sin objetivo
			function FL.ringAnim()
				local frozen = FL.frozen or QBH.Perf.ReducedEffects == true
				for _, tw in ipairs({V.t1 or false, V.t2 or false}) do
					if tw then pcall(function() if frozen then tw:Pause() else tw:Play() end end) end
				end
			end

			function FL.destroyFov()
				QBH.Perf.Remove("QBH.MM2.FlickFov")
				for _, tw in ipairs({V.t1 or false, V.t2 or false}) do
					if tw then pcall(function() tw:Cancel() end) end
				end
				V.t1, V.t2 = nil, nil
				if V.gui then pcall(function() V.gui:Destroy() end) end
				V.gui, V.circle, V.marker, V.label, V.inner = nil, nil, nil, nil, nil
			end

			function FL.createFov()
				FL.destroyFov()
				local gui = Instance.new("ScreenGui")
				gui.Name = "QBHFlickFov"
				gui.ResetOnSpawn = false
				gui.IgnoreGuiInset = true -- mismo espacio que WorldToViewportPoint
				gui.DisplayOrder = 5
				gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				pcall(function() gui.ScreenInsets = Enum.ScreenInsets.None end)

				local circle = Instance.new("Frame")
				circle.Name = "Zone"
				circle.AnchorPoint = Vector2.new(0.5, 0.5)
				circle.Position = UDim2.fromScale(0.5, 0.5)
				circle.Size = UDim2.fromOffset(FL.fovRadius * 2, FL.fovRadius * 2)
				circle.BackgroundColor3 = K.idle
				circle.BackgroundTransparency = 0.95
				circle.BorderSizePixel = 0
				circle.Parent = gui
				local corner = Instance.new("UICorner")
				corner.CornerRadius = UDim.new(1, 0)
				corner.Parent = circle

				local ring = Instance.new("UIStroke")
				ring.Thickness = 3
				ring.Color = Color3.new(1, 1, 1) -- blanco: el UIGradient pone el color real
				ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				ring.Parent = circle
				local gradient = Instance.new("UIGradient")
				gradient.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 78, 18)),
					ColorSequenceKeypoint.new(0.18, Color3.fromRGB(184, 134, 11)),
					ColorSequenceKeypoint.new(0.34, Color3.fromRGB(232, 190, 70)),
					ColorSequenceKeypoint.new(0.46, Color3.fromRGB(255, 243, 176)),
					ColorSequenceKeypoint.new(0.52, Color3.fromRGB(255, 252, 225)),
					ColorSequenceKeypoint.new(0.60, Color3.fromRGB(226, 178, 56)),
					ColorSequenceKeypoint.new(0.78, Color3.fromRGB(150, 105, 20)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 78, 18)),
				})
				gradient.Parent = ring
				V.t1 = TweenService:Create(gradient, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})

				-- segundo aro, mas fino, por dentro y en sentido contrario
				local inner = Instance.new("Frame")
				inner.Name = "InnerRing"
				inner.AnchorPoint = Vector2.new(0.5, 0.5)
				inner.Position = UDim2.fromScale(0.5, 0.5)
				inner.Size = UDim2.new(1, -16, 1, -16)
				inner.BackgroundTransparency = 1
				inner.BorderSizePixel = 0
				inner.Visible = FL.fovRadius >= 40
				inner.Parent = circle
				local innerCorner = Instance.new("UICorner")
				innerCorner.CornerRadius = UDim.new(1, 0)
				innerCorner.Parent = inner
				local innerStroke = Instance.new("UIStroke")
				innerStroke.Thickness = 1.5
				innerStroke.Color = Color3.new(1, 1, 1)
				innerStroke.Transparency = 0.15
				innerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				innerStroke.Parent = inner
				local innerGradient = Instance.new("UIGradient")
				innerGradient.Color = gradient.Color
				innerGradient.Rotation = 360
				innerGradient.Parent = innerStroke
				V.t2 = TweenService:Create(innerGradient, TweenInfo.new(4.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 0})

				local label = Instance.new("TextLabel")
				label.Size = UDim2.fromScale(1, 1)
				label.BackgroundTransparency = 1
				label.Text = T("MM2.Flick.Inside")
				label.TextColor3 = Color3.fromRGB(255, 236, 160)
				label.TextSize = 14
				label.TextTransparency = 0.25
				label.TextStrokeTransparency = 0.5
				label.Visible = FL.fovRadius >= 60
				label.Parent = circle

				-- punto que sigue al Murderer en pantalla
				local marker = Instance.new("Frame")
				marker.AnchorPoint = Vector2.new(0.5, 0.5)
				marker.Size = UDim2.fromOffset(12, 12)
				marker.BackgroundColor3 = K.idle
				marker.BorderSizePixel = 0
				marker.Visible = false
				marker.Parent = gui
				local markerCorner = Instance.new("UICorner")
				markerCorner.CornerRadius = UDim.new(1, 0)
				markerCorner.Parent = marker

				if QBH.Capabilities.ProtectGui then pcall(QBH.Capabilities.ProtectGui, gui) end
				gui.Parent = QBH_ResolveGuiParent()
				V.gui, V.circle, V.marker, V.label, V.inner = gui, circle, marker, label, inner
				FL.ringAnim()

				-- colorea segun el Murderer este dentro o fuera (una tarea de Perf que solo existe mientras hay circulo)
				QBH.Perf.Add("QBH.MM2.FlickFov", function()
					local cam = workspace.CurrentCamera
					if not (cam and V.circle) then return end
					local root = FL.root
					if not (root and root.Parent) then
						local now = os.clock()
						if now >= V.nextLook then
							V.nextLook = now + 0.5
							FL.refreshMurderer()
							root = FL.root
						end
					end
					if not (root and root.Parent) then
						V.circle.BackgroundColor3 = K.idle
						V.marker.Visible = false
						return
					end
					local color = FL.insideFov(cam, root) and K.inside or K.outside
					V.circle.BackgroundColor3 = color
					local v = cam:WorldToViewportPoint(root.Position)
					if v.Z > 0 then
						V.marker.Position = UDim2.fromOffset(v.X, v.Y)
						V.marker.BackgroundColor3 = color
						V.marker.Visible = true
					else
						V.marker.Visible = false
					end
				end, {event = "RenderStepped"})
			end

			function FL.setFov(state) -- toggle "Show FOV"
				if state then FL.createFov() else FL.destroyFov() end
			end

			function FL.setRadius(value) -- slider "FOV size"
				value = tonumber(value)
				if not value then return end
				FL.fovRadius = value
				if V.circle then V.circle.Size = UDim2.fromOffset(value * 2, value * 2) end
				if V.label then V.label.Visible = value >= 60 end
				if V.inner then V.inner.Visible = value >= 40 end
			end

			function FL.setFrozen(state) -- toggle "Freeze FOV border"
				FL.frozen = state
				FL.ringAnim()
			end

			table.insert(cleanups, function()
				FL.reset()
				FL.destroyFov()
			end)
		end

		-- --------------------------------------------------------------------
		-- Interfaz (misma API publica que cualquier modulo de ODH)
		-- [QBH v3] Cada seccion va dentro de do ... end: run() esta cerca del limite de 200 locales y asi las variables de cada
		-- seccion se liberan al terminar. Los nombres de los controles (y de las secciones) siguen siendo los literales ingleses
		-- del original porque son los ids de configuracion; se traducen con API.RegisterTranslations. Los parrafos de ayuda
		-- usan IDs "MM2.Help.*" (los textos largos no caben como clave de un diccionario).
		-- --------------------------------------------------------------------
		QBH.I18n.Add("en", {
			["MM2.Say.NoRoles"] = "No roles yet. Waiting for roles...",
			["MM2.Say.NoLobby"] = "No lobby to teleport to.",
			["MM2.Say.NoMap"] = "No map to teleport to.",
			["MM2.Say.NoDropTp"] = "No dropped gun to be teleported to.",
			["MM2.Say.NoDropGrab"] = "No dropped gun to grab.",
			["MM2.Say.HaveGun"] = "You already have a gun.",
			["MM2.Say.GrabFail"] = "Could not grab the gun.",
			["MM2.Say.AuraNeedsTouch"] = "Gun aura needs firetouchinterest, which your executor does not support.",
			["MM2.Say.NoCal"] = "Not enough calibration data yet (%d/%d).",
			["MM2.Say.SlidersSet"] = "Sliders set to window %.2f, acceleration %.2f.",
			["MM2.Say.CalCleared"] = "Calibration data cleared.",
			["MM2.Say.SmartRestored"] = "Smart prediction settings restored.",
			["MM2.Say.KnifeRestored"] = "Knife prediction settings restored.",
			["MM2.Say.KnifeCopied"] = "Gun prediction settings copied to the knife.",
			["MM2.KS.Saved"] = "Saved in MM2/KnifePrediction.json",
			["MM2.KS.NotSaved"] = "Not saved yet (defaults)",
			["MM2.KS.NoStorage"] = "Cannot save (storage unavailable)",
			["MM2.Help.ShootOffset"] = "Re-aims the gun / knife to the target's predicted position. Recommended: 2.8. Above 5 it may miss; below 0 it shoots behind the walking direction. With Smart prediction on, it sets the base look-ahead time (offset / 9 seconds).",
			["MM2.Help.PingMult"] = "Makes the offset grow with your latency. 1 means no adjustment (default). Only used by the original formula (Smart prediction off or without data); Smart prediction uses Latency compensation instead.",
			["MM2.Help.Smart"] = "Tracks every player's movement (position history, filtered velocity, where they are steering, jumps, walls) and aims where they will be. Off = the original linear formula. Until it has about 0.15 s of data on a target it also falls back to the original formula.",
			["MM2.Help.Mode"] = "Exact: uses your sliders exactly as set; auto-calibration only measures and suggests. Guided: your sliders are the starting point and the prediction is pulled toward the learned values by 'Guided influence' (needs learned data, otherwise it equals Exact).",
			["MM2.Help.Autocal"] = "While ON it watches a moving target (the murderer, or the nearest player), compares each prediction with where the player really ended up, and learns the best history window and acceleration weight. It does NOT learn the lead (offset): that depends on the server's real delay, so adjust it by hand and watch the kills/shots counter.",
			["MM2.Help.Manual"] = "History window + Velocity smoothing: how much past movement is used (more smoothing = steadier but slower to react). Acceleration weight: extrapolates speeding up / braking; it hurts against instant direction changes, so 0-0.25 is safer. Move-intent weight: how much the aim follows where the player is steering (the best single improvement in testing).",
			["MM2.Help.Manual2"] = "Latency compensation: lengthens the lead when your ping is above 'Reference ping'. Jump weight: scales the predicted arc while airborne. Avoid walls: stops the aim before walls and floors.",
			["MM2.Help.QuickDraw"] = "Takes the gun out, fires and puts it away a few milliseconds later (only if you weren't already holding it). The aim is calculated exactly as before. If shots stop registering, raise the holster delay.",
			["MM2.Help.GunWall"] = "Cancels the shot when there is a wall between you and the target. 'Players block shots' also cancels it when another player is in the line of fire. Gun Wallbang ignores both checks.",
			["MM2.Help.KnifePred1"] = "The knife flies at about 100 studs/s (80-120), roughly 6 times faster than a player walking at 16. Flight time = distance / speed, so the lead grows with distance: about 1-2 studs at 10-20 studs away, 6 at 40 and 11 at 70. It uses the same player tracking as the gun and solves the flight time iteratively.",
			["MM2.Help.KnifePred2"] = "Calibrate 'Knife speed' if you keep missing in one direction: lower it to lead more, raise it to lead less. The prediction settings themselves (window, acceleration, intent, latency, jumps, walls) live in the 'Knife prediction' section.",
			["MM2.Help.SpeedComp"] = "Adds 25-50% to the lead (set by the boost slider) for targets that are faster than normal. 'Reduce lead when zig-zagging' scales the lead down (to 60%) when the target changed direction in the last 0.4 s. With Smart knife prediction off the old formula is used (Shoot position offset + 1).",
			["MM2.Help.ThrowAnim"] = "Before the knife leaves, your character plays the knife's charge animation (about 1 second) and the knife is thrown when it ends, with the prediction and options calculated at that exact moment. The throw animation plays as it leaves. If the knife is put away or you die during the charge, nothing is thrown. Off = instant throw.",
			["MM2.Help.ClosestAim"] = "Only players inside the circle (centered on the screen) can be targeted. Shift lock ON: the one closest to your crosshair. Shift lock OFF: the nearest to you inside the circle. If nobody is inside, nothing is thrown. The circle turns green with a dot on the player it would hit. Wall check / players-block also decide who counts as visible.",
			["MM2.Help.GrabGun"] = "Grab dropped gun and Auto grab gun touch the dropped gun directly (same method as NTP) instead of teleporting you; without firetouchinterest they fall back to the old teleport. Gun aura grabs the gun automatically whenever it is within the radius. If the server ignores the grab from far away, lower the radius.",
			["MM2.Help.Coins"] = "Deletes every coin on your client to reduce load (also the ones created outside the map's CoinContainer: anything named Coin..., Coin_Server, CoinVisual) and deletes new ones as they appear, each round and each map. Only affects what you see; it cannot be undone until the next round. It tells you how many coins it deleted.",
			["MM2.Help.AntiFling"] = "Players can no longer push you physically (their body parts stop colliding with you) and any impossible launch speed is cancelled and rolled back to your last safe position. It pauses by itself for about a second after each Fling me so it does not stop you. It is a best-effort defense, not a guarantee.",
			["MM2.Help.FlingMe"] = "Fling me launches YOUR OWN character in a random direction with a spin (it only affects your client). Turn on the bind button to show a round FLING button that you can drag anywhere; tap it to fling yourself. The slider sets the power (1-100). It works together with Anti-fling: Anti-fling pauses for about a second after each fling so it does not cancel it, then protects you again. High power can send you out of the map.",
			["MM2.Say.FlickOn"] = "Flick on Shoot Murderer enabled.",
			["MM2.Say.FlickOff"] = "Flick on Shoot Murderer disabled.",
			["MM2.Say.FlickBound"] = "Button linked: %s",
			["MM2.Say.FlickNoMurderer"] = "Murderer not found!",
			["MM2.Say.FlickWall"] = "Wall check: the murderer is behind a wall, no flick.",
			["MM2.Say.FlickInside"] = "FOV: inside (%dpx of %dpx), no flick.",
			["MM2.Flick.Inside"] = "INSIDE\nno flick",
			["MM2.Help.Flick"] = "When you press the game's Shoot Murderer button, the camera snaps to the murderer so the shot goes at them. Enable flick looks for that button in the game interface and tells you when it is linked. FOV: with the murderer inside the circle (center of the screen) there is no flick, outside it does. Show FOV draws the circle (green = murderer inside, red = outside, gold = no target). Wall check: no flick if there is a wall between you and the murderer. Humanize: instead of snapping instantly, the camera glides to the murderer with a short random reaction and a small aiming error that fades out, then eases back. Flick duration (only with Humanize): 1 is the shortest glide; higher values make it longer and softer, but the shot may leave before the camera arrives. Flick messages shows why a flick was skipped.",
			["MM2.Help.KnifeInd"] = "ON = the knife uses the settings of this section; OFF = it uses the gun's 'Smart prediction' settings (as in v2). Player tracking (history and velocity smoothing) is shared with the gun, and Guided mode also uses what auto-calibration learned. Settings are saved in MM2/KnifePrediction.json.",
			["MM2.Help.KnifeLead"] = "Lead scale multiplies the lead the knife calculates: 1 = unchanged, above 1 aims further ahead, below 1 aims closer. It stacks with 'Speed compensation' and 'Reduce lead when zig-zagging'. 'Copy gun prediction settings' starts from the gun's values; 'Reset knife prediction' restores the defaults.",
			["MM2.Help.Wall"] = "UNTESTED. The Shoot remote receives the bullet's origin; Wallbang moves it so nothing is between the origin and the murderer. At target: next to them (ignores walls, doors, boxes and players, like Instakill). Near target: a few studs away. Past last obstacle: just after the last wall. The server may reject or detect it.",
			["MM2.Help.Dup"] = "UNTESTED visual effect. Copies the model into your other hand. Raise: tilts the shoulder (knife: other arm; gun: both arms; adjust the angle live). Copy animations: mirrors your right arm's movement and the weapon parts' movement onto the left, so charge, throw, stab and reload show on both sides. Model rotation (degrees) and position (1/100 stud) turn and move the copy in your other hand live; 'reset' restores the defaults and 'Copy ... values' copies your current adjust so it can be built in. If something fails, equip the weapon, turn the effect on and press 'Diagnose double weapons': it reports what was found and whether the arm and pose hold. The effect re-checks itself every half second. It is local (others may not see it) and replaces the left arm's walk swing while active.",
		})
		QBH.I18n.Add("es", {
			["MM2.Say.NoRoles"] = "Aún no hay roles. Esperando los roles...",
			["MM2.Say.NoLobby"] = "No hay lobby al que teletransportarse.",
			["MM2.Say.NoMap"] = "No hay mapa al que teletransportarse.",
			["MM2.Say.NoDropTp"] = "No hay arma caída a la que teletransportarse.",
			["MM2.Say.NoDropGrab"] = "No hay arma caída que recoger.",
			["MM2.Say.HaveGun"] = "Ya tienes una pistola.",
			["MM2.Say.GrabFail"] = "No se pudo recoger el arma.",
			["MM2.Say.AuraNeedsTouch"] = "El aura de arma necesita firetouchinterest, que tu ejecutor no soporta.",
			["MM2.Say.NoCal"] = "Aún no hay suficientes datos de calibración (%d/%d).",
			["MM2.Say.SlidersSet"] = "Sliders ajustados a ventana %.2f, aceleración %.2f.",
			["MM2.Say.CalCleared"] = "Datos de calibración borrados.",
			["MM2.Say.SmartRestored"] = "Ajustes de la predicción inteligente restaurados.",
			["MM2.Say.KnifeRestored"] = "Ajustes de la predicción del cuchillo restaurados.",
			["MM2.Say.KnifeCopied"] = "Ajustes de predicción de la pistola copiados al cuchillo.",
			["MM2.KS.Saved"] = "Guardado en MM2/KnifePrediction.json",
			["MM2.KS.NotSaved"] = "Aún sin guardar (valores por defecto)",
			["MM2.KS.NoStorage"] = "No se puede guardar (sin almacenamiento)",
			["MM2.Help.ShootOffset"] = "Reapunta la pistola / el cuchillo a la posición predicha del objetivo. Recomendado: 2.8. Por encima de 5 puede fallar; por debajo de 0 dispara detrás de la dirección en que camina. Con la predicción inteligente activa fija el tiempo base de anticipación (desfase / 9 segundos).",
			["MM2.Help.PingMult"] = "Hace crecer el desfase con tu latencia. 1 = sin ajuste (por defecto). Solo lo usa la fórmula original (predicción inteligente apagada o sin datos); la predicción inteligente usa la compensación de latencia.",
			["MM2.Help.Smart"] = "Sigue el movimiento de cada jugador (historial de posiciones, velocidad filtrada, hacia dónde dirige, saltos, paredes) y apunta a donde estará. Apagada = fórmula lineal original. Hasta tener unos 0.15 s de datos del objetivo también usa la fórmula original.",
			["MM2.Help.Mode"] = "Exact: usa tus sliders tal cual; la autocalibración solo mide y sugiere. Guided: tus sliders son el punto de partida y la predicción se acerca a lo aprendido según 'Guided influence' (necesita datos aprendidos; si no, es igual a Exact).",
			["MM2.Help.Autocal"] = "Encendida, observa a un objetivo en movimiento (el asesino o el jugador más cercano), compara cada predicción con dónde terminó el jugador y aprende la mejor ventana de historial y el mejor peso de aceleración. NO aprende el avance (desfase): depende del retraso real del servidor; ajústalo a mano y mira el contador de bajas/disparos.",
			["MM2.Help.Manual"] = "Ventana de historial + suavizado de velocidad: cuánto movimiento pasado se usa (más suavizado = más estable pero reacciona más lento). Peso de aceleración: extrapola aceleración y frenado; falla ante cambios bruscos de dirección, así que 0-0.25 es más seguro. Peso de intención: cuánto sigue la puntería hacia dónde dirige el jugador (la mejor mejora en las pruebas).",
			["MM2.Help.Manual2"] = "Compensación de latencia: alarga el avance cuando tu ping supera el 'Ping de referencia'. Peso de salto: escala el arco predicho en el aire. Evitar paredes: detiene la puntería antes de paredes y suelos.",
			["MM2.Help.QuickDraw"] = "Saca la pistola, dispara y la guarda unos milisegundos después (solo si no la tenías ya en la mano). La puntería se calcula igual que antes. Si dejan de registrarse los disparos, sube el retraso al guardar.",
			["MM2.Help.GunWall"] = "Cancela el disparo si hay una pared entre tú y el objetivo. 'Los jugadores bloquean disparos' también lo cancela si otro jugador está en la línea de fuego. Gun Wallbang ignora ambas comprobaciones.",
			["MM2.Help.KnifePred1"] = "El cuchillo vuela a unos 100 studs/s (80-120), unas 6 veces más rápido que un jugador caminando a 16. Tiempo de vuelo = distancia / velocidad, así que el avance crece con la distancia: 1-2 studs a 10-20 studs, 6 a 40 y 11 a 70. Usa el mismo seguimiento de jugadores que la pistola y resuelve el tiempo de vuelo por iteración.",
			["MM2.Help.KnifePred2"] = "Calibra 'Velocidad del cuchillo' si fallas siempre hacia un lado: bájala para adelantarte más, súbela para adelantarte menos. Los ajustes de predicción (ventana, aceleración, intención, latencia, saltos, paredes) están en la sección 'Predicción del cuchillo'.",
			["MM2.Help.SpeedComp"] = "Suma 25-50% al avance (según el slider) para objetivos más rápidos de lo normal. 'Reducir el avance si hace zigzag' lo baja (al 60%) si el objetivo cambió de dirección en los últimos 0.4 s. Con la predicción del cuchillo apagada se usa la fórmula antigua (desfase del disparo + 1).",
			["MM2.Help.ThrowAnim"] = "Antes de salir el cuchillo, tu personaje reproduce la animación de carga (cerca de 1 segundo) y el cuchillo se lanza al terminar, con la predicción y las opciones calculadas en ese instante. La animación de lanzamiento suena al salir. Si guardas el cuchillo o mueres durante la carga, no se lanza. Apagado = lanzamiento instantáneo.",
			["MM2.Help.ClosestAim"] = "Solo se puede apuntar a jugadores dentro del círculo (centrado en la pantalla). Shift lock ON: el más cercano a tu mira. Shift lock OFF: el más cercano a ti dentro del círculo. Si no hay nadie dentro, no se lanza nada. El círculo se pone verde con un punto sobre el jugador al que daría. La comprobación de paredes/jugadores también decide quién cuenta como visible.",
			["MM2.Help.GrabGun"] = "Recoger arma caída y Recoger automáticamente tocan el arma directamente (mismo método que NTP) en vez de teletransportarte; sin firetouchinterest usan el teletransporte antiguo. El aura recoge el arma sola cuando está dentro del radio. Si el servidor ignora el toque desde lejos, baja el radio.",
			["MM2.Help.Coins"] = "Borra todas las monedas en tu cliente para reducir la carga (también las que se crean fuera del CoinContainer del mapa: cualquier objeto llamado Coin..., Coin_Server, CoinVisual) y borra las nuevas al aparecer, en cada ronda y cada mapa. Solo afecta a lo que ves; no se puede deshacer hasta la próxima ronda. Te avisa cuántas monedas borró.",
			["MM2.Help.AntiFling"] = "Los jugadores ya no pueden empujarte físicamente (sus partes dejan de colisionar contigo) y cualquier velocidad de lanzamiento imposible se anula y te devuelve a tu última posición segura. Se pausa solo durante un segundo tras cada Fling me para no estorbarte. Es una defensa de mejor esfuerzo, no una garantía.",
			["MM2.Help.FlingMe"] = "Fling me lanza TU PROPIO personaje en una dirección aleatoria con giro (solo afecta a tu cliente). Activa el botón flotante para mostrar un botón redondo FLING que puedes arrastrar a cualquier parte; púlsalo para lanzarte. El slider ajusta la potencia (1-100). Funciona junto con el Anti-fling: el Anti-fling se pausa durante un segundo tras cada lanzamiento para no cancelarlo y luego vuelve a protegerte. Con potencia alta puedes salir del mapa.",
			["MM2.Say.FlickOn"] = "Flick en Shoot Murderer activado.",
			["MM2.Say.FlickOff"] = "Flick en Shoot Murderer desactivado.",
			["MM2.Say.FlickBound"] = "Botón enlazado: %s",
			["MM2.Say.FlickNoMurderer"] = "¡No se encontró al asesino!",
			["MM2.Say.FlickWall"] = "Wall check: el asesino está detrás de una pared, sin flick.",
			["MM2.Say.FlickInside"] = "FOV: dentro (%dpx de %dpx), sin flick.",
			["MM2.Flick.Inside"] = "DENTRO\nsin flick",
			["MM2.Help.Flick"] = "Al pulsar el botón Shoot Murderer del juego, la cámara salta hacia el asesino para que el disparo vaya hacia él. Enable flick busca ese botón en la interfaz del juego y avisa cuando lo enlaza. FOV: con el asesino dentro del círculo (centro de la pantalla) no hay flick, fuera sí. Show FOV dibuja el círculo (verde = asesino dentro, rojo = fuera, dorado = sin objetivo). Wall check: no hace flick si hay una pared entre tú y el asesino. Humanize: en vez de saltar al instante, la cámara se desliza hacia el asesino con una pequeña reacción al azar y un leve error de puntería que desaparece, y luego vuelve suave. Duración del flick (solo con Humanize): 1 es el deslizamiento más corto; valores altos lo hacen más largo y suave, pero el disparo puede salir antes de que la cámara llegue. Flick messages avisa por qué se omitió un flick.",
			["MM2.Help.KnifeInd"] = "ON = el cuchillo usa los ajustes de esta sección; OFF = usa los de la 'Predicción inteligente' de la pistola (como en la v2). El seguimiento de jugadores (historial y suavizado de velocidad) se comparte con la pistola, y el modo Guided también usa lo aprendido por la autocalibración. Se guarda en MM2/KnifePrediction.json.",
			["MM2.Help.KnifeLead"] = "La escala de avance multiplica el avance que calcula el cuchillo: 1 = sin cambios, más de 1 apunta más adelante, menos de 1 más cerca. Se suma a 'Compensación de velocidad' y 'Reducir el avance si hace zigzag'. 'Copiar ajustes de la pistola' parte de los valores de la pistola; 'Restaurar predicción del cuchillo' vuelve a los valores por defecto.",
			["MM2.Help.Wall"] = "SIN PROBAR. El remote Shoot recibe el origen de la bala; Wallbang lo mueve para que no haya nada entre el origen y el asesino. At target: junto a él (ignora paredes, puertas, cajas y jugadores, como Instakill). Near target: a unos studs. Past last obstacle: justo después de la última pared. El servidor puede rechazarlo o detectarlo.",
			["MM2.Help.Dup"] = "Efecto visual SIN PROBAR. Copia el modelo en tu otra mano. Subir brazo: inclina el hombro (cuchillo: el otro brazo; pistola: los dos; el ángulo se ajusta en vivo). Copiar animaciones: refleja en el izquierdo el movimiento de tu brazo derecho y el de las piezas del arma, así carga, lanzamiento, apuñalar y recargar se ven en ambos lados. Rotación (grados) y posición (1/100 de stud) del modelo giran y mueven la copia en tu otra mano en vivo; 'restaurar' vuelve a los valores por defecto y 'Copiar valores' copia tu ajuste actual para integrarlo de forma nativa. Si algo falla, equipa el arma, activa el efecto y pulsa 'Diagnosticar armas dobles': dice qué encontró y si el brazo y la pose se mantienen. El efecto se revisa solo cada medio segundo. Es local (otros pueden no verlo) y sustituye el vaivén del brazo izquierdo al caminar.",
		})

		-- Traducciones de los nombres de los controles (literal inglés -> español). Lo que falta se ve en inglés.
		do
			local ES = {
				["Roles, dropped gun and traps"] = "Roles, arma caída y trampas",
				["Player ESP"] = "ESP de jugadores", ["Dropped gun ESP"] = "ESP del arma caída", ["Trap ESP"] = "ESP de trampas",
				["Hide my own ESP"] = "Ocultar mi propio ESP",
				["Tools"] = "Herramientas", ["Sheriff and murderer helpers"] = "Ayudas de sheriff y asesino",
				["Shoot murderer"] = "Disparar al asesino", ["Delayed shoot murderer"] = "Disparo retrasado al asesino",
				["Knife throw to closest"] = "Lanzar cuchillo al más cercano", ["Auto knife throw"] = "Lanzamiento automático de cuchillo",
				["Shoot position offset"] = "Desfase de posición del disparo", ["Offset-to-ping multiplier"] = "Multiplicador desfase-ping",
				["Shoot offset"] = "Desfase de disparo", ["Round timer"] = "Temporizador de ronda",
				["Smart prediction"] = "Predicción inteligente", ["Better aim for the gun and the knife"] = "Mejor puntería para la pistola y el cuchillo",
				["Settings mode"] = "Modo de ajustes", ["Guided influence"] = "Influencia guiada", ["Auto-calibration"] = "Autocalibración",
				["Calibration"] = "Calibración", ["Learned"] = "Aprendido", ["Shots"] = "Disparos",
				["History window (s)"] = "Ventana de historial (s)", ["Velocity smoothing"] = "Suavizado de velocidad",
				["Acceleration weight"] = "Peso de aceleración", ["Move-intent weight"] = "Peso de intención de movimiento",
				["Latency compensation"] = "Compensación de latencia", ["Reference ping (ms)"] = "Ping de referencia (ms)",
				["Jump / gravity weight"] = "Peso de salto / gravedad", ["Avoid walls"] = "Evitar paredes",
				["Wall margin (studs)"] = "Margen de pared (studs)", ["Manual tuning"] = "Ajuste manual", ["Manual tuning: more"] = "Ajuste manual: más",
				["Apply learned values to sliders"] = "Aplicar valores aprendidos a los sliders", ["Reset learning"] = "Reiniciar aprendizaje",
				["Reset smart settings"] = "Restaurar ajustes inteligentes",
				["Gun options"] = "Opciones de la pistola", ["Applies to Shoot murderer and Delayed shoot"] = "Se aplica a Shoot murderer y Delayed shoot",
				["Quick draw (equip, shoot, holster)"] = "Quick draw (sacar, disparar, guardar)", ["Holster delay (ms)"] = "Retraso al guardar (ms)",
				["Quick draw"] = "Quick draw", ["Gun wall check"] = "Comprobación de paredes de la pistola",
				["Gun: players block shots"] = "Pistola: los jugadores bloquean disparos", ["Wall check"] = "Comprobación de paredes",
				["Knife options"] = "Opciones del cuchillo", ["Applies to Knife throw to closest and Auto knife throw"] = "Se aplica a Knife throw to closest y Auto knife throw",
				["Aim mode"] = "Modo de apuntado", ["Smart knife prediction"] = "Predicción inteligente del cuchillo",
				["Knife speed (studs/s)"] = "Velocidad del cuchillo (studs/s)", ["Speed compensation"] = "Compensación de velocidad",
				["Speed compensation boost (%)"] = "Refuerzo de compensación de velocidad (%)", ["Reduce lead when zig-zagging"] = "Reducir el avance si hace zigzag",
				["Knife prediction"] = "Predicción del cuchillo", ["Throw animations (charge + throw)"] = "Animaciones de lanzamiento (carga + lanzamiento)",
				["Throw animations"] = "Animaciones de lanzamiento", ["Knife wall check"] = "Comprobación de paredes del cuchillo",
				["Knife: players block throws"] = "Cuchillo: los jugadores bloquean lanzamientos", ["Closest to aim (FOV)"] = "Más cercano a la mira (FOV)",
				["Aim FOV size (px)"] = "Tamaño del FOV de apuntado (px)", ["Show FOV circle"] = "Mostrar círculo FOV",
				["Freeze FOV border"] = "Congelar borde del FOV", ["Closest to aim"] = "Más cercano a la mira",
				-- secciones y controles nuevos de la v3
				["Its own settings, separate from the gun"] = "Ajustes propios, separados de la pistola",
				["Independent knife prediction"] = "Predicción de cuchillo independiente", ["Knife settings mode"] = "Modo de ajustes del cuchillo",
				["Knife guided influence"] = "Influencia guiada del cuchillo", ["Knife history window (s)"] = "Ventana de historial del cuchillo (s)",
				["Knife acceleration weight"] = "Peso de aceleración del cuchillo", ["Knife move-intent weight"] = "Peso de intención del cuchillo",
				["Knife latency compensation"] = "Compensación de latencia del cuchillo", ["Knife reference ping (ms)"] = "Ping de referencia del cuchillo (ms)",
				["Knife jump / gravity weight"] = "Peso de salto / gravedad del cuchillo", ["Knife avoid walls"] = "El cuchillo evita paredes",
				["Knife wall margin (studs)"] = "Margen de pared del cuchillo (studs)", ["Knife lead scale"] = "Escala de avance del cuchillo",
				["Knife prediction file"] = "Archivo de predicción del cuchillo", ["Copy gun prediction settings"] = "Copiar ajustes de la pistola",
				["Reset knife prediction"] = "Restaurar predicción del cuchillo", ["Knife prediction: more"] = "Predicción del cuchillo: más",
				["Gun Wallbang"] = "Gun Wallbang", ["Piercer bullet - UNTESTED"] = "Bala perforadora - SIN PROBAR",
				["Gun Wallbang (piercer bullet)"] = "Gun Wallbang (bala perforadora)", ["Wallbang origin"] = "Origen del Wallbang",
				["Wallbang distance to target (studs)"] = "Distancia al objetivo del Wallbang (studs)",
				["Wallbang margin after wall (studs)"] = "Margen tras la pared del Wallbang (studs)",
				["Double weapons"] = "Armas dobles", ["Visual effect - UNTESTED"] = "Efecto visual - SIN PROBAR",
				["Double knife"] = "Cuchillo doble", ["Double knife: raise other arm"] = "Cuchillo doble: subir el otro brazo",
				["Double knife: copy animations"] = "Cuchillo doble: copiar animaciones", ["Double knife arm angle"] = "Ángulo del brazo del cuchillo doble",
				["Double gun"] = "Pistola doble", ["Double gun: raise both arms"] = "Pistola doble: subir los dos brazos",
				["Double gun: copy animations (reload...)"] = "Pistola doble: copiar animaciones (recarga...)", ["Double gun arm angle"] = "Ángulo de los brazos de la pistola doble",
				["Double weapons: how it works"] = "Armas dobles: cómo funciona",
				["Double knife model rotation X"] = "Cuchillo doble: rotación del modelo X", ["Double knife model rotation Y"] = "Cuchillo doble: rotación del modelo Y",
				["Double knife model rotation Z"] = "Cuchillo doble: rotación del modelo Z",
				["Double knife model position X (1/100 stud)"] = "Cuchillo doble: posición del modelo X (1/100 stud)",
				["Double knife model position Y (1/100 stud)"] = "Cuchillo doble: posición del modelo Y (1/100 stud)",
				["Double knife model position Z (1/100 stud)"] = "Cuchillo doble: posición del modelo Z (1/100 stud)",
				["Double knife: reset model adjust"] = "Cuchillo doble: restaurar ajuste del modelo",
				["Double gun model rotation X"] = "Pistola doble: rotación del modelo X", ["Double gun model rotation Y"] = "Pistola doble: rotación del modelo Y",
				["Double gun model rotation Z"] = "Pistola doble: rotación del modelo Z",
				["Double gun model position X (1/100 stud)"] = "Pistola doble: posición del modelo X (1/100 stud)",
				["Double gun model position Y (1/100 stud)"] = "Pistola doble: posición del modelo Y (1/100 stud)",
				["Double gun model position Z (1/100 stud)"] = "Pistola doble: posición del modelo Z (1/100 stud)",
				["Double gun: reset model adjust"] = "Pistola doble: restaurar ajuste del modelo",
				["Copy double weapon model adjust values"] = "Copiar valores del ajuste de las armas dobles",
				["Diagnose double weapons"] = "Diagnosticar armas dobles",
				["Teleport and info"] = "Teletransporte e info", ["Teleport to lobby"] = "Ir al lobby", ["Teleport to map"] = "Ir al mapa",
				["Teleport to dropped gun"] = "Ir al arma caída", ["Grab dropped gun"] = "Recoger arma caída",
				["Auto grab gun on drop"] = "Recoger arma automáticamente al caer", ["Gun aura"] = "Aura de arma",
				["Gun aura radius (studs)"] = "Radio del aura de arma (studs)", ["Grab gun / Gun aura"] = "Recoger arma / Aura de arma",
				["Performance and protection"] = "Rendimiento y protección", ["Disable coins"] = "Desactivar monedas",
				["Fling me bind button"] = "Botón flotante de Fling me", ["Fling me power"] = "Potencia de Fling me", ["Fling me"] = "Fling me",
				["Shoot flick"] = "Shoot flick", ["Aims the camera at the murderer when you press Shoot Murderer"] = "Apunta la cámara al asesino cuando pulsas Shoot Murderer",
				["Enable flick"] = "Activar flick", ["Enable FOV"] = "Activar FOV", ["FOV size"] = "Tamaño del FOV", ["Show FOV"] = "Mostrar FOV",
				["Freeze FOV border"] = "Detener el borde del FOV", ["Flick wall check"] = "Wall check del flick", ["Humanize"] = "Humanize (más natural)",
				["Flick duration (1 = shortest)"] = "Duración del flick (1 = más corto)", ["Flick messages"] = "Mensajes del flick",
				["Detected clicks"] = "Clics detectados",
				["These can get you reported or kicked"] = "Esto puede hacer que te reporten o te expulsen",
				["Instakill murderer as sheriff"] = "Matar al asesino al instante como sheriff",
				["Kill closest player as murderer"] = "Matar al jugador más cercano como asesino",
				["Murderer kill aura"] = "Aura de muerte del asesino",
				["Auto speed glitch"] = "Speed glitch automático", ["Auto SG: sideways only"] = "SG automático: solo de lado",
				["Auto SG: speed (0-255)"] = "SG automático: velocidad (0-255)", ["Legit SG bind button"] = "Botón flotante del SG legit",
				["Legit SG: speed (0-255)"] = "SG legit: velocidad (0-255)", ["Legit SG: button size (%)"] = "SG legit: tamaño del botón (%)",
				["Legit SG: sideways only"] = "SG legit: solo de lado", ["Legit SG: emote"] = "SG legit: emote",
				["Legit SG: custom emote ID"] = "SG legit: ID de emote propio", ["Speed glitch"] = "Speed glitch",
			}
			API.RegisterTranslations({default = "en", languages = {es = ES}})
		end

		-- Exponer lo necesario para diagnostico (solo lectura de los ajustes de la prediccion del cuchillo)
		if QBH.MM2 then
			QBH.MM2.KnifePrediction = {
				Get = function() return table.clone(KS.v) end,
				Reset = function() KS.reset() end,
				File = KS.file,
			}
		end

		local tab = API.CreateTab("Murder Mystery 2")

		do -- ESP
			local espSec = tab:AddSection("ESP", "Roles, dropped gun and traps")
			espSec:AddToggle("Player ESP", act("player esp", function(state)
				playerESP = state
				if not state then esp:RemoveGroup("players") return end
				if not findMurderer() and not findSheriff() then
					say(T("MM2.Say.NoRoles"))
					local started = tick()
					repeat task.wait(1) until not alive or not playerESP or findMurderer() or findSheriff() or tick() - started > 60
				end
				reloadESP()
			end))
			espSec:AddToggle("Dropped gun ESP", act("gun esp", function(state)
				gunESP = state
				if not state then esp:RemoveGroup("gun") return end
				local map = getMap()
				local drop = map and map:FindFirstChild("GunDrop")
				if drop then
					addGunESP(drop)
					say(T("MM2.Say.GunDropped"))
				end
			end))
			espSec:AddToggle("Trap ESP", act("trap esp", function(state)
				trapESP = state
				if not state then esp:RemoveGroup("trap") return end
				for _, v in ipairs(workspace:GetDescendants()) do
					if isTrap(v) then
						v.Transparency = 0
						addTrapESP(v)
					end
				end
			end))
			espSec:AddToggle("Hide my own ESP", act("hide my esp", function(state)
				hideMyESP = state
				reloadESP()
			end))
		end

		do -- Tools
			local toolsSec = tab:AddSection("Tools", "Sheriff and murderer helpers")
			toolsSec:AddButton("Shoot murderer", act("shoot", shootTarget))
			toolsSec:AddButton("Delayed shoot murderer", act("delayed shoot", delayedShoot))
			toolsSec:AddButton("Knife throw to closest", act("knife throw", function() knifeThrow(false) end))
			toolsSec:AddToggle("Auto knife throw", function(state) autoKnife = state end)
			local offsetSlider = toolsSec:AddSlider("Shoot position offset", 0, 5, 2.8, function(v) shootOffset = v end)
			shootOffset = offsetSlider.Value
			local pingSlider = toolsSec:AddSlider("Offset-to-ping multiplier", 0, 5, 1, function(v) pingMult = v end)
			pingMult = pingSlider.Value
			toolsSec:AddParagraph("Shoot offset", "MM2.Help.ShootOffset")
			toolsSec:AddParagraph("Offset-to-ping multiplier", "MM2.Help.PingMult")
			toolsSec:AddToggle("Round timer", act("round timer", setTimer))
		end

		-- Prediccion inteligente (ver el motor mas arriba) -------------------------------------------------
		do
			local spSec = tab:AddSection("Smart prediction", "Better aim for the gun and the knife")
			local smartToggle = spSec:AddToggle("Smart prediction", act("smart prediction", function(state) SP.on = state end), true)
			SP.on = smartToggle.Value
			spSec:AddParagraph("Smart prediction", "MM2.Help.Smart")

			local modeDd = spSec:AddDropdown("Settings mode", {"Exact", "Guided"}, function(v) SP.mode = v end)
			SP.mode = modeDd:GetValue() or "Exact"
			spSec:AddParagraph("Settings mode", "MM2.Help.Mode")
			local influenceSlider = spSec:AddSlider("Guided influence", 0, 1, 0.7, function(v) SP.influence = v end)
			SP.influence = influenceSlider.Value

			autocalToggle = spSec:AddToggle("Auto-calibration", act("auto calibration", function(state)
				SP.autocal = state
				if not state then pending = {} end
				saveLearned()
				pcall(refreshStatus)
			end), false)
			SP.autocal = autocalToggle.Value
			spSec:AddParagraph("Auto-calibration", "MM2.Help.Autocal")
			calStatus = spSec:AddStatus("Calibration", T("MM2.Status.Off"), "info")
			learnStatus = spSec:AddStatus("Learned", T("MM2.Status.NoData"), "info")
			shotStatus = spSec:AddStatus("Shots", T("MM2.Status.Shots", nil, 0, 0), "info")

			sliderRefs = {}
			sliderRefs.window = spSec:AddSlider("History window (s)", 0.2, 1.5, 0.5, function(v) SP.window = v end)
			SP.window = sliderRefs.window.Value
			local smoothSlider = spSec:AddSlider("Velocity smoothing", 0, 0.9, 0.7, function(v) SP.smoothing = v end)
			SP.smoothing = smoothSlider.Value
			sliderRefs.accel = spSec:AddSlider("Acceleration weight", 0, 1.5, 0, function(v) SP.accelW = v end)
			SP.accelW = sliderRefs.accel.Value
			local intentSlider = spSec:AddSlider("Move-intent weight", 0, 1.5, 1, function(v) SP.intentW = v end)
			SP.intentW = intentSlider.Value
			local latencySlider = spSec:AddSlider("Latency compensation", 0, 2, 1, function(v) SP.latencyW = v end)
			SP.latencyW = latencySlider.Value
			local refPingSlider = spSec:AddSlider("Reference ping (ms)", 0, 300, 80, function(v) SP.refPing = v end)
			SP.refPing = refPingSlider.Value
			local jumpSlider = spSec:AddSlider("Jump / gravity weight", 0, 1.5, 1, function(v) SP.jumpW = v end)
			SP.jumpW = jumpSlider.Value
			local wallToggle = spSec:AddToggle("Avoid walls", function(state) SP.wallCheck = state end, true)
			SP.wallCheck = wallToggle.Value
			local marginSlider = spSec:AddSlider("Wall margin (studs)", 0, 5, 1.5, function(v) SP.wallMargin = v end)
			SP.wallMargin = marginSlider.Value
			spSec:AddParagraph("Manual tuning", "MM2.Help.Manual")
			spSec:AddParagraph("Manual tuning: more", "MM2.Help.Manual2")

			spSec:AddButton("Apply learned values to sliders", act("apply learned", function()
				if not isReady() then say(T("MM2.Say.NoCal", nil, cal.n, MIN_SAMPLES)) return end
				sliderRefs.window:SetValue(math.clamp(cal.window, 0.2, 1.5))
				sliderRefs.accel:SetValue(math.clamp(cal.accel, 0, 1.5))
				say(T("MM2.Say.SlidersSet", nil, cal.window, cal.accel))
			end))
			spSec:AddButton("Reset learning", act("reset learning", function()
				cal.window, cal.accel, cal.n, cal.dirty = SP.window, SP.accelW, 0, false
				pending = {}
				resetScores()
				QBH.Settings:remove("mm2Learned")
				pcall(refreshStatus)
				say(T("MM2.Say.CalCleared"))
			end))
			spSec:AddButton("Reset smart settings", act("reset smart", function()
				smartToggle:SetValue(SP_DEFAULTS.on)
				modeDd:Select(SP_DEFAULTS.mode)
				influenceSlider:SetValue(SP_DEFAULTS.influence)
				sliderRefs.window:SetValue(SP_DEFAULTS.window)
				smoothSlider:SetValue(SP_DEFAULTS.smoothing)
				sliderRefs.accel:SetValue(SP_DEFAULTS.accelW)
				intentSlider:SetValue(SP_DEFAULTS.intentW)
				latencySlider:SetValue(SP_DEFAULTS.latencyW)
				refPingSlider:SetValue(SP_DEFAULTS.refPing)
				jumpSlider:SetValue(SP_DEFAULTS.jumpW)
				wallToggle:SetValue(SP_DEFAULTS.wallCheck)
				marginSlider:SetValue(SP_DEFAULTS.wallMargin)
				say(T("MM2.Say.SmartRestored"))
			end))
		end

		-- Opciones de la pistola ---------------------------------------------------------------------------------------
		do
			local gunSec = tab:AddSection("Gun options", "Applies to Shoot murderer and Delayed shoot")
			local quickToggle = gunSec:AddToggle("Quick draw (equip, shoot, holster)", function(state) GO.quick = state end)
			GO.quick = quickToggle.Value
			local holsterSlider = gunSec:AddSlider("Holster delay (ms)", 0, 300, 40, function(v) GO.holster = v end)
			GO.holster = holsterSlider.Value
			gunSec:AddParagraph("Quick draw", "MM2.Help.QuickDraw")
			local gunWallToggle = gunSec:AddToggle("Gun wall check", function(state) GO.wall = state end)
			GO.wall = gunWallToggle.Value
			local gunPlayersToggle = gunSec:AddToggle("Gun: players block shots", function(state) GO.players = state end)
			GO.players = gunPlayersToggle.Value
			gunSec:AddParagraph("Wall check", "MM2.Help.GunWall")
		end

		-- [QBH v3] Gun Wallbang / Piercer Bullet (SIN PROBAR) ------------------------------------------------------------------
		do
			local wallSec = tab:AddSection("Gun Wallbang", "Piercer bullet - UNTESTED")
			local wallToggle = wallSec:AddToggle("Gun Wallbang (piercer bullet)", function(state) X.wall.on = state end)
			X.wall.on = wallToggle.Value
			local originDd = wallSec:AddDropdown("Wallbang origin", {"At target", "Near target", "Past last obstacle"}, function(v) X.wall.mode = v end)
			X.wall.mode = originDd:GetValue() or "At target"
			local backSlider = wallSec:AddSlider("Wallbang distance to target (studs)", 0.5, 6, 2, function(v) X.wall.back = v end)
			X.wall.back = backSlider.Value
			local marginSlider = wallSec:AddSlider("Wallbang margin after wall (studs)", 0.1, 3, 0.5, function(v) X.wall.margin = v end)
			X.wall.margin = marginSlider.Value
			wallSec:AddParagraph("Gun Wallbang", "MM2.Help.Wall")
		end

		-- Opciones del cuchillo --------------------------------------------------------------------------------------------
		do
			local knifeSec = tab:AddSection("Knife options", "Applies to Knife throw to closest and Auto knife throw")
			aimStatus = knifeSec:AddStatus("Aim mode", T("MM2.Aim.Nearest"), "info")
			local knifePredToggle = knifeSec:AddToggle("Smart knife prediction", function(state) KP.on = state end, true)
			KP.on = knifePredToggle.Value
			local knifeSpeedSlider = knifeSec:AddSlider("Knife speed (studs/s)", 40, 200, 100, function(v) KP.speed = v end)
			KP.speed = knifeSpeedSlider.Value
			local boostToggle = knifeSec:AddToggle("Speed compensation", function(state) KP.boostOn = state end)
			KP.boostOn = boostToggle.Value
			local boostSlider = knifeSec:AddSlider("Speed compensation boost (%)", 25, 50, 25, function(v) KP.boost = v end)
			KP.boost = boostSlider.Value
			local straightToggle = knifeSec:AddToggle("Reduce lead when zig-zagging", function(state) KP.straight = state end, true)
			KP.straight = straightToggle.Value
			knifeSec:AddParagraph("Knife prediction", "MM2.Help.KnifePred1")
			knifeSec:AddParagraph("Knife prediction: more", "MM2.Help.KnifePred2")
			knifeSec:AddParagraph("Speed compensation", "MM2.Help.SpeedComp")

			local knifeAnimToggle = knifeSec:AddToggle("Throw animations (charge + throw)", function(state) KA.on = state end, true)
			KA.on = knifeAnimToggle.Value
			knifeSec:AddParagraph("Throw animations", "MM2.Help.ThrowAnim")

			local knifeWallToggle = knifeSec:AddToggle("Knife wall check", function(state) KP.wall = state end)
			KP.wall = knifeWallToggle.Value
			local knifePlayersToggle = knifeSec:AddToggle("Knife: players block throws", function(state) KP.players = state end)
			KP.players = knifePlayersToggle.Value

			local aimToggle = knifeSec:AddToggle("Closest to aim (FOV)", function(state) KP.aim = state end)
			KP.aim = aimToggle.Value
			local fovSlider = knifeSec:AddSlider("Aim FOV size (px)", 20, 500, 150, function(v) setFovSize(v) end)
			setFovSize(fovSlider.Value)
			local showFovToggle = knifeSec:AddToggle("Show FOV circle", function(state)
				KP.show = state
				if state then createFov() else destroyFov() end
			end)
			KP.show = showFovToggle.Value
			local freezeToggle = knifeSec:AddToggle("Freeze FOV border", function(state)
				KP.frozen = state
				applyFovAnimation()
			end)
			KP.frozen = freezeToggle.Value
			knifeSec:AddParagraph("Closest to aim", "MM2.Help.ClosestAim")
		end

		-- [QBH v3] Prediccion de cuchillo independiente (KS) -------------------------------------------------------------------
		-- Los valores se guardan en MM2/KnifePrediction.json (fuente de verdad al arrancar). Los controles restauran sus valores de
		-- la configuracion al crearse; esos avisos se ignoran (KSUI.ready) y a los 0.8 s los controles se sincronizan con el archivo.
		do
			local ksSec = tab:AddSection("Knife prediction", "Its own settings, separate from the gun")
			local KSUI = {ready = false, syncing = false, controls = {}}

			-- Callback de un control: solo escribe en KS cuando la interfaz ya esta lista y no se esta sincronizando
			local function bind(key)
				return act("knife prediction " .. key, function(value)
					if KSUI.ready and not KSUI.syncing then KS.set(key, value) end
				end)
			end

			KSUI.controls.independent = ksSec:AddToggle("Independent knife prediction", bind("independent"), KS.v.independent)
			KSUI.controls.mode = ksSec:AddDropdown("Knife settings mode", {"Exact", "Guided"}, bind("mode"))
			KSUI.controls.influence = ksSec:AddSlider("Knife guided influence", 0, 1, KS.defaults.influence, bind("influence"))
			KSUI.controls.window = ksSec:AddSlider("Knife history window (s)", 0.2, 1.5, KS.defaults.window, bind("window"))
			KSUI.controls.accelW = ksSec:AddSlider("Knife acceleration weight", 0, 1.5, KS.defaults.accelW, bind("accelW"))
			KSUI.controls.intentW = ksSec:AddSlider("Knife move-intent weight", 0, 1.5, KS.defaults.intentW, bind("intentW"))
			KSUI.controls.latencyW = ksSec:AddSlider("Knife latency compensation", 0, 2, KS.defaults.latencyW, bind("latencyW"))
			KSUI.controls.refPing = ksSec:AddSlider("Knife reference ping (ms)", 0, 300, KS.defaults.refPing, bind("refPing"))
			KSUI.controls.jumpW = ksSec:AddSlider("Knife jump / gravity weight", 0, 1.5, KS.defaults.jumpW, bind("jumpW"))
			KSUI.controls.wallCheck = ksSec:AddToggle("Knife avoid walls", bind("wallCheck"), KS.defaults.wallCheck)
			KSUI.controls.wallMargin = ksSec:AddSlider("Knife wall margin (studs)", 0, 5, KS.defaults.wallMargin, bind("wallMargin"))
			KSUI.controls.lead = ksSec:AddSlider("Knife lead scale", 0.5, 1.5, KS.defaults.lead, bind("lead"))
			KSUI.status = ksSec:AddStatus("Knife prediction file", T("MM2.KS.NotSaved"), "info")
			ksSec:AddParagraph("Independent knife prediction", "MM2.Help.KnifeInd")
			ksSec:AddParagraph("Knife lead scale", "MM2.Help.KnifeLead")

			function KSUI.setStatus()
				if not Storage.Available then
					KSUI.status:SetValue(T("MM2.KS.NoStorage"), "warn")
				elseif Storage.FileExists(KS.file) then
					KSUI.status:SetValue(T("MM2.KS.Saved"), "ok")
				else
					KSUI.status:SetValue(T("MM2.KS.NotSaved"), "info")
				end
			end

			-- Pone los controles con los valores actuales de KS (sin volver a escribir el archivo)
			function KSUI.sync()
				KSUI.syncing = true
				for key, control in pairs(KSUI.controls) do
					local value = KS.v[key]
					if key == "mode" then control:Select(value) else control:SetValue(value) end
				end
				KSUI.syncing = false
				pcall(KSUI.setStatus)
			end

			ksSec:AddButton("Copy gun prediction settings", act("knife copy gun", function()
				for _, key in ipairs({"mode", "influence", "window", "accelW", "intentW", "latencyW", "refPing", "jumpW"}) do
					KS.set(key, SP[key])
				end
				KS.set("wallCheck", SP.wallCheck)
				KS.set("wallMargin", SP.wallMargin)
				KSUI.sync()
				say(T("MM2.Say.KnifeCopied"))
			end))
			ksSec:AddButton("Reset knife prediction", act("knife reset", function()
				KS.reset()
				KSUI.sync()
				say(T("MM2.Say.KnifeRestored"))
			end))

			-- A los 0.8 s los controles ya restauraron sus valores guardados: el archivo MM2/KnifePrediction.json manda.
			task.delay(0.8, function()
				if not alive then return end
				KSUI.sync()
				KSUI.ready = true
			end)
			task.spawn(function() -- el estado del archivo se refresca solo con el panel abierto
				while alive do
					task.wait(2)
					if QBH.Perf.UiActive then pcall(KSUI.setStatus) end
				end
			end)
		end

		-- [QBH v3 / v4.0.0] Armas dobles: cuchillo doble y pistola doble (SIN PROBAR, efecto visual) ----------------------------------------
		-- v4.0.0: ajuste del modelo (rotacion X/Y/Z y posicion X/Y/Z en vivo), restaurar ajuste, copiar valores y diagnostico.
		do
			local dupSec = tab:AddSection("Double weapons", "Visual effect - UNTESTED")
			X.dup.warned = true -- sin aviso mientras los controles restauran sus valores guardados
			local function setter(kind, key)
				return act("double weapon " .. key, function(state) X.dup.set(kind, key, state) end)
			end
			local function angleSetter(kind) -- el angulo se aplica en vivo: no hace falta reconstruir
				return act("double weapon angle", function(value)
					X[kind].angle = value
					X.dup.reangle(kind)
				end)
			end
			local function adjustSetter(kind, key, index) -- key = "rot" (grados) o "pos" (centesimas de stud)
				return act("double weapon " .. key, function(value)
					X[kind][key][index] = value
					X.dup.refit(kind)
				end)
			end
			local axes = {"X", "Y", "Z"}
			X.dup.adjust = {dknife = {rot = {}, pos = {}}, dgun = {rot = {}, pos = {}}}
			local function weaponControls(kind, label, raiseLabel, animsLabel)
				local ctl = {}
				local pre = X.dup.preset[kind]
				ctl.on = dupSec:AddToggle("Double " .. label, setter(kind, "on"))
				ctl.raise = dupSec:AddToggle(raiseLabel, setter(kind, "raise"), pre.raise)
				ctl.anims = dupSec:AddToggle(animsLabel, setter(kind, "anims"), pre.anims)
				ctl.angle = dupSec:AddSlider("Double " .. label .. " arm angle", 0, 170, pre.angle, angleSetter(kind))
				for i, axis in ipairs(axes) do
					X.dup.adjust[kind].rot[i] = dupSec:AddSlider("Double " .. label .. " model rotation " .. axis, -180, 180, pre.rot[i], adjustSetter(kind, "rot", i))
				end
				for i, axis in ipairs(axes) do
					X.dup.adjust[kind].pos[i] = dupSec:AddSlider("Double " .. label .. " model position " .. axis .. " (1/100 stud)", -300, 300, pre.pos[i], adjustSetter(kind, "pos", i))
				end
				dupSec:AddButton("Double " .. label .. ": reset model adjust", act("double weapon reset", function()
					for i = 1, 3 do
						X.dup.adjust[kind].rot[i]:SetValue(pre.rot[i])
						X.dup.adjust[kind].pos[i]:SetValue(pre.pos[i])
					end
					X[kind].rot, X[kind].pos = {pre.rot[1], pre.rot[2], pre.rot[3]}, {pre.pos[1], pre.pos[2], pre.pos[3]}
					X.dup.refit(kind)
				end))
				return ctl
			end
			local k = weaponControls("dknife", "knife", "Double knife: raise other arm", "Double knife: copy animations")
			local g = weaponControls("dgun", "gun", "Double gun: raise both arms", "Double gun: copy animations (reload...)")

			-- Copia los valores del ajuste en el formato de X.dup.preset, listos para integrarlos de forma nativa
			dupSec:AddButton("Copy double weapon model adjust values", act("double weapon copy", function()
				local lines = {}
				for _, kind in ipairs(X.dup.kinds) do
					local st = X[kind]
					lines[#lines + 1] = string.format("%s = {rot = {%s, %s, %s}, pos = {%s, %s, %s}, angle = %s, raise = %s, anims = %s},", kind,
						tostring(st.rot[1]), tostring(st.rot[2]), tostring(st.rot[3]), tostring(st.pos[1]), tostring(st.pos[2]), tostring(st.pos[3]),
						tostring(st.angle), tostring(st.raise == true), tostring(st.anims == true))
				end
				local text = table.concat(lines, "\n")
				local clip = QBH.Capabilities.Clipboard
				if type(clip) == "function" and pcall(clip, text) then
					say(T("MM2.Say.DupCopied"), nil, "info", 5)
				else
					say(text, nil, "info", 15)
				end
			end))
			-- Diagnostico: que encontro el motor y si el brazo / la pose se mantienen
			dupSec:AddButton("Diagnose double weapons", act("double weapon diagnose", function()
				local text = X.dup.report()
				local clip = QBH.Capabilities.Clipboard
				if type(clip) == "function" and pcall(clip, text) then
					say(text .. "\n" .. T("MM2.Say.DupCopied"), nil, "info", 14)
				else
					say(text, nil, "info", 14)
				end
			end))
			dupSec:AddParagraph("Double weapons: how it works", "MM2.Help.Dup")

			-- los controles restauran sus valores guardados: se leen para sembrar el estado
			X.dknife.on, X.dknife.raise, X.dknife.anims, X.dknife.angle = k.on.Value, k.raise.Value, k.anims.Value, k.angle.Value
			X.dgun.on, X.dgun.raise, X.dgun.anims, X.dgun.angle = g.on.Value, g.raise.Value, g.anims.Value, g.angle.Value
			for _, kind in ipairs(X.dup.kinds) do
				for i = 1, 3 do
					X[kind].rot[i] = X.dup.adjust[kind].rot[i].Value
					X[kind].pos[i] = X.dup.adjust[kind].pos[i].Value
				end
			end
			task.delay(1, function() -- con los valores guardados ya restaurados se arma el efecto (si la herramienta esta en la mano)
				if not alive then return end
				X.dup.build("dknife")
				X.dup.build("dgun")
				X.dup.warned = false
			end)
		end

		do -- Teleport and info
			local utilSec = tab:AddSection("Teleport and info")
			utilSec:AddButton("Teleport to lobby", act("tp lobby", function()
				local lobby = workspace:FindFirstChild("Lobby")
				local spawnPoint = lobby and lobby:FindFirstChild("Spawns") and lobby.Spawns:FindFirstChildWhichIsA("SpawnLocation")
				if spawnPoint and localplayer.Character then
					localplayer.Character:MoveTo(spawnPoint.Position)
				else
					say(T("MM2.Say.NoLobby"))
				end
			end))
			utilSec:AddButton("Teleport to map", act("tp map", function()
				local map = getMap()
				local spawns = map and map:FindFirstChild("Spawns") and map.Spawns:GetChildren()
				if spawns and #spawns > 0 and localplayer.Character then
					localplayer.Character:MoveTo(spawns[math.random(1, #spawns)].Position)
				else
					say(T("MM2.Say.NoMap"))
				end
			end))
			utilSec:AddButton("Teleport to dropped gun", act("tp gun", function()
				local map = getMap()
				local drop = map and map:FindFirstChild("GunDrop")
				if not drop then say(T("MM2.Say.NoDropTp")) return end
				grabGun(drop)
			end))
			utilSec:AddButton("Grab dropped gun", act("grab gun", function()
				local drop = gunDrop
				if not (drop and drop.Parent) then say(T("MM2.Say.NoDropGrab")) return end
				if hasGunNow() then say(T("MM2.Say.HaveGun")) return end
				say(grabDroppedGun(drop) and T("MM2.Say.GunGrabbed") or T("MM2.Say.GrabFail"))
			end))
			utilSec:AddToggle("Auto grab gun on drop", act("auto grab gun", function(state)
				autoGetGun = state
				if state and gunDrop and not hasGunNow() then grabDroppedGun(gunDrop) end
			end))
			utilSec:AddToggle("Gun aura", act("gun aura", function(state)
				gunAura = state
				if not state then stopAura() return end
				if not fireTouch then say(T("MM2.Say.AuraNeedsTouch"), RED, "x") end
				startAura()
			end))
			local auraSlider = utilSec:AddSlider("Gun aura radius (studs)", 1, 100, 20, function(v) gunAuraRadius = v end)
			gunAuraRadius = auraSlider.Value
			utilSec:AddParagraph("Grab gun / Gun aura", "MM2.Help.GrabGun")
		end

		do -- Shoot flick
			local flickSec = tab:AddSection("Shoot flick", "Aims the camera at the murderer when you press Shoot Murderer")
			flickSec:AddToggle("Enable flick", act("enable flick", function(state) X.fl.setEnabled(state) end))
			local fFov = flickSec:AddToggle("Enable FOV", function(state) X.fl.fovOn = state end)
			local fSize = flickSec:AddSlider("FOV size", 20, 500, 150, function(v) X.fl.setRadius(v) end)
			flickSec:AddToggle("Show FOV", act("flick fov", function(state) X.fl.setFov(state) end))
			flickSec:AddToggle("Freeze FOV border", function(state) X.fl.setFrozen(state) end)
			local fWall = flickSec:AddToggle("Flick wall check", function(state) X.fl.wall = state end)
			local fHuman = flickSec:AddToggle("Humanize", function(state) X.fl.humanize = state end)
			local fLevel = flickSec:AddSlider("Flick duration (1 = shortest)", 1, 10, 1, function(v) X.fl.level = v end)
			local fMsg = flickSec:AddToggle("Flick messages", function(state) X.fl.debug = state end, true)
			X.fl.status = flickSec:AddStatus("Detected clicks", "0", "info")
			flickSec:AddParagraph("Shoot flick", "MM2.Help.Flick")
			X.fl.fovOn, X.fl.fovRadius, X.fl.wall = fFov.Value, fSize.Value, fWall.Value
			X.fl.humanize, X.fl.level, X.fl.debug = fHuman.Value, fLevel.Value, fMsg.Value
		end

		do -- Performance and protection
			local perfSec = tab:AddSection("Performance and protection")
			perfSec:AddToggle("Disable coins", act("disable coins", setCoinsOff))
			perfSec:AddParagraph("Disable coins", "MM2.Help.Coins")
			perfSec:AddToggle("Anti-fling", act("anti fling", setAntiFling))
			perfSec:AddParagraph("Anti-fling", "MM2.Help.AntiFling")
			-- [QBH v3.2] Fling Me (boton flotante FLING + potencia), integrado con el Anti-fling
			perfSec:AddToggle("Fling me bind button", act("fling me button", function(state) X.fm.setButton(state) end))
			local fmPower = perfSec:AddSlider("Fling me power", 1, 100, 50, function(v) X.fm.power = v end)
			X.fm.power = fmPower.Value
			perfSec:AddParagraph("Fling me", "MM2.Help.FlingMe")
		end

		do -- Detectable
			local riskSec = tab:AddSection("Detectable", "These can get you reported or kicked")
			riskSec:AddToggle("Instakill murderer as sheriff", function(state) instakill = state end)
			riskSec:AddButton("Kill closest player as murderer", act("kill closest", killClosest))
			riskSec:AddToggle("Murderer kill aura", function(state) killAura = state end)
			-- [QBH v3.2] Speed Glitch: automatico y legit (boton flotante "SG")
			riskSec:AddToggle("Auto speed glitch", act("auto speed glitch", function(state) X.sg.setAuto(state) end))
			local asgSide = riskSec:AddToggle("Auto SG: sideways only", function(state) X.sg.auto.side = state end)
			local asgSpeed = riskSec:AddSlider("Auto SG: speed (0-255)", 0, 255, 0, function(v) X.sg.auto.speed = v end)
			riskSec:AddToggle("Legit SG bind button", act("legit sg button", function(state) X.sg.setLegitButton(state) end))
			local lsgSpeed = riskSec:AddSlider("Legit SG: speed (0-255)", 0, 255, 0, function(v) X.sg.legit.speed = v end)
			local lsgSize = riskSec:AddSlider("Legit SG: button size (%)", 5, 25, 11, function(v) X.sg.setLegitSize(v / 100) end)
			local lsgSide = riskSec:AddToggle("Legit SG: sideways only", function(state) X.sg.legit.side = state end)
			riskSec:AddDropdown("Legit SG: emote", {"Moonwalk", "Yungblud", "Bouncy Twirl", "Flex Walk", "Custom"}, function(value) X.sg.pickEmote(value) end)
			riskSec:AddTextBox("Legit SG: custom emote ID", function(text) X.sg.setCustom(text) end)
			riskSec:AddParagraph("Speed glitch", "MM2.Help.SpeedGlitch")
			X.sg.auto.side, X.sg.auto.speed = asgSide.Value, asgSpeed.Value
			X.sg.legit.speed, X.sg.legit.side, X.sg.legit.size = lsgSpeed.Value, lsgSide.Value, lsgSize.Value / 100
		end
	end

	MM.RegisterBuiltin({
		ModuleId = "builtin/mm2",
		Name = "Murder Mystery 2",
		Author = "QueenBee H",
		Description = "ESP for roles, dropped gun and traps; sheriff/murderer tools, teleports and more.",
		Version = QBH.Version,
	}, run)
end
-- ============================================================================
-- [QBH v2] PARTE 10c: cierre del modulo MM2, registro y ARRANQUE (equivale al Init original).
-- Storage, la migracion automatica y Config ya se ejecutaron al final de la Parte 4 (antes de crear controles).
-- Orden: capacidades (Parte 1) -> Core / Performance Manager / Storage / Config (Parte 4) -> UI Engine (Partes 2-9) -> ODH Bridge (adaptador) -> Module Manager
--        -> modulos locales/importados -> fuentes GitHub -> mostrar UI.  Si algo falla se informa y se continua.
-- [QBH v3] El arranque ahora tambien: restaura la paleta y el tema guardados, carga los idiomas propios y las traducciones de modulos
--   (Language/Custom y Language/Modules), importa lo que haya en Profiles/Import, Themes/Import y Backups/Import (los archivos de origen no
--   se tocan) y arranca las copias automaticas. Todo eso va DESPUES de cargar los modulos, cuando ya estan registrados todos los
--   providers y secciones. Los avisos usan textos por ID (ES/EN). Shortcuts.Init() ya se llamo al final de la Parte 6.
-- ============================================================================
do
	local MM, GH = QBH.ModuleManager, QBH.GitHub
	local RED = Color3.fromRGB(235, 70, 70)
	local T = QBH.I18n.T

	QBH.I18n.Add("en", {
		["UI.Boot.StepFailed"] = "%s failed: %s",
		["UI.Boot.NoSaving"] = "Saving is unavailable (missing: %s). Nothing will be remembered.",
		["UI.Boot.NoLoadstring"] = "loadstring is unavailable: local and GitHub modules cannot run. Built-in modules still work.",
		["UI.Boot.NoHttp"] = "HTTP requests are unavailable: the GitHub Manager cannot reach GitHub.",
		["UI.Boot.LangFailed"] = "%d language file(s) could not be loaded. Details in Settings.",
		["UI.Boot.Imported"] = "Imported from the import folders: %d profile(s), %d theme(s), %d backup(s).",
		["UI.Boot.ImportFailed"] = "%d file(s) in the import folders could not be imported.",
		["UI.Boot.MigrationFailed"] = "Previous data: %d copied, %d could not be copied. Details in Settings > System.",
		["UI.Boot.MigrationDone"] = "Previous data imported (%d files). The old folder was left untouched.",
		["UI.Boot.Ready"] = "QueenBee H v%s ready",
		["UI.Boot.Updates"] = "%d module update(s) available. Open the Modules tab.",
	})
	QBH.I18n.Add("es", {
		["UI.Boot.StepFailed"] = "%s falló: %s",
		["UI.Boot.NoSaving"] = "No se puede guardar (falta: %s). No se recordará nada.",
		["UI.Boot.NoLoadstring"] = "loadstring no está disponible: los módulos locales y de GitHub no pueden ejecutarse. Los módulos integrados siguen funcionando.",
		["UI.Boot.NoHttp"] = "Las solicitudes HTTP no están disponibles: el gestor de GitHub no puede conectarse a GitHub.",
		["UI.Boot.LangFailed"] = "No se pudieron cargar %d archivo(s) de idioma. Detalles en Ajustes.",
		["UI.Boot.Imported"] = "Importado desde las carpetas de importación: %d perfil(es), %d tema(s), %d copia(s) de seguridad.",
		["UI.Boot.ImportFailed"] = "No se pudieron importar %d archivo(s) de las carpetas de importación.",
		["UI.Boot.MigrationFailed"] = "Datos anteriores: %d copiados, %d no se pudieron copiar. Detalles en Ajustes > Sistema.",
		["UI.Boot.MigrationDone"] = "Datos anteriores importados (%d archivos). La carpeta antigua no se tocó.",
		["UI.Boot.Ready"] = "QueenBee H v%s listo",
		["UI.Boot.Updates"] = "Hay %d actualización(es) de módulos disponible(s). Abre la pestaña Modules.",
	})

	local function step(name, fn, ...)
		local ok, err = pcall(fn, ...)
		if not ok then
			Log.error("Boot step '" .. name .. "' failed: " .. tostring(err))
			QBH.Notify(T("UI.Boot.StepFailed", nil, name, tostring(err)), RED, "x", 8)
		end
		return ok
	end

	-- 1) Dependencias faltantes: se informa y se continua con lo disponible
	if not QBH.Capabilities.Persistent then
		QBH.Notify(T("UI.Boot.NoSaving", nil, table.concat(QBH.Missing, ", ")), RED, "x", 9)
	end
	if not QBH.Capabilities.Loadstring then
		QBH.Notify(T("UI.Boot.NoLoadstring"), RED, "x", 9)
	end
	if not QBH.Capabilities.Http then
		QBH.Notify(T("UI.Boot.NoHttp"), RED, "x", 9)
	end

	-- 2) Tema inicial: primero la paleta / tema guardado (editor de temas y codigo heredado) y despues se pinta sobre todos los
	--    elementos ya creados (los colores guardados los restauran ademas los selectores de Settings)
	step("Theme", function()
		Theme.LoadSaved()
		Theme.apply(table.clone(Theme.colors))
	end)

	-- 3) Idiomas propios (Language/Custom) y traducciones de modulos (Language/Modules). Un idioma elegido que aun no existia
	--    (I18n.Pending) se activa aqui si ya se cargo.
	step("Language files", function()
		local report = QBH.I18n.LoadFiles()
		if type(report) == "table" and (report.Failed or 0) > 0 then
			QBH.Notify(T("UI.Boot.LangFailed", nil, report.Failed), nil, "info", 6)
		end
	end)

	-- 4) Adaptador ODH: shared.CreateTab / shared.Notify disponibles para los modulos
	step("ODH Adapter", Adapter.Publish)

	-- 5) Module Manager: detectar modulos locales e importados, y cargar los activados (incluye Murder Mystery 2)
	step("Module Manager", MM.Init)
	step("Load modules", MM.LoadAll)
	-- [QBH v4.0.0] Modulos oficiales de GitHub: se descargan y cargan en segundo plano (el Hub no espera)
	step("Official modules", QBH.Official.Start)

	-- 6) Importaciones: perfiles, temas y copias de seguridad dejados en sus carpetas de importacion. Los archivos de origen NO se
	--    tocan, los repetidos se omiten y cada sistema va en su propio paso para que un fallo no frene a los demas.
	local imported, failedImports = {Profiles = 0, Themes = 0, Backups = 0}, 0
	local function count(name, report)
		if type(report) ~= "table" then return end
		imported[name] = imported[name] + (tonumber(report.Imported) or 0)
		failedImports = failedImports + (tonumber(report.Failed) or 0)
	end
	step("Theme import", function() count("Themes", QBH.Theme and QBH.Theme.Lib and QBH.Theme.Lib.ScanImport() or Theme.Lib.ScanImport()) end)
	step("Profiles", function() count("Profiles", QBH.Profiles.Init()) end)
	step("Backups", function() count("Backups", QBH.Backups.Init()) end)
	if imported.Profiles + imported.Themes + imported.Backups > 0 then
		QBH.Notify(T("UI.Boot.Imported", nil, imported.Profiles, imported.Themes, imported.Backups), nil, "check", 6)
	end
	if failedImports > 0 then
		QBH.Notify(T("UI.Boot.ImportFailed", nil, failedImports), RED, "x", 7)
	end

	-- 7) Resultado de la migracion automatica: solo se avisa la primera vez (el marcador Settings/Migration.json evita repetirlo);
	--    si algun archivo fallo se avisa en cada arranque hasta que se complete. Los detalles estan en Settings > System.
	step("Migration notice", function()
		local mg = Storage.Migration
		if not (mg and mg.Found) or mg.Already then return end
		if mg.Failed > 0 then
			QBH.Notify(T("UI.Boot.MigrationFailed", nil, mg.Copied, mg.Failed), RED, "x", 9)
		elseif mg.Copied > 0 then
			QBH.Notify(T("UI.Boot.MigrationDone", nil, mg.Copied), nil, "check", 7)
		end
	end)

	-- 8) Botones flotantes guardados, y mostrar la ventana
	step("Floating buttons", FUNCTIONS.loadFloatingButtons)
	QBH.Menu.Show()
	QBH.Notify(T("UI.Boot.Ready", nil, QBH.Version), nil, "check", 4)

	-- 9) Consultar fuentes de GitHub en segundo plano (no bloquea la UI)
	if QBH.Capabilities.Http then
		task.spawn(function()
			task.wait(2)
			step("GitHub update check", function()
				local found = GH.CheckUpdates()
				if #found > 0 then
					if QBH.Assistant then QBH.Assistant.Hint("update") end -- [QBH v3.1]
					QBH.Notify(T("UI.Boot.Updates", nil, #found), nil, "info", 7)
				end
			end)
		end)
	end
end
