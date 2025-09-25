CREATE TABLE person_audit(
	created TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT(CURRENT_TIMESTAMP),
	type_event char(1) DEFAULT 'I' NOT NULL,
	row_id BIGINT NOT NULL,
	name varchar,
	age integer,
	gender varchar,
	address varchar
);

ALTER TABLE person_audit ADD CONSTRAINT ch_type_event CHECK (type_event IN ('I', 'D', 'U'));

CREATE OR REPLACE FUNCTION fnc_trg_person_insert_audit()
RETURNS TRIGGER AS $person_audit$
	BEGIN 
		INSERT INTO person_audit (created, type_event, row_id, name, age, gender, address)
		VALUES(DEFAULT, 'I', NEW.id, NEW.name, NEW.age, NEW.gender, NEW.address);
		RETURN NEW;
	END;
	$person_audit$
LANGUAGE plpgsql;

CREATE TRIGGER trg_person_insert_audit
    AFTER INSERT
    ON person
    FOR EACH ROW
EXECUTE FUNCTION fnc_trg_person_insert_audit();

INSERT INTO person(id, name, age, gender, address)
VALUES (10, 'Damir', 22, 'male', 'Irkutsk');