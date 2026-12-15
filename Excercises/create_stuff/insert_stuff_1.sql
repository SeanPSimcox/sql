INSERT INTO users VALUES
	(DEFAULT, 'john@abc.com', 'John', 'Smith');
    
INSERT INTO users (last_name, first_name, email_address)
	VALUES(	'Jones', 'Mary', 'mary@def.org');
    
INSERT INTO products VALUES
	(DEFAULT, 'Early Classical'),
    (DEFAULT, 'Greatest Hits of the 80s'),
    (DEFAULT, 'Headbanging Metal Favorites');
    
INSERT INTO downloads VALUES
	(DEFAULT, 1, NOW(), 'thriller.mp3', 2),
    (DEFAULT, 2, now(), 'watermusic.mp3', 1);