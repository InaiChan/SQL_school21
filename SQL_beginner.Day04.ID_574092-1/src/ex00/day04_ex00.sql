CREATE VIEW v_persons_female AS
SELECT * FROM person
WHERe gender = 'female';

CREATE VIEW v_persons_male AS
SELECT * FROM person
WHERe gender = 'male';