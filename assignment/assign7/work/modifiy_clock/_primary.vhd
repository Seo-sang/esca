library verilog;
use verilog.vl_types.all;
entity modifiy_clock is
    generic(
        limit           : vl_logic_vector(0 to 21) := (Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1)
    );
    port(
        reset           : in     vl_logic;
        inclk           : in     vl_logic;
        msecbtn         : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of limit : constant is 1;
end modifiy_clock;
