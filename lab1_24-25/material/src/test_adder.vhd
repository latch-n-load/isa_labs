library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;  -- Required for signed arithmetic

entity test_adder is
    Port (
        A : in signed(4-1 downto 0);    -- 4-bit signed input A
        B : in signed(4-1 downto 0);    -- 4-bit signed input B
        Sum : out signed(4 downto 0)  -- 5-bit signed output
    );
end test_adder;

architecture arch_test_adder of test_adder is
    -- Define an 11-bit signed signal to capture the sum including the carry-out
begin
    -- Process to handle the addition
    process (A, B)
    begin
        -- Perform the addition and capture the Sum in the 11-bit signed signal Sum
        Sum <= resize(A, 5) + resize(B, 5);
    end process;
end arch_test_adder;
