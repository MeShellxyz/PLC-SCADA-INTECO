// Parametry regulatora PID2 (dyskretne równanie różnicowe)
PID2.K_gain         := 0.1;   // Wzmocnienie regulatora
PID2.TI             := 30;    // Czas całkowania [s]
PID2.TD             := 15;    // Czas różniczkowania [s]
PID2.Ep0            := 0.0;   // Błąd regulacji (aktualny)
PID2.Ep1            := 0.0;   // Błąd regulacji (poprzedni)
PID2.Ep2            := 0.0;   // Błąd regulacji (dwa cykle temu)
PID2.Rp0            := 0.0;   // Wyjście regulatora (aktualne)
PID2.Rp1            := 0.0;   // Wyjście regulatora (poprzednie)
PID2.Rp2            := 0.0;   // Wyjście regulatora (dwa cykle temu)
PID2.sampling_time  := 1.0;   // Czas próbkowania [s]

// Parametry regulatora PID3 (dyskretne równanie różnicowe)
PID3.K_gain         := 0.1;   // Wzmocnienie regulatora
PID3.TI             := 35;    // Czas całkowania [s]
PID3.TD             := 12;    // Czas różniczkowania [s]
PID3.Ep0            := 0.0;   // Błąd regulacji (aktualny)
PID3.Ep1            := 0.0;   // Błąd regulacji (poprzedni)
PID3.Ep2            := 0.0;   // Błąd regulacji (dwa cykle temu)
PID3.Rp0            := 0.0;   // Wyjście regulatora (aktualne)
PID3.Rp1            := 0.0;   // Wyjście regulatora (poprzednie)
PID3.Rp2            := 0.0;   // Wyjście regulatora (dwa cykle temu)
PID3.sampling_time  := 1.0;   // Czas próbkowania [s]

// Aktywacja przerwań – wymagane dla FIXED SCAN
EI(TRUE);