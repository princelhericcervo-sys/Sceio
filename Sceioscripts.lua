--[[ LHERIC V3.6 | 10 UNIQUE REASONS PER CAT | DRAGGABLE MIN ]]
local p = game.Players.LocalPlayer
local setcp = setclipboard or toclipboard or print
local function gID() return "[REF-"..string.sub(game:GetService("HttpService"):GenerateGUID(false),1,6).."]" end

local d = {
    ["SCAM"] = {
        "Subject is promoting a fraudulent 'currency generator' in the public chat. This deceptive behavior is designed to trick players into providing login credentials for a fake promise of free rewards in-game today.",
        "Investigation indicates the player is engaging in trade-scams by promising high-value items and then leaving the server once the other party completes their half. This is a deliberate and malicious theft of assets.",
        "The account holder is bypass-typing links to fake 'Roblox' login pages. This phishing attempt is a severe security violation intended to compromise and steal accounts from the general player community and users.",
        "Individual is impersonating a developer or staff member to solicit items from younger players. By claiming they are 'testing' items, they are tricking victims into handing over valuable game resources and items.",
        "Subject is promoting a 'trust trade' scheme where they encourage players to give items first for a fake reward. This manipulation is a common tactic used to grief and steal from unsuspecting users on platform.",
        "The user is utilizing the chat to advertise 'account boosting' services in exchange for Robux or items. These services are known scams used to gain access to accounts and strip them of all valuable assets today.",
        "Player is advertising a third-party marketplace where they claim to sell in-game items for real-world currency. This violation of the terms of service is often used to defraud players of actual money and goods.",
        "Subject is bypass-chatting instructions on how to use a 'glitch' that actually results in the player dropping their own items. This deceptive trolling is used to steal items from those who follow the fake advice.",
        "The account holder is utilizing a 'lottery' or 'giveaway' scam to collect items from players as an 'entry fee.' No prize is ever delivered, and the subject leaves the server with the collected entry items now.",
        "Individual is promoting a malicious browser extension that they claim provides game advantages. In reality, the extension is designed to steal session cookies and gain unauthorized access to private user accounts."
    },
    ["DATING"] = {
        "Subject is engaging in inappropriate romantic roleplay within a public server environment. This behavior involves seeking partners and making advances that are strictly prohibited by safety guidelines today.",
        "The user is making graphic and adult-oriented comments regarding their personal desires. This mature content is inappropriate for the platform and creates an unsafe environment for the general player base now.",
        "Individual is attempting to initiate sexual roleplay and is asking for private contact details to continue the conversation off-platform. This behavior is a significant safety risk and a major policy violation.",
        "User is utilizing the chat system to describe graphic and adult-oriented content in detail. By using bypassed language, they are attempting to engage others in prohibited and suggestive conversations daily.",
        "This player is persistently seeking romantic partners and making advances toward multiple users. This 'online dating' behavior is disruptive and often leads to more severe safety violations and harassment.",
        "User is bypass-typing sexual descriptions and graphic roleplay prompts to bait other players into mature interactions. This intentional act is a direct violation of the rules regarding suggestive behavior.",
        "The player is asking for inappropriate real-life photos and personal social media handles to exchange explicit media. This solicitation of private content is a severe breach of community safety protocols.",
        "Individual is using character customization and suggestive accessories to display prohibited imagery. This visual manipulation is used to attract attention for the purpose of initiating romantic roleplay.",
        "The account is being used to solicit romantic relationships and adult content in exchange for in-game favors. This predatory behavior targets players and attempts to normalize inappropriate interactions now.",
        "This user is engaging in predatory behavior by utilizing romantic prompts and 'affectionate' language to gain the trust of younger players for the purpose of seeking mature and prohibited interactions."
    },
    ["CHEATING"] = {
        "The subject is utilizing third-party software to gain an unfair advantage in combat. This includes the use of speed hacks and aim manipulation scripts that make it impossible for legitimate players to win matches now.",
        "Investigation confirms this player is using an aimlock script to hit 100% accurate shots regardless of movement. This technical manipulation of mechanics ruins the competitive integrity of the entire game server.",
        "Player is utilizing a movement exploit to teleport across the map and bypass standard travel times. This behavior is used to surprise opponents and escape combat situations that are usually completely unavoidable.",
        "Individual is manipulating hitboxes to gain an unfair advantage in combat. By expanding their own reach, they are able to land hits and avoid damage in a way that is not possible through normal player skills today.",
        "The account is utilizing an automated script to gain levels and items while the user is away from their keyboard. This 'auto-farming' behavior inflates the player's stats and devalues legitimate player effort.",
        "User is utilizing a lag-switch exploit to freeze their character in place while still dealing damage to others. This network manipulation creates a highly frustrating and unfair environment for all other players.",
        "The player is using a server-side exploit to 'fling' other players out of the map boundaries. This disruptive behavior is used to grief the server and prevent others from participating in the game world properly.",
        "Individual is utilizing an ESP (Extra Sensory Perception) exploit to see players and items through solid walls. This gives them an unfair tactical advantage by allowing them to track opponents very easily and fast.",
        "This account is using a 'God-Mode' script to remain completely invincible to all forms of damage. This exploit makes it impossible for other players to interact with the subject in any competitive combat capacity.",
        "Player is utilizing a currency exploit to generate infinite resources and bypass the game's economic balance. This behavior devalues the in-game currency and gives the user an unfair and massive advantage."
    },
    ["SWEARING"] = {
        "Investigation confirms the subject is bypass-chatting severe profanity and utilizing offensive slurs to target individuals. This behavior is a direct violation of community safety standards on toxic behavior in-game.",
        "The player is consistently utilizing special characters and phonetic spellings to bypass the automated chat filter. This intentional evasion is used to spread vulgarity and maintain a toxic atmosphere for everyone.",
        "Subject is flooding the chat with bypasses and offensive slurs intended to harass specific minority groups. This level of targeted verbal aggression is prohibited and disruptive to the player base's safety today.",
        "The account holder is utilizing hidden symbols to swear and insult players directly. This sophisticated bypass method indicates a deliberate attempt to ignore moderation rules while engaging in severe harassment.",
        "User is engaging in aggressive verbal abuse and profanity by utilizing right-to-left character overrides to hide offensive phrases. This behavior is consistently used to insult others without detection in the server.",
        "Subject is utilizing a chat-spamming script to bypass the filter and flood the server with vulgarities. This automated disruption prevents other players from communicating and creates an inappropriate game world.",
        "The player is using offensive abbreviations and coded language to bypass moderation while insulting others. This intentional use of toxic slang is designed to alienate and harass players effectively and aggressively.",
        "Individual is bypass-chatting graphic and violent language that is strictly prohibited by safety guidelines. This behavior includes the use of bypassed death threats and severe insults to multiple server members.",
        "The user is engaging in persistent verbal harassment using bypassed slurs and offensive metaphors. This consistent negativity is used to provoke arguments and create a hostile environment for everyone involved.",
        "Account is being used to spread toxic negativity through bypassed profanity and constant verbal attacks. The subject shows no regard for the rules and continues to bypass filters to maintain extreme aggression."
    },
    ["LINKS"] = {
        "Subject is actively promoting external, unsafe third-party links within the chat. This behavior poses a significant security risk to the community as these links often lead to phishing sites or harmful malware.",
        "The user is flooding the chat with links to external sites that violate platform safety standards. These links are often promoted under the guise of free rewards to trick younger players easily and effectively.",
        "Individual is attempting to lure players to unverified websites by promising exclusive in-game rewards. This deceptive practice is a known phishing tactic used to steal account credentials and personal info.",
        "This account is distributing harmful external links that lead to sites hosting malicious scripts and executors. By promoting these tools, the user is encouraging others to violate the core terms of service now.",
        "User is bypass-typing URLs to direct players to unsafe off-platform communities. These communities often host prohibited content and encourage behavior that is not suitable for a younger audience or community.",
        "Player is advertising a Discord server intended for sharing malicious scripts and hosting toxic interactions. This off-platform recruitment is used to build groups focused on disrupting the entire game server.",
        "User is promoting a third-party marketplace for the illegal sale of in-game items and accounts. This behavior facilitates real-world currency trading which is strictly prohibited and leads to financial scams.",
        "Individual is asking players to visit external social media profiles to claim 'rewards' which lead to phishing pages. This is a deliberate attempt to move players away from monitored and safe environments.",
        "The account is spamming suspicious shortened URLs that lead to IP logging and tracking websites. This behavior is used to gather personal data from players without their consent, posing a major privacy risk.",
        "User is attempting to bypass the link filter to promote unsafe communication applications. These apps are used to circumvent platform safety features and expose players to unmonitored and dangerous interactions."
    }
}

local sg = Instance.new("ScreenGui", (game:GetService("CoreGui") or p.PlayerGui))
local m = Instance.new("Frame", sg)
m.Size, m.Position, m.BackgroundColor3 = UDim2.new(0,260,0,320), UDim2.new(0.5,-130,0.4,0), Color3.new(0,0,0)
m.Active, m.Draggable = true, true
Instance.new("UICorner", m)

local min = Instance.new("TextButton", sg)
min.Size, min.Position, min.BackgroundColor3 = UDim2.new(0,45,0,45), UDim2.new(0,10,0.5,0), Color3.new(0.7,0,0)
min.Text, min.TextColor3, min.Visible = "LH", Color3.new(1,1,1), false
min.Active, min.Draggable = true, true
Instance.new("UICorner", min).CornerRadius = UDim.new(1,0)

local close = Instance.new("TextButton", m)
close.Size, close.Position, close.Text = UDim2.new(0,30,0,30), UDim2.new(1,-32,0,2), "-"
close.BackgroundColor3, close.TextColor3, close.BackgroundTransparency = Color3.new(0.2,0,0), Color3.new(1,1,1), 1
close.MouseButton1Click:Connect(function() m.Visible, min.Visible = false, true end)
min.MouseButton1Click:Connect(function() m.Visible, min.Visible = true, false end)

local s = Instance.new("ScrollingFrame", m)
s.Size, s.Position, s.BackgroundTransparency = UDim2.new(1,-10,1,-45), UDim2.new(0,5,0,40), 1
s.CanvasSize = UDim2.new(0,0,0,1200)
Instance.new("UIListLayout", s).Padding = UDim.new(0,5)

function loadR(c)
    for _,v in pairs(s:GetChildren()) do if v:IsA("Frame") or v:IsA("TextButton") then v:Destroy() end end
    local b = Instance.new("TextButton", s)
    b.Size, b.Text, b.BackgroundColor3, b.TextColor3 = UDim2.new(1,0,0,30), "< BACK", Color3.new(0.2,0.2,0.2), Color3.new(1,1,1)
    b.MouseButton1Click:Connect(loadC)
    for _,t in pairs(d[c]) do
        local f = Instance.new("Frame", s)
        f.Size, f.BackgroundColor3 = UDim2.new(1,0,0,95), Color3.new(0.1,0.1,0.1)
        local l = Instance.new("TextLabel", f)
        l.Size, l.Position, l.Text = UDim2.new(0.75,0,1,0), UDim2.new(0.05,0,0,0), gID().." "..t
        l.TextColor3, l.TextWrapped, l.TextSize, l.BackgroundTransparency = Color3.new(0.7,0.7,0.7), true, 8, 1
        local cb = Instance.new("TextButton", f)
        cb.Size, cb.Position, cb.Text = UDim2.new(0,45,0,30), UDim2.new(0.8,0,0.3,0), "COPY"
        cb.MouseButton1Click:Connect(function() setcp(l.Text) cb.Text = "OK" task.wait(0.5) cb.Text = "COPY" end)
    end
end

function loadC()
    for _,v in pairs(s:GetChildren()) do if v:IsA("Frame") or v:IsA("TextButton") then v:Destroy() end end
    local sorted = {"SCAM", "DATING", "CHEATING", "SWEARING", "LINKS"}
    for _,k in pairs(sorted) do
        local b = Instance.new("TextButton", s)
        b.Size, b.Text, b.BackgroundColor3, b.TextColor3 = UDim2.new(1,0,0,40), k, Color3.new(0.15,0.15,0.15), Color3.new(1,1,1)
        b.MouseButton1Click:Connect(function() loadR(k) end)
    end
end
loadC()
