
-------------------------------------------------
TRIGGEREK
-----------------------------------------------------------------------------------------------------------------

create table autonaplo (
	datum timestamp,
	esemeny varchar2(30),
	adat varchar2(150)
);
describe autonaplo;

create or replace trigger triggerautoinsert after insert on auto2 for each row
begin
	 insert into atuonaplo value (sysdate, 'Beszúrás', :new.ID||'_' ||:new.rendszarm||'_'||:new.tipus||'_':new.szin||'_'||:new.kor||'_'||:new.ar||'_'||:new.muszaki._erv);
end;

create or replace trigger triggerautoupdate after update on auto2 for each row
begin
	insert into atuonaplo value (sysdate, 'Modósítás', :new.ID||'_' ||:new.rendszarm||'_'||:new.tipus||'_':new.szin||'_'||:new.kor||'_'||:new.ar||'_'||:new.muszaki._erv);
end;

create or replace trigger triggerautodelete after delete on auto2 for each row
begin
	insert into atuonaplo value (sysdate, 'Törlés', :old.ID||'_' ||:old.rendszarm||'_'||:old.tipus||'_':old.szin||'_'||:old.kor||'_'||:old.ar||'_'||:old.muszaki._erv);
end
-----------------------------------------------------------------------------------
begin 
	autocsomag.ujauto(16,'acb123','BMW','fekete',3,12000000,TO_date('03.11.2026', 'DD.MM.YYYY'));
	autocsomag.automodosit(16,'Ezüst');
	autocsomag.autotorol(16);
end;



















































































