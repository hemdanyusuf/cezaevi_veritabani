/*
  Opsiyonel SQL Server Agent job scripti.
  Bu dosyayi sadece SQL Server Agent kullanabiliyorsaniz ve msdb uzerinde job olusturma yetkiniz varsa calistirin.
*/
USE msdb;
GO

IF EXISTS (SELECT 1 FROM dbo.sysjobs WHERE name = N'MAHKUM_TAHLIYE_JOB')
BEGIN
    EXEC dbo.sp_delete_job @job_name = N'MAHKUM_TAHLIYE_JOB';
END
GO

EXEC dbo.sp_add_job
    @job_name = N'MAHKUM_TAHLIYE_JOB',
    @enabled = 1,
    @description = N'CezaeviDB.dbo.TOPLU_TAHLIYE prosedurunu gunluk calistirir.';

EXEC dbo.sp_add_jobstep
    @job_name = N'MAHKUM_TAHLIYE_JOB',
    @step_name = N'TOPLU_TAHLIYE calistir',
    @subsystem = N'TSQL',
    @database_name = N'CezaeviDB',
    @command = N'EXEC dbo.TOPLU_TAHLIYE;';

EXEC dbo.sp_add_schedule
    @schedule_name = N'Gunluk tahliye kontrolu',
    @freq_type = 4,
    @freq_interval = 1,
    @active_start_time = 000000;

EXEC dbo.sp_attach_schedule
    @job_name = N'MAHKUM_TAHLIYE_JOB',
    @schedule_name = N'Gunluk tahliye kontrolu';

EXEC dbo.sp_add_jobserver
    @job_name = N'MAHKUM_TAHLIYE_JOB';
GO
