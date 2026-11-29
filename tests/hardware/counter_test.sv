// Testbench for the generated counter.
module counter_test;
  logic clock, reset, enable;
  logic [7:0] count, square;
  counter dut(.clock(clock), .reset(reset), .enable(enable), .count(count), .square(square));
  always #5 clock = ~clock;
  initial begin
    clock = 0; reset = 1; enable = 0;
    @(negedge clock) reset = 0; enable = 1;
    repeat (6) @(negedge clock);
    $display("count %0d square %0d", count, square);
    $finish;
  end
endmodule
