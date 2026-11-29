// Runs the divide/square-root vectors through the generated unit, one at a time.
module divide_test_bench;
  logic clock, reset, start, root, done;
  logic [31:0] a, b, result, expected;
  integer file, count, errors, status, op;
  divide_test dut(.clock(clock), .reset(reset), .start(start), .root(root), .a(a), .b(b), .done(done), .result(result));
  always #5 clock = ~clock;
  function automatic logic is_nan(input logic [31:0] x);
    return x[30:23] == 8'hff && x[22:0] != 0;
  endfunction
  initial begin
    clock = 0; reset = 1; start = 0; count = 0; errors = 0;
    @(negedge clock) reset = 0;
    file = $fopen("divide_vectors.txt", "r");
    while (!$feof(file)) begin
      status = $fscanf(file, "%d %h %h %h\n", op, a, b, expected);
      if (status == 4) begin
        root = op[0];
        start = 1;
        @(negedge clock) start = 0;
        while (!done) @(negedge clock);
        if (result !== expected && !(is_nan(result) && is_nan(expected))) begin
          errors = errors + 1;
          if (errors <= 10) $display("%s a %h b %h: got %h expected %h", op ? "sqrt" : "div", a, b, result, expected);
        end
        count = count + 1;
      end
    end
    $display("%0d vectors, %0d errors", count, errors);
    $finish;
  end
endmodule
