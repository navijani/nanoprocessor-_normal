library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.BusDefinitions.all;  

entity Program_ROM is
    port(
        program_counter : in ProgramCounter;   -- Address input from program counter
        instruction_out : out InstructionWord  -- 12-bit instruction output
    ); 
end Program_ROM;

architecture Behavioral of Program_ROM is
    type instruction_memory_type is array (0 to 7) of std_logic_vector(11 downto 0);
    
    signal program_instructions : instruction_memory_type := (
        "101110000000", -- 0: MOVI R7, 0  ; Initialize sum (R7) to 0 (Display shows 0)
        "101100000001", -- 1: MOVI R6, 1  ; Load 1 into R6
        "001111100000", -- 2: ADD R7, R6  ; R7 = 0 + 1 = 1 (Display shows 1)
        "101100000010", -- 3: MOVI R6, 2  ; Load 2 into R6
        "001111100000", -- 4: ADD R7, R6  ; R7 = 1 + 2 = 3 (Display shows 3)
        "101100000011", -- 5: MOVI R6, 3  ; Load 3 into R6
        "001111100000", -- 6: ADD R7, R6  ; R7 = 3 + 3 = 6 (Display shows 6)
        
        "111111111111"  -- 7: NOP / HALT  ; Hold the final value 6 indefinitely
    );
begin
    instruction_out <= program_instructions(to_integer(unsigned(program_counter)));
end Behavioral;