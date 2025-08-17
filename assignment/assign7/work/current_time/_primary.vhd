library verilog;
use verilog.vl_types.all;
entity current_time is
    port(
        reset           : in     vl_logic;
        clk             : in     vl_logic;
        msecbtn         : in     vl_logic;
        set             : in     vl_logic;
        alarm           : in     vl_logic;
        time_result     : in     vl_logic_vector(15 downto 0);
        alarm_result    : in     vl_logic_vector(15 downto 0);
        result          : out    vl_logic_vector(15 downto 0);
        LEDG            : out    vl_logic_vector(9 downto 0)
    );
end current_time;
