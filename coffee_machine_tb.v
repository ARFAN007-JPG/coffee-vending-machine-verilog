`timescale 1ns / 1ps

module main_coffee_maker_tb;
  reg [3:0] ingredient_code;
  reg [7:0] user_quantity;
  wire [200:0] coffee_report;
  main_coffee_maker uut (ingredient_code, user_quantity, coffee_report);
  initial
  begin
  #10;
  $monitor("Time: %0t | Ingredient Code: %d | User Quantity: %d | Coffee Report: %s",
          $time, ingredient_code, user_quantity, coffee_report);
// Test case 1: Bittersweet mocha
  ingredient_code = 4'd5;
  user_quantity = 8'd15;
  #200;
  // Test case 2: Steamed milk
  ingredient_code = 4'd2;
  user_quantity = 8'd20;
  #200;
  // Test case 3: Caramel drizzle
  ingredient_code = 4'd8;
  user_quantity = 8'd10;
  #200;
  // Test case 5: Brewed coffee
  ingredient_code = 4'd9;
  user_quantity = 8'd25;
  #200;
  $stop;
end
endmodule
