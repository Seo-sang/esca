library verilog;
use verilog.vl_types.all;
entity select_display is
    port(
        reset           : in     vl_logic;
        clk             : in     vl_logic;
        timesw          : in     vl_logic;
        alarmsw         : in     vl_logic;
        minbtn          : in     vl_logic;
        sec2btn         : in     vl_logic;
        msecbtn         : in     vl_logic;
        result          : out    vl_logic_vector(15 downto 0);
        LEDG            : out    vl_logic_vector(9 downto 0)
    );
end select_display;
