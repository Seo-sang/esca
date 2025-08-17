library verilog;
use verilog.vl_types.all;
entity left_to_right is
    port(
        reset           : in     vl_logic;
        clk             : in     vl_logic;
        LED             : out    vl_logic_vector(7 downto 0)
    );
end left_to_right;
