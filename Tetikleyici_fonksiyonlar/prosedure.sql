CREATE OR REPLACE PROCEDURE TOPLU_TAHLIYE
AS
BEGIN
    UPDATE MAHKUM
    SET kogus_no = NULL
    WHERE cikis_tarihi IS NOT NULL
      AND cikis_tarihi < SYSDATE;

    COMMIT;
END;
/
EXEC TOPLU_TAHLIYE;

BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
        job_name        => 'MAHKUM_TAHLİYE_JOB',
        job_type        => 'STORED_PROCEDURE',
        job_action      => 'TOPLU_TAHLIYE',
        start_date      => SYSTIMESTAMP,
        repeat_interval => 'FREQ=DAILY;INTERVAL=1',
        enabled         => TRUE
    );
END;
/