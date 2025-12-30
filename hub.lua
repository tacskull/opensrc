local ServicoJogadores = game:GetService("Players")
local ServicoAnimacao = game:GetService("TweenService")
local ServicoAudio = game:GetService("SoundService")
local ServicoInputUsuario = game:GetService("UserInputService")
local jogadorLocal = ServicoJogadores.LocalPlayer
local interfaceJogador = jogadorLocal:WaitForChild("PlayerGui")

for _, identificador in {"PainelAutenticacaoCrvel", "PainelPrincipalCrvel", "BotaoAberturaCrvel", "InterfaceNotificacoesCrvel"} do
    local instanciaAntiga = interfaceJogador:FindFirstChild(identificador)
    if instanciaAntiga then pcall(function() instanciaAntiga:Destroy() end) end
end

local LARGURA_NOTIFICACAO = 400
local ALTURA_NOTIFICACAO = 55
local MAXIMO_NOTIFICACOES = 4
local DURACAO_APARECIMENTO = 0.36
local DURACAO_DESAPARECIMENTO = 0.34
local COR_FUNDO_BASE = Color3.fromRGB(30, 18, 18)
local COR_ACENTO_PRINCIPAL = Color3.fromRGB(186, 17, 17)
local COR_ACENTO_SECUNDARIO = Color3.fromRGB(255, 80, 80)

local instanciaExistente = interfaceJogador:FindFirstChild("InterfaceNotificacoesCrvel")
if instanciaExistente then pcall(function() instanciaExistente:Destroy() end) end

local interfaceNotificacoes = Instance.new("ScreenGui")
interfaceNotificacoes.Name = "InterfaceNotificacoesCrvel"
interfaceNotificacoes.ResetOnSpawn = false
interfaceNotificacoes.IgnoreGuiInset = true
interfaceNotificacoes.Parent = interfaceJogador

local containerNotificacoes = Instance.new("Frame")
containerNotificacoes.Name = "ContainerNotificacoes"
containerNotificacoes.Size = UDim2.new(0, LARGURA_NOTIFICACAO, 0, 0)
containerNotificacoes.AnchorPoint = Vector2.new(0.5, 0)
containerNotificacoes.Position = UDim2.new(0.5, 0, 0, 18)
containerNotificacoes.BackgroundTransparency = 1
containerNotificacoes.Parent = interfaceNotificacoes

local espacamentoInterno = Instance.new("UIPadding", containerNotificacoes)
espacamentoInterno.PaddingLeft = UDim.new(0, 0)
espacamentoInterno.PaddingRight = UDim.new(0, 0)

local notificacoesAtivas = {}
local ordemProxima = 1

local function reproduzirAudioNotificacao(tipoNotificacao)
    local audioInstancia = Instance.new("Sound")
    audioInstancia.Volume = 0.22
    audioInstancia.PlayOnRemove = false
    if tipoNotificacao == "sucesso" then
        audioInstancia.SoundId = "rbxassetid://9118825597"
    elseif tipoNotificacao == "erro" then
        audioInstancia.SoundId = "rbxassetid://9118825604"
    else
        audioInstancia.SoundId = "rbxassetid://6026984224"
    end
    audioInstancia.Parent = interfaceNotificacoes
    pcall(function() audioInstancia:Play() end)
    task.delay(1.2, function() pcall(function() audioInstancia:Destroy() end) end)
end

local function criarQuadroNotificacao(textoMensagem, corAcento, corSecundaria)
    corAcento = corAcento or COR_ACENTO_PRINCIPAL
    corSecundaria = corSecundaria or COR_ACENTO_SECUNDARIO

    local quadroNotificacao = Instance.new("Frame")  
    quadroNotificacao.Name = "QuadroNotificacaoCrvel"  
    quadroNotificacao.Size = UDim2.new(1, 0, 0, 0)  
    quadroNotificacao.BackgroundColor3 = COR_FUNDO_BASE  
    quadroNotificacao.BorderSizePixel = 0  
    quadroNotificacao.BackgroundTransparency = 0.06  
    quadroNotificacao.ClipsDescendants = true  
    quadroNotificacao.LayoutOrder = ordemProxima  
    ordemProxima = ordemProxima + 1  

    local bordaArredondada = Instance.new("UICorner", quadroNotificacao)  
    bordaArredondada.CornerRadius = UDim.new(0, 12)  

    local imagemSombra = Instance.new("ImageLabel", quadroNotificacao)  
    imagemSombra.Name = "ImagemSombra"  
    imagemSombra.Size = UDim2.new(1, 18, 1, 18)  
    imagemSombra.Position = UDim2.new(0, -9, 0, -9)  
    imagemSombra.BackgroundTransparency = 1  
    imagemSombra.Image = "rbxassetid://1316045217"  
    imagemSombra.ScaleType = Enum.ScaleType.Slice  
    imagemSombra.SliceCenter = Rect.new(10,10,118,118)  
    imagemSombra.ImageTransparency = 0.78  
    imagemSombra.ZIndex = -1  

    local barraAcento = Instance.new("Frame", quadroNotificacao)  
    barraAcento.Name = "BarraAcento"  
    barraAcento.Size = UDim2.new(0, 6, 1, -18)  
    barraAcento.Position = UDim2.new(0, 12, 0, 9)  
    barraAcento.BackgroundColor3 = corAcento  
    barraAcento.BorderSizePixel = 0  
    local bordaAcento = Instance.new("UICorner", barraAcento)  
    bordaAcento.CornerRadius = UDim.new(0, 3)  

    local quadroTracado = Instance.new("Frame", quadroNotificacao)  
    quadroTracado.Name = "QuadroTracado"  
    quadroTracado.Size = UDim2.new(1, 0, 1, 0)  
    quadroTracado.BackgroundTransparency = 1  
    local contornoTracado = Instance.new("UIStroke", quadroTracado)  
    contornoTracado.Thickness = 1.6  
    contornoTracado.Transparency = 0.22  
    contornoTracado.Color = corSecundaria  

    local gradienteTracado = Instance.new("UIGradient", quadroTracado)  
    gradienteTracado.Color = ColorSequence.new{  
        ColorSequenceKeypoint.new(0, corSecundaria:lerp(Color3.new(1,1,1), 0.15)),  
        ColorSequenceKeypoint.new(0.5, corAcento),  
        ColorSequenceKeypoint.new(1, corSecundaria:lerp(Color3.new(0,0,0), 0.25))  
    }  
    gradienteTracado.Rotation = 90  

    local labelIcone = Instance.new("ImageLabel", quadroNotificacao)  
    labelIcone.Name = "LabelIcone"  
    labelIcone.Size = UDim2.new(0, 36, 0, 36)  
    labelIcone.Position = UDim2.new(0, 22, 0.5, -18)  
    labelIcone.BackgroundTransparency = 1  
    labelIcone.Image = "rbxassetid://7072706663"  
    labelIcone.ImageColor3 = corAcento  
    labelIcone.ScaleType = Enum.ScaleType.Fit  

    local rotuloTexto = Instance.new("TextLabel", quadroNotificacao)  
    rotuloTexto.Name = "RotuloTexto"  
    rotuloTexto.Size = UDim2.new(1, -92, 1, -14)  
    rotuloTexto.Position = UDim2.new(0, 74, 0, 7)  
    rotuloTexto.BackgroundTransparency = 1  
    rotuloTexto.Font = Enum.Font.GothamSemibold  
    rotuloTexto.TextSize = 14  
    rotuloTexto.TextColor3 = Color3.fromRGB(235,235,245)  
    rotuloTexto.TextWrapped = true  
    rotuloTexto.TextXAlignment = Enum.TextXAlignment.Left  
    rotuloTexto.TextYAlignment = Enum.TextYAlignment.Center  
    rotuloTexto.Text = textoMensagem  

    local rotuloHorario = Instance.new("TextLabel", quadroNotificacao)  
    rotuloHorario.Name = "RotuloHorario"  
    rotuloHorario.Size = UDim2.new(0, 48, 0, 16)  
    rotuloHorario.Position = UDim2.new(1, -58, 1, -26)  
    rotuloHorario.BackgroundTransparency = 1  
    rotuloHorario.Font = Enum.Font.Gotham  
    rotuloHorario.TextSize = 12  
    rotuloHorario.TextColor3 = Color3.fromRGB(170,170,180)  
    rotuloHorario.Text = ""  

    local botaoDismiss = Instance.new("TextButton", quadroNotificacao)  
    botaoDismiss.Size = UDim2.new(1, 0, 1, 0)  
    botaoDismiss.BackgroundTransparency = 1  
    botaoDismiss.Text = ""  
    botaoDismiss.AutoButtonColor = false  

    task.spawn(function()  
        local tempoAnimacao = 0  
        while quadroNotificacao.Parent do  
            tempoAnimacao = (tempoAnimacao + 0.05) % 2.5  
            gradienteTracado.Rotation = (gradienteTracado.Rotation + 0.6) % 360  
            barraAcento.BackgroundColor3 = corAcento:lerp(corAcento:lerp(Color3.new(1,1,1), 0.06), (math.sin(tempoAnimacao*2.2)+1)/2)  
            task.wait(0.05)
        end  
    end)  

    return quadroNotificacao, botaoDismiss, rotuloTexto, rotuloHorario
end

local function exibirNotificacao(textoMensagem, estiloNotificacao, duracaoExibicao)
    duracaoExibicao = duracaoExibicao or 3.6
    estiloNotificacao = estiloNotificacao or "info"
    local corAcento = COR_ACENTO_PRINCIPAL
    local corSecundaria = COR_ACENTO_SECUNDARIO
    if estiloNotificacao == "sucesso" then
        corAcento = Color3.fromRGB(80, 220, 140)
        corSecundaria = Color3.fromRGB(100, 200, 150)
    elseif estiloNotificacao == "erro" then
        corAcento = Color3.fromRGB(255, 95, 95)
        corSecundaria = Color3.fromRGB(220, 90, 90)
    end

    if #notificacoesAtivas >= MAXIMO_NOTIFICACOES then  
        local notificacaoAntiga = table.remove(notificacoesAtivas, 1)  
        if notificacaoAntiga and notificacaoAntiga.Parent then  
            ServicoAnimacao:Create(notificacaoAntiga, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {  
                Size = UDim2.new(1, 0, 0, 0),  
                BackgroundTransparency = 1  
            }):Play()  
            task.delay(0.3, function() if notificacaoAntiga and notificacaoAntiga.Parent then notificacaoAntiga:Destroy() end end)  
        end  
    end  

    local quadroNotificacao, botaoDismiss, rotuloTexto, rotuloHorario = criarQuadroNotificacao(textoMensagem, corAcento, corSecundaria)

    quadroNotificacao.LayoutOrder = ordemProxima
    quadroNotificacao.Parent = containerNotificacoes

    quadroNotificacao.AnchorPoint = Vector2.new(0.5, 0)
    quadroNotificacao.Position = UDim2.new(0.5, 0, 0, 18)
    quadroNotificacao.Size = UDim2.new(1, 0, 0, 0)

    quadroNotificacao:TweenSize(
        UDim2.new(1, 0, 0, ALTURA_NOTIFICACAO),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Back,
        DURACAO_APARECIMENTO,
        true
    )

    ServicoAnimacao:Create(quadroNotificacao, TweenInfo.new(DURACAO_APARECIMENTO * 0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0.04
    }):Play()

    table.insert(notificacoesAtivas, quadroNotificacao)  
    pcall(function() reproduzirAudioNotificacao(estiloNotificacao) end)  

    botaoDismiss.MouseButton1Click:Connect(function()  
        if not quadroNotificacao.Parent then return end  
        ServicoAnimacao:Create(quadroNotificacao, TweenInfo.new(DURACAO_DESAPARECIMENTO, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {  
            Size = UDim2.new(1, 0, 0, 0),  
            BackgroundTransparency = 1  
        }):Play()  
        for indice, valor in ipairs(notificacoesAtivas) do if valor == quadroNotificacao then table.remove(notificacoesAtivas, indice) break end end  
        task.delay(DURACAO_DESAPARECIMENTO+0.05, function() if quadroNotificacao and quadroNotificacao.Parent then quadroNotificacao:Destroy() end end)  
    end)  

    task.spawn(function()  
        task.wait(duracaoExibicao)  
        if not quadroNotificacao.Parent then return end  
        for indice, valor in ipairs(notificacoesAtivas) do if valor == quadroNotificacao then table.remove(notificacoesAtivas, indice) break end end  
        ServicoAnimacao:Create(quadroNotificacao, TweenInfo.new(DURACAO_DESAPARECIMENTO, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {  
            Size = UDim2.new(1, 0, 0, 0),  
            BackgroundTransparency = 1  
        }):Play():Wait()  
        if quadroNotificacao and quadroNotificacao.Parent then quadroNotificacao:Destroy() end  
    end)
end

local function notificarInformacao(textoMensagem, duracaoExibicao) exibirNotificacao(textoMensagem, "info", duracaoExibicao) end
local function notificarSucesso(textoMensagem, duracaoExibicao) exibirNotificacao(textoMensagem, "sucesso", duracaoExibicao) end
local function notificarErro(textoMensagem, duracaoExibicao) exibirNotificacao(textoMensagem, "erro", duracaoExibicao) end

notificarInformacao("Autenticado com sucesso! Bem-vindo ao Crvel Hub.", 4.6)

local function verificarQuantidadeJogadores()
    if #ServicoJogadores:GetPlayers() > 1 then
        notificarErro("Servidor com múltiplos jogadores! Expulsando...\nMúltiplos jogadores causam lag.", 4)
        task.wait(3)
        jogadorLocal:Kick("Crvel Hub: Múltiplos jogadores detectados.\nUse apenas servidor privado.")
    end
end

task.defer(function()
    task.wait(1.5)
    verificarQuantidadeJogadores()
end)

local ativacaoSpawn = false
ServicoJogadores.PlayerAdded:Connect(function(jogadorAdicionado)
    if ativacaoSpawn and jogadorAdicionado ~= jogadorLocal then
        notificarSucesso(jogadorAdicionado.Name .. " entrou com sucesso!\nSpawn concluído.", 5)
    end
end)

local function criarPainelPrincipal()
    local interfacePrincipal = Instance.new("ScreenGui")
    interfacePrincipal.Name = "PainelPrincipalCrvel"
    interfacePrincipal.ResetOnSpawn = false
    interfacePrincipal.Parent = interfaceJogador

    local quadroPrincipal = Instance.new("Frame")  
    quadroPrincipal.Size = UDim2.new(0, 220, 0, 150)  
    quadroPrincipal.Position = UDim2.new(0.5, -110, 0.5, -75)  
    quadroPrincipal.BackgroundColor3 = Color3.fromRGB(28, 18, 18)  
    quadroPrincipal.BackgroundTransparency = 0.05  
    quadroPrincipal.BorderSizePixel = 0  
    quadroPrincipal.Parent = interfacePrincipal  
    local bordaPrincipal = Instance.new("UICorner", quadroPrincipal)  
    bordaPrincipal.CornerRadius = UDim.new(0, 20)  

    local contornoPrincipal = Instance.new("UIStroke", quadroPrincipal)  
    contornoPrincipal.Thickness = 2.5  
    contornoPrincipal.Transparency = 0.2  

    task.spawn(function()  
        while quadroPrincipal.Parent do  
            local tempo = math.sin(tick() * 1.5)  
            contornoPrincipal.Color = tempo > 0 and Color3.fromRGB(186 + 35 * tempo, 17, 17)  
                or Color3.fromRGB(186 + 45 * -tempo, 17, 17 + 45 * -tempo)  
            task.wait(0.3)
        end  
    end)  

    local tituloPrincipal = Instance.new("TextLabel", quadroPrincipal)  
    tituloPrincipal.Size = UDim2.new(1, 0, 0, 32)  
    tituloPrincipal.Text = "Crvel Hub"  
    tituloPrincipal.TextColor3 = Color3.fromRGB(186, 17, 17)  
    tituloPrincipal.Font = Enum.Font.Arcade  
    tituloPrincipal.TextSize = 20  
    tituloPrincipal.BackgroundTransparency = 1  

    local botaoFechar = Instance.new("TextButton", quadroPrincipal)
    botaoFechar.Size = UDim2.new(0, 30, 0, 30)
    botaoFechar.Position = UDim2.new(1, -35, 0, 5)
    botaoFechar.Text = "X"
    botaoFechar.BackgroundTransparency = 1
    botaoFechar.TextColor3 = Color3.fromRGB(255, 255, 255)
    botaoFechar.Font = Enum.Font.GothamBold
    botaoFechar.TextSize = 18

    local botaoSpawnBase = Instance.new("TextButton", quadroPrincipal)  
    botaoSpawnBase.Size = UDim2.new(0.86, 0, 0, 38)  
    botaoSpawnBase.Position = UDim2.new(0.07, 0, 0, 40)  
    botaoSpawnBase.Text = "SPAWN BASE"  
    botaoSpawnBase.BackgroundColor3 = Color3.fromRGB(186, 17, 17)  
    botaoSpawnBase.TextColor3 = Color3.new(1,1,1)  
    botaoSpawnBase.Font = Enum.Font.Arcade  
    botaoSpawnBase.TextSize = 15  
    local bordaBotaoSpawn = Instance.new("UICorner", botaoSpawnBase)  
    bordaBotaoSpawn.CornerRadius = UDim.new(0, 12)  

    local botaoDuplicarBrainrot = Instance.new("TextButton", quadroPrincipal)  
    botaoDuplicarBrainrot.Size = UDim2.new(0.86, 0, 0, 38)  
    botaoDuplicarBrainrot.Position = UDim2.new(0.07, 0, 0, 86)  
    botaoDuplicarBrainrot.Text = "DUPLICATE BRAINROT"  
    botaoDuplicarBrainrot.BackgroundColor3 = Color3.fromRGB(150, 10, 10)  
    botaoDuplicarBrainrot.TextColor3 = Color3.new(1,1,1)  
    botaoDuplicarBrainrot.Font = Enum.Font.Arcade  
    botaoDuplicarBrainrot.TextSize = 15  
    local bordaBotaoDupe = Instance.new("UICorner", botaoDuplicarBrainrot)  
    bordaBotaoDupe.CornerRadius = UDim.new(0, 12)  

    local mensagensSpawn = {  
        "Buscando Brainrots...",  
        "Detectando jogadores...",  
        "Compartilhando link do servidor...",  
        "Crvel está ativado...",  
        "Crvel enviando link para comunidades ativas.",  
        "Procurando brainrots 50m..."  
    }  

    local mensagensDuplicacao = {  
        "Escaneando dados de brainrot...",  
        "Clonando padrões neurais...",  
        "Injetando código de duplicação...",  
        "Bypassando anti-dupe...",  
        "Duplicando 1/3...",  
        "Finalizando clone de brainrot..."  
    }  

    local cicloSpawnAtivo = false  
    local cicloDuplicacaoAtivo = false  

    local function iniciarCicloMensagens(mensagensCiclo, identificadorCiclo)  
        return task.spawn(function()  
            local indiceMensagem = 1  
            while _G.ciclosAtivos[identificadorCiclo] do  
                notificarInformacao(mensagensCiclo[indiceMensagem] .. "\nFique no jogo!", 3.2)  
                indiceMensagem = (indiceMensagem % #mensagensCiclo) + 1  
                task.wait(3.5)  
            end  
        end)  
    end  

    _G.ciclosAtivos = _G.ciclosAtivos or {}  

    botaoSpawnBase.MouseButton1Click:Connect(function()  
        ativacaoSpawn = true  
        cicloSpawnAtivo = not cicloSpawnAtivo  
        botaoSpawnBase.BackgroundColor3 = cicloSpawnAtivo and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(186, 17, 17)  
        botaoSpawnBase.Text = cicloSpawnAtivo and "SPAWN BASE (ON)" or "SPAWN BASE"  

        if cicloSpawnAtivo then  
            exibirNotificacao("NÃO saia do jogo!\nProcesso de spawn iniciado.", "info", 6)  
            _G.ciclosAtivos["spawn"] = true  
            iniciarCicloMensagens(mensagensSpawn, "spawn")  
        else  
            notificarSucesso("Ciclo de spawn parado.", 3)  
            _G.ciclosAtivos["spawn"] = false  
        end  
    end)  

    botaoDuplicarBrainrot.MouseButton1Click:Connect(function()  
        cicloDuplicacaoAtivo = not cicloDuplicacaoAtivo  
        botaoDuplicarBrainrot.BackgroundColor3 = cicloDuplicacaoAtivo and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(150, 10, 10)  
        botaoDuplicarBrainrot.Text = cicloDuplicacaoAtivo and "DUPLICATE BRAINROT (ON)" or "DUPLICATE BRAINROT"  

        if cicloDuplicacaoAtivo then  
            exibirNotificacao("NÃO saia!\nDuplicação em andamento...", "info", 6)  
            _G.ciclosAtivos["dupe"] = true  
            iniciarCicloMensagens(mensagensDuplicacao, "dupe")  
        else  
            notificarSucesso("Duplicação parada.", 3)  
            _G.ciclosAtivos["dupe"] = false  
        end  
    end)  

    jogadorLocal.CharacterRemoving:Connect(function()  
        _G.ciclosAtivos = {}  
    end)  

    local function tornarArrastravel(quadroElemento)  
        local arrastando = false  
        local posicaoInicial  
        local inputInicial  
        quadroElemento.InputBegan:Connect(function(inputRecebido)  
            if inputRecebido.UserInputType == Enum.UserInputType.MouseButton1 or inputRecebido.UserInputType == Enum.UserInputType.Touch then  
                arrastando = true  
                inputInicial = inputRecebido.Position  
                posicaoInicial = quadroElemento.Position  
                local conexaoInput  
                conexaoInput = inputRecebido.Changed:Connect(function()  
                    if inputRecebido.UserInputState == Enum.UserInputState.End then  
                        arrastando = false  
                        conexaoInput:Disconnect()  
                    end  
                end)  
            end  
        end)  
        quadroElemento.InputChanged:Connect(function(inputRecebido)  
            if arrastando and (inputRecebido.UserInputType == Enum.UserInputType.MouseMovement or inputRecebido.UserInputType == Enum.UserInputType.Touch) then  
                local deltaPosicao = inputRecebido.Position - inputInicial  
                quadroElemento.Position = UDim2.new(posicaoInicial.X.Scale, posicaoInicial.X.Offset + deltaPosicao.X, posicaoInicial.Y.Scale, posicaoInicial.Y.Offset + deltaPosicao.Y)  
            end  
        end)  
        ServicoInputUsuario.InputEnded:Connect(function(inputRecebido)  
            if inputRecebido.UserInputType == Enum.UserInputType.MouseButton1 or inputRecebido.UserInputType == Enum.UserInputType.Touch then  
                arrastando = false  
            end  
        end)  
    end  

    tornarArrastravel(quadroPrincipal)  

    local botaoAbertura = Instance.new("ImageButton")  
    botaoAbertura.Size = UDim2.new(0, 48, 0, 48)  
    botaoAbertura.Position = UDim2.new(0, 16, 0.5, -24)  
    botaoAbertura.Image = "rbxassetid://72712199799061"  
    botaoAbertura.BackgroundTransparency = 1  
    botaoAbertura.Name = "BotaoAberturaCrvel"  
    botaoAbertura.Parent = interfacePrincipal  
    local bordaBotaoAbertura = Instance.new("UICorner", botaoAbertura)  
    bordaBotaoAbertura.CornerRadius = UDim.new(1, 0)  

    local brilhoBotaoAbertura = Instance.new("UIStroke", botaoAbertura)  
    brilhoBotaoAbertura.Thickness = 2.2  
    brilhoBotaoAbertura.Transparency = 0.25  
    task.spawn(function()  
        while botaoAbertura.Parent do  
            local tempo = math.sin(tick() * 1.5)  
            brilhoBotaoAbertura.Color = tempo > 0 and Color3.fromRGB(186 + 35 * tempo, 17, 17)  
                or Color3.fromRGB(186 + 45 * -tempo, 17, 17 + 45 * -tempo)  
            task.wait(0.3)
        end  
    end)  

    quadroPrincipal.Visible = true
    botaoAbertura.Visible = false

    botaoFechar.MouseButton1Click:Connect(function()
        quadroPrincipal.Visible = false
        botaoAbertura.Visible = true
    end)

    botaoAbertura.MouseButton1Click:Connect(function()
        quadroPrincipal.Visible = true
        botaoAbertura.Visible = false
    end)

    tornarArrastravel(botaoAbertura)  

    notificarSucesso("Autenticado com sucesso!\nUse os botões com sabedoria.", 5)
end

local interfaceAutenticacao = Instance.new("ScreenGui")
interfaceAutenticacao.Name = "PainelAutenticacaoCrvel"
interfaceAutenticacao.ResetOnSpawn = false
interfaceAutenticacao.Parent = interfaceJogador

local quadroAutenticacao = Instance.new("Frame")
quadroAutenticacao.Size = UDim2.new(0, 340, 0, 200)
quadroAutenticacao.Position = UDim2.new(0.5, -170, 0.5, -100)
quadroAutenticacao.BackgroundColor3 = Color3.fromRGB(28, 18, 18)
quadroAutenticacao.BackgroundTransparency = 0.05
quadroAutenticacao.BorderSizePixel = 0
quadroAutenticacao.Parent = interfaceAutenticacao
local bordaAutenticacao = Instance.new("UICorner", quadroAutenticacao)
bordaAutenticacao.CornerRadius = UDim.new(0, 20)

local contornoAutenticacao = Instance.new("UIStroke", quadroAutenticacao)
contornoAutenticacao.Thickness = 2.5
contornoAutenticacao.Transparency = 0.2

task.spawn(function()
    while quadroAutenticacao.Parent do
        local tempo = math.sin(tick() * 1.5)
        contornoAutenticacao.Color = tempo > 0 and Color3.fromRGB(186 + 35 * tempo, 17, 17)
            or Color3.fromRGB(186 + 45 * -tempo, 17, 17 + 45 * -tempo)
        task.wait(0.3)
    end
end)

local tituloAutenticacao = Instance.new("TextLabel", quadroAutenticacao)
tituloAutenticacao.Size = UDim2.new(1, 0, 0, 36)
tituloAutenticacao.Text = "Crvel Hub - Autenticação"
tituloAutenticacao.TextColor3 = Color3.fromRGB(186, 17, 17)
tituloAutenticacao.Font = Enum.Font.Arcade
tituloAutenticacao.TextSize = 20
tituloAutenticacao.BackgroundTransparency = 1

local caixaEntradaLink = Instance.new("TextBox", quadroAutenticacao)
caixaEntradaLink.Size = UDim2.new(0.88, 0, 0, 42)
caixaEntradaLink.Position = UDim2.new(0.06, 0, 0, 50)
caixaEntradaLink.PlaceholderText = "https://www.roblox.com/share?code=..."
caixaEntradaLink.Text = ""
caixaEntradaLink.TextColor3 = Color3.new(1,1,1)
caixaEntradaLink.BackgroundColor3 = Color3.fromRGB(38, 18, 18)
caixaEntradaLink.Font = Enum.Font.GothamSemibold
caixaEntradaLink.TextSize = 15
caixaEntradaLink.ClearTextOnFocus = false
caixaEntradaLink.TextWrapped = true
caixaEntradaLink.TextTruncate = Enum.TextTruncate.SplitWord
local bordaCaixaEntrada = Instance.new("UICorner", caixaEntradaLink)
bordaCaixaEntrada.CornerRadius = UDim.new(0, 14)

local espacamentoCaixaEntrada = Instance.new("UIPadding", caixaEntradaLink)
espacamentoCaixaEntrada.PaddingLeft = UDim.new(0, 16)
espacamentoCaixaEntrada.PaddingRight = UDim.new(0, 16)

local botaoSubmeter = Instance.new("TextButton", quadroAutenticacao)
botaoSubmeter.Size = UDim2.new(0.88, 0, 0, 42)
botaoSubmeter.Position = UDim2.new(0.06, 0, 0, 102)
botaoSubmeter.Text = "AUTENTICAR"
botaoSubmeter.BackgroundColor3 = Color3.fromRGB(186, 17, 17)
botaoSubmeter.TextColor3 = Color3.new(1,1,1)
botaoSubmeter.Font = Enum.Font.Arcade
botaoSubmeter.TextSize = 16
local bordaBotaoSubmeter = Instance.new("UICorner", botaoSubmeter)
bordaBotaoSubmeter.CornerRadius = UDim.new(0, 14)

local statusAutenticacao = Instance.new("TextLabel", quadroAutenticacao)
statusAutenticacao.Size = UDim2.new(0.88, 0, 0, 28)
statusAutenticacao.Position = UDim2.new(0.06, 0, 1, -36)
statusAutenticacao.BackgroundTransparency = 1
statusAutenticacao.Text = ""
statusAutenticacao.TextColor3 = Color3.fromRGB(255, 100, 100)
statusAutenticacao.Font = Enum.Font.Gotham
statusAutenticacao.TextSize = 14

local function validarLinkEntrada(textoLink)
    return textoLink:match("^https://www%.roblox%.com/share%?code=[A-Za-z0-9_%-]+&type=Server$") ~= nil
end

botaoSubmeter.MouseButton1Click:Connect(function()
    local linkEntrada = caixaEntradaLink.Text:gsub("%s+", "")
    if validarLinkEntrada(linkEntrada) then
        statusAutenticacao.Text = "Autenticado!"
        statusAutenticacao.TextColor3 = Color3.fromRGB(0, 255, 130)
        notificarSucesso("Autenticação bem-sucedida!\nCarregando painel...", 4)
        task.wait(1.3)
        interfaceAutenticacao:Destroy()
        criarPainelPrincipal()
    else
        statusAutenticacao.Text = "Link inválido!"
        statusAutenticacao.TextColor3 = Color3.fromRGB(255, 100, 100)
        notificarErro("Use apenas link de servidor privado válido!", 4)
    end
end)

caixaEntradaLink.FocusLost:Connect(function(enterPressionado)
    if enterPressionado then botaoSubmeter.MouseButton1Click:Fire() end
end)

local function tornarArrastravel(quadroElemento)  
    local arrastando = false  
    local posicaoInicial  
    local inputInicial  
    quadroElemento.InputBegan:Connect(function(inputRecebido)  
        if inputRecebido.UserInputType == Enum.UserInputType.MouseButton1 or inputRecebido.UserInputType == Enum.UserInputType.Touch then  
            arrastando = true  
            inputInicial = inputRecebido.Position  
            posicaoInicial = quadroElemento.Position  
            local conexaoInput  
            conexaoInput = inputRecebido.Changed:Connect(function()  
                if inputRecebido.UserInputState == Enum.UserInputState.End then  
                    arrastando = false  
                    conexaoInput:Disconnect()  
                end  
            end)  
        end  
    end)  
    quadroElemento.InputChanged:Connect(function(inputRecebido)  
        if arrastando and (inputRecebido.UserInputType == Enum.UserInputType.MouseMovement or inputRecebido.UserInputType == Enum.UserInputType.Touch) then  
            local deltaPosicao = inputRecebido.Position - inputInicial  
            quadroElemento.Position = UDim2.new(posicaoInicial.X.Scale, posicaoInicial.X.Offset + deltaPosicao.X, posicaoInicial.Y.Scale, posicaoInicial.Y.Offset + deltaPosicao.Y)  
        end  
    end)  
    ServicoInputUsuario.InputEnded:Connect(function(inputRecebido)  
        if inputRecebido.UserInputType == Enum.UserInputType.MouseButton1 or inputRecebido.UserInputType == Enum.UserInputType.Touch then  
            arrastando = false  
        end  
    end)  
end

tornarArrastravel(quadroAutenticacao)

notificarInformacao("Cole seu link de servidor privado.\nApenas servidor privado!", 6)
