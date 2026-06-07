//=====================================================================================
//		Gray Counter Testbench Module
//
//		The module is used to test the Gray Counter Register.
//		The test was conducted in ModelSim 10.6d.
//		To verify the correct operation of the Gray Counter module, it's necessary to display signal waveforms.
//		The console displays messages about the start of tests and errors;
//		Finally, a success/failure message is displayed, along with the number of errors, if any.
//
//=====================================================================================
`timescale 1 ns / 1 ps

module testbench;

//=====================================================================================
// Testbench parameters
//=====================================================================================
parameter WIDTH = 8;
parameter CLK_PERIOD = 10;
parameter RESET_CYCLES = 10;
parameter TEST_CYCLES = 100;

logic clk;
logic rst_n;
logic clk_enable;
logic [WIDTH - 1:0] gray_out;
logic [WIDTH - 1:0] bin_out;

logic [WIDTH - 1:0] expected_gray;
logic [WIDTH - 1:0] expected_bin;
int error_count = 0;

//=====================================================================================
// Gray Counter Instantiation
//=====================================================================================
gray_counter #(.WIDTH(WIDTH)) dut
(
	.clk(clk),
	.rst_n(rst_n),
	.clk_enable(clk_enable),
	.gray_out(gray_out),
	.bin_out(bin_out)
);

//=====================================================================================
// Clock signal generation
//=====================================================================================
initial begin
	clk = 0;
	forever clk = #(CLK_PERIOD/2) ~clk;
end

//=====================================================================================
// Bin to Gray function
//=====================================================================================
function logic [WIDTH - 1:0] bin_to_gray(logic [WIDTH - 1:0] bin);
	return bin ^ (bin >> 1);
endfunction

//=====================================================================================
// Main stimulus generator
//=====================================================================================
initial begin
	$display("\n\nSTARTING TESTBENCH FOR gray_counter (WIDTH = %0d)", WIDTH);
	
	rst_n = 0;
	clk_enable = 0;
	expected_bin = 0;
	expected_gray = 0;
	
	// Removing the reset	
	repeat (RESET_CYCLES) begin
		@(posedge clk);
	end
	rst_n = 1;
	
	repeat (TEST_CYCLES) begin
		clk_enable = $urandom_range(0, 1);
		@(posedge clk);
		#1;
		
		if (clk_enable) begin
			expected_bin = expected_bin + 1'b1;
		end
		expected_gray = bin_to_gray(expected_bin);
		
		assert (bin_out == expected_bin) else begin
			$error("Binary mismatch. Expected: %0d, Got: %0d", expected_bin, bin_out);
			error_count++;
		end
		assert (gray_out == expected_gray) else begin
			$error("Gray mismatch. Expected: %0d, Got: %0d", expected_gray, gray_out);
			error_count++;
		end
	end
	
	@(posedge clk);
	
	if (error_count == 0) begin
		$display("[PASS] GRAY COUNTER MODULE TESTS PASSED!");
	end
	else begin
		$display("[FAIL] TESTS FAILED! %0d errors detected!", error_count);
	end
	$stop;
end

endmodule