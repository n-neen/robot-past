i: {
    .main: {
        rep #$30
        
        lda.l v_bank            ;db = virtual machine bank
        pha
        plb
        plb
        
        lda.l v_programcounter  ;could be in a hirom bank
        tay
        
        lda $0000,y
        and #$00ff
        
        asl
        tax
        
        lda.l v_bank
        
        sep #$20
                                ;when instruction runs:
        jsr (i_list,x)          ;x = instruction index
                                ;y = instruction ptr (program counter)
                                ;a = instruction bank (program bank)
                                ;db = pb
        rtl
    }
    
    .list: {
        dw i_goto
        dw i_print
    }
    
    .adv_pc: {
        ;advance vm program counter
        ;A = amount to advance
        
        ;maybe make this a macro instead
        
        clc
        adc v_programcounter
        sta v_programcounter
        
        rts
    }
    
    
    .goto: {
        ;x = instruction index
        ;y = instruction ptr (program counter)
        ;a = instruction bank (program bank)
        
        
        rep #$20
        
        lda $0001,y
        sta v_programcounter
        
        sep #$20
        rts
    }
    
    .print: {
        ;x = instruction index
        ;y = instruction ptr (program counter)
        ;a = instruction bank (program bank)
        
        ;need a bg3 buffer
        ;need a system for queueing one letter in this at a time
        ;know the buffer index
        ;calculate the vram address
        
        lda $0001,y     ;x
        lda $0002,y     ;y
        
        ;use to calc buffer addr
        
        lda $0003,y     ;write
        cmp #$ff
        beq ..done
        
        ..done
        ;calc vram addr and queue qrite
        rts
    }
}



testprogram: {
       ;cmd,      x    y     string         terminator
    db !i_print, $02, $02, "test string", $ff
    db !i_goto : dw testprogram
    
}