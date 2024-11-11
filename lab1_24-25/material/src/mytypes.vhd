library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

package myTypes is
    function log2(i : integer) return integer;
end myTypes;

package body myTypes is

-- Implementation of log2 function
function log2(i : integer) return integer is
		variable temp : integer := i;
		variable ret_val : integer := 0; 
		begin					
			while temp > 1 loop
				ret_val := ret_val + 1;
				temp    := temp / 2;     
			end loop;
		return ret_val;
	end function;

end package body myTypes;