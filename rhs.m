function dz = rhs(t, z)
    m1 = 4;  
    m2 = 2;  
    k1 = 1;  
    k2 = 3;  
    b1 = 1;  
    b2 = 4;    
    mu = 0.02;  
    g  = 9.8;   
    K_eq = k1 + k2;
    B_eq = b1 + b2;

    x1 = z(1); 
    v1 = z(2); 
    x2 = z(3); 
    v2 = z(4); 
    F_t = 0.1 * sin(10 * t);
    F_roll = mu * (m1 + m2) * g * v1;
    F_coupling = K_eq * (x1 - x2) + B_eq * (v1 - v2);
    dz = zeros(4, 1);
    dz(1) = v1; 
    dz(2) = (F_t - F_roll - F_coupling) / m1;
    dz(3) = v2;
    dz(4) = F_coupling / m2;
end