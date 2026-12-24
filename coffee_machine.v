module ingredient_selector (ingredient_code,ingredient_name);
  input [3:0] ingredient_code;
  output reg [127:0] ingredient_name;
always @(ingredient_code,ingredient_name)
 begin
    case (ingredient_code)
         4'd1: ingredient_name = "espresso shots                ";
         4'd2: ingredient_name = "steamed milk                  ";
         4'd3: ingredient_name = "light milk foam               ";
         4'd4: ingredient_name = "deep milk foam                 ";
         4'd5: ingredient_name = "bittersweet mocha sauce        ";
         4'd6: ingredient_name = "whipped cream                  ";
         4'd7: ingredient_name = "vanilla syrup                  ";
         4'd8: ingredient_name = "caramel drizzle                ";
         4'd9: ingredient_name = "brewed coffee                  ";
         4'd10: ingredient_name = "ice                           ";
         4'd11: ingredient_name = "coffee                        ";
         4'd12: ingredient_name = "coffee Frappuccino base syrup";
         4'd13: ingredient_name = "brewed coffee (Arabica beans)";
         4'd14: ingredient_name = "brown sugar syrup             ";
         default: ingredient_name = "Unknown ingredient";     // For invalid codes
    endcase
  end
endmodule

module quantity_module (ingredient_code, user_quantity, ingredient_quantity);
 input [3:0] ingredient_code;
 input [7:0] user_quantity;
 output reg [7:0] ingredient_quantity;
always @(ingredient_code, user_quantity, ingredient_quantity)
begin
 case (ingredient_code)
  4'd1: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd10; // Espresso shots
  4'd2: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd15; // Steamed milk
  4'd3: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd5; // Light milk foam
  4'd4: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd5; // Deep milk foam
 4'd5: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd8; // Bittersweet mocha sauce
  4'd6: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd12; // Whipped cream
  4'd7: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd6; // Vanilla syrup
   4'd8: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd6; // Caramel drizzle
  4'd9: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd20; // Brewed coffee
 4'd10: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd10; // Ice
 4'd11: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd15; // Coffee
  4'd12: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd5; // Coffee Frappuccino syrup
  4'd13: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd20; // Arabica coffee
  4'd14: ingredient_quantity = (user_quantity > 0) ? user_quantity : 8'd5; // Brown sugar syrup
 default: ingredient_quantity = 8'd0; // Invalid code
endcase
end
endmodule

module coffee_machine (ingredient_code, ingredient_quantity, coffee_report);
  input [3:0] ingredient_code;
  input [7:0] ingredient_quantity;
  output reg [200:0] coffee_report;
always @(ingredient_code, ingredient_quantity, coffee_report)
 begin
      coffee_report = 200'd0;
      case (ingredient_code)
         4'd1: coffee_report = {"espressoshots:   ", ingredient_quantity[7:0]};
         4'd2: coffee_report = {"steamed milk:     ", ingredient_quantity[7:0]};
         4'd3: coffee_report = {"light milk foam: ", ingredient_quantity[7:0]};
         4'd4: coffee_report = {"deep milk foam: ", ingredient_quantity[7:0]};
         4'd5: coffee_report = {"bittersweet mocha: ", ingredient_quantity[7:0]};
         4'd6: coffee_report = {"whipped cream:     ", ingredient_quantity[7:0]};
         4'd7: coffee_report = {"vanilla syrup:   ", ingredient_quantity[7:0]};
         4'd8: coffee_report = {"caramel drizzle: ", ingredient_quantity[7:0]};
         4'd9: coffee_report = {"brewed coffee:    ", ingredient_quantity[7:0]};
        4'd10: coffee_report = {"ice:           ", ingredient_quantity[7:0]};
        4'd11: coffee_report = {"coffee:          ", ingredient_quantity[7:0]};
        4'd12: coffee_report = {"frappuccino base: ", ingredient_quantity[7:0]};
        4'd13: coffee_report = {"arabica coffee: ", ingredient_quantity[7:0]};
        4'd14: coffee_report = {"brown sugar syrup: ", ingredient_quantity[7:0]};
        default: coffee_report = "unknown ingredient!";
     endcase
  end
endmodule

module main_coffee_maker (ingredient_code,user_quantity,coffee_report);
  input [3:0]ingredient_code;           input [7:0]user_quantity;
  output [200:0]coffee_report;
  wire [127:0] ingredient_name;
  wire [7:0] ingredient_quantity;
   ingredient_selector ingredient_selector_inst (.ingredient_code(ingredient_code),
.ingredient_name(ingredient_name) );
   quantity_module quantity_module_inst (.ingredient_code(ingredient_code),
.user_quantity(user_quantity), .ingredient_quantity(ingredient_quantity));
   coffee_machine coffee_machine_inst (.ingredient_code(ingredient_code),
.ingredient_quantity(ingredient_quantity), .coffee_report(coffee_report) );
endmodule
