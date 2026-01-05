Config = {}

Config.Duration = 600 -- Seconds (10 minutes)
Config.LightRange = 5.0
Config.LightIntensity = 10.0

Config.Colors = {
    ['green'] = {label = 'Green', r = 0, g = 255, b = 0, object = `prop_cs_chem_grn`},
    ['blue'] = {label = 'Blue', r = 0, g = 0, b = 255, object = `prop_cs_chem_blue`},
    ['red'] = {label = 'Red', r = 255, g = 0, b = 0, object = `prop_cs_chem_red`},
    ['yellow'] = {label = 'Yellow', r = 255, g = 255, b = 0, object = `prop_cs_chem_ylw`}
}

-- Keybind to throw (if not using an item)
Config.UseKeybind = true
Config.Keybind = 'H'
