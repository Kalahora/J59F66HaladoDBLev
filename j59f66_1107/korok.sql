
CREATE TABLE Korok (
Sugar number(4) PRIMARY KEY,
Kerulet number,
Terulet number
);

Desc Korok;

/*SELECT 1 Sugar, 2*1*3.141592654 kerulet FROM dual;*/
CREATE OR REPLACE Function PI RETURN number AS
BEGIN
RETURN 3.141592654;
END;

SELECT 1 Sugar, 2*1*PI kerulet FROM dual;

DECLARE
    Sugar number:= 1;
    Kerulet number;
BEGIN
    Kerulet := 2*Sugar*PI();
    dbms_output.put_line('Sugar: '||Sugar||' Kerulet: '||Kerulet);
END;
DECLARE
    Sugar number:= 1;
    Terulet number;
BEGIN
    Terulet := POWER(Sugar, 2) *PI();
    dbms_output.put_line('Sugar: '||Sugar||' Terulet: '||Terulet);
END;
DECLARE
    Kerulet number;
    x number := 1;
    y number := 5;
BEGIN
    FOR i IN x..y LOOP
        Kerulet := 2*i*PI();
        DBMS_OUTPUT.PUT_LINE('Sugar: '||i||'Kerulet: '||Kerulet);
    END LOOP;
END;
    
CREATE OR REPLACE PROCEDURE Kor (x in number, y in number) IS kerulet number;
BEGIN 
    FOR i IN x..y LOOP
        Kerulet := 2*1*PI();
        DBMS_OUTPUT.PUT_LINE('Sugar: '||i||'Kerulet: '||Kerulet);
        END LOOP;
END;

CREATE OR REPLACE PROCEDURE Circler (x in number, y in number) IS
    Circumference number;
    Area number;
BEGIN 
    FOR i IN x..y LOOP
        Circumference := 2*1*PI();
        Area := POWER(i,2)*PI();
        DBMS_OUTPUT.PUT_LINE('Radius: '||i||'Circumference: '||Circumference||' Area: '||Area);
        END LOOP;
END;
BEGIN 
    Circler(1,5);
END;
    
CREATE Table Korok1 (
    Sugar NUMBER,
    Kerulet NUMBER,
    Terulet NUMBER
);

Desc Korok1;



CREATE OR REPLACE PROCEDURE Circler (x in number, y in number) IS
    Kerulet number;
    Terulet number;
BEGIN 
    FOR i IN x..y LOOP
        Kerulet := 2*1*PI();
        Terulet := POWER(i,2)*PI();
        INSERT INTO Korok1 VALUES(i, Kerulet, Terulet);
        END LOOP;
        DBMS_OUTPUT.PUT_LINE('Kör táblába bekerületek az adatok!');
        
END;
BEGIN 
    Circler(1,5);
END;
SELECT * FROM Korok1;
    
    
    
    
    
    
    
    
    
    
    
    
    

