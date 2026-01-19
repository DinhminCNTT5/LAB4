CREATE TABLE PHONGBAN (
    MaPhong NUMBER PRIMARY KEY,
    TenPhong VARCHAR2(50),
    TruongPhong NUMBER,
    NgayNhanChuc DATE
);

CREATE TABLE NHANVIEN (
    MaNV NUMBER PRIMARY KEY,
    HoNV VARCHAR2(50),
    TenNV VARCHAR2(50),
    NgaySinh DATE,
    DiaChi VARCHAR2(50),
    Phai VARCHAR2(10),
    Luong NUMBER,
    MaNQL NUMBER,
    Phong NUMBER,
    CONSTRAINT fk_nv_phong FOREIGN KEY (Phong)
        REFERENCES PHONGBAN(MaPhong)
);

CREATE TABLE DIADIEMPHONG (
    MaPhong NUMBER,
    DiaDiem VARCHAR2(50),
    CONSTRAINT pk_ddp PRIMARY KEY (MaPhong, DiaDiem),
    CONSTRAINT fk_ddp FOREIGN KEY (MaPhong)
        REFERENCES PHONGBAN(MaPhong)
);

CREATE TABLE DEAN (
    MaDA NUMBER PRIMARY KEY,
    TenDA VARCHAR2(50),
    DdiemDA VARCHAR2(50),
    Phong NUMBER,
    CONSTRAINT fk_dean FOREIGN KEY (Phong)
        REFERENCES PHONGBAN(MaPhong)
);

CREATE TABLE PHANCONG (
    MaNV NUMBER,
    MaDA NUMBER,
    ThoiGian NUMBER,
    CONSTRAINT pk_pc PRIMARY KEY (MaNV, MaDA),
    CONSTRAINT fk_pc_nv FOREIGN KEY (MaNV)
        REFERENCES NHANVIEN(MaNV),
    CONSTRAINT fk_pc_da FOREIGN KEY (MaDA)
        REFERENCES DEAN(MaDA)
);

CREATE TABLE THANNHAN (
    MaTN NUMBER PRIMARY KEY,
    HoTN VARCHAR2(50),
    TenTN VARCHAR2(50),
    Phai VARCHAR2(10),
    NgaySinh DATE
);

CREATE TABLE NVIEN_TNHAN (
    MaNV NUMBER,
    MaTN NUMBER,
    QuanHe VARCHAR2(50),
    CONSTRAINT pk_nvtn PRIMARY KEY (MaNV, MaTN),
    CONSTRAINT fk_nvtn_nv FOREIGN KEY (MaNV)
        REFERENCES NHANVIEN(MaNV),
    CONSTRAINT fk_nvtn_tn FOREIGN KEY (MaTN)
        REFERENCES THANNHAN(MaTN)
);

INSERT INTO PHONGBAN VALUES (1, 'Hành Chính', 1, DATE '2020-01-01');
INSERT INTO PHONGBAN VALUES (2, 'Tài Vụ', 2, DATE '2019-03-15');
INSERT INTO PHONGBAN VALUES (3, 'Kỹ Thuật', 3, DATE '2021-06-01');

INSERT INTO NHANVIEN VALUES
(1, 'Phạm', 'Huynh', DATE '1980-05-10', 'TP HCM', 'Nam', 1200000, NULL, 1);

INSERT INTO NHANVIEN VALUES
(2, 'Minh', 'Anh', DATE '2005-02-20', 'TP HCM', 'Nu', 900000, 1, 1);

INSERT INTO NHANVIEN VALUES
(3, 'Đình', 'Min', DATE '2005-03-11', 'Đà Nẵng', 'Nam', 800000, 1, 2);

INSERT INTO NHANVIEN VALUES
(4, 'Thành', 'Viên', DATE '2005-06-25', 'Bình Định', 'Nam', 1000000, 2, 2);

INSERT INTO NHANVIEN VALUES
(5, 'Diễm', 'Kiều', DATE '2005-03-11', 'TP HCM', 'Nu', 600000, 3, 3);

INSERT INTO NHANVIEN VALUES
(6, 'Phạm', 'Lan', DATE '1998-09-09', 'Cần Thơ', 'Nu', 600000, 3, 3);

UPDATE PHONGBAN SET TruongPhong = 1 WHERE MaPhong = 1;
UPDATE PHONGBAN SET TruongPhong = 2 WHERE MaPhong = 2;
UPDATE PHONGBAN SET TruongPhong = 3 WHERE MaPhong = 3;

INSERT INTO DEAN VALUES (1, 'Quản Lý Nhân Sự', 'Bình Định', 1); 
INSERT INTO DEAN VALUES (2, 'Kế Toán Tổng Hợp', 'TP HCM', 2);
INSERT INTO DEAN VALUES (3, 'Phát Triển Phần Mềm', 'Đà Nẵng', 3);

INSERT INTO PHANCONG VALUES (1, 1, 40);
INSERT INTO PHANCONG VALUES (2, 1, 35);
INSERT INTO PHANCONG VALUES (2, 2, 20);
INSERT INTO PHANCONG VALUES (3, 2, 32);
INSERT INTO PHANCONG VALUES (4, 3, 28);
INSERT INTO PHANCONG VALUES (5, 3, 36);

INSERT INTO THANNHAN VALUES
(1, 'Phạm', 'Huynh', 'Nam', DATE '2010-04-01');

INSERT INTO THANNHAN VALUES
(2, 'Đình', 'Min', 'Nam', DATE '2015-06-12');

INSERT INTO THANNHAN VALUES
(3, 'Diễm', 'Kiều', 'Nu', DATE '2015-08-20');

INSERT INTO NVIEN_TNHAN VALUES (1, 1, 'Con');
INSERT INTO NVIEN_TNHAN VALUES (2, 2, 'Con');
INSERT INTO NVIEN_TNHAN VALUES (4, 3, 'Em');

COMMIT;

SELECT *
FROM NHANVIEN
WHERE TenNV = 'Huynh';

SELECT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen, nv.DiaChi
FROM NHANVIEN nv
JOIN PHONGBAN pb ON nv.Phong = pb.MaPhong
WHERE pb.TenPhong = 'Hành Chính';

SELECT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen, nv.DiaChi
FROM NHANVIEN nv
JOIN PHONGBAN pb ON nv.Phong = pb.MaPhong
WHERE pb.TenPhong IN ('Hành Chính', 'Tài Vụ');

SELECT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen, da.TenDA
FROM NHANVIEN nv
JOIN PHANCONG pc ON nv.MaNV = pc.MaNV
JOIN DEAN da ON pc.MaDA = da.MaDA;

SELECT da.MaDA, da.TenDA,
       pb.TenPhong,
       tp.MaNV AS MaTruongPhong,
       tp.HoNV || ' ' || tp.TenNV AS TenTruongPhong
FROM DEAN da
JOIN PHONGBAN pb ON da.Phong = pb.MaPhong
JOIN NHANVIEN tp ON pb.TruongPhong = tp.MaNV;

SELECT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen
FROM NHANVIEN nv
JOIN PHANCONG pc ON nv.MaNV = pc.MaNV
WHERE pc.MaDA = '01'
  AND pc.ThoiGian > 30;

SELECT DISTINCT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen
FROM NHANVIEN nv
JOIN NVIEN_TNHAN nt ON nv.MaNV = nt.MaNV
JOIN THANNHAN tn ON nt.MaTN = tn.MaTN
WHERE nv.TenNV = tn.TenTN;

SELECT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen
FROM NHANVIEN nv
JOIN PHONGBAN pb ON nv.Phong = pb.MaPhong
JOIN NHANVIEN tp ON pb.TruongPhong = tp.MaNV
WHERE tp.HoNV = 'Phạm'
  AND tp.TenNV = 'Huynh';

SELECT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen
FROM NHANVIEN nv
JOIN NHANVIEN ql ON nv.MaNQL = ql.MaNV
WHERE ql.HoNV = 'Phạm'
  AND ql.TenNV = 'Huynh';

SELECT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen
FROM NHANVIEN nv    
WHERE NOT EXISTS (
    SELECT *
    FROM DEAN da
    WHERE NOT EXISTS (
        SELECT *
        FROM PHANCONG pc
        WHERE pc.MaNV = nv.MaNV
          AND pc.MaDA = da.MaDA
    )
);

SELECT nv.MaNV, nv.HoNV || ' ' || nv.TenNV AS HoTen
FROM NHANVIEN nv
WHERE NOT EXISTS (
    SELECT *
    FROM PHANCONG pc
    WHERE pc.MaNV = nv.MaNV
);

SELECT AVG(Luong) AS LuongTB
FROM NHANVIEN;

SELECT AVG(Luong) AS LuongTB_Nam
FROM NHANVIEN
WHERE Phai = 'Nam';

SELECT COUNT(*) AS TongSoDeAn
FROM DEAN;

SELECT da.MaDA, da.TenDA, COUNT(pc.MaNV) AS SoNhanVien
FROM DEAN da
LEFT JOIN PHANCONG pc ON da.MaDA = pc.MaDA
GROUP BY da.MaDA, da.TenDA;

SELECT da.MaDA, da.TenDA, COUNT(nv.MaNV) AS SoNhanVienNu
FROM DEAN da
JOIN PHANCONG pc ON da.MaDA = pc.MaDA
JOIN NHANVIEN nv ON pc.MaNV = nv.MaNV
WHERE nv.Phai = 'Nu'
GROUP BY da.MaDA, da.TenDA;

UPDATE PHANCONG pc
SET pc.ThoiGian = pc.ThoiGian + 4
WHERE pc.MaNV IN (
    SELECT MaNV
    FROM NHANVIEN
    WHERE Phai = 'Nam'
);

DELETE FROM PHANCONG
WHERE MaNV IN (
    SELECT MaNV
    FROM NHANVIEN
    WHERE Luong < 500000
);

DELETE FROM NHANVIEN
WHERE Luong < 500000;

SELECT DISTINCT nv.MaNV,
       nv.HoNV || ' ' || nv.TenNV AS HoTen
FROM NHANVIEN nv
JOIN PHANCONG pc ON nv.MaNV = pc.MaNV;

SELECT nv.MaNV,
       nv.HoNV || ' ' || nv.TenNV AS HoTen
FROM NHANVIEN nv
WHERE NOT EXISTS (
    SELECT *
    FROM PHANCONG pc
    WHERE pc.MaNV = nv.MaNV
);

SELECT pc.MaNV,
       pc.MaDA,
       pc.ThoiGian
FROM PHANCONG pc
JOIN NHANVIEN nv ON pc.MaNV = nv.MaNV
WHERE nv.Phai = 'Nam';

SELECT pc.MaNV, pc.MaDA, pc.ThoiGian
FROM PHANCONG pc
JOIN NHANVIEN nv ON pc.MaNV = nv.MaNV
WHERE nv.Phai = 'Nam';
ROLLBACK;

SELECT *
FROM NHANVIEN
WHERE Luong < 500000;

SELECT MaNV,
       HoNV || ' ' || TenNV AS HoTen,
       Luong
FROM NHANVIEN
ORDER BY MaNV;
