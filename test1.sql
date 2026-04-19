create database BlogManager;
use BlogManager;

create table categories (
    category_id int primary key,
    category_name varchar(100) not null unique,
    category_description varchar(255),
    category_status int not null default 1
);

create table posts (
    post_id int primary key,
    post_title varchar(150) not null,
    post_content text not null,
    post_status int not null default 1,
    category_id int not null,
    created_at datetime,
    foreign key (category_id) references categories(category_id)
);

insert into categories (category_id, category_name, category_description, category_status)
values
('1','Cong nghe','Tin cong nghe','1'),
('2','The thao','Tin the thao','1'),
('3','Giai tri','Tin giai tri','1');

insert into posts (post_id, post_title, post_content, post_status, category_id, created_at)
values
('1','AI dang thay doi cong viec',
 'AI giup tu dong hoa nhieu cong viec va tang hieu suat.',
 '1','1','2025-01-01'),
('2','Smartphone nao dang mua nhat',
 'Nhieu nguoi uu tien may co pin tot, camera dep va gia hop ly.',
 '1','1','2025-01-02'),
('3','Ket qua tran dau hap dan',
 'Tran dau dien ra kich tinh voi nhieu ban thang dep mat.',
 '0','2','2025-01-03'),
('4','Nghe si ra mat san pham moi',
 'San pham moi nhanh chong thu hut su chu y cua cong chung.',
 '1','3','2025-01-04'),
('5','Bo phim gay chu y nam nay',
 'Bo phim vua ra mat da nhanh chong thu hut su quan tam cua khan gia nho noi dung hap dan va dien xuat tu nhien. Khong chi co hinh anh dep, phim con truyen tai thong diep y nghia ve tinh ban va su co gang trong cuoc song. Day la tac pham duoc danh gia cao va co kha nang dat doanh thu an tuong trong thoi gian toi.',
 '1','3','2025-01-05');
 
select post_id, post_title, post_content, post_status, category_id, created_at
from posts;

select post_id, post_title
from posts
where post_status = 1;

select post_id, post_title
from posts
where category_id = 1;

select post_title
from posts;

update posts
set post_title = 'Tieu de moi'
where post_id = 1;


set sql_safe_updates = 0;

update posts
set post_status = 0
where category_id = 2;


delete from posts
where post_status = 0;

delete from posts where category_id = 1;

delete from categories
where category_id = 1;