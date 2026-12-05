rng: {
    ;rng algorithm by amoebaofdoom
    
    ;returns A = rng
    
    phb
    
    phk
    plb
    
    rep #$20
    
    ; t1 = x ^ (x << a)
    lda w_random2
    asl
    asl
    asl
    asl
    asl
    eor w_random2
    sta p_0
    
    ; t2 = t1 ^ (t1 >> b);
    lsr
    lsr
    lsr
    eor p_0
    sta p_0
    
    ; x = y;
    lda w_random1
    sta w_random2
    
    ; y = (y ^ (y >> c)) ^ t2;
    lsr
    eor w_random1
    eor p_0
    sta w_random1
    
    plb
    rtl
}