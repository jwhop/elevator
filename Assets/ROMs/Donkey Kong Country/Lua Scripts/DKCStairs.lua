function main()
	local activate = false;
	while true do
		emu.yield();
		memory.write_u16_le(0x001A62, 1002);
		memory.write_u16_le(0x001A4C, 192);
		memory.write_u16_le(0x001A60, 62976);
		
		local yPos = memory.read_u16_le(0x000BC2); -- from 0(top) to 256(bottom)
		if yPos < 24000 then
			yPos = yPos + 64000;
		end
		yPos = yPos - 24000;
		yPos = yPos / 64000;
		yPos = yPos * 256;
		yPos = 256 - yPos;
		local xPos = memory.read_u16_le(0x000B1A) / 64000.0 * 256.0; -- from 0(left) to 256(right)
		local x = unityhawk.callmethod("LuaCallback", tostring(xPos) .. "|" .. tostring(yPos));
		if x then
			local unityValues = split(x, '|');
			if unityValues[1] == "1" or unityValues[1] == "2" then
				if unityValues[1] == "1" and activate == false then

				elseif unityValues[1] == "2" then
					activate = true;
					memory.write_u16_le(0x000B1A, 250 * tonumber(unityValues[2]));
					print(unityValues[2]);
					print(unityValues[3]);
					
					local yData = mapToEmulatorSpace(tonumber(unityValues[3]))
					print(yData[1]);
					print(yData[2]);
					memory.write_u16_le(0x000BC2, yData[1]);
					if yData[2] == true then
						memory.write_u16_le(0x000BC4, 56321);
					else
						memory.write_u16_le(0x000BC4, 56320);
					end
					
				end
			else
				memory.write_u16_le(0x000B1A, 57347);
				memory.write_u16_le(0x000BC2, 32512);
				memory.write_u16_le(0x0016AC, 258);

			end
		else
			memory.write_u16_le(0x000B1A, 57347);
			memory.write_u16_le(0x000BC2, 32512);
			memory.write_u16_le(0x0016AC, 258);
		end
		
	end
end
function mapToEmulatorSpace(num)
	num = num + (256 - num);
	num = num / 256;
	num = num * 64000;
	num = num + 15000;
	local t = {};
	local tooHigh = false;
	if num > 64000 then
		num = num - 64000;
		tooHigh = true;
	end
	table.insert(t, num);
	table.insert(t, tooHigh);
	return t;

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