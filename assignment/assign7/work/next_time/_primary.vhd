library verilog;
use verilog.vl_types.all;
entity next_time is
    port(
        reset           : in     vl_logic;
        msecbtn         : in     vl_logic;
        set             : in     vl_logic;
        clk             : in     vl_logic;
        now             : in     vl_logic_vector(15 downto 0);
        nxt             : out    vl_logic_vector(15 downto 0)
    );
end next_time;
