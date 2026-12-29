# barrel_shifter
a barrel shifter which can rotate both sides left and right
Consider an 8-bit shifting circuit that can perform rotating right or rotating left. An additional 1-bit control signal, lr, specifies the desired direction. 
file named barrel_shifter has a Design of the circuit using one rotate-right circuit, one rotate-left circuit, and one 2-to-1 multiplexer to select the desired result. 
file named barrel_shifter_mod has a  circuit which works by one rotate-right shifter with pre- and post- reversing circuits. The reversing circuit either passes the original input or reverses the input bitwise (e.g., if an 8-bit input a7a6a5a4a3a2a1a0 is becomes aoala2a3a4a5a6a7)
