unified_inventory.register_craft_type("techage_sieving", {
	description = "Sieving",
	icon = "techage_sieve_gravel_ta1.png",
	width = 1,
	height = 1,
})
--chemistry has changed me
local function round_sig_figs(num, sig_figs)
	if num == 0 then return "0" end
	return tostring(tonumber(string.format("%." .. sig_figs .. "g", num)))
end

core.register_on_mods_loaded(function()
	local recipes = techage.get_gravelsieve_ores()
	for orename, probability in pairs(recipes) do
		local chance = 100 / probability
		local formatted_chance = round_sig_figs(chance, 2)
		
		local gravel = ItemStack("default:gravel")
		gravel:get_meta():set_string("description", formatted_chance .. "%")
		
		unified_inventory.register_craft({
			type = "techage_sieving",
			output = orename,
			items = {gravel},
			width = 2,
		})
	end
end)
