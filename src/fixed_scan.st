// Przepisanie wartości poziomu do wejścia PV regulatora PID2
EMOV(PID2.ControlON, DINT_TO_REAL(AktPoziom), PID2.PV);

// Obliczenie wyjścia regulatora PID2 (własny blok funkcyjny)
PIDR2(PIDRs := PID2);

// Przepisanie wartości wyjściowej regulatora PID2 do sterowania PWM m2
EMOV(PID2.ControlON, PID2.MV, PWMm2);

// Przepisanie wartości pionu do wejścia PV regulatora PID3
EMOV(PID3.ControlON, DINT_TO_REAL(AktPion), PID3.PV);

// Obliczenie wyjścia regulatora PID3 (własny blok funkcyjny)
PIDR3(PIDRs := PID3);

// Przepisanie wartości wyjściowej regulatora PID3 do sterowania PWM m1
EMOV(PID3.ControlON, PID3.MV, PWMm1);