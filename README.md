# Customizable Coffee Vending Machine in Verilog

The user picks one of 14 ingredients and a quantity, and the design prints a coffee report. Team project; I made the **ingredient selector** module.

![Vivado waveform](images/cof1.jpg)

![RTL diagram of the ingredient selector](images/cof2.jpg)

## Modules

| Module | Job |
|---|---|
| `ingredient_selector` | Turns a 4-bit code into an ingredient name |
| `quantity_module` | Uses the chosen quantity, or a default |
| `coffee_machine` | Builds the report |
| `main_coffee_maker` | Connects the modules |

## Run it

Add both files to a Vivado project and run the simulation, or use Icarus Verilog:

    iverilog -o coffee coffee_machine.v coffee_machine_tb.v
    vvp coffee

**Known limit:** the quantity appears as a symbol in the report, because it is not converted to digits yet.
