local function replace_sound_file(sound, replacement, original, visited)
  if type(sound) ~= "table" or visited[sound] then
    return
  end

  visited[sound] = true

  if sound.filename and (original == nil or sound.filename == original) then
    sound.filename = replacement
  end

  for _, value in pairs(sound) do
    replace_sound_file(value, replacement, original, visited)
  end
end

-- The speaker alarm is embedded in a prototype's Sound definition, not a sound prototype.
replace_sound_file(
  data.raw,
  "__alarm-meme-sound__/sound/alarm-1.ogg",
  "__base__/sound/programmable-speaker/alarm-1.ogg",
  {}
)

-- Utility sounds are held by the singleton utility-sounds prototype.
local utility_sounds = data.raw["utility-sounds"] and data.raw["utility-sounds"].default
if utility_sounds and utility_sounds.alert_destroyed then
  replace_sound_file(
    utility_sounds.alert_destroyed,
    "__alarm-meme-sound__/sound/alert-destroyed.ogg",
    nil,
    {}
  )
end
