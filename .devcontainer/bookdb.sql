-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 01, 2023 at 02:05 PM
-- Server version: 10.4.16-MariaDB
-- PHP Version: 7.3.24

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bookdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `blog`
--

CREATE TABLE `blog` (
  `id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `content` longtext COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8_unicode_ci DEFAULT NULL,
  `picture` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `description` longtext COLLATE utf8_unicode_ci DEFAULT NULL,
  `show_to_footer` bit(1) DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `created_at`, `created_by`, `display`, `name`, `updated_at`, `updated_by`, `description`, `show_to_footer`, `slug`) VALUES
(1, '2021-06-02 19:39:03', 1, b'1', 'Adventure', '2021-06-02 19:39:33', NULL, NULL, b'1', 'adventure'),
(3, '2021-06-10 03:58:56', 1, b'1', 'Mistery', '2021-06-10 03:58:56', NULL, '', b'1', 'mistery'),
(6, '2023-05-30 05:09:45', 5, b'1', 'Western Philosophy ', '2023-05-30 05:09:45', NULL, '', b'1', 'western-philosophy'),
(7, '2023-05-30 10:03:36', 5, b'1', 'Religin', '2023-05-30 10:03:36', NULL, NULL, b'1', 'religin'),
(8, '2023-05-30 10:04:01', 5, b'1', 'Spirituality', '2023-05-30 10:04:01', NULL, NULL, b'1', 'spirituality');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `district` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `note` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `provice` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `street` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `total` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `totalOriginalSalePrice` double DEFAULT NULL,
  `totalSalePrice` double DEFAULT NULL,
  `ward` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `created_at`, `created_by`, `display`, `name`, `updated_at`, `updated_by`, `district`, `note`, `phone`, `provice`, `street`, `total`, `totalOriginalSalePrice`, `totalSalePrice`, `ward`, `status`) VALUES
(12, '2021-09-24 18:00:07', 5, b'1', 'Name', '2021-09-24 18:00:07', 5, 'district', 'a', '0845555279', 'province', 'street', '5', 99, 90, 'ward', 0),
(13, '2023-05-30 05:06:22', 5, b'1', 'nhan', '2023-05-30 05:06:22', 5, 'district', 'no', '0845555279', 'province', NULL, '2', 37, 34, 'ward', 1),
(15, '2023-05-30 05:13:16', 9, b'1', 'Nguyen Thanh Vinh', '2023-05-30 05:13:16', 5, 'q7', NULL, '0344488761', 'Ho Chi Minh', NULL, '1', 187, 170, 'Tan Phong', 1),
(16, '2023-05-30 11:15:01', 9, b'1', 'NGUYỄN THANH VINH', '2023-05-30 11:15:01', 5, '12', 'vasdvasdv', '0344488761', 'Ho Chi Minh', NULL, '4', 114, 104, 'Tan Phong', 2),
(18, '2023-05-30 12:24:45', 5, b'1', 'Nguyễn Thanh Vinh', '2023-05-30 12:24:45', 5, '21', 'vasdvas', '0344488761', 'Ho Chi Minh', 'Number 6, Le Van Luong street, Tan Phong ward, 7 district', '4', 81, 74, 'vdsv', 0);

-- --------------------------------------------------------

--
-- Table structure for table `order_item`
--

CREATE TABLE `order_item` (
  `count` int(11) DEFAULT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `order_item`
--

INSERT INTO `order_item` (`count`, `order_id`, `product_id`) VALUES
(5, 12, 2),
(2, 13, 6),
(1, 15, 13),
(2, 16, 70),
(2, 16, 15),
(2, 18, 3),
(2, 18, 1);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `description` longtext COLLATE utf8_unicode_ci DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `price` double DEFAULT NULL,
  `showToHome` bit(1) DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `created_at`, `created_by`, `display`, `name`, `updated_at`, `updated_by`, `description`, `discount`, `image`, `price`, `showToHome`, `slug`, `category_id`) VALUES
(1, '2023-05-30 05:13:57', 5, b'1', 'Virgo', '2023-05-30 05:13:57', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/UADWTECKNTWKZ2SUHBRBJLAJ04NYPZ6XELT47UI.jpeg', 19, b'1', 'virgo-adventure-book', 1),
(2, '2023-05-30 10:06:31', 5, b'1', 'Escape out of suffering', '2023-05-30 10:06:31', NULL, '<p>Leo Adventure, Young Adult Jelly-o cupcake fruitcake jelly beans. Fruitcake icing chocolate bar apple pie. Fruitcake pastry pastry pastry tiramisu. Pastry cake sweet roll chocolate cake tiramisu brownie cake lollipop. Gingerbread oat cake candy. Marzipan pudding jujubes jelly. Cupcake chocolate cake candy marshmallow apple pie cheesecake muffin oat cake. Lollipop sugar plum chocolate cake. Gummi bears jelly-o powder jujubes jujubes dessert wafer. Cotton candy pie cake marzipan. Topping sugar plum cupcake lemon drops topping carrot cake. Wafer chocolate cake pastry.</p>', 0.1, 'images/products/SFMJBMHUQRK3IOHKOSZXM4RZMIB3FS2TBET2ONQ.jpg', 20, b'1', 'escape-out-of-suffering', 1),
(3, '2021-09-22 14:46:49', 5, b'1', 'Aquarius', '2021-09-22 14:46:49', NULL, '<p>A billion trillion science culture quasar citizens of distant epochs finite but unbounded vastness is bearable only through love rings of Uranus cosmic ocean, science quis nostrum exercitationem ullam corporis suscipit laboriosam nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, emerged into consciousness radio telescope. Birth Drake Equation adipisci velit encyclopaedia galactica eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.</p>', 0.1, 'images/products/ICIHK3YBXHGMPFEE5MXPEJPQ6BIW307Z58FJTVJ.png', 22, b'1', 'aquarius-adventure-book', 1),
(4, '2021-09-22 14:54:20', 5, b'1', 'Gemini', '2021-09-22 14:54:20', NULL, '<p>Jujubes chupa chups liquorice tart oat cake toffee. Sugar plum wafer toffee. Jelly candy canes pastry cotton candy. Tootsie roll sesame snaps apple pie pudding biscuit brownie cake. Icing lollipop oat cake cookie. Oat cake cupcake topping bonbon sweet roll macaroon gummi bears caramels. Tootsie roll soufflé liquorice pudding. Caramels pie danish cotton candy bonbon wafer chocolate bar ice cream.</p>', 0.2, 'images/products/4GLNAOZT6FOLENIZNDZJLT6SGAI44Y6R0S6WYWW.png', 20, b'1', 'gemini-adventure-book', 1),
(5, '2021-09-22 14:54:58', 5, b'1', 'Aries', '2021-09-22 14:54:58', NULL, '<p>Desseract, kindling the energy hidden in matter consciousness eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit! Extraordinary claims require extraordinary evidence brain is the seed of intelligence. The sky calls to us Vangelis quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit.</p>', 0.2, 'images/products/TTQYSAYQFUCNKDOMW1AJUAYSTZZET8L7AXIT36B.png', 19, b'1', 'aries-adventure-book', 1),
(6, '2021-09-22 14:55:37', 5, b'1', 'Pisces', '2021-09-22 14:55:37', NULL, '<p>Perga star stuff harvesting star light worldlets bits of moving fluff the only home we’ve ever known shores of the cosmic ocean? White dwarf Hypatia rich in heavy atoms hydrogen atoms Jean Champollion astonishment permanence of the stars, the sky calls to us intelligent beings vastness is bearable only through love. Finite but unbounded laws of physics permanence of the stars Hypatia ship of the imagination, another world, kindling the energy hidden in matter light years white dwarf quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.</p>', 0.1, 'images/products/EJOJVPBV0MABR9GF9IE4OIEM0WJLP3E4F3BQGFE.png', 19, b'1', 'pisces-adventure-book', 1),
(13, '2023-05-30 05:10:58', 5, b'1', 'Anh hùng và nạn nhân của ý thức', '2023-05-30 05:10:58', NULL, '<h3 style=\"text-align:justify;\"><span style=\"font-size:18px;\"><strong>Bối cảnh (ngắn) khởi phát tư tưởng \"tự do\"</strong></span></h3><h3 style=\"text-align:justify;\"><span style=\"font-size:18px;\">...Sartre của năm 1945 không còn là Sartre của năm 1939 (trước Chiến tranh thế giới 2). Chiến tranh là một bước ngoặc lớn, một đại biến cố trong cuộc đời Sartre. Bước vào cuộc chiến, Sartre là một giáo viên triết học, một người cô đơn, có xu hướng chủ nghĩa cá nhân và hoàn toàn phi chính trị. Ra khỏi cuộc chiến, Sartre là một triết gia nổi tiếng với L\'Être et le Néant (Tồn tại và Hư vô, tác phẩm quan trọng bậc nhất của Sartre, viết tắt là EN), một nhà hoạt động chính trị tích cực. Chiến tranh là một vườn ươm cho các thiên tài thời cuộc trong đó có thiên tài triết học. Cuộc chiếm đóng của phát xít Đức không phải là một cuộc chiến tranh theo đúng nghĩa rằng người ta chờ đợi sự tấn công của quân Đức nhưng không thấy. Sartre viết, “Tôi ở đây, làm việc, như một người lính nhưng không phải là một chiến binh. Tôi thả khinh khí cầu và…suy ngẫm về cái chết”. Và chỉ trong tình cảnh chiến tranh, Sartre mới cảm nghiệm được sự tự do của mình. Sartre viết: Chúng ta chưa bao giờ được tự do dưới sự chiếm đóng của Đức (Jamais nous n’avons été plus libres que sous l’occupation allemande, Situations, III, p. 11).</span></h3>', 0.15, 'images/products/C0DBN2UMN1SQSCIRPP2NJFTAQWUJWOIYLP9GP7U.webp', 200, b'0', 'anh-hung-va-nan-nhan-cua-y-thuc', 6),
(14, '2023-05-30 07:06:33', 5, b'1', 'Power and Will', '2023-05-30 07:06:33', NULL, '<h2 style=\"margin-left:0px;text-align:center;\"><a href=\"https://www.sachkhaiminh.com/y-chi-quyen-luc-friedrich-nietzsche-bia-cung\"><span style=\"color:rgb(44,62,80);\"><strong>Ý Chí Quyền Lực</strong></span></a></h2><h2 style=\"margin-left:0px;text-align:center;\"><a href=\"https://www.sachkhaiminh.com/y-chi-quyen-luc-friedrich-nietzsche-bia-cung\"><span style=\"color:rgb(44,62,80);\"><strong>Một nỗ lực đảo hoán mọi giá trị</strong></span></a></h2><h2 style=\"margin-left:0px;text-align:center;\"><a href=\"https://www.sachkhaiminh.com/y-chi-quyen-luc-friedrich-nietzsche-bia-cung\"><span style=\"color:rgb(44,62,80);\"><strong>Friedrich Nietzsche</strong></span></a></h2><h2 style=\"text-align:justify;\"><span style=\"font-size:18px;\"><strong>Trích đoạn hay</strong></span></h2><h2 style=\"text-align:justify;\"><span style=\"font-size:18px;\">“Các triết gia và các đạo đức gia tưởng rằng họ thoát khỏi sự suy đồi bằng cách chống lại nó, đó là một sự tự lừa phỉnh mình. Điều ấy vượt quá ý chí của họ; tuy nhiên ít khi họ thừa nhận nó, người ta sau đó phát hiện ra rằng họ là một trong những kẻ thúc đẩy sự suy đồi mạnh mẽ nhất”.</span></h2><h2 style=\"text-align:justify;\"><span style=\"font-size:18px;\">(Trích: <i>Phê phán nhà triết học</i>)</span></h2><h2 style=\"text-align:justify;\"><span style=\"font-size:18px;\">\"Tôi không muốn cải đối bất kỳ ai đến với triết học: điều cần thiết và có lẽ đáng khao khát chính là việc triết gia nên là một loài cây hiếm. Chẳng có gì đáng tởm với tôi hơn lời tán dương thể lối học giả dành cho triết học như ta thấy nơi Seneca và Cicero. Triết học không có nhiều điểm chung với đức hạnh. Tôi tin mình được quyền phát biểu rằng thậm chí nhà khoa học cũng là một người khác biệt tận căn so với nhà triết học. Điều tôi hằng mong mỏi là khái niệm đích thực về “triết gia” không tiêu vong hoàn toàn tại nước Đức. Có rất nhiều kẻ nửa vời tại Đức sẽ hớn hở tiết lộ vẻ ngớ ngẩn của mình bên dưới những danh xưng cao quý như vậy.&nbsp;</span></h2><h2 style=\"text-align:center;\"><span style=\"font-size:18px;\">[...]</span></h2><h2 style=\"text-align:justify;\"><span style=\"font-size:18px;\">Tôi phải đặt ra lý tưởng cao nhất về một triết gia. Học vấn không phải là tất cả! Học giả là con cừu trong vương quốc của học vấn; ông ta mày mò nghiên cứu vì ông ta được dạy phải làm như vậy, và vì những người khác trước ông cũng làm vậy.&nbsp;</span></h2><h2 style=\"text-align:center;\"><span style=\"font-size:18px;\">[...]</span></h2><h2 style=\"text-align:justify;\"><span style=\"font-size:18px;\">Sự quy ước sai lầm về các triết gia: người ta đánh đồng họ với các nhà khoa học. Như thể giá trị của sự vật đã có sẵn nơi chúng và họ phải nắm chặt trong tay! Trong chừng mực nào những nghiên cứu của họ phải được tiến hành dưới ảnh hưởng của những giá trị đã thịnh hành (họ căm ghét thân xác, v.v...)? Schopenhauer bàn về luân lý (miệt thị thuyết công lợi). Cuối cùng, sự nhầm lẫn ấy đi xa đến mức Thuyết Darwin cũng được xem là triết học, và như thế ngày nay quyền lực đã chuyển sang nhà khoa học”.</span></h2><h2 style=\"text-align:justify;\"><span style=\"font-size:18px;\">(Trích: <i>Phê phán triết học</i>)</span></h2>', 1, 'images/products/IHZVQSUUAGNJCM8CEZRWP0HA2M8IDKXQCTHWOSW.webp', 30, b'1', 'power-and-will', 6),
(15, '2023-05-30 07:17:05', 5, b'1', 'The World as Will and Representation', '2023-05-30 07:17:05', NULL, '<h2 style=\"margin-left:0px;text-align:center;\"><a href=\"https://www.sachkhaiminh.com/the-gioi-nhu-la-y-chi-va-bieu-tuong-authur-schopenhauer\"><strong>Thế Giới như là Ý Chí và Biểu Tượng - Authur Schopenhauer</strong></a></h2><p style=\"margin-left:0px;text-align:justify;\"><span style=\"font-size:18px;\"><i><strong>\"Thế giới như là ý chí và biểu tượng\"</strong></i>&nbsp;là tác phẩm quan trọng nhất, cũng là tác phẩm trung tâm trong triết học của&nbsp;<i>Arthur Schopenhauer</i>. Ấn bản đầu tiên của tác phẩm xuất bản vào cuối năm 1818. Ấn bản thứ hai gồm hai tập xuất hiện vào năm 1844: tập một là phiên bản đã chỉnh sửa của ấn bản năm 1818, trong khi tập hai bao gồm các bài bình luận về các ý tưởng được trình bày trong tập một. Ấn bản mở rộng thứ ba được xuất bản vào năm 1859, một năm trước khi Schopenhauer qua đời.</span></p><p style=\"margin-left:0px;text-align:justify;\"><span style=\"font-size:18px;\">[...]</span></p><p style=\"margin-left:0px;text-align:justify;\"><span style=\"font-size:18px;\"><i>Thế giới</i>&nbsp;được&nbsp;<i>Schopenhauer</i>&nbsp;quan sát ở ba lĩnh vực siêu hình học, mỹ học và đạo đức học; trong đó, Ý chí là cốt lõi, là trung tâm xuyên suốt&nbsp;<i>thế giới của</i>&nbsp;ông. Vì vậy, ông triển khai tư tưởng “thế giới như là ý chí và biểu tượng” thật ra là triển khai tự nhiên siêu hình học, mỹ học và đạo đức học bằng phạm trù Ý chí. Triết học, trong mắt ông chỉ có Plato và Kant mới thật sự là đỉnh cao, vì vậy, ông muốn gồm thâu tinh hoa lý thuyết của hai triết gia này (<i>Ý niệm và vật-tự-thân</i>) vào phạm trù Ý chí của mình. Do đó, người ta không ngạc nhiên khi thấy siêu hình học, mỹ học và đạo đức học trong triết học của ông bàng bạc Ý niệm và vật-tự-thân đan xen với Ý chí. Nhưng nếu ông dùng nguyên si Ý niệm / Mô thức và vật-tự-thân của hai triết gia tiền bối thì Schopenhauer không còn là Schopenhauer nữa. Vì lý do đó, Ý niệm / Mô thức và vật-tự-thân của hai triết gia tiền bối đã được ông tiếp biến thành phạm trù Ý chí mang bản sắc Schopenhauer.</span></p><p style=\"margin-left:0px;text-align:justify;\"><span style=\"font-size:18px;\">Triết học của ông có thể được tóm gọn qua hai vấn đề: (i) Thế giới trong chính triết học của ông và (ii) Ý chí và Biểu tượng.</span></p><p style=\"margin-left:0px;text-align:justify;\"><span style=\"font-size:18px;\">- Trích Lời nói đầu -&nbsp;</span></p><p style=\"margin-left:0px;text-align:justify;\"><span style=\"font-size:18px;\">----</span></p><p style=\"margin-left:0px;text-align:justify;\"><span style=\"font-size:18px;\"><i><strong>Arthur Schopenhauer</strong></i>&nbsp;(1788 – 1860): là một nhà triết học duy tâm người Đức. Ông là một trong những nhà tư tưởng phương Tây thế hệ đầu chia sẻ nhiều điểm chung với triết học Ấn Độ, chẳng hạn như sự khổ tu, sự chối bỏ bản thân, và ý niệm cho rằng thế giới là sự phô chiếu ảo ảnh. Một số học giả coi các công trình triết học của ông là ví dụ điển hình của chủ nghĩa bi quan triết học.</span></p><p style=\"margin-left:0px;text-align:justify;\"><span style=\"font-size:18px;\">Lý thuyết siêu hình của ông chính là nền tảng cho các tác phẩm về đề tài tâm lý học, mỹ học, đạo đức học và chính trị học, Phật học những tác phẩm đã để lại tầm ảnh hưởng tới các danh nhân sau này như Friedrich Nietzsche, Wagner, Ludwig Wittgenstein, Sigmund Freud và nhiều người khác.</span></p>', 0.3, 'images/products/Z8QCRWYSNHATVPBKOZZYB2EAWSOYO3YY9X58RMP.webp', 50, b'1', 'the-world-as-will-and-representation', 6),
(87, '2023-05-30 10:33:01', 5, b'1', 'The problem of philosophy ', '2023-05-30 10:33:01', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/45739868-1615455268601373-3548362208834486272-n-1e2a817f-7e03-497b-9114-2978637e2b87.jpg', 19, b'1', 'the-problem-of-philosophy', 1),
(86, '2023-05-30 10:33:52', 5, b'1', 'A brief history of everything', '2023-05-30 10:33:52', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/mot-luoc-su-ve-van-vat.jpg', 19, b'1', 'a-brief-history-of-everything', 6),
(84, '2023-05-30 10:34:16', 5, b'1', 'Nguyen-trai-quoc-am-tu-dien', '2023-05-30 10:34:16', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/nguyen-trai-quoc-am-tu-dien-6ca8cc8d-ab76-496c-9580-4dc051ab950c.jpg', 19, b'1', 'nguyen-trai-quoc-am-tu-dien', 8),
(85, '2023-04-24 18:29:56', 5, b'1', 'tinh-chuyen-che-cua-che-do-nhan-tai', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/tinh-chuyen-che-cua-che-do-nhan-tai.jpg', 19, b'1', 'aries-adventure-book', 6),
(88, '2023-05-30 11:54:23', 5, b'1', 'NGUYỄN THANH VINH', '2023-05-30 11:54:23', NULL, '<p>yrtdsdf</p>', 0.1, 'images/products/9UXG09MPFYS17ZKJL9CQ3PQ9UIIIDF93X9P5EAC.jpg', 2.22, b'1', 'nguyen-thanh-vinh', 1),
(83, '2023-05-30 10:34:47', 5, b'1', 'aries-adventure-book', '2023-05-30 10:34:47', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/019-692cd024-e79a-453d-b28c-d4e960249aab.jpg', 19, b'1', 'aries-adventure-book', 8),
(82, '2023-05-30 10:35:10', 5, b'1', 'nhung-van-de-lich-su-thoi-trinh-nguyen', '2023-05-30 10:35:10', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/nhung-van-de-lich-su-thoi-trinh-nguyen-4418ab9f-1ee2-4533-ab50-b17f996824f9-a8223f02-c9e2-4cc3-aef6-9ac56c3508d3.jpg', 19, b'1', 'nhung-van-de-lich-su-thoi-trinh-nguyen', 8),
(81, '2023-05-30 10:34:30', 5, b'1', 'buoc-den-tu-do', '2023-05-30 10:34:30', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/buoc-den-tu-do-2e6c0bf7-0d62-4563-b893-6f3d3ba949d7-8491ea05-585a-42d5-9436-82b29faeee5b-8fa10a6b-4460-4470-ab0c-aaa2f43c7bc5-192137ba-371a-4786-b164-c5b1e3157b74.jpg', 19, b'1', 'buoc-den-tu-do', 8),
(80, '2023-05-30 11:55:44', 5, b'1', 'nhung-bo-oc-vi-dai-nhat-moi-thoi-dai', '2023-05-30 11:55:44', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/nhung-bo-oc-vi-dai-nhat-moi-thoi-dai-33d2e366-57f3-4246-9bc2-272faed50724-0e812896-93b9-4566-9e92-cd07576d3569.jpg', 190.01, b'1', 'nhung-bo-oc-vi-dai-nhat-moi-thoi-dai', 8),
(79, '2023-04-24 18:29:56', 5, b'1', 'tuyet-hoang-tran-quoc-quan', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/tuyet-hoang-tran-quoc-quan.jpg', 19, b'1', 'aries-adventure-book', 8),
(76, '2023-04-24 18:29:56', 5, b'1', 'tai-co-cau-to-chuc-fce48a4c-0a22-4569-9313-2d6f3d596c23', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/tai-co-cau-to-chuc-fce48a4c-0a22-4569-9313-2d6f3d596c23.jpg', 19, b'1', 'aries-adventure-book', 7),
(77, '2023-04-24 18:29:56', 5, b'1', 'tai-chinh-tot-xa-hoi-tot-eef920aa-9c07-4b5a-8706-235d75914177', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/tai-chinh-tot-xa-hoi-tot-eef920aa-9c07-4b5a-8706-235d75914177.jpg', 19, b'1', 'aries-adventure-book', 8),
(78, '2023-04-24 18:29:56', 5, b'1', 'dau-thuyet-dostoevsky-va-kant-bia-truoc-c193f6fd-01f9-457d-8ca5-5d42b35da70e', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/dau-thuyet-dostoevsky-va-kant-bia-truoc-c193f6fd-01f9-457d-8ca5-5d42b35da70e.jpg', 19, b'1', 'aries-adventure-book', 8),
(74, '2023-04-24 18:29:56', 5, b'1', 'con-nguoi-va-bieu-tuong-carl-gustav-jung-554d30c2-8b63-4ec4-8828-fdafbc9ff3ce', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/con-nguoi-va-bieu-tuong-carl-gustav-jung-554d30c2-8b63-4ec4-8828-fdafbc9ff3ce.jpg', 19, b'1', 'aries-adventure-book', 7),
(75, '2023-04-24 18:29:56', 5, b'1', 'chiec-hop-pandora-bernard-werber-508807c6-2227-4e93-9b72-4ff03c4b54cb', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/chiec-hop-pandora-bernard-werber-508807c6-2227-4e93-9b72-4ff03c4b54cb.jpg', 19, b'1', 'aries-adventure-book', 7),
(73, '2023-04-24 18:29:56', 5, b'1', 'max-weber-khoa-hoc-va-nghe-nghiep', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/max-weber-khoa-hoc-va-nghe-nghiep.jpg', 19, b'1', 'aries-adventure-book', 7),
(72, '2023-04-24 18:29:56', 5, b'1', 'bong-lang-tran-quoc-quan', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/bong-lang-tran-quoc-quan.jpg', 19, b'1', 'aries-adventure-book', 7),
(71, '2023-04-24 18:29:56', 5, b'1', 'tu-dien-triet-hoc-tay-phuong-1298aae2-6145-4257-8754-5aab10b8c8de', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/tu-dien-triet-hoc-tay-phuong-1298aae2-6145-4257-8754-5aab10b8c8de.jpg', 19, b'1', 'aries-adventure-book', 7),
(70, '2023-04-24 18:29:56', 5, b'1', 'thien-chua-giao-va-khoa-hoc-ky-thuat-phuong-tay-trong-xa-hoi-viet-nam-trung-quoc-the-ki-xvi-xviii-sach-chuyen-khao', '2023-04-24 18:29:56', NULL, '<p>Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!</p>', 0.1, 'images/products/thien-chua-giao-va-khoa-hoc-ky-thuat-phuong-tay-trong-xa-hoi-viet-nam-trung-quoc-the-ki-xvi-xviii-sach-chuyen-khao.jpg', 19, b'1', 'aries-adventure-book', 7);

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `created_at`, `created_by`, `display`, `updated_at`, `updated_by`, `name`) VALUES
(1, NULL, NULL, b'1', NULL, NULL, 'ROLE_ROOT'),
(2, NULL, NULL, b'1', NULL, NULL, 'ROLE_ADMIN'),
(3, NULL, NULL, b'1', NULL, NULL, 'ROLE_USER');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `birthday` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `gender` int(11) DEFAULT NULL,
  `password` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `created_at`, `created_by`, `display`, `name`, `updated_at`, `updated_by`, `avatar`, `birthday`, `email`, `gender`, `password`, `phone`) VALUES
(1, '2023-05-30 10:50:23', NULL, b'1', 'nhanvo', '2023-05-30 10:50:23', NULL, NULL, '1998-05-27T10:05:50.775Z', 'nhanvo@gmail.com', 1, '$2a$10$noA2eBg4ACjFZ/cS.RTV9uiMuVe8IOyfXTmlsxKdRuz3/w0QOgkxm', '0343661688'),
(5, '2023-05-30 05:06:00', NULL, b'1', 'vinh nguyen', '2023-05-30 05:06:00', NULL, NULL, '2002-10-22T12:37:18.087Z', 'admin@gmail.com', 1, '$2a$10$8ISyGcOBs9ON0wLJgR6b7.NmHeZPiyCC4BlmhhhrBwJlc6Mn0JPV.', '099089809'),
(6, '2023-05-30 11:56:24', NULL, b'1', 'user name 1', '2023-05-30 11:56:24', NULL, NULL, '2021-09-14T18:07:03.220Z', 'user@gmail.com', 1, '$2a$10$ZLtM1L0FwNq/8Dg6Wo7L3OOvKLAy16rpxmFr3PwxaXRvXuAaPzi3m', '0845555279'),
(7, '2021-09-24 18:31:07', NULL, b'1', 'abc', '2021-09-24 18:31:07', NULL, NULL, NULL, 'user1@gmail.com', 0, '$2a$10$qT5oDuGKsfrwHGc7do1zO.ESz56oHd76e6fOWGdvmBlVVGJ4V2yKy', '0845555279'),
(8, '2021-09-24 18:28:46', NULL, b'1', NULL, '2021-09-24 18:28:46', NULL, NULL, NULL, 'user2@gmail.com', 0, '$2a$10$.yUOmx4DkMj0eWYGhtw.8.gqJ.7nYL14NyFCLxrq/fLx7r6gcpQsC', NULL),
(9, '2023-05-30 05:12:19', NULL, b'1', NULL, '2023-05-30 05:12:19', NULL, NULL, NULL, 'vinhnguyenad22@gmail.com', 0, '$2a$10$Le/YOkR.WGz.irDUUV.u2.WTTtx5bPJSR1YpTJ5f6mNL2VVDGbC8O', NULL),
(10, '2023-05-30 11:51:36', NULL, b'1', NULL, '2023-05-30 11:51:36', NULL, NULL, NULL, 'user4@gmail.com', 0, '$2a$10$y.rzIuUkzDxiotn/k1hegOORjgCiNul52Y3W2injnqtmKNByL2d4e', NULL),
(11, '2023-05-30 11:57:31', NULL, b'1', 'test', '2023-05-30 11:57:31', NULL, NULL, '1990-05-21T17:00:00.000Z', 'test@gmail.com', 3, '$2a$10$Sx9BJvF1/owC1dDRdOw.iuguUYwUHTtmyxV7yiV8aVzMhhsROMVZC', '090912346');

-- --------------------------------------------------------

--
-- Table structure for table `user_role`
--

CREATE TABLE `user_role` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `user_role`
--

INSERT INTO `user_role` (`user_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(5, 1),
(7, 1),
(1, 2),
(5, 2),
(6, 2),
(7, 2),
(1, 3),
(4, 3),
(5, 3),
(6, 3),
(7, 3),
(8, 3),
(9, 3),
(10, 3),
(11, 3);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`user_id`, `product_id`) VALUES
(9, 1),
(5, 2),
(5, 3),
(6, 3),
(6, 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blog`
--
ALTER TABLE `blog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_item`
--
ALTER TABLE `order_item`
  ADD PRIMARY KEY (`order_id`,`product_id`),
  ADD KEY `FK551losx9j75ss5d6bfsqvijna` (`product_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK1mtsbur82frn64de7balymq9s` (`category_id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`);

--
-- Indexes for table `user_role`
--
ALTER TABLE `user_role`
  ADD PRIMARY KEY (`role_id`,`user_id`),
  ADD KEY `FKj345gk1bovqvfame88rcx7yyx` (`user_id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`product_id`,`user_id`),
  ADD KEY `FKtrd6335blsefl2gxpb8lr0gr7` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blog`
--
ALTER TABLE `blog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
