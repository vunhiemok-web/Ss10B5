USE SESSION_10;

CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

INSERT INTO Records_North
VALUES
(1, 'Nguyen Van A', 'Flu', '2026-04-28'),
(2, 'Tran Thi C', 'Covid-19', '2026-04-29'),
(3, 'Le Van D', 'Diabetes', '2026-04-30');

INSERT INTO Records_South
VALUES
(1, 'Le Thi B', 'Cold', '2026-04-28'),
(4, 'Pham Van E', 'Hypertension', '2026-05-01'),
(5, 'Hoang Thi F', 'Asthma', '2026-05-02');

CREATE VIEW National_Record_View 
AS
SELECT
    Record_ID, Patient_Name, Diagnosis, Record_Date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT
    Record_ID, Patient_Name, Diagnosis, Record_Date,
    'South' AS Branch_Name
FROM Records_South;

SELECT *
FROM National_Record_View;

SELECT	
    Record_ID,
    COUNT(*) AS Total_Record
FROM National_Record_View
GROUP BY Record_ID
HAVING COUNT(*) > 1;


-- UNION ALL:
-- - Gộp dữ liệu từ 2 bảng
-- - Không loại bỏ dòng trùng
-- - Không làm mất dữ liệu
-- - Hiển thị đầy đủ cả 2 bản ghi có cùng Record_ID

-- Ví dụ:
-- Record_ID = 1 tồn tại ở:
-- - North
-- - South

-- => View sẽ hiển thị cả hai dòng.

-- Nếu dùng UNION thay vì UNION ALL:
-- - MySQL sẽ loại bỏ các dòng trùng hoàn toàn
-- - Tốn thêm chi phí xử lý
-- - Có nguy cơ mất dữ liệu nếu dữ liệu giống nhau 100%

-- Trong bài toán đa chi nhánh:
-- => Nên dùng UNION ALL
-- vì:
-- - nhanh hơn
-- - không mất dữ liệu
-- - phù hợp hệ thống phân mảnh dữ liệu
