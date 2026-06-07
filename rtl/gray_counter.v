//=====================================================================================
// 		Gray Counter Module
//
//			Parameters:
//				WIDTH - output data width
//
//			Control Signals:
//				clk - clock signal
//				rst_n – reset (Active-Low)
//				clk_enable - clock enable signal
//
//			Data:
//				gray_out - Gray code output
//				bin_out - output in binary code
//=====================================================================================
module gray_counter
#(
	parameter WIDTH = 8
)
(
	input clk, // Clock
	input rst_n, // Reset
	input clk_enable, // Clock Enable
	output reg [WIDTH - 1:0] gray_out, // Gray code output
	output reg [WIDTH - 1:0] bin_out // Binary code output
);

reg [WIDTH - 1:0] bin_next; // Intermediate signal for the next state of the binary counter

//=====================================================================================
// Next state calculation
//=====================================================================================
always @ (*) begin
	bin_next = bin_out + 1'b1;
end

//=====================================================================================
// Updating registers
//=====================================================================================
always @ (posedge clk, negedge rst_n) begin
	if (!rst_n) begin
		bin_out <= {WIDTH{1'b0}};
		gray_out <= {WIDTH{1'b0}};
	end
	else begin
		if (clk_enable) begin
			bin_out <= bin_next;
			gray_out <= bin_next ^ (bin_next >> 1);
		end
	end
end

endmodule