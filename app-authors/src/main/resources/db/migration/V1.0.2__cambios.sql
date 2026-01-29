CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    version INTEGER
);

CREATE TABLE books_authors (
    books_isbn VARCHAR(255) NOT NULL,
    authors_id INTEGER NOT NULL,
    PRIMARY KEY (authors_id, books_isbn),
    CONSTRAINT fk_authors
        FOREIGN KEY (authors_id)
        REFERENCES authors(id)
);
