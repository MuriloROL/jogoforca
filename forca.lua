local palavras = {"abacaxi", "computador", "teclado", "janela", "bicicleta"}
local limite_erros = 5

math.randomseed(os.time())
    
local function inicializar_palavra()
    local palavra_original = palavras[math.random(1, #palavras)]
    
    local caracteres = {}
    local conjunto_letras = {}
    local total_unicas = 0
    
    for i = 1, #palavra_original do
        local char = palavra_original:sub(i, i)
        caracteres[i] = char
        
        if not conjunto_letras[char] then
            conjunto_letras[char] = true
            total_unicas = total_unicas + 1
        end
    end
    
    return caracteres, palavra_original, conjunto_letras, total_unicas
end

    local function mostrar_estado(caracteres, letras_descobertas, erros)
        local exibicao = {}
        for i = 1, #caracteres do
            local char = caracteres[i]
            exibicao[i] = letras_descobertas[char] and char or "*"
        end
        print("\nPalavra: " .. table.concat(exibicao, " "))
        print("Tentativas erradas: " .. erros .. "/" .. limite_erros)
    end

local function jogar()
    print("Bem-vindo ao Jogo da Forca!")
    
    local caracteres, palavra_original, conjunto_letras, total_unicas = inicializar_palavra()
    local letras_tentadas = {}
    local letras_descobertas = {}
    
    local erros = 0
    local acertos_unicos = 0

    while erros < limite_erros and acertos_unicos < total_unicas do
        mostrar_estado(caracteres, letras_descobertas, erros)

        print("Digite uma letra:")
        local entrada = io.read()
        
        if not entrada or entrada == "" then
            print("Entrada inválida. Tente novamente.")
        else
            local letra = entrada:sub(1, 1):lower()

            if letras_tentadas[letra] then
                print("Você já tentou a letra '" .. letra .. "'. Tente outra.")
            else
                letras_tentadas[letra] = true

                if conjunto_letras[letra] then
                    letras_descobertas[letra] = true
                    acertos_unicos = acertos_unicos + 1
                    print("Boa! A letra '" .. letra .. "' está na palavra.")
                else
                    erros = erros + 1
                    print("Ops! A letra '" .. letra .. "' não está na palavra.")
                end
            end
        end
    end

    mostrar_estado(caracteres, letras_descobertas, erros)
    
    if acertos_unicos == total_unicas then
        print("\nVitória! Você adivinhou a palavra: " .. palavra_original)
    else
        print("\nDerrota! Você atingiu o limite de tentativas. A palavra era: " .. palavra_original)
    end
end

jogar()
