CREATE TABLE comment (
    id SERIAL PRIMARY KEY,
    review_id INTEGER NOT NULL,
    member_id INTEGER NOT NULL,
    parent_comment_id INTEGER,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (review_id) REFERENCES review(id)
        ON DELETE CASCADE,

    FOREIGN KEY (member_id) REFERENCES member(id),

    UNIQUE (id, review_id),

    FOREIGN KEY (parent_comment_id, review_id)
        REFERENCES comment(id, review_id)
        ON DELETE CASCADE
);