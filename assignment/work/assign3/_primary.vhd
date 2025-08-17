library verilog;
use verilog.vl_types.all;
entity assign3 is
    port(
        CLOCK_50        : in     vl_logic;
        SW              : in     vl_logic_vector(9 downto 0);
        BUTTON          : in     vl_logic_vector(2 downto 0);
        HEX1_D          : out    vl_logic_vector(6 downto 0)
    );
end assign3;
