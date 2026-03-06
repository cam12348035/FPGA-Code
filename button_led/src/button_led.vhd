library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity button_led is
port (
    button: in std_logic;
    clk: in std_logic;
    outvoltage: out unsigned(5 downto 0)
    
);
end button_led;

architecture rtl of button_led is
    signal out_count: unsigned(5 downto 0) := (others => '0');
    signal debounce_ctr: unsigned(24 downto 0) := (others => '0');
    signal prev_button: std_logic := '1';
    signal counter_started: std_logic := '0';

begin
    process(clk, out_count)
    begin
        if rising_edge(clk) then
            if counter_started = '0' then
                if button /= prev_button then
                    counter_started <= '1';
                    
                    prev_button <= button;
                    if button = '0' then
                        out_count <= out_count + 1;
                    end if;
                end if;
            else
                debounce_ctr <= debounce_ctr + 1;
                if debounce_ctr = 1350000 then
                    debounce_ctr <= (others => '0');
                    counter_started <= '0';
                end if;
            end if;
        end if;
    end process;
    Outvoltage <= not out_count;

end rtl;