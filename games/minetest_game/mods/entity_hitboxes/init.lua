local UPDATE_INTERVAL = 0.25
local SEARCH_RADIUS = 16
local MAX_ENTITIES = 12
local PARTICLE_LIFETIME = 0.35
local PARTICLE_TEXTURE = "default_mese_crystal_fragment.png"

local enabled_players = {}
local elapsed = 0

local function add_marker(playername, pos)
	minetest.add_particle({
		pos = pos,
		velocity = {x = 0, y = 0, z = 0},
		acceleration = {x = 0, y = 0, z = 0},
		expirationtime = PARTICLE_LIFETIME,
		size = 2,
		collisiondetection = false,
		texture = PARTICLE_TEXTURE,
		playername = playername,
	})
end

local function draw_collisionbox(playername, object)
	local pos = object:getpos()
	local properties = object:get_properties()
	local box = properties and properties.collisionbox

	if not pos or type(box) ~= "table" or #box < 6 then
		return false
	end

	local corners = {}
	for _, x in ipairs({box[1], box[4]}) do
		for _, y in ipairs({box[2], box[5]}) do
			for _, z in ipairs({box[3], box[6]}) do
				corners[#corners + 1] = {
					x = pos.x + x,
					y = pos.y + y,
					z = pos.z + z,
				}
			end
		end
	end

	for _, corner in ipairs(corners) do
		add_marker(playername, corner)
	end

	for first = 1, #corners do
		for second = first + 1, #corners do
			local a = corners[first]
			local b = corners[second]
			local different_axes = 0

			if a.x ~= b.x then
				different_axes = different_axes + 1
			end
			if a.y ~= b.y then
				different_axes = different_axes + 1
			end
			if a.z ~= b.z then
				different_axes = different_axes + 1
			end

			if different_axes == 1 then
				add_marker(playername, {
					x = (a.x + b.x) / 2,
					y = (a.y + b.y) / 2,
					z = (a.z + b.z) / 2,
				})
			end
		end
	end

	return true
end

minetest.register_chatcommand("hitboxes", {
	description = "Toggle collision-box markers for nearby entities",
	func = function(name)
		if not minetest.get_player_by_name(name) then
			return false, "This command can only be used by a player."
		end

		if enabled_players[name] then
			enabled_players[name] = nil
			return true, "Entity hitbox markers disabled."
		end
		enabled_players[name] = true
		return true, "Entity hitbox markers enabled."
	end,
})

minetest.register_on_leaveplayer(function(player)
	enabled_players[player:get_player_name()] = nil
end)

minetest.register_globalstep(function(dtime)
	elapsed = elapsed + dtime
	if elapsed < UPDATE_INTERVAL then
		return
	end
	elapsed = elapsed % UPDATE_INTERVAL

	for playername in pairs(enabled_players) do
		local player = minetest.get_player_by_name(playername)
		if not player then
			enabled_players[playername] = nil
		else
			local player_pos = player:getpos()
			if not player_pos then
				enabled_players[playername] = nil
			else
				local objects = minetest.get_objects_inside_radius(
						player_pos, SEARCH_RADIUS)
				local shown = 0

				for _, object in ipairs(objects) do
					if shown >= MAX_ENTITIES then
						break
					end

					if object ~= player and object:get_luaentity() then
						if draw_collisionbox(playername, object) then
							shown = shown + 1
						end
					end
				end
			end
		end
	end
end)
