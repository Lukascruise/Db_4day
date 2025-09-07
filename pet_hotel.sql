-- 데이터베이스를 생성
-- 이 스크립트를 처음 실행할 때만 필요
CREATE DATABASE pet_hotel_db;

-- 작업할 데이터베이스를 선택
-- 이 이후의 모든 명령어는 이 데이터베이스 안에서 실행
USE pet_hotel_db;

---

-- 반려동물 주인 정보를 저장하는 테이블
CREATE TABLE PetOwners (
    -- 주인을 고유하게 식별하는 기본 키 (Primary Key)
    OwnerID INT PRIMARY KEY AUTO_INCREMENT,
    -- 주인의 이름 (필수 입력)
    OwnerName VARCHAR(50) NOT NULL,
    -- 주인의 연락처 (중복 불가)
    ContactNumber VARCHAR(20) UNIQUE,
    -- 주인의 이메일 주소 (중복 불가)
    Email VARCHAR(100) UNIQUE
);

---

-- 반려동물 정보를 저장하는 테이블
-- 한 명의 주인(PetOwners)이 여러 반려동물을 가질 수 있음 결과는 주인에게 연결
CREATE TABLE Pets (
    -- 반려동물을 고유하게 식별하는 기본 키
    PetID INT PRIMARY KEY AUTO_INCREMENT,
    -- 주인을 참조하는 외래 키 (Foreign Key). 이 반려동물이 어떤 주인에게 속하는지 연결
    OwnerID INT NOT NULL,
    -- 반려동물의 이름
    PetName VARCHAR(50) NOT NULL,
    -- 반려동물의 종(Species)
    Species VARCHAR(50),
    -- 반려동물의 생년월일
    DateOfBirth DATE,
    -- 외래 키 제약 조건: Pets.OwnerID는 PetOwners.OwnerID를 연결.
    CONSTRAINT fk_pets_owners 
        FOREIGN KEY (OwnerID) REFERENCES PetOwners(OwnerID)
);

---

-- 호텔 객실 정보를 저장하는 테이블
-- 각 객실은 고유한 번호와 타입을 가짐
CREATE TABLE Rooms (
    -- 객실을 고유하게 식별하는 기본 키
    RoomID INT PRIMARY KEY AUTO_INCREMENT,
    -- 객실의 고유 번호 (중복 불가)
    RoomNumber VARCHAR(10) UNIQUE NOT NULL,
    -- 객실의 타입 (예: Standard, Suite)
    RoomType VARCHAR(20),
    -- 객실의 최대 수용 인원
    Capacity INT,
    -- 객실의 1박당 가격
    Price DECIMAL(10, 2)
);

---

-- 예약 시 선택할 수 있는 부가 서비스 정보를 저장
CREATE TABLE Services (
    -- 서비스를 고유하게 식별하는 기본 키
    ServiceID INT PRIMARY KEY AUTO_INCREMENT,
    -- 서비스의 이름
    ServiceName VARCHAR(50) NOT NULL,
    -- 서비스의 가격
    Price DECIMAL(10, 2)
);

---

-- 예약 정보를 저장하는 가장 중요한 테이블
-- 반려동물, 객실, 주인 테이블을 참조하여 예약의 상세 정보를 담음
CREATE TABLE Reservations (
    -- 예약을 고유하게 식별하는 기본 키
    ReservationID INT PRIMARY KEY AUTO_INCREMENT,
    -- 예약한 반려동물(Pets)을 참조하는 외래 키
    PetID INT NOT NULL,
    -- 예약한 객실(Rooms)을 참조하는 외래 키
    RoomID INT NOT NULL,
    -- 예약한 주인(PetOwners)을 참조하는 외래 키
    OwnerID INT NOT NULL,
    -- 체크인 날짜 (필수 입력)
    CheckInDate DATE NOT NULL,
    -- 체크아웃 날짜 (필수 입력)
    CheckOutDate DATE NOT NULL,
    -- 총 예상 비용
    TotalCost DECIMAL(10, 2),
    -- 외래 키 제약 조건들
    CONSTRAINT fk_reservations_pets FOREIGN KEY (PetID) REFERENCES Pets(PetID),
    CONSTRAINT fk_reservations_rooms FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID),
    CONSTRAINT fk_reservations_owners FOREIGN KEY (OwnerID) REFERENCES PetOwners(OwnerID)
);

---

-- 예약(Reservations)과 서비스(Services) 간의 다대다(N:M) 관계를 연결하는 테이블
-- 한 예약에 여러 서비스가, 한 서비스가 여러 예약에 포함될 수 있기 때문에 필요
CREATE TABLE ReservationServices (
    -- 예약을 참조하는 외래 키
    ReservationID INT,
    -- 서비스를 참조하는 외래 키
    ServiceID INT,
    -- 두 컬럼을 합쳐 기본 키를 형성하여 예약-서비스 조합의 중복을 막음
    PRIMARY KEY (ReservationID, ServiceID),
    -- 외래 키 제약 조건들
    CONSTRAINT fk_rs_reservations FOREIGN KEY (ReservationID) REFERENCES Reservations(ReservationID),
    CONSTRAINT fk_rs_services FOREIGN KEY (ServiceID) REFERENCES Services(ServiceID)
);