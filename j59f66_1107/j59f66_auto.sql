create table auto1 (
    rsz char(6) primary key,
    tipus char(30),
    szin char(20),
    kor number(3),
    ar number(10)
);

desc auto1;

insert into auto1 values ('ABC123', 'OPEL', 'Piros',8,80000);
insert into auto1 values ('cba321', 'MADZA', 'Zöld',10,180000);

declare
    x number(2) := 7;
begin
    update auto1 set ar = ar*0.9 where kor >= x;
end;

declare
    x auto1.ar%type;
begin
    select avg(ar) into x from auto1;
    dbms_output.put_line(x);
end;

declare
    x auto1%rowtype;
begin
    select * into x from auto1 where rsz = 'ABC123';
    dbms_output.put_line(x.ar);
end;

declare 
    a auto1.rsz%type := 'PNR792';
    b auto1.tipus%type := 'Mazda3';
    c auto1.szin%type := 'Zöld';
    d auto1.kor%type := '21';
    e auto1.ar%type := '1000000';
begin
    insert into auto1 values (a,b,c,d,e);
end;

declare 
    x auto1.kor%type := 21;
begin
    delete from auto1 where kor = x;
end;

create table Naplo (
    Adat Number(10,2),
    Datum date,
    Szemely varchar2(20)
);

desc naplo;

declare
    x auto1.ar%TYPE;
begin
    select avg(ar) into x from auto1;
    insert into Naplo values (x,SYSDATE, USER);
end;

