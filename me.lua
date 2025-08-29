local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local LocalPlayer = Players.LocalPlayer

-- GUI Oluştur
local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 250, 0, 180)
Frame.Position = UDim2.new(0.3, 0, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Frame.Active = true
Frame.Draggable = true

local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "Chat Bot"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)

-- Toggle Butonları
local KufurToggle = Instance.new("TextButton", Frame)
KufurToggle.Size = UDim2.new(0.9, 0, 0, 30)
KufurToggle.Position = UDim2.new(0.05, 0, 0.25, 0)
KufurToggle.Text = "Küfür Filtresi: Kapalı"
KufurToggle.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
KufurToggle.TextColor3 = Color3.fromRGB(255,255,255)

local RastgeleToggle = Instance.new("TextButton", Frame)
RastgeleToggle.Size = UDim2.new(0.9, 0, 0, 30)
RastgeleToggle.Position = UDim2.new(0.05, 0, 0.45, 0)
RastgeleToggle.Text = "Rastgele Cevap: Kapalı"
RastgeleToggle.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
RastgeleToggle.TextColor3 = Color3.fromRGB(255,255,255)

-- Toggle Durumları
local kufurAcik = false
local rastgeleAcik = false

KufurToggle.MouseButton1Click:Connect(function()
    kufurAcik = not kufurAcik
    KufurToggle.Text = "Küfür Filtresi: " .. (kufurAcik and "Açık" or "Kapalı")
end)

RastgeleToggle.MouseButton1Click:Connect(function()
    rastgeleAcik = not rastgeleAcik
    RastgeleToggle.Text = "Rastgele Cevap: " .. (rastgeleAcik and "Açık" or "Kapalı")
end)

-- Cevap listesi (100+ kelime)
local cevaplar = {
    ["merhaba"] = "Merhaba!",
    ["selam"] = "Selam!",
    ["slm"] = "Selam!",
    ["nasılsın"] = "İyiyim, sen nasılsın?",
    ["nbr"] = "İyiyim, sen nasılsın?",
    ["iyi"] = "Süper, sevindim.",
    ["bye"] = "Görüşürüz.",
    ["görüşürüz"] = "Hoşçakal.",
    ["sa"] = "Aleyküm selam.",
    ["as"] = "Aleyküm selam.",
    ["hello"] = "Hello!",
    ["hi"] = "Hi!",
    ["how are you"] = "I'm fine, thanks!",
    ["good"] = "Nice!",
    ["thanks"] = "You're welcome!",
    ["thank you"] = "You're welcome!",
    ["ok"] = "Ok!",
    ["lol"] = "😂",
    ["xd"] = "Hahaha!",
    ["yok"] = "Olsun :)",
    ["tamam"] = "Tamamdır!",
    ["evet"] = "Aynen!",
    ["hayır"] = "Peki...",
    ["wtf"] = "Calm down 😅",
    ["omg"] = "Omg indeed!",
    ["brb"] = "Hadi bakalım.",
    ["afk"] = "Tamam, beklerim.",
    -- Buraya yüzlerce kelime daha ekleyebilirsin
}

-- Küfür listesi
local kufurler = {"amk", "orospu", "piç", "aq", "siktir", "mk", "yarrak"}

-- Mesaj gönderme
local function BotCevap(mesaj)
    TextChatService.TextChannels.RBXGeneral:SendAsync(mesaj)
end

-- Mesaj kontrol
TextChatService.OnIncomingMessage = function(message)
    if message.TextSource then
        local playerName = message.TextSource.Name
        local text = string.lower(message.Text)

        if playerName ~= LocalPlayer.Name then
            -- Küfür filtresi
            if kufurAcik then
                for _, kufur in pairs(kufurler) do
                    if string.find(text, kufur) then
                        BotCevap("Küfür etme lan!")
                        return
                    end
                end
            end

            -- Normal cevaplar
            for kelime, cevap in pairs(cevaplar) do
                if string.find(text, kelime) then
                    BotCevap(cevap)
                    return
                end
            end

            -- Rastgele cevap
            if rastgeleAcik then
                local randomCevap = {"Hmm...", "Anlamadım ama ilginç.", "Devam et!", "Hadi ya!", "Vay be!"}
                BotCevap(randomCevap[math.random(1, #randomCevap)])
            end
        end
    end
end
