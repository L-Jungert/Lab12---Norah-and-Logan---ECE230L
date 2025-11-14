module top(
    input  wire btnU,        
    input  wire btnC,        
    output wire [6:0] led    
);

    wire q0, q1, q2;
    wire notq0, notq1, notq2;


    T_flipflop t_inst0 (
        .T (1'b1),
        .Clock(btnC),
        .Q (q0),
        .NOTQ (notq0)
    );


    T_flipflop t_inst1 (
        .T (1'b1),
        .Clock(q0),
        .Q (q1),
        .NOTQ (notq1)
    );


    T_flipflop t_inst2 (
        .T (1'b1),
        .Clock(q1),
        .Q (q2),
        .NOTQ (notq2)
    );

    assign led[0] = q0; 
    assign led[1] = q1;  
    assign led[2] = q2;  

    wire [2:0] count_q; 
    wire [2:0] not_count_q; 
    wire [2:0] count_next;  
    wire [2:0] d_count;    
    wire tc;        

    wire c0, c1, c2;

    full_adder fa_inst0 (
        .a (count_q[0]),
        .b (1'b1),
        .cin (1'b0),
        .sum (count_next[0]),
        .cout(c0)
    );

    full_adder fa_inst1 (
        .a (count_q[1]),
        .b (1'b0),
        .cin (c0),
        .sum (count_next[1]),
        .cout(c1)
    );

    full_adder fa_inst2 (
        .a (count_q[2]),
        .b (1'b0),
        .cin (c1),
        .sum (count_next[2]),
        .cout(c2)
    );

    assign tc = (count_q == 3'b101);
    assign d_count = (btnU | tc) ? 3'b000 : count_next;

    d_flipflop d_inst0 (
        .D (d_count[0]),
        .Clock (btnC),
        .Q (count_q[0]),
        .NOTQ (not_count_q[0])
    );

    d_flipflop d_inst1 (
        .D (d_count[1]),
        .Clock (btnC),
        .Q (count_q[1]),
        .NOTQ  (not_count_q[1])
    );

    d_flipflop d_inst2 (
        .D (d_count[2]),
        .Clock (btnC),
        .Q (count_q[2]),
        .NOTQ (not_count_q[2])
    );


    wire mod_q;
    wire not_mod_q;
    wire d_mod;

    assign d_mod = btnU ? 1'b0 : (tc ? ~mod_q : mod_q);

    d_flipflop dff_mod (
        .D (d_mod),
        .Clock (btnC),
        .Q (mod_q),
        .NOTQ (not_mod_q)
    );


    assign led[3] = count_q[0]; 
    assign led[4] = count_q[1]; 
    assign led[5] = count_q[2]; 
    assign led[6] = mod_q; 

endmodule
