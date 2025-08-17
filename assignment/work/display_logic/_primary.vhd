library verilog;
use verilog.vl_types.all;
entity display_logic is
    port(
        \in\            : in     vl_logic_vector(2 downto 0);
        \out\           : out    vl_logic_vector(6 downto 0)
    );
end display_logic;
