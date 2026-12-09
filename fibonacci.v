module fibonacci_series();

	function automatic integer fibonacci( input integer N);
	
	integer result = 0;
	begin
		if (N == 0)
			result = 0;
		else if ( N == 1)
			result = 1;
		else
			result = fibonacci(N-1) + fibonacci(N-2);
		fibonacci = result;
	end
	endfunction

	initial #1 $display(" Fibonacci = %d ", fibonacci(9));
	
endmodule


function automatic integer fibonacci(input integer N);
    integer prev1, prev2, idx; // "current" is completely removed
    begin
        if (N == 0)      fibonacci = 0;
        else if (N == 1) fibonacci = 1;
        else begin
            prev2 = 0;
            prev1 = 1;
            for (idx = 2; idx <= N; idx = idx + 1) begin
                fibonacci = prev1 + prev2; // Calculate directly into the return variable
                prev2     = prev1;
                prev1     = fibonacci;     // Read from it to update prev1
            end
        end
    end
endfunction
