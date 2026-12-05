function main()
	local activate = false;
	while true do
		emu.yield();

		-- SMB scroll lock
		memory.write_u8(0x0723, 1);
		--SMB timer lock
		memory.write_u8(0x0787, 2);
		
		local xPos = memory.read_u8(0x0086); -- from 0(left) to 256(right)
		if xPos < 82 then
			xPos = xPos + 256;
		end
		xPos = xPos - 82;
		
		local yPos = memory.read_u8(0x00CE); -- from 0(top) to 256(bottom)
		local yPosExtraBit = memory.read_u8(0x00B5);
		if yPosExtraBit == 0 then
			yPos = yPos + 256;
		else
			yPos = 255 - yPos;
		end
		yPos = yPos - 55;
		yPos = yPos / 2;
		yPos = 256 - yPos;
		local x = unityhawk.callmethod("LuaCallback", tostring(xPos) .. "|" .. tostring(yPos));
		
		if x then
			local unityValues = split(x, '|');
			if unityValues[1] == "1" then
				if activate == false then
					activate = true;
					memory.write_u8(0x00CE, 112);
					memory.write_u8(0x0086, 135);
					memory.write_u8(0x00B5, 1);
					memory.write_s8(0x009F, -4);
				end
			else
				memory.write_u8(0x00CE, 112);
				memory.write_u8(0x0086, 135);
				memory.write_u8(0x00B5, 1);
				activate = false;
			end
		else
			memory.write_u8(0x00CE, 112);
			memory.write_u8(0x0086, 135);
			memory.write_u8(0x00B5, 1);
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