// Runs the generated core until the program exits; console output goes to stdout.
// With +trace, every retired instruction that writes a register goes to retire.txt.
module core_test_bench;
  logic clock, reset;
  logic console_valid, exit_valid, retire_valid, retire_write, busy;
  logic [7:0] console_data;
  logic [31:0] exit_code, retire_pc, retire_value;
  logic [4:0] retire_rd;
  longint cycles, instructions;
  integer trace;
  core dut(.clock(clock), .reset(reset), .console_valid(console_valid), .console_data(console_data),
           .exit_valid(exit_valid), .exit_code(exit_code), .retire_valid(retire_valid), .retire_pc(retire_pc),
           .retire_write(retire_write), .retire_rd(retire_rd), .retire_value(retire_value), .busy(busy));
  always #5 clock = ~clock;
  initial begin
    clock = 0; reset = 1; cycles = 0; instructions = 0; trace = 0;
    if ($test$plusargs("trace")) trace = $fopen("retire.txt", "w");
    @(negedge clock) reset = 0;
  end
  always @(posedge clock) if (!reset) begin
    cycles <= cycles + 1;
    if (retire_valid) instructions <= instructions + 1;
    if (trace != 0 && retire_valid && retire_write) $fdisplay(trace, "%08x %0d %08x", retire_pc, retire_rd, retire_value);
    if (console_valid) $write("%c", console_data);
    if (exit_valid) begin
      $fdisplay(32'h8000_0002, "%0d instructions, %0d cycles, exit code %0d", instructions + 1, cycles + 1, exit_code);
      $finish;
    end
  end
endmodule
