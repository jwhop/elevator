function main()
	print("running main");
	while true do
		emu.yield();
		--freeze for camera scroll
		memory.write_u16_le(0x001A62, 6606);
		memory.write_u16_le(0x001A4C, 224);
		memory.write_u16_le(0x001A60, 23040);
		
		local yPos = memory.read_u16_le(0x000BC2); -- from 0(top) to 256(bottom)
		if yPos < 20000 then
			yPos = yPos + 64000;
		end
		yPos = yPos - 20000;
		yPos = yPos / 64000;
		yPos = yPos * 256;
		yPos = 256 - yPos;
		local xPos = memory.read_u16_le(0x000B1A) / 64000.0 * 256.0; -- from 0(left) to 256(right)
		local x = unityhawk.callmethod("LuaCallback", tostring(xPos) .. "|" .. tostring(yPos));
		if x then
			local unityValues = split(x, '|');
			if unityValues[1] == "1" then

			else
				memory.write_u16_le(0x000B1A, 18000);
				memory.write_u16_le(0x000BC2, 34816);
				memory.write_u16_le(0x000BC4, 34816);

			end
		else
			memory.write_u16_le(0x000B1A, 18000);
			memory.write_u16_le(0x000BC2, 34816);
			memory.write_u16_le(0x000BC4, 34816);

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