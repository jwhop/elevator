function main()
	print("running main");
	while true do
		emu.yield();
		local yPos = memory.read_u16_le(0x00045E); -- from 0(top) to 256(bottom)
		local xPos = memory.read_u16_le(0x00045A) / 64000 * 256; -- from 0(left) to 256(right)
		local deathFlag = "Live";
		if memory.read_u16_le(0x0002AC) == 0 then
			deathFlag = "Death"
		end
		local x = unityhawk.callmethod("LuaCallback", tostring(xPos) .. "|" .. tostring(yPos) .. "|" .. deathFlag);
		memory.write_u16_le(0x001EE8, 256);
		if x then
			local unityValues = split(x, '|');
			print(unityValues[2]);
			if unityValues[1] == "1" then
				
			else
				memory.write_u16_le(0x0002B8, 0);
				memory.write_u16_le(0x00045A, 250 * tonumber(unityValues[2]));
				memory.write_u16_le(0x00045E, tonumber(unityValues[3]));
			end
		else
			-- memory.write_u16_le(0x000B1A, 57347);
			-- memory.write_u16_le(0x000BC2, 32512);
		end
	end
end
function split(inputstr, sep)
  if sep == nil then
    sep = "%s"
  end
  local t = {}
  for str in string.gmatch(inputstr, "([^"..sep.."]+)") do
    table.insert(t, str)
  end
  return t
end
main();