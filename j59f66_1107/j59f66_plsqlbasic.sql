DECLARE
    t VARCHAR(20) := 'Szabó Gergely';
begin
    SELECT UPPER(t) INTO t FROM dual;
    dbms_output.put_line((t));

    SELECT LOWER(t) INTO t FROM dual;
    dbms_output.put_line((t));

    SELECT INITCAP(t) INTO t FROM dual;
    dbms_output.put_line((t));
end;

DECLARE
    d DATE;
begin
    SELECT sysdate INTO d FROM dual;
    dbms_output.put_line(d);
end;

