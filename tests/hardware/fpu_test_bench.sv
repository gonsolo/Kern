// Runs the FPU test vectors through the generated circuit; any NaN matches any NaN.
module fpu_test_bench;
  logic clock, reset;
  logic [2:0] operation;
  logic [31:0] a, b, addend, result, expected;
  integer file, count, errors, status, op;
  fpu_test dut(.clock(clock), .reset(reset), .operation(operation), .a(a), .b(b), .addend(addend), .result(result));
  function automatic logic is_nan(input logic [31:0] x);
    return x[30:23] == 8'hff && x[22:0] != 0;
  endfunction
  initial begin
    clock = 0; reset = 0; count = 0; errors = 0;
    file = $fopen("fpu_vectors.txt", "r");
    while (!$feof(file)) begin
      status = $fscanf(file, "%d %h %h %h %h\n", op, a, b, addend, expected);
      if (status == 5) begin
        operation = op[2:0];
        #1;
        if (result !== expected && !(is_nan(result) && is_nan(expected) && op < 6)) begin
          errors = errors + 1;
          if (errors <= 10) $display("op %0d a %h b %h c %h: got %h expected %h", op, a, b, addend, result, expected);
        end
        count = count + 1;
      end
    end
    $display("%0d vectors, %0d errors", count, errors);
    $finish;
  end
endmodule
