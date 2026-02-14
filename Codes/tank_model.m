function dhdt = tank_model(t, h, u, A, Cv)
    Max_Inflow = 250; 
    Qin = (u/100) * Max_Inflow;
    if h > 0
        Qout = Cv * sqrt(h);
    else
        Qout = 0;
    end
    dhdt = (Qin - Qout) / A;
end