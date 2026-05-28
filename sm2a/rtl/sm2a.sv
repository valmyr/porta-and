module sm2a(
    input  logic clock,
    input  logic async_rst_n,
    input  logic fsm_en,
    input  logic wait_over,
    input  logic write,
    output logic rd_en,
    output logic wr_en
);
    import pkg_fsm::*;
    fsm_state_t state, next_state;  

    always_ff@(posedge clock, negedge async_rst_n) begin
        if(!async_rst_n)begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    always_comb begin
        case(state)
            IDLE:begin
               next_state = fsm_en ? READ: IDLE;
               rd_en <= 0;
               wr_en <= 0;
            end
            READ:begin
                next_state = wait_over ? WAIT : READ;
                rd_en <= 1;
                wr_en <= 0;
            end
            WAIT:begin
                next_state = write ? WRITE : WAIT;
                rd_en <= 0;
                wr_en <= 0;
            end
            WRITE:begin
                next_state = IDLE;
                rd_en <= 0; 
                wr_en <= 1;
            end
             default:begin
                next_state = IDLE;
                rd_en <= 0;
                wr_en <= 0;
             end
        endcase
    end
endmodule