----------------------------------------------------------------------------
PACKAGE feladat rész
----------------------------------------------------------------------------
create or replace procedure ujauto (idbe in number, rszbe in char, tipbe in char, szinbe in char, korbe in number, arbe in number, muszbe in char) is
begin
	insert into auto2 values (idbe, rszbe, tipbe, szinbe, korbe, arbe, muszbe);
end;

--------------
create or replace procedure automodosit (idbe in number, szinbe in char) is
begin
	update auto2 set szin = szinbe where id = idbe;
end;
---------------
creae or replace procedure autotorol (idbe in number) is
begin
	delete from auto2 where id = idbe;
end;
----------
create or replace package autocsomag as
	procedure ujatuo (idbe in number, rszbe in char, tipbe in char, szinbe in char, korbe in number, arbe in number, muszbe in char);
	procedure automodosit (idbe in number, szinbe in char);
	procedure autotorol (idbe in number);
end autocsomag;
-----------------------------------
create or replace package body autocsomag as
	procedure ujatuo (idbe in number, rszbe in char, tipbe in char, szinbe in char, korbe in number, arbe in number, muszbe in char) is
begin	
	insert into auto2 values (idbe, rszbe, tipbe, szinbe, korbe, arbe, muszbe);
end;

	procedure automodosit (idbe in number, szinbe in char) is
begin
	update auto2 set szin = szinbe where id = idbe;
end;

	procedure autotorol (idbe in number) is
begin
	delete from auto2 where id = idbe;
end;
end autocsomag;
------------------------------------------------------------
begin
	autocsomag.ujauto(15,'acb123','BMW','fekete',3,12000000,TO_date('03.11.2026', 'DD.MM.YYYY'));
end;

begin
	autocsomag.automodosit(16,'Ezüst');
end;

begin
	autocsomag.autotorol(16);
end;