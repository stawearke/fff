create table events(eventID int auto_increment primary key, eventName varchar(30) not null, userID int not null, numTickets int not null default 0, avail int not null default 0, purchased int not null default 0);
create table users(userID int auto_increment primary key, userName varchar(30) not null);
create table transactions(transactionID int auto_increment primary key, eventID int not null, userID int not null, numTickets int not null, numTransfer int not null default 0, targetUserID int not null default 0);
create table tickets(ticketID int auto_increment primary key, eventID int not null, userID int not null, numTickets int not null default 1);
insert into users(userName) values('Demo');
insert into events(eventName,userID,numTickets,avail) values('Alcatraz',1,50,50),('Twin Peaks',1,30,30);
