-- ================================================================
-- Mini_Project DB v2  (DBeaver 에서 위에서부터 한 문장씩 Ctrl + Enter)
--   v2 변경 (2026-12-01) : 할 일(tbl_todo) 에서 날짜(todoDate) 를 없앰
--     → 할 일은 날짜 구분 없이 한 목록 (추가한 순서대로)
--     → 이미 v1 DB 가 있으면 "3. 할 일 테이블" 의 [v1 → v2 바꾸기] 만 실행
--   회원 · 메모 · 할 일 · 한 줄 일기 · 헤어샵 예약
--   날짜 입력 형식 : 00-00-00 (예: 26-10-10)  → DB 에는 date 로 저장
--     넣을 때   str_to_date('26-10-10', '%y-%m-%d')
--     꺼낼 때   date_format(reservationDate, '%y-%m-%d')
-- ================================================================

-- 0. 사전 확인 : auto_increment 증가값이 1인지 확인 (1이 아니면 아래 set 실행 후 DBeaver 재연결)
select @@global.auto_increment_increment, @@session.auto_increment_increment;
-- set GLOBAL auto_increment_increment = 1;
-- set auto_increment_increment = 1;

show databases;

create database db_mini_project;

show databases;

use db_mini_project;


-- 1. 회원 테이블 ------------------------------------
--    MAIL, PHONE 은 비어 있어도 가입 가능 (null 허용)
create table tbl_member(
   memNo         int            auto_increment                                       comment '회원번호',
   memId         varchar(20)    unique not null                                      comment '회원아이디',
   memPw         varchar(20)    not null                                             comment '회원비밀번호 (4자 이상)',
   memMail       varchar(50)                                                         comment '회원메일 (선택)',
   memPhone      varchar(30)                                                         comment '회원연락처 (선택)',
   memRegDate    timestamp      default current_timestamp                            comment '회원등록일',
   memModDate    timestamp      default current_timestamp on update current_timestamp comment '회원수정일',
   primary key(memNo)
);

show tables;
desc tbl_member;
select * from tbl_member;

insert into tbl_member(memId, memPw, memMail, memPhone)
values('gildong', '1234', 'gildong@gmail.com', '010-1234-5678');

insert into tbl_member(memId, memPw, memMail, memPhone)
values('chanho', '0000', 'chanho@naver.com', '010-0000-5111');

-- 메일 · 연락처 없이 가입한 회원 (선택 항목 확인용)
insert into tbl_member(memId, memPw)
values('saeri', '1111');


-- 2. 메모 테이블 ------------------------------------
create table tbl_memo(
   memoNo        int            auto_increment                                       comment '메모번호',
   memId         varchar(20)    not null                                             comment '작성자아이디',
   memoTitle     varchar(100)   not null                                             comment '메모제목',
   memoContent   varchar(3000)  not null                                             comment '메모내용',
   memoRegDate   timestamp      default current_timestamp                            comment '메모등록일',
   memoModDate   timestamp      default current_timestamp on update current_timestamp comment '메모수정일',
   primary key(memoNo)
);

desc tbl_memo;
select * from tbl_memo;

-- (샘플 메모 없음 : 화면에서 작성)


-- 3. 할 일 테이블 ------------------------------------
--    한 줄 = 할 일 1개. 날짜 없이 내 할 일을 한 목록으로 보여줌 (todoNo 순 = 추가한 순서)

--    [v1 → v2 바꾸기] 이미 v1 tbl_todo (todoDate 있음) 가 있을 때만 아래 둘 중 하나 실행
--      ① 할 일 데이터를 지우고 새로 만들기 : drop table tbl_todo;  → 아래 create table 실행
--      ② 데이터를 남기고 날짜 칸만 지우기 : alter table tbl_todo drop column todoDate;
create table tbl_todo(
   todoNo        int            auto_increment                                       comment '할일번호',
   memId         varchar(20)    not null                                             comment '회원아이디',
   todoContent   varchar(200)   not null                                             comment '할일내용',
   todoChecked   int            not null default 0                                   comment '완료여부 (0 미완료 / 1 완료)',
   todoRegDate   timestamp      default current_timestamp                            comment '할일등록일',
   todoModDate   timestamp      default current_timestamp on update current_timestamp comment '할일수정일',
   primary key(todoNo)
);

desc tbl_todo;
select * from tbl_todo;

-- (샘플 할 일 없음 : 화면에서 추가)


-- 4. 한 줄 일기 테이블 (diaryServicePjt 와 같은 구조) ------------------------------------
create table tbl_diary(
   diaryNo       int            auto_increment                                       comment '일기번호',
   diaryWord     varchar(100)   not null                                             comment '한줄일기',
   memId         varchar(20)    not null                                             comment '작성자아이디',
   diaryRegDate  timestamp      default current_timestamp                            comment '일기등록일',
   diaryModDate  timestamp      default current_timestamp on update current_timestamp comment '일기수정일',
   primary key(diaryNo)
);

desc tbl_diary;
select * from tbl_diary;

-- (샘플 일기 없음 : 화면에서 작성)


-- 5. 헤어샵 테이블 (기준 데이터 4곳) ------------------------------------
create table tbl_hairshop(
   hairshopNo     int            auto_increment    comment '헤어샵번호',
   hairshopName   varchar(50)    not null          comment '헤어샵이름',
   hairshopAddr   varchar(100)                     comment '헤어샵주소',
   hairshopPhone  varchar(30)                      comment '헤어샵연락처',
   primary key(hairshopNo)
);

desc tbl_hairshop;
select * from tbl_hairshop;

insert into tbl_hairshop(hairshopName, hairshopAddr, hairshopPhone) values('A헤어샵', 'AAA시 aaa구 101', '02-111-1111');
insert into tbl_hairshop(hairshopName, hairshopAddr, hairshopPhone) values('B헤어샵', 'BBB시 bbb구 202', '02-222-2222');
insert into tbl_hairshop(hairshopName, hairshopAddr, hairshopPhone) values('C헤어샵', 'CCC시 ccc구 303', '02-333-3333');
insert into tbl_hairshop(hairshopName, hairshopAddr, hairshopPhone) values('D헤어샵', 'DDD시 ddd구 404', '02-444-4444');


-- 6. 디자이너 테이블 (기준 데이터 : 헤어샵당 3명) ------------------------------------
--    헤어샵 insert 를 먼저 해야 hairshopNo 1 ~ 4 가 맞아요
create table tbl_designer(
   designerNo     int            auto_increment    comment '디자이너번호',
   hairshopNo     int            not null          comment '소속헤어샵번호',
   designerName   varchar(50)    not null          comment '디자이너이름',
   primary key(designerNo)
);

desc tbl_designer;
select * from tbl_designer;

insert into tbl_designer(hairshopNo, designerName) values(1, 'A-디자이너1');
insert into tbl_designer(hairshopNo, designerName) values(1, 'A-디자이너2');
insert into tbl_designer(hairshopNo, designerName) values(1, 'A-디자이너3');
insert into tbl_designer(hairshopNo, designerName) values(2, 'B-디자이너1');
insert into tbl_designer(hairshopNo, designerName) values(2, 'B-디자이너2');
insert into tbl_designer(hairshopNo, designerName) values(2, 'B-디자이너3');
insert into tbl_designer(hairshopNo, designerName) values(3, 'C-디자이너1');
insert into tbl_designer(hairshopNo, designerName) values(3, 'C-디자이너2');
insert into tbl_designer(hairshopNo, designerName) values(3, 'C-디자이너3');
insert into tbl_designer(hairshopNo, designerName) values(4, 'D-디자이너1');
insert into tbl_designer(hairshopNo, designerName) values(4, 'D-디자이너2');
insert into tbl_designer(hairshopNo, designerName) values(4, 'D-디자이너3');


-- 7. 예약 테이블 (같은 디자이너 + 날짜 + 시간 중복 불가) ------------------------------------
--    예약 시간 : 10:00 ~ 18:00, 1시간 간격 (9개)
create table tbl_reservation(
   reservationNo       int            auto_increment                                       comment '예약번호',
   memId               varchar(20)    not null                                             comment '예약회원아이디',
   designerNo          int            not null                                             comment '디자이너번호',
   reservationDate     date           not null                                             comment '예약날짜',
   reservationTime     time           not null                                             comment '예약시간 (10:00 ~ 18:00)',
   reservationRegDate  timestamp      default current_timestamp                            comment '예약등록일',
   reservationModDate  timestamp      default current_timestamp on update current_timestamp comment '예약수정일',
   primary key(reservationNo),
   unique(designerNo, reservationDate, reservationTime)
);

desc tbl_reservation;
select * from tbl_reservation;

-- 중복 확인 테스트 : 같은 디자이너/날짜/시간으로 2번 insert 하면 두 번째는 Duplicate entry 오류 (정상)


show tables;     -- 7개


-- ================================================================
-- 아래는 Dao 에서 사용할 SQL (기능을 만들 때 그 부분만 DBeaver 에서 먼저 실행해 보기)
-- ⚠️ 한 번에 전부 실행하지 마세요. 데이터가 바뀌거나 지워져요.
-- ================================================================

-- [MemberDao] -----------------------------------------
-- SQL-01 아이디 중복 확인
select count(*) cnt from tbl_member where memId = 'gildong';

-- SQL-02 회원가입 (메일 · 연락처는 비어 있으면 null 로)
-- insert into tbl_member(memId, memPw, memMail, memPhone) values('test01', '1234', null, null);

-- SQL-03 로그인 / 비밀번호 재인증 / 회원정보 조회
select * from tbl_member where memId = 'gildong';

-- SQL-04 회원정보 수정 (비밀번호 포함)
update tbl_member set memPw = '5678', memMail = 'gildong@naver.com', memPhone = '010-9999-8888' where memId = 'gildong';

-- SQL-05 회원정보 수정 (새 비밀번호를 비우면 기존 비밀번호 유지)
update tbl_member set memMail = 'gildong@gmail.com', memPhone = '010-1234-5678' where memId = 'gildong';

-- SQL-06 회원탈퇴 : 회원의 데이터 먼저 → 회원 마지막
delete from tbl_memo where memId = 'saeri';
delete from tbl_todo where memId = 'saeri';
delete from tbl_diary where memId = 'saeri';
delete from tbl_reservation where memId = 'saeri';
delete from tbl_member where memId = 'saeri';


-- [MemoDao] -----------------------------------------
-- SQL-07 메모 목록 (최신순)
select * from tbl_memo where memId = 'gildong' order by memoRegDate desc, memoNo desc;

-- SQL-08 메모 저장
-- insert into tbl_memo(memId, memoTitle, memoContent) values('gildong', '제목', '내용');

-- SQL-09 메모 상세 · 수정 화면 (본인 메모만)
select * from tbl_memo where memoNo = 1 and memId = 'gildong';

-- SQL-10 메모 수정 (본인 메모만)
update tbl_memo set memoTitle = '수정제목', memoContent = '수정내용' where memoNo = 1 and memId = 'gildong';

-- SQL-11 메모 삭제 (본인 메모만)
delete from tbl_memo where memoNo = 1 and memId = 'gildong';


-- [TodoDao] -----------------------------------------
-- (v2 : SQL-12 오늘 날짜 · SQL-16 수정 화면용 1개 · SQL-19 날짜 목록 은 삭제 — 날짜 · 수정 화면이 없어짐)

-- SQL-13 내 할 일 목록 (추가한 순서)
select todoNo, memId, todoContent, todoChecked, todoRegDate, todoModDate
from tbl_todo
where memId = 'gildong'
order by todoNo;

-- SQL-14 할 일 추가
-- insert into tbl_todo(memId, todoContent) values('gildong', '물 2L 마시기');

-- SQL-15 완료 체크 / 해제 (본인 할 일만)
update tbl_todo set todoChecked = 1 where todoNo = 1 and memId = 'gildong';

-- SQL-17 할 일 내용 수정 (본인 할 일만)
update tbl_todo set todoContent = '물 3L 마시기' where todoNo = 1 and memId = 'gildong';

-- SQL-18 할 일 삭제 (본인 할 일만)
delete from tbl_todo where todoNo = 1 and memId = 'gildong';


-- [DiaryDao] (diaryServicePjt + 수정 · 삭제) -----------------------------------------
-- SQL-20 일기 저장
-- insert into tbl_diary(diaryWord, memId) values('오늘은 맑음', 'gildong');

-- SQL-21 내 일기 목록 (회원 정보 join, 최신순)
select * from tbl_diary td
join tbl_member tm
on td.memId = tm.memId
where td.memId = 'gildong'
order by td.diaryRegDate desc, td.diaryNo desc;

-- SQL-22 수정 화면용 일기 1개 (본인 일기만)
select * from tbl_diary where diaryNo = 1 and memId = 'gildong';

-- SQL-23 일기 수정 (본인 일기만)
update tbl_diary set diaryWord = '수정한 한 줄 일기' where diaryNo = 1 and memId = 'gildong';

-- SQL-24 일기 삭제 (본인 일기만)
delete from tbl_diary where diaryNo = 1 and memId = 'gildong';


-- [ReservationDao] -----------------------------------------
-- SQL-25 헤어샵 목록
select * from tbl_hairshop order by hairshopNo;

-- SQL-26 선택한 헤어샵의 디자이너 목록
select * from tbl_designer where hairshopNo = 1 order by designerNo;

-- SQL-27 선택한 헤어샵 · 디자이너 정보 (시간 선택 화면 상단 출력 + 소속 확인)
select * from tbl_designer d
join tbl_hairshop h
on d.hairshopNo = h.hairshopNo
where d.designerNo = 1 and d.hairshopNo = 1;

-- SQL-28 그 디자이너 · 날짜에 이미 예약된 시간 (선택 목록에서 빼기)
select time_format(reservationTime, '%H:%i') reservationTime
from tbl_reservation
where designerNo = 1 and reservationDate = str_to_date('26-12-05', '%y-%m-%d');

-- SQL-29 중복 예약 확인 (예약 변경 때는 자기 예약 번호를 빼고 셈, 새 예약은 0)
select count(*) cnt from tbl_reservation
where designerNo = 1 and reservationDate = str_to_date('26-12-05', '%y-%m-%d') and reservationTime = '14:00' and reservationNo != 0;

-- SQL-30 예약 등록
-- insert into tbl_reservation(memId, designerNo, reservationDate, reservationTime)
-- values('gildong', 1, str_to_date('26-12-05', '%y-%m-%d'), '14:00');

-- SQL-31 나의 예약 목록 (예약 → 디자이너 → 헤어샵 join, 날짜 · 시간 순)
select r.reservationNo, r.memId, r.designerNo,
       date_format(r.reservationDate, '%y-%m-%d') reservationDate,
       time_format(r.reservationTime, '%H:%i') reservationTime,
       d.designerName, h.hairshopNo, h.hairshopName
from tbl_reservation r
join tbl_designer d
on r.designerNo = d.designerNo
join tbl_hairshop h
on d.hairshopNo = h.hairshopNo
where r.memId = 'gildong'
order by r.reservationDate, r.reservationTime;

-- SQL-32 수정할 예약 1개 (본인 예약만)
select r.reservationNo, r.memId, r.designerNo,
       date_format(r.reservationDate, '%y-%m-%d') reservationDate,
       time_format(r.reservationTime, '%H:%i') reservationTime,
       d.designerName, h.hairshopNo, h.hairshopName
from tbl_reservation r
join tbl_designer d
on r.designerNo = d.designerNo
join tbl_hairshop h
on d.hairshopNo = h.hairshopNo
where r.reservationNo = 1 and r.memId = 'gildong';

-- SQL-33 예약 수정 (본인 예약만, 같은 시간이 이미 있으면 Duplicate entry)
update tbl_reservation
set designerNo = 2, reservationDate = str_to_date('26-12-06', '%y-%m-%d'), reservationTime = '16:00'
where reservationNo = 1 and memId = 'gildong';

-- SQL-34 예약 삭제 (본인 예약만)
delete from tbl_reservation where reservationNo = 1 and memId = 'gildong';
