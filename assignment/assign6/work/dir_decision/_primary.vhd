library verilog;
use verilog.vl_types.all;
entity dir_decision is
    port(
        reset           : in     vl_logic;
        clk             : in     vl_logic;
        dir             : in     vl_logic;
        LED             : out    vl_logic_vector(7 downto 0)
    );
end dir_decision;
