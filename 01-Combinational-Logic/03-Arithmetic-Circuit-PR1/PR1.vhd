library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ccto_div7 is
  port(a, b : in  std_logic_vector(1 downto 0);  
    q : out std_logic_vector(2 downto 0);  
    r : out std_logic_vector(2 downto 0));
end ccto_div7;

architecture arq of ccto_div7 is
  signal sa, sb  : integer range 0 to 3;
  signal snum    : integer range 0 to 31;  
  signal sq      : integer range 0 to 4;   
  signal sr      : integer range 0 to 6;   
begin

  sa <= to_integer(unsigned(a));
  sb <= to_integer(unsigned(b));

  snum <= (sb ** 2) + (3 * sa) + 10;  

  sq <= snum / 7;
  sr <= snum mod 7;  

  q <= std_logic_vector(to_unsigned(sq, 3));
  r <= std_logic_vector(to_unsigned(sr, 3));
end arq;
