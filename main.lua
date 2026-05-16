local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

local Window = Fluent:CreateWindow({
    Title = "LDyasHub",
    SubTitle = "TSB edition",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl
})

local ScreenGui = Instance.new("ScreenGui")
local TextLabel = Instance.new("TextLabel")

-- Настройки ScreenGui
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Настройки TextLabel
TextLabel.Parent = ScreenGui
TextLabel.Text = "script made by lesha_alexey123, new script virsion here: discord.gg/dKXx3VJ7Tr"
TextLabel.Size = UDim2.new(1, 0, 0, 50)
TextLabel.Position = UDim2.new(0, 0, 0, 0)
TextLabel.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.TextScaled = true
TextLabel.BackgroundTransparency = 0.50
TextLabel.BorderSizePixel = 0

local Tabs = {
    Main = Window:AddTab({ Title = "Universal", Icon = "award" }),
    Movesets = Window:AddTab({ Title = "Movesets", Icon = "key" }),
    Funny = Window:AddTab({ Title = "Funny", Icon = "smile" }),
	banmade = Window:AddTab({ Title = "Banmade", Icon = "binary"})
}

Fluent:Notify({
    Title = "Notification",
    Content = "LDyasHub has been loaded!",
    Duration = 5
})

local function addButton(tab, title, description, url, dialogContent)
    tab:AddButton({
        Title = title,
        Description = description,
        Callback = function()
            Window:Dialog({
                Title = "Are you sure?",
                Content = dialogContent,
                Buttons = {
                    {
                        Title = "Confirm",
                        Callback = function()
                            local success, err = pcall(function()
                                loadstring(game:HttpGet(url))()
                            end)
                            if not success then
                                print("Error loading script: " .. err)
                            else
                                print("Script loaded successfully: " .. url)
                            end
                        end
                    },
                    {
                        Title = "Cancel",
                        Callback = function()
                            print("Cancelled the dialog.")
                        end
                    }
                }
            })
        end
    })
end

-- Adding buttons to the Main tab
addButton(Tabs.Main, "Infinite Yield", "Loads Infinite Yield", "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source", "Load infinite yield")
addButton(Tabs.Main, "Hitbox expander", "Loads Hitbox expander", "https://raw.githubusercontent.com/tamarixr/tamhub/main/hitboxexpand.lua", "Loads Hitbox expander")
addButton(Tabs.Main, "ESP", "Loads ESP", "https://raw.githubusercontent.com/Lucasfin000/SpaceHub/main/UESP", "Load ESP")
addButton(Tabs.Main, "FPS unlocker", "Loads FPS unlocker", "", "Load POTATO MODE", function() setfpscap(9999) end)
addButton(Tabs.Main, "Nameless admin", "Loads Nameless admin", "https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source", "lol admin dont have name")
addButton(Tabs.Main, "Mobile keyboard", "Loads the mobile keyboard", "https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt", "idk what is it")

-- Adding funny button
addButton(Tabs.Funny, "Watch the Dummy", "Moves the camera to Dummy", "https://raw.githubusercontent.com/JohnyGamingLUA/PlayAsWeakestDummy/main/obfuscated.lua", "Moves the camera to the dummy. Removed by re-entering")
addButton(Tabs.Funny, "Animations", "Can play all animations that exist", "https://raw.githubusercontent.com/Mautiku/ehh/main/strong%20guest.lua.txt", "Credits to Mautiku")
addButton(Tabs.Funny, "Click tp", "Defoult click to tp", "https://pastebin.com/raw/Kg8BdFc8", "Tryhard)")
addButton(Tabs.Funny, "Secret locations", "Tp to secret locations", "https://pastebin.com/raw/f8Wir1QC", "Potato mode script, but funny)")
addButton(Tabs.Funny, "Simon says counter", "ou", "https://pastebin.com/MFzeqZkN", "🤣🤣🤣")
addButton(Tabs.Funny, "Titan form gui", "volosaipepetk", "https://paste.ee/r/fxY03", "ate rastishka")

-- Adding moveset buttons using addButton
addButton(Tabs.Movesets, "Suiru to Mahito", "Loads Mahito anims and 4 skill is saratov", 'https://raw.githubusercontent.com/GreatestLime4K/mahitotsb/refs/heads/main/Protected_6381580361331378.txt', 'Load Mahito anims')
addButton(Tabs.Movesets, "Saitama to Gojo", "Loads Gojo anims and VFX", 'https://raw.githubusercontent.com/skibiditoiletfan2007/BaldyToSorcerer/main/Latest.lua', 'Load Gojo anims')
addButton(Tabs.Movesets, "Saitama to Hakari", "Loads Hakari anims and VFX", 'https://pastebin.com/raw/eEDYWj8p', 'Load Hakari anims')
addButton(Tabs.Movesets, "Garou to Goku", "Loads Goku anims", 'https://raw.githubusercontent.com/JayXSama/ray-makk/main/GOKUTSB', 'Load Goku anims')
addButton(Tabs.Movesets, "Sonic to Chainsaw Man", "Loads Chainsaw man anims and VFX", 'https://gist.githubusercontent.com/GoldenHeads2/0fd8d36993c850f3fac89e5adf793076/raw/ab4f5a42bd0b2e24a32a46301d533ea849ca771c/gistfile1.txt', 'Load Chainsaw Man anims')
addButton(Tabs.Movesets, "Saitama to Jun", "Loads Jun anims and VFX", 'https://gist.githubusercontent.com/GoldenHeads2/f66279000c58a020e894a6db44914838/raw/62e53e1acacec0b38b43cd0f594292c32e09c39b/gistfile1.txt', 'Load Jun anims')
addButton(Tabs.Movesets, "Blade master to Sukuna", "Loads Sukuna anims and VFX", 'https://raw.githubusercontent.com/zyrask/Nexus-Base/main/atomic-blademaster%20to%20sukuna', 'Load Sukuna anims')
addButton(Tabs.Movesets, "Garou to Okarun", "Loads Okarun anims and VFX", 'https://paste.ee/r/Pn4oj', 'Load Okarun anims')
addButton(Tabs.Movesets, "Garou to Freddy", "Loads Freddy anims and VFX", 'https://pastebin.com/raw/Ft5psDmD', 'Load Freddy anims')
addButton(Tabs.Movesets, "Garou to Kizaru", "Loads Kixaru anims and VFX", 'https://paste.ee/r/NPnfk', 'Load Kizaru anims and VFX')
addButton(Tabs.Movesets, "Garou to Angel", "Loads Angel anims and VFX", 'https://paste.ee/r/1HxVZ', '1 skill teleport to heaven .-.')
addButton(Tabs.Movesets, "Garou to Akaza", "Loads Akaza anims and VFX", 'https://paste.ee/r/zzvAH', 'Cool script')
addButton(Tabs.Movesets, "Garou to A-train", "Loads A-train anims", 'https://paste.ee/r/AnZ5j', 'Funny script')
addButton(Tabs.Movesets, "Garou to Mastery Deku", "Loads Deku anims and VFX", 'https://pastebin.com/raw/xKextYP5', '2 skil is a very cool')
addButton(Tabs.Movesets, "KJ to JK", "Loads JK  anims and VFX", 'https://raw.githubusercontent.com/NetlessMade/KJ-TO-JK/refs/heads/main/script.lua', 'Only KJ servers NEVER MORE! EAT MY TOES! MUGENO! SHEKAWANASHEWESHETE!')
addButton(Tabs.Movesets, "Suiru to trashcan man", "Loads trashcan man  anims and VFX", 'https://pastebin.com/raw/JH7mnC7X', 'VERY BAN MADE! very troll script. Have teleport gui')
addButton(Tabs.Movesets, "Garou to Diddy", "Loads Diddy  anims and VFX", 'https://paste.ee/r/gKC8V', 'DIDDY?!🤨🤨🤨')
addButton(Tabs.Movesets, "Sonic to Toji", "Loads Toji  anims", 'https://pastebin.com/raw/VQnyWP5D', 'Have 5 and 6 skills, 5 skill is tp, 6 skill Toji emote')
addButton(Tabs.Movesets, "Saitama to Sans", "Loads Sans anims and VFX", 'https://paste.ee/r/rF9d3', 'Dont have ult, but have gaster blaster model')
addButton(Tabs.Movesets, "Saitama to Heian Sukuna", "Loads Heian Sukuna anims and VFX", 'https://raw.githubusercontent.com/damir512/sukunasaitamav1/main/thescript', 'In ult have only 3 skill')
addButton(Tabs.Movesets, "Saitama to JJS Mahito", "Loads Heian Sukuna anims and VFX", 'https://raw.githubusercontent.com/damir512/sukunasaitamav1/main/thescript', 'In ult have only 3 skill')
addButton(Tabs.Movesets, "Saitama to JJS Gojo", "Loads JJS Gojo anims and VFX", 'https://raw.githubusercontent.com/damir512/jjsgojov3/main/SaitamaToGojoV3_SOURCE-obfuscated_2.txt', 'Load full JJS Gojo version')
addButton(Tabs.Movesets, "Suiru to Deku v2", "Loads Deku anims and VFX", 'https://github.com/aggiealledge/obfuscated-scripts/raw/refs/heads/main/deku%20suiryu%20thingy.txt', 'Have ult anim')
addButton(Tabs.Movesets, "Blade master to Yuta", "Loads Yuta anims and VFX", 'https://raw.githubusercontent.com/damir512/AtomicToYuta/main/Protected_8122576078506000.txt', 'RIKA!!!!!!!!!')
addButton(Tabs.Movesets, "Saitama to Kashimo", "Loads Kashimo anims and VFX", 'https://raw.githubusercontent.com/damir512/Kashimo/main/Protected_7491278457865044.txt', 'THOR!!!')
addButton(Tabs.Movesets, "Saitama to Gojo sensei", "Loads Gojo sensei anims and VFX", 'https://raw.githubusercontent.com/skibiditoiletfan2007/BaldyToSorcerer/refs/heads/main/LatestV2.lua', '200% PURPLE!!!')
addButton(Tabs.Movesets, "Saitama to Shinji", "Loads Shinji anims and VFX", 'https://raw.githubusercontent.com/Kenjihin69/Kenjihin69/refs/heads/main/Shinji%20tp%20exploit', 'Have working 5 skill')
addButton(Tabs.Movesets, "Garou to Sukuna", "Loads Sukuna v2 anims and VFX", 'https://rawscripts.net/raw/The-Strongest-Battlegrounds-Garou-to-Sukuna-23069', 'Have Kamutoke')
addButton(Tabs.Movesets, "Saitama to Choi Jong In", "Loads Choi Jong In anims and VFX", 'https://raw.githubusercontent.com/nil071n/fireman/refs/heads/main/TSB', 'Have custom avatar')
addButton(Tabs.Movesets, "Saitama to Sung Jin Woo", "Loads Choi Jong In anims", 'https://raw.githubusercontent.com/nil071n/fireman/refs/heads/main/TSB', 'Have custom avatar')
addButton(Tabs.Movesets, "Saitama to Yuji x Sukuna", "Loads Yuji anims and VFX", 'https://pastebin.com/raw/xpptBe4C', 'Have dance skill (5 skill) and on ult he is sukuna')
addButton(Tabs.Movesets, "Saitama to Gojo v2", "Loads Gojo v2 anims and VFX", 'https://pastebin.com/raw/jZHTybYw', 'Have purple nuke on ult and have custom outfit')
addButton(Tabs.Movesets, "Saitama to Megumi", "Loads Megumi anims", 'https://pastefy.app/j8w2DdyG/raw', 'Dont have VFX and ult. Bad')
addButton(Tabs.Movesets, "Suiru, Saitama, Genos, Metal bat to Star ligther", "Loads Start lighter anims and good VFX", 'https://raw.githubusercontent.com/Reapvitalized/TSB/refs/heads/main/SG_DEMO.lua', 'Have custom music, 4 mode (that is work on 4 character like a 4 modes), VERY good VFX, and anims, but dont make ult some have characters')
addButton(Tabs.Movesets, "Sonic to 1x1x1x1 hacker", "Loads 1x1x1x1 anims and VFX", 'https://gist.githubusercontent.com/GoldenHeads2/900e87ffc32f3c740930ccb106dd6abf/raw/358c5bf0f0a6aa25946718288dab006e3ae7e1d4/gistfile1.txt', 'not bad script, but im tired of hacker scripts, but this is Sonic')
addButton(Tabs.Movesets, "Garou to Troll Garou", "Loads Trol Garou anims", 'https://raw.githubusercontent.com/yes1nt/yes/refs/heads/main/Void%20Reaper%20Obfuscated.txt', '1 skill void (Saratov), too have Phantom blink and Vibral shift like a trashcan man ')
addButton(Tabs.Movesets, "Saitama to Gojo sensei v2", "Loads Gojo sensei v2 anims and VFX", 'https://raw.githubusercontent.com/Skibiditoilethaterfr2024/Script-protected-blud-/refs/heads/main/Protected_4902678279449732.txt', 'Have good vfx and banmade 5 skill, but in ult only 2 skill remake')
addButton(Tabs.Movesets, "Sonic to black Goku", "Loads black Goku anims and VFX", 'https://raw.githubusercontent.com/Nova2ezz/BlackGoku/refs/heads/main/Protected_5687298824595816.lua', '3 skill dont remake. Black? NIGA NIGA NIGA')
addButton(Tabs.Movesets, "Saitama to Luffy", "Loads Luffy Goku anims", 'https://github.com/aggiealledge/obfuscated-scripts/raw/refs/heads/main/Protected_7732857839120517.txt', 'Dont have VFX and ult. Bad script')
addButton(Tabs.Movesets, "Garou to KJ", "Loads KJ anims and VFX", 'https://raw.githubusercontent.com/damir512/garoukjv1maybeidk/main/Protected_2460290213750059.txt', 'Bro KJ is already in the game...')
addButton(Tabs.Movesets, "Saitama to KJ with black figure", "Loads KJ anims and black figure and VFX", 'https://gist.githubusercontent.com/GoldenHeads2/5fe3178dff916f988d319c3bd5e4fc01/raw/b250ee6f967c4e84195a76ab7915fb1d79b53326/gistfile1.txt', 'SCAAARYYYYYY')
addButton(Tabs.Movesets, "Saitama to Chara", "Loads Chara anims and VFX", 'https://paste.ee/r/0yYkO', 'temy! tubap tubap tubap tuddi bap')
addButton(Tabs.Movesets, "Saitama to True Nokotan", "Loads True Nokotan anims and VFX", 'https://raw.githubusercontent.com/JayXSama/ray-makk/refs/heads/main/True%20Nosakatan', 'A life of gambling allways comes with Nokotan')

-- Adding banmade button
addButton(Tabs.banmade, "Garou void kills", "tp player under map", 'https://pastefy.app/Lpvb1WSW/raw', 'Only 1 and 2 skills on Garou')
addButton(Tabs.banmade, "Auto Kyoto WIP", "Very hard auto combo", 'https://pastebin.com/raw/H8X2Fgd9', 'Only Garou')
addButton(Tabs.banmade, "Mini combat gui", "malafeigus", 'https://raw.githubusercontent.com/Cyborg883/TSB/refs/heads/main/CombatGui', 'Have auto block, counter notifer, aimbot')
