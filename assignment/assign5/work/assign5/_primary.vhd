library verilog;
use verilog.vl_types.all;
entity assign5 is
    port(
        SW              : in     vl_logic_vector(9 downto 0);
        CLOCK_50        : in     vl_logic;
        HEX3_D          : out    vl_logic_vector(6 downto 0);
        HEX1_D          : out    vl_logic_vector(6 downto 0);
        HEX0_D          : out    vl_logic_vector(6 downto 0)
    );
end assign5;
