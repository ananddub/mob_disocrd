
create table if not exists channel (
    id serial   primary key,
    unique_id   varchar(50) not null unique,
    name        varchar(100)                        not null,
    pic         varchar(255),
    description text,
    isGroup     boolean                             not null,
    created_at  timestamp default current_timestamp not null,
    updated_at  timestamp default current_timestamp not null
);

create table  if not exists permission (
    id serial   primary key,
    name        varchar(50) not null unique,
    description text,
    created_at  timestamp default current_timestamp not null,
    updated_at  timestamp default current_timestamp not null
);

create table  if not exists role (
    id serial   primary key,
    name        varchar(50) not null unique,
    description text,
    created_at  timestamp default current_timestamp not null,
    updated_at  timestamp default current_timestamp not null
);


create table  if not exists sync (
    id serial primary key,
    name      varchar(255) not null,
    last_sync timestamp    not null,
    isSyned   boolean      not null,
    status    varchar(50)  not null
);

create table  if not exists text_channel (
    id serial primary key,
    channel_id int not null references channel on delete cascade,
    topic       varchar(100),
    isArchived  boolean default false not null,
    archived_at timestamp,
    created_at  timestamp default current_timestamp not null
);

create table  if not exists user (
    id serial primary key,
    username varchar(50) not null unique,
    email varchar(100) not null unique,
    full_name   varchar(100),
    profile_pic varchar(255),
    is_main   boolean default false not null,
    bio         text,
    created_at  timestamp default current_timestamp not null,
    updated_at  timestamp default current_timestamp not null
);



create table if not exists freind (
    id serial primary key,
    user_id int  references user on delete cascade,
    friend_id int not null references user on delete cascade,
    is_accepted boolean default false not null,
    is_blocked  boolean default false not null,
    is_favorite boolean default false not null,
    is_rejected boolean default false not null,
    status varchar(50) not null,
    created_at timestamp default current_timestamp not null,
    updated_at timestamp default current_timestamp not null,
    unique (user_id, friend_id)
);

create table  if not exists channel_member (
    id serial primary key,
    channel_id int not null references channel on delete cascade,
    user_id int not null references user on delete cascade,
    role       varchar(50)                         not null,
    joined_at  timestamp default current_timestamp not null,
    unique (channel_id, user_id)
);

create table  if not exists message (
    id serial primary key,
    user_id int not null references user on delete cascade,
    sender_id int not null references user on delete cascade,
    reply_to_message_id int references message on delete set null,
    content             text                  not null,
    isRead              boolean default false not null,
    created_at         timestamp default current_timestamp not null,
    unique (user_id, sender_id)
);

create table  if not exists text_message (
    id serial primary key,
    text_channel_id int not null references text_channel on delete cascade,
    sender_id int not null references user on delete cascade,
    reply_to_message_id int references text_message on delete set null,
    content             text                                not null,
    sent_at             timestamp default current_timestamp not null,
    isEdited            boolean   default false             not null
    created_at         timestamp default current_timestamp not null,
);



create table  if not exists voice_channel (
    id serial primary key,
    channel_id int not null references channel on delete cascade, isActive boolean default false not null,
    started_at timestamp,
    ended_at   timestamp
);

create table  if not exists voice_chat (
    id serial primary key ,
    voice_channel_id int not null references voice_channel on delete cascade,
    user_id int not null references user on delete cascade,
    text TEXT not null,
    replay_to_message_id int references voice_chat on delete set null,
    joined_at       timestamp default current_timestamp not null,
    left_at         timestamp
    created_at      timestamp default current_timestamp not null
);
