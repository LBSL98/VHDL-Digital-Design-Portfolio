library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity t_ccto_div7 is
end t_ccto_div7;

architecture tb_arq of t_ccto_div7 is
  signal ta, tb : std_logic_vector(1 downto 0);
  signal tq, tr : std_logic_vector(2 downto 0);
begin
  uut: entity work.ccto_div7(arq)
    port map (a => ta, b => tb, q => tq, r => tr);

  stim: process
    variable i, j : integer range 0 to 3;
  begin
    for i in 0 to 3 loop
      for j in 0 to 3 loop
        ta <= std_logic_vector(to_unsigned(i, 2));
        tb <= std_logic_vector(to_unsigned(j, 2));
        wait for 10 ns;
      end loop;
    end loop;
  end process;
end tb_arq;
