-- có 2 giải pháp DDL để xử lý bài toán này : 1 là thay đổi trực tiếp, 2 là Thêm cột mới và sao chép
-- cách 1: đơn giản, khi chạy 2 triệu dòng , bảng sẽ bị khóa, ứng dụng ko thể ghi dữ liệu mới ==> dễ gây sập ứng dụng, rủi ro cao nếu quá trình đang chạy bị ngắt quãng
-- cách 2: Phức tạp hơn, có thể cập nhật theo từng đợt nên an toàn hơn , dữ liệu cũ vẫn còn cho đến bước cuối cùng
-- nếu có thời gian bảo trì thì dùng cách 1:
ALTER TABLE USERS
MODIFY COLUMN Phone VARCHAR(15);

-- nếu ko có thời gian bảo trì thì dùng cách 2:
ALTER TABLE USERS
ADD COLUMN newPhone VARCHAR(15);

-- sau đó sao chép dữ liệu từ cột Phone sang newPhone

ALTER TABLE USERS 
DROP COLUMN Phone;

ALTER TABLE USERS 
RENAME COLUMN Phone_new TO Phone;