library verilog;
use verilog.vl_types.all;
entity right_to_left is
    port(
        reset           : in     vl_logic;
        clk             : in     vl_logic;
        LED             : out    vl_logic_vector(7 downto 0)
    );
end right_to_left;
