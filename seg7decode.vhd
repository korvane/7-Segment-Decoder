--nameni
--10/29
--seg7decode

library ieee;
use ieee.std_logic_1164.all;

entity seg7decode is
port(
A: in std_logic_vector(5 downto 0);
SEG: out std_logic_vector(7 downto 0)
);
end;

architecture mux of seg7decode is
begin
with A select SEG <=

--a
8x"88" when 6x"0a",
--b
8x"83" when 6x"0b",
--c
8x"a7" when 6x"0c",
--e
8x"86" when 6x"0e",
--f
8x"8e" when 6x"0f",
--g
8x"c2" when 6x"10",
--h
8x"8b" when 6x"11",
--i
8x"fb" when 6x"12",
--k
8x"8a" when 6x"14",
--l
8x"c7" when 6x"15",
--n
8x"ab" when 6x"17",
--o
8x"a3" when 6x"18",
--p
8x"8c" when 6x"19",
--r
8x"de" when 6x"1b",
--s
8x"93" when 6x"1c",
--t
8x"87" when 6x"1d",
--v
8x"c1" when 6x"1f",


8x"ff" when others;
end;