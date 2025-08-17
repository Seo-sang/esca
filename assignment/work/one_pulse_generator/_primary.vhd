library verilog;
use verilog.vl_types.all;
entity one_pulse_generator is
    port(
        btn             : in     vl_logic;
        clk             : in     vl_logic;
        reset           : in     vl_logic;
        \out\           : out    vl_logic
    );
end one_pulse_generator;
