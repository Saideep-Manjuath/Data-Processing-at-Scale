alter table comments 
add constraint id_pk primary key(id);

alter table authors 
add constraint name_pk primary key(id);

alter table submissions
add constraint id_sub_pk primary key(id);

alter table subreddits 
add constraint name_red_pk primary key(id);

alter table subreddits 
add constraint name_uq unique(name);

alter table subreddits 
add constraint dis_name_uq unique(display_name);

alter table authors
add constraint name_fk unique(name);

alter table comments
add constraint id_fk foreign key(author) references authors(name); 

alter table comments
add constraint subreddit_id_fk foreign key(subreddit_id) references subreddits(name); 

alter table comments
add constraint subreddit_fk foreign key(subreddit) references subreddits(display_name); 

alter table submissions
add constraint submission_fk foreign key(subreddit_id) references subreddits(name);



