SELECT 
		DatabaseName = DB_NAME(resource_database_id),
        a.text,
        last_request_start_time,
        last_request_end_time,
        client_interface_name,
        program_name,
        SessionID = s.Session_id,
        resource_type,   
        request_mode,
        request_type,
        login_time,
        host_name,
        login_name,
        nt_domain,
        nt_user_name,
        s.status,
        s.logical_reads,
        s.reads,
        request_status,
        request_owner_type,
        objectid,
        dbid,
        a.number,
        a.encrypted ,
        a.blocking_session_id
    FROM   
        sys.dm_tran_locks l
        JOIN sys.dm_exec_sessions s ON l.request_session_id = s.session_id
        LEFT JOIN   
        (
            SELECT  *
            FROM    sys.dm_exec_requests r
            CROSS APPLY sys.dm_exec_sql_text(sql_handle)
        ) a ON s.session_id = a.session_id
    --WHERE  
	     --s.session_id > 50



select cmd,program_name,* from sys.sysprocesses
where blocked > 0