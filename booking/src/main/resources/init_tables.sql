create table train_mst (
    train_no int primary key,
    train_name varchar(100) not null,
    train_type varchar(5) not null,
    source varchar(100) not null,
    desitnation varchar(100) not null,
    arrival_time time,
    departure_time time,
    total_seats int,
    total_buggy int,
    running_days varchar(20) not null
)

