local VFXRemover = {}
local Players = game:GetService("Players")
local Teams = game:GetService("Teams")

function VFXRemover.GetTeamByName(teamName)
    for _, team in ipairs(Teams:GetChildren()) do
        if team.Name == teamName then
            return team
        end
    end
    return nil
end

function VFXRemover.GetPlayersByTeam(teamName)
    local team = VFXRemover.GetTeamByName(teamName)
    local playersList = {}
    
    if not team then return playersList end
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Team == team and player.Character then
            table.insert(playersList, player)
        end
    end
    
    return playersList
end

function VFXRemover.RemoveVFXFromTeam(teamName)
    local players = VFXRemover.GetPlayersByTeam(teamName)
    
    for _, player in ipairs(players) do
        local char = player.Character
        if char then
            for _, vfx in ipairs(char:GetDescendants()) do
                if vfx:IsA("ParticleEmitter") or vfx:IsA("Beam") or vfx:IsA("Trail") or vfx:IsA("Light") or vfx:IsA("Fire") or vfx:IsA("Sparkles") then
                    vfx.Enabled = false
                end
            end
        end
    end
end

function VFXRemover.RemoveVFXFromAllExceptTeam(teamName)
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Team and player.Team.Name ~= teamName and player.Character then
            local char = player.Character
            for _, vfx in ipairs(char:GetDescendants()) do
                if vfx:IsA("ParticleEmitter") or vfx:IsA("Beam") or vfx:IsA("Trail") or vfx:IsA("Light") or vfx:IsA("Fire") or vfx:IsA("Sparkles") then
                    vfx.Enabled = false
                end
            end
        end
    end
end

function VFXRemover.RemoveVFXFromPlayer(player)
    local char = player.Character
    if not char then return end
    
    for _, vfx in ipairs(char:GetDescendants()) do
        if vfx:IsA("ParticleEmitter") or vfx:IsA("Beam") or vfx:IsA("Trail") or vfx:IsA("Light") or vfx:IsA("Fire") or vfx:IsA("Sparkles") then
            vfx.Enabled = false
        end
    end
end

return VFXRemover
