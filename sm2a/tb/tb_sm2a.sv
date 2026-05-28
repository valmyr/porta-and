module tb_sm2a;

    logic tb_clock;
    logic tb_async_rst_n;
    logic tb_fsm_en;
    logic tb_wait_over;
    logic tb_write;
    logic tb_rd_en;
    logic tb_wr_en;
    
    sm2a uut_sm2a(
        .clock      (tb_clock       ),
        .async_rst_n(tb_async_rst_n ),
        .fsm_en     (tb_fsm_en      ),
        .wait_over  (tb_wait_over   ),
        .write      (tb_write       ),
        .rd_en      (tb_rd_en       ),
        .wr_en      (tb_wr_en       )
    );
    // Gerar clock
    initial begin
        #1 tb_async_rst_n = 1;
        #1 tb_async_rst_n = 0;
        #1 tb_async_rst_n = 1;

        repeat(20) begin
           #1 tb_clock = 0; 
           #1 tb_clock = 1; 
        end
    end 
    
endmodule