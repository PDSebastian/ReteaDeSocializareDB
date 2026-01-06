create database SocialMediaDB;
use SocialMediaDB;


create  table users(
  id int auto_increment primary key ,
  username varchar(200),
  createdAt timestamp


);
select *from users;
create table photos(
    id int auto_increment primary key ,
    imageUrl varchar(200),
    userID int,
    createdAt timestamp,
    foreign key (userID) references users(id)

);

create table comments(
    id int auto_increment primary key ,
    commentText varchar(200),
    photoID int,
    userID int,
    createdAt timestamp,
    foreign key (photoID) references photos(id),
    foreign key (userID) references users(id)

);
create table likes(
    userId int primary key ,
    photoID int primary key ,
    createdAt timestamp,
    foreign key (userId) references users(id),
    foreign key (photoID) references photos(id)



);
create table follows(
    followerID int primary key ,
    followeeID int primary key ,
    cratedAt timestamp,
    foreign key (followerID) references  users(id),
    foreign key (followeeID) references users(id)



);
create table tags(
    id int auto_increment primary key ,
    tagName varchar(200),
    createdAt timestamp


);
create table photoTags(
    photoID int primary key ,
    tagID int primary key ,
    foreign key (photoID) references photos(id),
    foreign key (tagID) references tags(id)




);
INSERT INTO users (id, username, createdAt) VALUES
(1, 'ana.popescu',     '2025-01-01 10:00:00'),
(2, 'ion.ionescu',     '2025-01-02 11:15:00'),
(3, 'maria.stan',      '2025-01-03 09:30:00'),
(4, 'andrei.popa',     '2025-01-04 14:45:00'),
(5, 'elena.dumitru',   '2025-01-05 16:20:00'),
(6, 'mihai.georgescu', '2025-01-06 08:10:00'),
(7, 'ioana.marin',     '2025-01-07 12:00:00'),
(8, 'alex.vasilescu',  '2025-01-08 18:40:00'),
(9, 'cristina.radu',   '2025-01-09 13:55:00'),
(10,'bogdan.enache',   '2025-01-10 17:30:00');

INSERT INTO photos (id, imageUrl, userID, createdAt) VALUES
(1, 'img1.jpg', 1, '2025-01-01 10:00:00'),
(2, 'img2.jpg', 2, '2025-01-02 11:00:00'),
(3, 'img3.jpg', 3, '2025-01-03 12:00:00'),
(4, 'img4.jpg', 4, '2025-01-04 13:00:00'),
(5, 'img5.jpg', 5, '2025-01-05 14:00:00'),
(6, 'img6.jpg', 6, '2025-01-06 15:00:00'),
(7, 'img7.jpg', 7, '2025-01-07 16:00:00'),
(8, 'img8.jpg', 8, '2025-01-08 17:00:00'),
(9, 'img9.jpg', 9, '2025-01-09 18:00:00'),
(10,'img10.jpg',10,'2025-01-10 19:00:00');

INSERT INTO comments (id, commentText, photoID, userID, createdAt) VALUES
(1, 'Super poza!', 1, 2, '2025-01-02 10:10:00'),
(2, 'Imi place!', 2, 3, '2025-01-03 11:10:00'),
(3, 'Foarte tare', 3, 4, '2025-01-04 12:10:00'),
(4, 'Nice!', 4, 5, '2025-01-05 13:10:00'),
(5, 'Wow', 5, 6, '2025-01-06 14:10:00'),
(6, 'Excelent', 6, 7, '2025-01-07 15:10:00'),
(7, 'Fain', 7, 8, '2025-01-08 16:10:00'),
(8, 'Top', 8, 9, '2025-01-09 17:10:00'),
(9, '🔥', 9, 10,'2025-01-10 18:10:00'),
(10,'Superb',10, 1, '2025-01-11 19:10:00');

INSERT INTO likes (userId, photoID, createdAt) VALUES
(1, 2, '2025-01-02 10:30:00'),
(2, 3, '2025-01-03 11:30:00'),
(3, 4, '2025-01-04 12:30:00'),
(4, 5, '2025-01-05 13:30:00'),
(5, 6, '2025-01-06 14:30:00'),
(6, 7, '2025-01-07 15:30:00'),
(7, 8, '2025-01-08 16:30:00'),
(8, 9, '2025-01-09 17:30:00'),
(9,10, '2025-01-10 18:30:00'),
(10,1, '2025-01-11 19:30:00');

INSERT INTO follows (followerID, foloweeID, cratedAt) VALUES
(1, 2, '2025-01-01 09:00:00'),
(2, 3, '2025-01-02 09:00:00'),
(3, 4, '2025-01-03 09:00:00'),
(4, 5, '2025-01-04 09:00:00'),
(5, 6, '2025-01-05 09:00:00'),
(6, 7, '2025-01-06 09:00:00'),
(7, 8, '2025-01-07 09:00:00'),
(8, 9, '2025-01-08 09:00:00'),
(9,10, '2025-01-09 09:00:00'),
(10,1,'2025-01-10 09:00:00');


INSERT INTO tags (id, tagName, createdAt) VALUES
(1, 'natura', '2025-01-01 08:00:00'),
(2, 'oras', '2025-01-02 08:00:00'),
(3, 'portret', '2025-01-03 08:00:00'),
(4, 'vacanta', '2025-01-04 08:00:00'),
(5, 'iarna', '2025-01-05 08:00:00'),
(6, 'vara', '2025-01-06 08:00:00'),
(7, 'munte', '2025-01-07 08:00:00'),
(8, 'mare', '2025-01-08 08:00:00'),
(9, 'apus', '2025-01-09 08:00:00'),
(10,'noapte','2025-01-10 08:00:00');

INSERT INTO photoTags (photoID, tagID) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10,10);
#index:
create index idx_userName on users(username);
create index idx_photosCreatedAt on photos(createdAt);

create index idx_commntsPhotos on comments(photoID);
create index idx_likePhotos on likes(userId);
create index idx_follweeUser on follows( foloweeID);
create index idx_followerUser on follows(followerID);
create index idx_photoTags on photoTags(photoID);
create index idx_tagName on tags(tagName);

# proceduri
delimiter //
create procedure addUser(in newId int, in newUserName varchar(200))
begin
    insert into users(id, username, createdAt)  values (newId,newUserName,now() );

end;
delimiter ;

call  addUser(11,'Andrei');

delimiter //
create procedure postPhotos(in pUserId int,in photoURL  varchar(200))
begin
  insert into photos(userID,imageUrl) values (pUserId,photoURL);

end //
delimiter ;

delimiter //
create procedure addComment(in photoUSerId int, in PhotoID int, in comment varchar(200))
begin
    insert into comments(commentText, photoID, userID) values (comment, photoID,photoUSerId);

end //
delimiter ;
call addComment(12,33,'Da');


delimiter //
create procedure likePhoto(in photoUserID int, in PhotoID int)
begin
    insert into likes (userId,photoID,createdAt) values (photoUserID,PhotoID,now());

end //
delimiter ;
call likePhoto(5,6);

delimiter //
create procedure deleteComment(in CommentID int, in photoUserID int)
begin
    delete  from comments where id=CommentID and comments.userID=photoUserID;

end //
delimiter ;
call deleteComment(2,2);

delimiter //
create procedure deletePhoto(in photoid int)
begin
    delete from likes where photoID=photoid;
    delete from comments where photoID=photoid;
    delete from  photoTags where photoID=photoid;
    delete from photos where id=photoid;


end //
delimiter ;
call deletePhoto(4);

delimiter //
create procedure deleteUser(in UserID int)
begin
 delete from likes where userId=UserID;
 delete  from comments where userID=UserID;
 delete from photoTags where  userID=UserID;
 delete from follows where  userID=UserID;
 delete from photos where  userID=UserID;
 delete from users where id=UserID;


end //
delimiter ;
call deleteUser(4);

delimiter //
create procedure followUser(in followerID int, in followee int)
begin
    insert into  follows( followerID, foloweeID) values (followerID, foloweeID);


end //
delimiter ;
call followUser(1,5);
# view-uri
delimiter //
create view totalPhotoLikes as
select likes.photoID, count(* ) as totalLikes from likes group by photoID;
select *from totalPhotoLikes;
delimiter ;

create view totalPhotoComments as select comments.photoID, count(*) as totalComments from comments group by photoID;
select *from totalPhotoComments;

create view usersPostPhoto as
select users.username , photos.imageUrl,photos.createdAt from users left join photos on users.id = photos.userID;
select * from usersPostPhoto;
# functii
delimiter //
create function getMostPopularPhoto(photoId int)
returns int
deterministic
begin
   declare popularPhoto int;
    declare ctLikes int;
    declare ctComments int;
   select count(*) into ctLikes from likes where photoID=photoId;
   select count(*)into ctComments from comments where photoID=photoId;
   set popularPhoto=ctLikes+ctComments;
    return popularPhoto;

end;
delimiter ;
select getMostPopularPhoto(4) from photos;
delimiter //
create function getUserActivity(userId int)
returns varchar(200)
deterministic
begin
    declare ctPhoto int;
    declare activity varchar(200);
    select count(*) into ctPhoto from photos where userID=userId;
    if(ctPhoto=0) then set activity='INACTIV';
        elseif (ctPhoto>5) then set activity='ACTIV';
    end if;
    return activity;


end //
delimiter ;
select getUserActivity(10);
delimiter //