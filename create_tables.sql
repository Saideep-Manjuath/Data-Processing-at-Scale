Create table comments(
distinguished TEXT,
downs INT,
created_utc INT,
controversiality INT,
edited BOOLEAN,
gilded INT,
author_flair_css_class TEXT,
id TEXT,
author TEXT,
retrieved_on INT,
score_hidden BOOLEAN,
subreddit_id TEXT,
score INT,
name TEXT,
author_flair_text TEXT,
link_id TEXT,
archived BOOLEAN,
ups INT,
parent_id TEXT,
subreddit TEXT,
body TEXT
);

create table authors(
    id text,
    retrieved_on INT,
    name TEXT,
    created_utc int,
    link_karma int,
    comment_karma int,
    profile_img TEXT,
    profile_color TEXT,
    profile_over_18 BOOLEAN
);

create table subreddits(
banner_background_image TEXT,
created_utc INTEGER,
description TEXT,
display_name TEXT,
header_img TEXT,
hide_ads BOOLEAN,
id TEXT,
over18 BOOLEAN,
public_description TEXT,
retrieved_utc INTEGER,
name TEXT,
subreddit_type TEXT,
subscribers INT,
title TEXT,
whitelist_status TEXT    
);

create table submissions(
    downs INT,
    url TEXT,
    id TEXT,
    edited BOOLEAN,
    num_reports INT,
    created_utc INT,
    name TEXT,
    title TEXT,
    author TEXT,
    permalink TEXT,
    num_comments INT,
    likes BOOLEAN,
    subreddit_id TEXT,
    ups INT
);