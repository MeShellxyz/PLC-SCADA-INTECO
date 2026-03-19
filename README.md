# PLC-SCADA-INTECO

# 🚁 INTECO Twin Rotor Aerodynamic System (TRAS) - PLC & SCADA Control

[![Tech: PLC](https://img.shields.io/badge/Tech-PLC-blue)](#)
[![Lang: Structured Text (ST)](https://img.shields.io/badge/Lang-Structured_Text_(ST)-yellow)](#)
[![Tech: SCADA](https://img.shields.io/badge/Tech-SCADA-brightgreen)](#)

Projekt kompleksowego układu automatycznej regulacji dla stanowiska laboratoryjnego typu helikopter (INTECO TRAS). System opiera się na przemysłowym sterowniku PLC oraz w pełni funkcjonalnej wizualizacji w środowisku SCADA, obejmując pełny cykl wdrożenia automatyki: od konfiguracji sprzętowej, przez programowanie logiki, aż po interfejs HMI.

Projekt zrealizowany w ramach zajęć laboratoryjnych "Systemy DCS i SCADA" na Wydziale Elektroniki i Technik Informacyjnych Politechniki Warszawskiej.

<center>
    <img src="docs/img/inteco.png" alt="Zdjęcie stanowiska INTECO TRAS" width="300">
</center>

---

## 🎯 Główne założenia i funkcjonalności

System steruje dwiema osiami ruchu modelu helikoptera (osią pionową i poziomą) i oferuje:
*   **Dwa tryby pracy:** 
    *   **Automatyczny:** Wykorzystuje zaawansowane regulatory PID do utrzymywania zadanych wartości kąta i wysokości.
    *   **Ręczny:** Bezpośrednie sterowanie sygnałami PWM przez operatora z zachowaniem limitów bezpieczeństwa.
*   **Zaawansowaną regulację PID:** Implementacja dyskretnego regulatora (klasa S_PIDR) w języku **Structured Text (ST)**. Zakres sygnału sterującego (-100 do 100) pozwala na płynną zmianę kierunku i prędkości obrotów silników.
*   **Bezpieczeństwo i kalibrację (Homing):** Zaimplementowano sprzętowe zliczanie impulsów z enkoderów, procedurę bazowania (zerowanie punktu odniesienia) oraz funkcję nagłego hamowania (brake) osi.
*   **Przetwarzanie sygnałów:** Skalowanie wartości z enkoderów z jednostek wewnętrznych PLC (0-1024) na rzeczywiste kąty w stopniach (0-90°).

---

## 🖥️ Interfejs SCADA (HMI)

Zaprojektowany system SCADA pełni rolę centrum dowodzenia i nadzoru. Zapewnia ergonomiczne i bezpieczne zarządzanie procesem.

### Główny panel operatorski
Panel umożliwia płynne przełączanie trybów pracy, zadawanie wartości referencyjnych (Setpoint) dla osi oraz bezpośrednie wysterowanie PWM w trybie ręcznym.

![Główny panel operatorski SCADA](docs/img/operator.png)

### Strojenie regulatorów (PID Tuning)
Wydzielony panel pozwala inżynierowi na modyfikację nastaw regulatorów (wzmocnienie K, czas całkowania Ti, czas różniczkowania Td) w czasie rzeczywistym, co jest kluczowe przy identyfikacji obiektu.

![Panel nastaw PID](docs/img/parametry.png)

### Analiza trendów
System na bieżąco rejestruje i rysuje wykresy dla najważniejszych zmiennych procesowych dla obu osi:
*   **SV (Setpoint Variable):** Wartość zadana
*   **PV (Process Variable):** Wartość rzeczywista
*   **MV (Manipulated Variable):** Sygnał sterujący

![Wykresy Trendów SCADA](docs/img/trend_wykres.png)

---

## 👨‍💻 Zespół projektowy
*   Mateusz Sosnowski
*   Dominik Bijoch
*   Michał Dobrowolski