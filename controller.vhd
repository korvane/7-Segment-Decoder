--korvan nameni
--10/29
--controller
library ieee;
use ieee.std_logic_1164.all;


entity controller is
port( CLR: in std_logic_vector(2 downto 0);
RDIR, REN, LEN, LDIR: out std_logic;
HEX5CTRL, HEX4CTRL, HEX3CTRL, HEX2CTRL, HEX1CTRL, HEX0CTRL: out std_logic_vector(5 downto 0)
);
end;

architecture mux of controller is
begin

with CLR select RDIR <= 
'1' when "001" | "011",
'0' when others;

with CLR select LDIR <=
'1' when "010" | "011",
'0' when others;

with CLR select REN <=
'0' when "000" | "010" | "100",
'1' when others;

with CLR select LEN <=
'0' when "000" | "001" | "100",
'1' when others;


with CLR select HEX5CTRL <=
6x"14" when "100",
6x"3f" when others;

with CLR select HEX4CTRL <=
6x"1b" when "010",
6x"18" when "100",
6x"3f" when others;

with CLR select HEX3CTRL <=
6x"1c" when "000",
6x"15" when "001",
6x"12" when "010",
6x"3f" when "011",
6x"1b" when "100",
6x"0b" when others;

with CLR select HEX2CTRL <=
6x"1d" when "000",
6x"0E" when "001",
6x"10" when "010",
6x"3f" when "011",
6x"1f" when "100",
6x"0a" when others;

with CLR select HEX1CTRL <=
6x"18" when "000",
6x"0f" when "001",
6x"11" when "010",
6x"10" when "011", 
6x"0a" when "100", --a
6x"0c" when others;

with CLR select HEX0CTRL <=
6x"19" when "000",
6x"1d" when "001",
6x"1d" when "010",
6x"18" when "011",
6x"17" when "100", --n
6x"14" when others;

end;


