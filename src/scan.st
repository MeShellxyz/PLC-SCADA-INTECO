// Sprawdzenie, czy pozycja jest w centrum
IF Center THEN
    M510 := TRUE;
    M511 := TRUE;
ELSE
    M510 := FALSE;
    M511 := FALSE;
END_IF;

// Wybór trybu pracy: automatyczny lub ręczny
IF Auto_man THEN
    // Tryb automatyczny
    PID3.ControlON := TRUE;
    PID2.ControlON := TRUE;

    // Przepisanie wartości PWM z regulatorów PID do zmiennych wyjściowych
    D500 := ABS(REAL_TO_INT(PWMm1));
    PID3.SV := Kat_pion_zad * 1024 / 90;

    D502 := ABS(REAL_TO_INT(PWMm2));
    PID2.SV := Kat_poz_zad * 1024 / 90;

    // Ustawienie kierunku ruchu na podstawie wyjścia PID3
    IF PID3.MV < 0 THEN
        Y3 := TRUE;
    ELSE
        Y3 := FALSE;
    END_IF;

ELSE
    // Tryb ręczny
    PID3.ControlON := FALSE;
    PID2.ControlON := FALSE;

    // Przepisanie wartości PWM z wejść ręcznych
    D500 := PWM_pion;
    D502 := PWM_poz;
END_IF;

// Obsługa wyjść cyfrowych i analogowych
DHIOEN(TRUE, 0, 3, 0);
DHCMOVP(M510, 0, 0, SD4500);
DHCMOVP(M511, 0, 0, SD4530);

// Ograniczenie wartości PWM do zakresu 1–100
IF D500 > 100 THEN
    D500 := 100;
END_IF;

IF D500 < 1 THEN
    M500 := FALSE;
    Y0 := TRUE;
    D500 := 0;
ELSE
    M500 := TRUE;
END_IF;

// Generowanie sygnałów PWM na wyjścia
PWM(M500, D500, 100, Y0);
PWM(M502, D502, 100, Y1);

// Przeliczenie wartości pozycji na kąty
Kat_pion := Akt_Pion * 90 / 1024;
Kat_poz := -Akt_Poziom * 90 / 1024;