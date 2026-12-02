library ieee;
  use IEEE.Std_Logic_1164.All;
  use IEEE.STD_LOGIC_ARITH.ALL;
  use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity weekend is
	generic(
		WIDTH		: integer := 4);
  port (
		rst_n			: in  std_logic;
		clk			: in  std_logic;
		go_to_beach_i, go_to_work_i	: in  std_logic;
		weather_i			: in  std_logic_vector(1 downto 0);  
		action_o			: out std_logic
	);

end weekend;


architecture rtl of weekend is
  
  

begin



  case_process : process (clk, rst_n) is
  begin
  if rst_n='0' then
    action_o<='0';
  elsif clk'event and clk='1'then
    case weather_i is
   when "01"=>
      action_o<=go_to_work_i;
    when "10"=>
      action_o<=go_to_beach_i;
    when others=>
      action_o<='0';
    end case;   
  end if;
  end process case_process;



end architecture rtl;

