------------------------
declare
	x auto.2tipus%type;
begin
	select type into x from auto2 where rendszam='abc123';
	dbms_output.put_line('Az autó tipusa '||x);
end;

Create or replace prodecure tipushozrendszám (betip in char) AS rsz auto2.tipus%type;
begin
	select rendszam into rsz from auto2 where tipus= betip;

exception -- a hiba kereső megnyitása
	when no_data_found then -- a hiba elkapása esetén lekezelése
		dbms_output.put_line('Hiba nincs ilyen tipus!');
	when too_many_rows then -- több when is létezhet
		dbms_output.put_line('több ilyen tipus létezik!');
end;

-------------------------
begin
	tipushozrendszam('Mercedes');
end;
------------------------


create or replace procedure torolrendzsam (rszbe char) as 
	db_int;
	rsz_kivetel exception;
begin
	select count(*) into db from auto2 where rendszam= rszbe;
	if db=0 then raise rsz_kivetel;
	else delete from auto2 where rendszam= rszbe>
	end if;
expection
	when rsz_kivetel then dbms_output.put_line('hibás rendszám'||rszbe);
end;

-----------------------
begin
	torolrendszam('nko123');
end;

----------------------
create or replace procedure szamol (a int, muv varchar, b int) is
	ert float;
	jel char(1);
	hibas_muvelet exception;
begin
	case muv
		when 'meg' then begin ert:= a + b; jel:= '+'; end;
		when 'bol' then begin ert:= a - b; jel:= '-'; end;
		when 'szor' then begin ert:= a * b; jel:= '*'; end;
		when 'oszt' then begin ert:= a/b; jel:= '/'; end;
		else raise hibas_muvelet;
	end case;
	dbms_output.put_line(a||jel||b||' = '||ert);
exception
	when hiba_muvelet then
	dbms_output.put_line('Hibás müvelet! lehet meg, bol, szor, oszt!');
end;