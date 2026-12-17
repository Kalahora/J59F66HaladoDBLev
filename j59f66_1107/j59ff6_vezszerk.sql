//IF elsif
declare
    x NUMBER := 25;
begin
    if x < 10 THEN
        dbms_output.put_line('A szám kisebb mint 10.');
    elsif x < 20 THEN
        dbms_output.put_line('A szám 10 és 20 között van.');
    elsif x < 20 THEN
        dbms_output.put_line('A szám kisebb mint 20.');
    else
        dbms_output.put_line('A szám nagyobb mint 20.');
    end if;
end;

//CASE
DECLARE
    beosztas VARCHAR(10) := 'dev';
begin
    CASE
        WHEN beosztas = 'dev' THEN dbms_output.put_line('Fejleszto, tervezo');
        WHEN beosztas = 'root' THEN dbms_output.put_line('Rendszergazda (UNIX)');
        WHEN beosztas = 'admin' THEN dbms_output.put_line('Rendszergazda (WINDOWS)');
        WHEN beosztas = 'dba' THEN dbms_output.put_line('Adatbázis admin');
        WHEN beosztas = 'coder' THEN dbms_output.put_line('Programozó');
        WHEN beosztas = 'sec' THEN dbms_output.put_line('Adminisztrátor');
        else dbms_output.put_line('egyedi munkakor');
    END case;
end;
        
//for while
declare
    n number := 10;
begin
    for i in 1..n LOOP
        dbms_output.put_line(TO_char(i));
    end loop;
end;
        
//tömb
declare
    type tomb is varray(3) of number;
    
    arak tomb := tomb(1500000, 2200000, 1800000);
begin
    for i in 1..arak.COUNT Loop
        dbms_output.put_line(arak(i));
    end loop;
end;


    
        
        