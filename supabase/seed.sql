-- Seed data for ResourceCategories
INSERT INTO "ResourceCategories" ("id", "name", "sortOrder") 
VALUES 
  (1, 'Đất đai', 2),
  (2, 'Khoáng sản', 1)
ON CONFLICT ("id") DO UPDATE SET 
  "name" = EXCLUDED."name",
  "sortOrder" = EXCLUDED."sortOrder";

-- Seed data for ResourceTypes
INSERT INTO "ResourceTypes" ("id", "nameHtml", "thumbnailListUrl", "thumbnailDetailUrl", "soilProfileUrl", "descriptionHtml", "categoryId") 
VALUES 
-- KHOÁNG SẢN (categoryId = 2)
(1, 'Cát xây dựng', 'https://images.unsplash.com/photo-1509233725247-49e657c54213?w=500', 'https://images.unsplash.com/photo-1509233725247-49e657c54213?w=1000', '', '<p>Cát xây dựng là vật liệu không thể thiếu trong ngành xây dựng, dùng để trộn bê tông, xây, trát và san lấp.</p>', 2),
(2, 'Đất sét làm gạch ngói', 'https://images.unsplash.com/photo-1516245834210-c4c142787335?w=500', 'https://images.unsplash.com/photo-1516245834210-c4c142787335?w=1000', '', '<p>Đất sét là loại khoáng sản có độ dẻo cao khi gặp nước, là nguyên liệu chính để sản xuất gạch, ngói và gốm sứ.</p>', 2),
(3, 'Đá ong', 'https://images.unsplash.com/photo-1576086213369-97a306d36557?w=500', 'https://images.unsplash.com/photo-1576086213369-97a306d36557?w=1000', '', '<p>Đá ong là loại đá tự nhiên được hình thành từ quá trình phong hóa mạnh mẽ của đá mẹ.</p>', 2),

-- ĐẤT ĐAI (categoryId = 1)
(4, 'Đất cát', 'https://images.unsplash.com/photo-1504151932400-72d4384f04b3?w=500', 'https://images.unsplash.com/photo-1504151932400-72d4384f04b3?w=1000', 'https://images.unsplash.com/photo-1504151932400-72d4384f04b3?w=800', '<p>Đất cát có thành phần cơ giới thô, khả năng giữ nước và phân bón kém.</p>', 1),
(5, 'Đất phù sa được bồi hàng năm của hệ thống sông Hồng', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=500', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=1000', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=800', '<p>Đây là loại đất vô cùng màu mỡ, được bồi đắp phù sa giàu dinh dưỡng hàng năm từ hệ thống sông Hồng.</p>', 1),
(6, 'Đất phù sa không được bồi', 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=500', 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=1000', 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=800', '<p>Loại đất này nằm ở các khu vực đê bao hoặc vùng cao hơn nên không còn được hưởng nguồn phù sa tươi mới hàng năm.</p>', 1),
(7, 'Đất xám bạc màu', 'https://images.unsplash.com/photo-1495107336217-39d847aeae27?w=500', 'https://images.unsplash.com/photo-1495107336217-39d847aeae27?w=1000', 'https://images.unsplash.com/photo-1495107336217-39d847aeae27?w=800', '<p>Đất xám bạc màu thường hình thành ở vùng chuyển tiếp giữa đồng bằng và miền núi.</p>', 1),
(8, 'Đất Feralit biến đổi', 'https://images.unsplash.com/photo-1508891015087-147320092288?w=500', 'https://images.unsplash.com/photo-1508891015087-147320092288?w=1000', 'https://images.unsplash.com/photo-1508891015087-147320092288?w=800', '<p>Loại đất này chịu ảnh hưởng của quá trình feralit nhưng đã bị biến đổi do tác động của khí hậu hoặc canh tác lâu ngày.</p>', 1),
(9, 'Đất phèn (Đất chua)', 'https://images.unsplash.com/photo-1471193945509-9ad0617afabf?w=500', 'https://images.unsplash.com/photo-1471193945509-9ad0617afabf?w=1000', 'https://images.unsplash.com/photo-1471193945509-9ad0617afabf?w=800', '<p>Đất phèn phổ biến ở vùng Đồng bằng sông Cửu Long, có độ pH thấp và hàm lượng sắt, nhôm cao gây độc cho cây.</p>', 1),
(10, 'Đất mặn ven biển', 'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=500', 'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=1000', 'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=800', '<p>Đất mặn hình thành do tác động của nước biển dâng hoặc xâm nhập mặn.</p>', 1),
(11, 'Đất đỏ Bazan', 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=500', 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=1000', 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=800', '<p>Đất đỏ bazan tập trung chủ yếu ở Tây Nguyên và Đông Nam Bộ, giàu chất hữu cơ và khoáng chất.</p>', 1),
(12, 'Đất đen trên đá badan', 'https://images.unsplash.com/photo-1524486361537-8ad15938e1a3?w=500', 'https://images.unsplash.com/photo-1524486361537-8ad15938e1a3?w=1000', 'https://images.unsplash.com/photo-1524486361537-8ad15938e1a3?w=800', '<p>Đất đen hình thành trên sản phẩm phong hóa của đá badan, có màu đen thẫm, độ phì nhiêu cực cao.</p>', 1),
(13, 'Đất mùn núi cao', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=500', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=1000', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=800', '<p>Đất nằm ở độ cao trên 2000m, nơi có khí hậu lạnh ẩm, quá trình phân hủy hữu cơ chậm tạo nên lớp mùn thô dày.</p>', 1),
(14, 'Đất nâu vàng trên phù sa cổ', 'https://images.unsplash.com/photo-1495107336217-39d847aeae27?w=500', 'https://images.unsplash.com/photo-1495107336217-39d847aeae27?w=1000', 'https://images.unsplash.com/photo-1495107336217-39d847aeae27?w=800', '<p>Hình thành trên nền phù sa cổ lâu đời, đất có cấu trúc ổn định nhưng nghèo mùn.</p>', 1),
(15, 'Đất thung lũng do sản phẩm dốc tụ', 'https://images.unsplash.com/photo-1444858291040-58fd7afac998?w=500', 'https://images.unsplash.com/photo-1444858291040-58fd7afac998?w=1000', 'https://images.unsplash.com/photo-1444858291040-58fd7afac998?w=800', '<p>Đất hình thành ở các vùng chân núi, thung lũng do quá trình rửa trôi và tích tụ từ các sườn dốc.</p>', 1)
ON CONFLICT ("id") DO UPDATE SET 
  "nameHtml" = EXCLUDED."nameHtml",
  "thumbnailListUrl" = EXCLUDED."thumbnailListUrl",
  "thumbnailDetailUrl" = EXCLUDED."thumbnailDetailUrl",
  "soilProfileUrl" = EXCLUDED."soilProfileUrl",
  "descriptionHtml" = EXCLUDED."descriptionHtml",
  "categoryId" = EXCLUDED."categoryId";

DO $$
DECLARE
    r_id INT;
    i INT;
    num_images INT;
BEGIN
    FOR r_id IN 1..15 LOOP
        num_images := floor(random() * (25 - 3 + 1) + 3);
        
        FOR i IN 1..num_images LOOP
            INSERT INTO "ImageGallery" ("imgUrl", "descriptionHtml", "resourceTypeId")
            VALUES (
                'https://picsum.photos/seed/' || r_id || '_' || i || '/1920/1080',
                '<p>Ảnh minh họa ' || i || ' cho tài nguyên ID ' || r_id || '</p>',
                r_id
            );
        END LOOP;
    END LOOP;
END $$;

SELECT setval(pg_get_serial_sequence('"ResourceCategories"', 'id'), coalesce(max(id), 1)) FROM "ResourceCategories";
SELECT setval(pg_get_serial_sequence('"ResourceTypes"', 'id'), coalesce(max(id), 1)) FROM "ResourceTypes";
SELECT setval(pg_get_serial_sequence('"ImageGallery"', 'id'), coalesce(max(id), 1)) FROM "ImageGallery";
