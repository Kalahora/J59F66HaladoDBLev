create table auto2
(
    ID number(4) PRIMARY KEY,
    Rendszam varchar(6),
    Tipus varchar2(30),
    Szin varchar2(20),
    Kor number(3),
    Ar number(10),
    Muszaki_erv date
);

desc auto2;

begin
    insert into auto2 values (1,'ABC123','OPEL','Piros',6,3200000,TO_Date('05.08.2024','DD-MM-YYYY'));
    insert into auto2 values (2,'ABA123','MAZDA','Zöld',4,6200000,TO_Date('12.09.2023','DD-MM-YYYY'));
    insert into auto2 values (3,'ACB223','FORD','KÉK',2,2200000,TO_Date('10.10.2026','DD-MM-YYYY'));
end;

create or replace procedure Atlag as
    b auto2.Ar%type;
begin
    select AVG(Ar) into b from auto2;
    dbms_output.put_line(b);
end;

begin
    Atlag;
end;

create or replace procedure Atlag AS
    x auto2.Ar%type;
    xb1 varchar(30);
begin
    select avg(Ar) into x from auto2;
    xb1 := TO_char(x, '9G99G999G999');
    xb1 := LTRIM(REPLACE(xb1, ',', ' '));
    dbms_output.put_line('Eredmény: '||xb1||' HUF');
end;
begin
    Atlag;
end;

create or replace function RendszamSzin(rszbe in char) RETURN char AS
    b auto2.Szin%type;
begin
    select Szin into b from auto2 where Rendszam = rszbe;
    return b;
end;

select RendszamSzin('ABC123') From Dual;
//vagy
Declare
    b char(40);
begin
    b := RendszamSzin('ABC123');
    dbms_output.put_line(b);
end;

create or replace procedure UjRekord (idbe in number, rszbe in char, tipbe in char, szinbe in char, korba in number, arba in number, muszbe in date) is
begin
insert into auto2 values (idbe, rszbe, tipbe, szinbe, korba, arba, muszbe);
end;

begin
    UjRekord(4,'qwe123', 'Suzuki', 'Sárga',11,200000,TO_date('01.01.2022','DD-MM-YYYY'));
end;

create or replace procedure AutoModosit (idbe in number, szinbe in char) is
begin 
    update auto2 set Szin = szinbe WHERE ID = idbe;
end;

begin
    AutoModosit(2,'Fekete');
end;

create or replace function SzinAtlagAr (szinbe in char) return int AS
atlag int:=0;
begin
    select avg(Ar) into atlag from auto2 where Szin = szinbe;
    return atlag;
end;

    select SzinAtlagAr('Fekete') FROM dual;

Create or replace procedure KurzMintaPld2 (szinbe varchar2) as cursor cur is select Rendszam, Ar from auto2 where Szin = szinbe for update of Ar;
    pc int;
begin
    for cv in cur LOOP
    update auto2 SET Ar = cv.Ar -20000 Where current of cur;
    pc:=cur%rowcount;
    end loop;
    if pc != 0 THEN
    dbms_output.put_line(pc||' db'||szinbe||' autó ára módosítva!');
    else dbms_output.put_line('Nincs '||szinbe||' szinű autó!');
    end if;
end;

begin
    kurzmintapld2('Fekete');
end;

select * from auto1;
select * from Naplo;
select * from auto2;





