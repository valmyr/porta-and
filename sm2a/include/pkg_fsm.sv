package pkg_fsm;
    typedef enum logic [1:0] {
        IDLE,
        READ,
        WAIT,
        WRITE
    } fsm_state_t;  
endpackage