# Konstanten für Effektivität
const NO_EFFECT          = 0.0
const NOT_VERY_EFFECTIVE = 0.5
const NORMAL_EFFECTIVE   = 1.0
const SUPER_EFFECTIVE    = 2.0

#Typen als Strings
types = ["Normal", "Fire", "Water", "Electric", "Grass", "Ice", "Fighting", "Poison", "Ground"]

#Effektivitätstabelle als Dictionary mit Tuplen 
effectiveness = Dict{Tuple{String,String}, Float64}()

# alle Paarungen als NORMAL_EFFECTIVE definieren 
for atk in types
    for def in types
        effectiveness[(atk, def)] = NORMAL_EFFECTIVE
    end
end


#alle Sonderfälle überschreiben 
#super effektiv 
effectiveness[("Fire", "Grass")]= SUPER_EFFECTIVE
effectiveness[("Fire", "Ice")]= SUPER_EFFECTIVE
effectiveness[("Water", "Fire")]= SUPER_EFFECTIVE
effectiveness[("Fire", "Ground")]= SUPER_EFFECTIVE
effectiveness[("Electric", "Water")]= SUPER_EFFECTIVE
effectiveness[("Grass", "Water")]= SUPER_EFFECTIVE
effectiveness[("Grass", "Ground")]= SUPER_EFFECTIVE
effectiveness[("Ice", "Grass")]= SUPER_EFFECTIVE
effectiveness[("Ice", "Ground")]= SUPER_EFFECTIVE
effectiveness[("Fighting", "Normal")]= SUPER_EFFECTIVE
effectiveness[("Fighting", "Ice")]= SUPER_EFFECTIVE
effectiveness[("Poison", "Grass")]= SUPER_EFFECTIVE
effectiveness[("Ground", "Fire")]= SUPER_EFFECTIVE
effectiveness[("Ground", "Electric")]= SUPER_EFFECTIVE
effectiveness[("Ground", "Poison")]= SUPER_EFFECTIVE

#not very effective
effectiveness[("Fire", "Fire")]   = NOT_VERY_EFFECTIVE
effectiveness[("Fire", "Water")]   = NOT_VERY_EFFECTIVE
effectiveness[("Water", "Water")]    = NOT_VERY_EFFECTIVE
effectiveness[("Water", "Grass")]    = NOT_VERY_EFFECTIVE
effectiveness[("Electric", "Electric")]    = NOT_VERY_EFFECTIVE
effectiveness[("Electric", "Water")]    = NOT_VERY_EFFECTIVE
effectiveness[("Grass", "Fire")]    = NOT_VERY_EFFECTIVE
effectiveness[("Grass", "Grass")]    = NOT_VERY_EFFECTIVE
effectiveness[("Ice", "Fire")]    = NOT_VERY_EFFECTIVE
effectiveness[("Ice", "Water")]    = NOT_VERY_EFFECTIVE
effectiveness[("Ice", "Ice")]    = NOT_VERY_EFFECTIVE
effectiveness[("Fighting", "Poision")]    = NOT_VERY_EFFECTIVE
effectiveness[("Poision", "Poision")]    = NOT_VERY_EFFECTIVE
effectiveness[("Poision", "Ground")]    = NOT_VERY_EFFECTIVE
effectiveness[("Ground", "Grass")]    = NOT_VERY_EFFECTIVE

#no effect 
effectiveness[("Electric", "Ground")] = NO_EFFECT

# Hilfsfunktion für textuelle Ausgabe
function eff_string(value)
    if value == SUPER_EFFECTIVE
        return "super effective!"
    elseif value == NOT_VERY_EFFECTIVE
        return "not very effective..."
    elseif value == NO_EFFECT
        return "no effect."
    else
        return "normally effective."
    end
end

# Funktion für Effektivität
function eff(atk::String, def::String)
    return effectiveness[(atk, def)]
end

function attack!(atk::String, def::String)
    println("$atk attacks $def")
    
    value = eff(atk, def)
    println("It was $(eff_string(value))")
end


