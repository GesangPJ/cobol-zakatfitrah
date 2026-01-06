       IDENTIFICATION DIVISION.
       PROGRAM-ID. COBOL-HITUNG-ZAKAT-FITRAH.
       AUTHOR GESANG PAUDRA JAYA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01  INPUT-HARGA PIC 9(8).
       01  INPUT-ORANG PIC 9(2).
       01  NILAI-BERAS PIC 9(6).
       01  JUMLAH-BERAS PIC Z9.
       01  JUMLAH-KG PIC Z9.
       01  NILAI-ZAKAT PIC 9(9)V9(3).
       01  JUMLAH-ORANG PIC Z9.
       01  TOTAL-ZAKAT PIC ZZZ,ZZZ,ZZ9.
       01  ENTER-KEY PIC X.

       PROCEDURE DIVISION.
       PROGRAM-UTAMA.
            DISPLAY "==========================".
            DISPLAY "Selamat Datang di Program Hitung Zakat Fitrah".
            DISPLAY " ".
            DISPLAY "Masukkan harga beras per liter terbaru : ".
            ACCEPT INPUT-HARGA.

            DISPLAY "Masukkan jumlah jiwa : ".
            ACCEPT INPUT-ORANG.

            PERFORM HITUNG-ZAKAT
           
            MOVE NILAI-ZAKAT TO TOTAL-ZAKAT.
            MOVE INPUT-ORANG TO JUMLAH-ORANG.
            DISPLAY "=========================".
            DISPLAY "Zakat Fitrah untuk " JUMLAH-ORANG " Orang ".
            DISPLAY "Adalah Rp " TOTAL-ZAKAT.
            DISPLAY "Atau sebanyak "JUMLAH-BERAS" Liter".
            DISPLAY "Atau sebanyak "JUMLAH-KG" Kg".
            DISPLAY " ".
            DISPLAY "Tekan Enter untuk keluar.".
            ACCEPT ENTER-KEY.

            STOP RUN.

       HITUNG-ZAKAT.
           COMPUTE JUMLAH-BERAS = INPUT-ORANG * 3.5.
           COMPUTE JUMLAH-KG = INPUT-ORANG * 2.5.
           COMPUTE NILAI-BERAS = INPUT-HARGA * 3.5.
           COMPUTE NILAI-ZAKAT = NILAI-BERAS * INPUT-ORANG.
        