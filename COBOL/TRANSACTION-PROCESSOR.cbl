       IDENTIFICATION DIVISION.
       PROGRAM-ID. TRANSACTION-PROCESSOR.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT TRANSACTION-FILE
               ASSIGN TO "DATA/TRANSACTIONS.DAT"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-INPUT-STATUS.

           SELECT REPORT-FILE
               ASSIGN TO "REPORTS/TRANSACTION-REPORT.TXT"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-OUTPUT-STATUS.

       DATA DIVISION.
       FILE SECTION.

       FD TRANSACTION-FILE.
       01 TRANSACTION-RECORD PIC X(80).

       FD REPORT-FILE.
       01 REPORT-RECORD PIC X(120).

       WORKING-STORAGE SECTION.
       01 WS-INPUT-STATUS PIC XX.
       01 WS-OUTPUT-STATUS PIC XX.
       01 WS-EOF PIC X VALUE "N".
       01 WS-PROCESSED PIC 9(5) VALUE ZERO.
       01 WS-VALID PIC 9(5) VALUE ZERO.
       01 WS-INVALID PIC 9(5) VALUE ZERO.
       01 WS-AMOUNT PIC 9(8)V99.
       01 WS-TOTAL PIC 9(9)V99 VALUE ZERO.
       01 WS-DISPLAY-TOTAL PIC Z,ZZZ,ZZZ,ZZ9.99.
       01 WS-OPTION PIC X.
       01 WS-RUN PIC X VALUE "N".
       01 WS-DETAIL PIC X(80).

       PROCEDURE DIVISION.

       MAIN-PROCEDURE.
           PERFORM UNTIL WS-OPTION = "0"
               PERFORM DISPLAY-MENU
               ACCEPT WS-OPTION

               EVALUATE WS-OPTION
                   WHEN "1"
                       PERFORM BATCH-PROCESSING
                   WHEN "2"
                       PERFORM DISPLAY-SUMMARY
                   WHEN "3"
                       PERFORM DISPLAY-INFORMATION
                   WHEN "0"
                       DISPLAY "SYSTEM SHUTDOWN."
                   WHEN OTHER
                       DISPLAY "INVALID OPTION. TRY AGAIN."
               END-EVALUATE
           END-PERFORM

           STOP RUN.

       DISPLAY-MENU.
           DISPLAY " "
           DISPLAY "=========================================="
           DISPLAY "       MAINFRAME TRANSACTION SYSTEM"
           DISPLAY "=========================================="
           DISPLAY "       COBOL BATCH PROCESSING LAB"
           DISPLAY "------------------------------------------"
           DISPLAY "  1 - EXECUTE BATCH PROCESSING"
           DISPLAY "  2 - VIEW PROCESSING SUMMARY"
           DISPLAY "  3 - SYSTEM INFORMATION"
           DISPLAY "  0 - EXIT SYSTEM"
           DISPLAY "------------------------------------------"
           DISPLAY "  SELECT OPTION: ".

       BATCH-PROCESSING.
           IF WS-RUN = "Y"
               DISPLAY "BATCH ALREADY EXECUTED."
           ELSE
               PERFORM EXECUTE-BATCH
           END-IF.

       EXECUTE-BATCH.
           DISPLAY " "
           DISPLAY "STARTING BATCH PROCESSING..."
           DISPLAY "------------------------------------------"

           OPEN INPUT TRANSACTION-FILE

           IF WS-INPUT-STATUS NOT = "00"
               DISPLAY "INPUT FILE ERROR: " WS-INPUT-STATUS
           ELSE
               OPEN OUTPUT REPORT-FILE

               IF WS-OUTPUT-STATUS NOT = "00"
                   DISPLAY "REPORT FILE ERROR: "
                       WS-OUTPUT-STATUS
                   CLOSE TRANSACTION-FILE
               ELSE
                   MOVE "N" TO WS-EOF
                   PERFORM WRITE-REPORT-HEADER

                   PERFORM UNTIL WS-EOF = "Y"
                       READ TRANSACTION-FILE
                           AT END
                               MOVE "Y" TO WS-EOF
                           NOT AT END
                               PERFORM PROCESS-TRANSACTION
                       END-READ
                   END-PERFORM

                   PERFORM WRITE-REPORT-SUMMARY

                   CLOSE TRANSACTION-FILE
                   CLOSE REPORT-FILE

                   MOVE "Y" TO WS-RUN
                   DISPLAY "BATCH PROCESSING COMPLETED."
               END-IF
           END-IF.

       PROCESS-TRANSACTION.
           ADD 1 TO WS-PROCESSED

           IF TRANSACTION-RECORD(1:1) = "T"
               AND TRANSACTION-RECORD(2:8) IS NUMERIC
               AND TRANSACTION-RECORD(10:10) IS NUMERIC

               COMPUTE WS-AMOUNT =
                   FUNCTION NUMVAL(TRANSACTION-RECORD(10:10))
                   / 100

               ADD 1 TO WS-VALID
               ADD WS-AMOUNT TO WS-TOTAL

           ELSE
               ADD 1 TO WS-INVALID
           END-IF.

       WRITE-REPORT-HEADER.
           MOVE SPACES TO REPORT-RECORD
           MOVE "MAINFRAME TRANSACTION PROCESSING REPORT"
               TO REPORT-RECORD
           WRITE REPORT-RECORD

           MOVE ALL "-" TO REPORT-RECORD
           WRITE REPORT-RECORD.

       WRITE-REPORT-SUMMARY.
           MOVE SPACES TO REPORT-RECORD
           WRITE REPORT-RECORD

           MOVE WS-PROCESSED TO WS-DETAIL
           MOVE SPACES TO REPORT-RECORD
           STRING "TOTAL RECORDS: " WS-PROCESSED
               INTO REPORT-RECORD
           END-STRING
           WRITE REPORT-RECORD

           MOVE SPACES TO REPORT-RECORD
           STRING "VALID RECORDS: " WS-VALID
               INTO REPORT-RECORD
           END-STRING
           WRITE REPORT-RECORD

           MOVE SPACES TO REPORT-RECORD
           STRING "INVALID RECORDS: " WS-INVALID
               INTO REPORT-RECORD
           END-STRING
           WRITE REPORT-RECORD

           MOVE WS-TOTAL TO WS-DISPLAY-TOTAL
           MOVE SPACES TO REPORT-RECORD
           STRING "TOTAL VALID AMOUNT: "
               WS-DISPLAY-TOTAL
               INTO REPORT-RECORD
           END-STRING
           WRITE REPORT-RECORD.

       DISPLAY-SUMMARY.
           DISPLAY " "
           DISPLAY "========== PROCESSING SUMMARY =========="
           DISPLAY "TOTAL RECORDS: " WS-PROCESSED
           DISPLAY "VALID RECORDS: " WS-VALID
           DISPLAY "INVALID RECORDS: " WS-INVALID
           MOVE WS-TOTAL TO WS-DISPLAY-TOTAL
           DISPLAY "TOTAL VALID AMOUNT: " WS-DISPLAY-TOTAL
           DISPLAY "=========================================".

       DISPLAY-INFORMATION.
           DISPLAY " "
           DISPLAY "========== SYSTEM INFORMATION =========="
           DISPLAY "APPLICATION: TRANSACTION PROCESSOR"
           DISPLAY "LANGUAGE: COBOL"
           DISPLAY "ARCHITECTURE: BATCH PROCESSING"
           DISPLAY "FILE FORMAT: LINE SEQUENTIAL"
           DISPLAY "MAINFRAME CONCEPTS: JCL / VSAM / IDCAMS"
           DISPLAY "=========================================".
