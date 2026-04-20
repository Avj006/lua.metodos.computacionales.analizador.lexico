local rex = require("rex_pcre") -- Cargar la biblioteca PCRE para expresiones regulares
local utf8 = require("utf8")

local colores = { 
    "#FAED27", -- Comentarios
    "pink", -- Strings
    "blue", -- Condicionales
    "red", -- Loops
    "purple", -- Funciones (def)
    "orange", -- Booleanos
    "green" -- Variables
}

-- Definir el patrón de expresión regular para resaltar|
local patron = "(?m)((?:\"\"\")[\\s\\S]*?(?:\"\"\")|(?:''')[\\s\\S]*?(?:''')|^#.*$)|('(?:[^'\\\\]|\\\\.)*'|\"(?:[^\"\\\\]|\\\\.)*\")|(\\b(?:if|elif|else)\\b)|(\\b(?:while|for)\\b)|(\\bdef\\b)|(\\b(?:True|False)\\b)|((?!(?:False|None|True|and|as|assert|async|await|break|class|continue|def|del|elif|else|except|finally|for|from|global|if|import|in|is|lambda|match|case|nonlocal|not|or|pass|raise|return|try|while|with|yield)\\b)\\b[a-zA-Z_][a-zA-Z0-9_]*\\b(?!\\s*\\())"

-- 1. Comentarios multilinea y comentarios una sola línea: ((?:\"\"\")[\\s\\S]*?(?:\"\"\")|(?:''')[\\s\\S]*?(?:''')|(?m)^#.*$)
-- 2. Strings: ('(?:[^'\\\\]|\\\\.)*'|\"(?:[^\"\\\\]|\\\\.)*\")
-- 3. Condicionales: (\\b(?:if|elif|else)\\b)
-- 4. Loops: (\\b(?:while|for)\\b)
-- 5. Funciones (def): (\\bdef\\b)
-- 6. Booleanos: (\\b(?:True|False)\\b)
-- 7. Variables: ([a-zA-Z_][a-zA-Z0-9_]*\\b(?!\\s*\\())

local entrada = io.open("input.txt", "r") -- r: modo lectura (read)

local contenido = ""
if entrada then
    contenido = entrada:read("*a") --*a: lee todo el archivo
    entrada:close() -- Se cierra el archivo
else
    print("Falló")
end

-- funcion para remplazar, aplicar el resaltado, y devolver el resultado
local function aplicarRegex(...) --número de argumentos dinámico
    local grupos = {...} -- recibe los grupos de la expresión regular
    for i = 1, #colores do 
        local palabraClave = grupos[i]
        if palabraClave and palabraClave ~= "" then -- en caso de haber grupo (de las palabras clave a resaltar) y que no esté vacío:
            return "<span style=\"color:" .. colores[i] .. "\">" .. palabraClave .. "</span>" --HTML con la tag que indica el color a reslatar
        end
    end
    return nil
end

local resultado = rex.gsub(contenido, patron, aplicarRegex)

print(resultado)

local salida = io.open("output.html", "w")

if salida then
    salida:write([[
        <!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado</title>
    <style>
        body { background-color: #FAFAFA; }
        pre  { font-family: monospace; font-size: 14px; }
    </style>
</head>
<body>
<pre>
]] .. resultado .. [[
</pre>
</body>
</html>
    ]])
    salida:close()
else
    print("Error")
end