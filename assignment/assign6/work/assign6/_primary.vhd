library verilog;
use verilog.vl_types.all;
entity assign6 is
    port(
        SW              : in     vl_logic_vector(9 downto 0);
        CLOCK_50        : in     vl_logic;
        LEDG            : out    vl_logic_vector(9 downto 0)
    );
end assign6;
