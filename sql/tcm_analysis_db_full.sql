-- ============================================================
-- 中医药知识智能问答系统 - 数据库初始化脚本
-- 库：tcm_analysis_db    用户：app_user
-- 说明：全部为教学示例数据，不构成任何真实诊疗建议。
-- 执行：mysql --host=127.0.0.1 --user=app_user --password=1234 --default-character-set=utf8mb4 -e "source e:/workplace/tcm_analysis_db_init.sql"
-- ============================================================

CREATE DATABASE IF NOT EXISTS tcm_analysis_db
  DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tcm_analysis_db;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS formula_herb;
DROP TABLE IF EXISTS syndrome_formula;
DROP TABLE IF EXISTS query_log;
DROP TABLE IF EXISTS user_account;
DROP TABLE IF EXISTS formula;
DROP TABLE IF EXISTS herb;
DROP TABLE IF EXISTS syndrome;

SET FOREIGN_KEY_CHECKS = 1;

-- ---------------- 方剂表 ----------------
CREATE TABLE formula (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
  name VARCHAR(64) NOT NULL COMMENT '方剂名称',
  category VARCHAR(64) COMMENT '方剂分类',
  source VARCHAR(128) COMMENT '出处',
  indication VARCHAR(512) COMMENT '主治',
  usage_desc VARCHAR(512) COMMENT '用法',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) COMMENT='方剂表，存储方剂信息';

INSERT INTO formula (name, category, source, indication, usage_desc) VALUES
('麻黄汤', '解表剂', '《伤寒论》', '外感风寒表实证，恶寒发热、无汗而喘、脉浮紧', '水煎服，温服取微汗'),
('桂枝汤', '解表剂', '《伤寒论》', '外感风寒表虚证，头痛发热、汗出恶风、脉浮缓', '水煎服，服后啜热稀粥'),
('小柴胡汤', '和解剂', '《伤寒论》', '少阳证，往来寒热、胸胁苦满、默默不欲饮食', '水煎服，去滓再煎'),
('四君子汤', '补益剂', '《太平惠民和剂局方》', '脾胃气虚证，面色萎白、食少便溏、气短乏力', '水煎服'),
('六味地黄丸', '补益剂', '《小儿药证直诀》', '肾阴虚证，腰膝酸软、头晕耳鸣、盗汗遗精', '炼蜜为丸，温水送服'),
('逍遥散', '和解剂', '《太平惠民和剂局方》', '肝郁血虚脾弱证，两胁作痛、神疲食少、月经不调', '水煎服或散剂冲服'),
('白虎汤', '清热剂', '《伤寒论》', '阳明气分热盛证，壮热面赤、烦渴引饮、脉洪大', '水煎服'),
('理中丸', '温里剂', '《伤寒论》', '中焦虚寒证，腹痛喜温、呕吐泄泻、不欲饮食', '蜜丸或水煎服'),
('麻杏石甘汤', '清热剂', '《伤寒论》', '外感风邪、邪热壅肺证，身热不解、咳逆气急', '水煎服'),
('大承气汤', '泻下剂', '《伤寒论》', '阳明腑实证，大便不通、脘腹痞满、潮热谵语', '水煎服，先煎枳朴后下大黄芒硝'),
('小青龙汤', '解表剂', '《伤寒论》', '外寒内饮证，恶寒发热、无汗喘咳、痰多清稀', '水煎服'),
('半夏泻心汤', '和解剂', '《伤寒论》', '寒热错杂痞证，心下痞满、呕吐下利', '水煎服'),
('四物汤', '补益剂', '《太平惠民和剂局方》', '营血虚滞证，头晕心悸、面色无华、月经量少', '水煎服'),
('二陈汤', '祛痰剂', '《太平惠民和剂局方》', '湿痰证，咳嗽痰多色白易咯、胸膈痞闷', '水煎服'),
('当归补血汤', '补益剂', '《内外伤辨惑论》', '血虚阳浮发热证，肌热面红、脉大而虚', '水煎服'),
('玉屏风散', '补益剂', '《医方类聚》', '表虚自汗，汗出恶风、面色恍白', '散剂冲服或水煎服'),
('银翘散', '解表剂', '《温病条辨》', '温病初起，发热无汗或有汗不畅、咽喉疼痛', '水煎服，香气大出即取服'),
('麻黄附子细辛汤', '解表剂', '《伤寒论》', '阳虚外感证，恶寒发热、无汗、脉沉', '水煎服'),
('生脉散', '补益剂', '《医学启源》', '气阴两虚证，体倦气短、咽干口渴、脉虚细', '水煎服'),
('玉女煎', '清热剂', '《景岳全书》', '胃热阴虚证，烦热干渴、牙痛齿松、舌红苔黄', '水煎服');

-- ---------------- 药材表 ----------------
CREATE TABLE herb (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
  name VARCHAR(64) NOT NULL COMMENT '药材名称',
  nature VARCHAR(16) COMMENT '性',
  flavor VARCHAR(32) COMMENT '味',
  meridian VARCHAR(64) COMMENT '归经',
  efficacy VARCHAR(512) COMMENT '功效',
  dosage VARCHAR(64) COMMENT '常用用量'
) COMMENT='药材表，存储药材信息';

INSERT INTO herb (name, nature, flavor, meridian, efficacy, dosage) VALUES
('麻黄', '温', '辛、微苦', '肺、膀胱', '发汗解表，宣肺平喘，利水消肿', '2-10g'),
('桂枝', '温', '辛、甘', '心、肺、膀胱', '发汗解肌，温通经脉，助阳化气', '3-10g'),
('杏仁', '微温', '苦', '肺、大肠', '降气止咳平喘，润肠通便', '5-10g'),
('甘草', '平', '甘', '心、肺、脾、胃', '补脾益气，清热解毒，调和诸药', '2-10g'),
('芍药', '微寒', '苦、酸', '肝、脾', '养血调经，敛阴止汗，柔肝止痛', '6-15g'),
('生姜', '微温', '辛', '肺、脾、胃', '解表散寒，温中止呕，化痰止咳', '3-10g'),
('大枣', '温', '甘', '脾、胃、心', '补中益气，养血安神', '6-15g'),
('柴胡', '微寒', '辛、苦', '肝、胆、肺', '疏散退热，疏肝解郁，升举阳气', '3-10g'),
('黄芩', '寒', '苦', '肺、胆、脾、大肠', '清热燥湿，泻火解毒，止血安胎', '3-10g'),
('半夏', '温', '辛', '脾、胃、肺', '燥湿化痰，降逆止呕，消痞散结', '3-10g'),
('人参', '微温', '甘、微苦', '脾、肺、心、肾', '大补元气，复脉固脱，补脾益肺', '3-9g'),
('白术', '温', '苦、甘', '脾、胃', '健脾益气，燥湿利水，止汗安胎', '6-12g'),
('茯苓', '平', '甘、淡', '心、肺、脾、肾', '利水渗湿，健脾，宁心', '10-15g'),
('当归', '温', '甘、辛', '肝、心、脾', '补血活血，调经止痛，润肠通便', '6-12g'),
('熟地黄', '微温', '甘', '肝、肾', '补血滋阴，益精填髓', '9-15g'),
('山药', '平', '甘', '脾、肺、肾', '补脾养胃，生津益肺，补肾涩精', '15-30g'),
('山茱萸', '微温', '酸、涩', '肝、肾', '补益肝肾，收涩固脱', '6-12g'),
('泽泻', '寒', '甘、淡', '肾、膀胱', '利水渗湿，泄热，化浊降脂', '6-10g'),
('牡丹皮', '微寒', '苦、辛', '心、肝、肾', '清热凉血，活血化瘀', '6-12g'),
('石膏', '大寒', '甘、辛', '肺、胃', '清热泻火，除烦止渴', '15-60g'),
('知母', '寒', '苦、甘', '肺、胃、肾', '清热泻火，滋阴润燥', '6-12g'),
('大黄', '寒', '苦', '脾、胃、大肠、肝、心', '泻下攻积，清热泻火，凉血解毒', '3-15g'),
('芒硝', '寒', '咸、苦', '胃、大肠', '泻下通便，润燥软坚，清火消肿', '6-12g'),
('枳实', '微寒', '苦、辛、酸', '脾、胃', '破气消积，化痰散痞', '3-10g'),
('厚朴', '温', '苦、辛', '脾、胃、肺、大肠', '燥湿消痰，下气除满', '3-10g'),
('细辛', '温', '辛', '心、肺、肾', '解表散寒，祛风止痛，通窍温肺', '1-3g'),
('五味子', '温', '酸、甘', '肺、心、肾', '收敛固涩，益气生津，补肾宁心', '2-6g'),
('黄芪', '微温', '甘', '脾、肺', '补气升阳，固表止汗，利水消肿', '9-30g'),
('防风', '微温', '辛、甘', '膀胱、肝、脾', '祛风解表，胜湿止痛，止痉', '5-10g'),
('陈皮', '温', '辛、苦', '脾、肺', '理气健脾，燥湿化痰', '3-10g'),
('川芎', '温', '辛', '肝、胆、心包', '活血行气，祛风止痛', '3-10g'),
('黄连', '寒', '苦', '心、脾、胃、肝、胆、大肠', '清热燥湿，泻火解毒', '2-5g'),
('干姜', '热', '辛', '脾、胃、肾、心、肺', '温中散寒，回阳通脉，温肺化饮', '3-10g'),
('金银花', '寒', '甘', '肺、心、胃', '清热解毒，疏散风热', '6-15g'),
('连翘', '微寒', '苦', '肺、心、小肠', '清热解毒，消肿散结，疏散风热', '6-15g'),
('薄荷', '凉', '辛', '肺、肝', '疏散风热，清利头目，利咽透疹', '3-6g'),
('附子', '大热', '辛、甘', '心、肾、脾', '回阳救逆，补火助阳，散寒止痛', '3-15g（先煎）'),
('麦冬', '微寒', '甘、微苦', '心、肺、胃', '养阴生津，润肺清心', '6-12g');

-- ---------------- 证候表 ----------------
CREATE TABLE syndrome (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
  name VARCHAR(64) NOT NULL COMMENT '证候名称',
  description VARCHAR(1024) COMMENT '证候描述/辨证要点'
) COMMENT='证候表，存储证候信息';

INSERT INTO syndrome (name, description) VALUES
('风寒表实证', '恶寒重、发热轻、无汗、头身疼痛、鼻塞流清涕、脉浮紧'),
('风寒表虚证', '头痛发热、汗出恶风、鼻鸣干呕、脉浮缓'),
('少阳证', '往来寒热、胸胁苦满、默默不欲饮食、心烦喜呕、口苦咽干、脉弦'),
('脾胃气虚证', '面色萎白、语声低微、气短乏力、食少便溏、舌淡苔白、脉虚弱'),
('肾阴虚证', '腰膝酸软、头晕耳鸣、失眠多梦、潮热盗汗、五心烦热、舌红少苔'),
('肝郁血虚脾弱证', '两胁作痛、头痛目眩、神疲食少、月经不调、乳房胀痛、脉弦而虚'),
('阳明气分热盛证', '壮热面赤、烦渴引饮、汗出恶热、脉洪大有力'),
('中焦虚寒证', '脘腹绵绵作痛、喜温喜按、呕吐便溏、畏寒肢冷、舌淡苔白'),
('痰湿咳嗽证', '咳嗽痰多、色白易咯、胸膈痞闷、恶心呕吐、舌苔白腻'),
('外寒内饮证', '恶寒发热、无汗、喘咳痰稀、痰涎清稀量多、舌苔白滑'),
('寒热错杂痞证', '心下痞满而不痛、呕吐、肠鸣下利、舌苔薄黄而腻'),
('血虚证', '面色无华、头晕心悸、失眠多梦、唇甲色淡、舌淡、脉细');

-- ---------------- 方剂-药材关系表 ----------------
CREATE TABLE formula_herb (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
  formula_id INT NOT NULL COMMENT '方剂ID',
  herb_id INT NOT NULL COMMENT '药材ID',
  dosage VARCHAR(64) COMMENT '方中用量',
  KEY idx_fh_formula (formula_id),
  KEY idx_fh_herb (herb_id)
) COMMENT='方剂药材关系表';

INSERT INTO formula_herb (formula_id, herb_id, dosage) VALUES
(1,1,'6g'),(1,2,'4g'),(1,3,'9g'),(1,4,'3g'),
(2,2,'9g'),(2,5,'9g'),(2,6,'9g'),(2,7,'3枚'),(2,4,'6g'),
(3,8,'12g'),(3,9,'9g'),(3,10,'9g'),(3,11,'6g'),(3,4,'6g'),(3,6,'9g'),(3,7,'4枚'),
(4,11,'9g'),(4,12,'9g'),(4,13,'9g'),(4,4,'6g'),
(5,15,'24g'),(5,17,'12g'),(5,16,'12g'),(5,18,'9g'),(5,19,'9g'),(5,13,'9g'),
(6,8,'9g'),(6,14,'9g'),(6,5,'9g'),(6,12,'9g'),(6,13,'9g'),(6,4,'5g'),(6,6,'3片'),
(7,20,'30g'),(7,21,'12g'),(7,4,'6g'),
(8,11,'9g'),(8,12,'9g'),(8,33,'9g'),(8,4,'9g'),
(9,1,'6g'),(9,3,'9g'),(9,20,'18g'),(9,4,'6g'),
(10,22,'12g'),(10,23,'9g'),(10,24,'9g'),(10,25,'12g'),
(11,1,'9g'),(11,2,'9g'),(11,26,'3g'),(11,27,'6g'),(11,10,'9g'),(11,5,'9g'),(11,4,'6g'),(11,6,'9g'),
(12,10,'9g'),(12,9,'9g'),(12,32,'3g'),(12,33,'9g'),(12,11,'6g'),(12,4,'6g'),(12,7,'4枚'),
(13,15,'12g'),(13,14,'9g'),(13,5,'9g'),(13,31,'6g'),
(14,10,'9g'),(14,30,'9g'),(14,13,'9g'),(14,4,'6g'),
(15,28,'30g'),(15,14,'6g'),
(16,28,'12g'),(16,12,'12g'),(16,29,'6g'),
(17,34,'15g'),(17,35,'15g'),(17,36,'6g'),(17,4,'5g'),
(18,1,'6g'),(18,37,'6g'),(18,26,'3g'),
(19,11,'9g'),(19,38,'9g'),(19,27,'6g'),
(20,20,'15g'),(20,15,'15g'),(20,38,'9g'),(20,21,'6g');

-- ---------------- 证候-方剂关系表 ----------------
CREATE TABLE syndrome_formula (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
  syndrome_id INT NOT NULL COMMENT '证候ID',
  formula_id INT NOT NULL COMMENT '方剂ID',
  KEY idx_sf_syndrome (syndrome_id),
  KEY idx_sf_formula (formula_id)
) COMMENT='证候方剂关系表';

INSERT INTO syndrome_formula (syndrome_id, formula_id) VALUES
(1,1),
(2,2),
(3,3),(3,6),
(4,4),(4,8),
(5,5),(5,20),
(6,6),(6,13),(6,15),
(7,7),(7,9),
(8,8),
(9,14),(9,9),
(10,11),
(11,12),
(12,13),(12,15);

-- ---------------- 查询日志表 ----------------
CREATE TABLE query_log (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
  formula_name VARCHAR(64) COMMENT '被查询方剂',
  user_query VARCHAR(255) COMMENT '原始提问',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '查询时间',
  KEY idx_ql_time (created_at)
) COMMENT='方剂查询日志表';

INSERT INTO query_log (formula_name, user_query, created_at)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 200
)
SELECT
  f.name,
  CONCAT(f.name, ' 的用法是什么'),
  DATE_SUB(DATE_SUB(NOW(), INTERVAL MOD(n, 30) DAY), INTERVAL MOD(n * 37, 1440) MINUTE)
FROM seq
JOIN formula f
  ON f.id = CASE WHEN MOD(n, 3) = 0 THEN 1 + MOD(n, 20) ELSE 1 + MOD(n, 5) END;

-- ---------------- 用户表 ----------------
CREATE TABLE user_account (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
  user_name VARCHAR(64) COMMENT '用户名',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  KEY idx_ua_time (created_at)
) COMMENT='用户表';

INSERT INTO user_account (user_name, created_at)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 60
)
SELECT
  CONCAT('user', LPAD(n, 3, '0')),
  DATE_SUB(DATE_SUB(NOW(), INTERVAL MOD(n, 30) DAY), INTERVAL MOD(n * 17, 600) MINUTE)
FROM seq;

-- ---------------- 自检 ----------------
SELECT 'formula' AS t, COUNT(*) AS c FROM formula
UNION ALL SELECT 'herb', COUNT(*) FROM herb
UNION ALL SELECT 'syndrome', COUNT(*) FROM syndrome
UNION ALL SELECT 'formula_herb', COUNT(*) FROM formula_herb
UNION ALL SELECT 'syndrome_formula', COUNT(*) FROM syndrome_formula
UNION ALL SELECT 'query_log', COUNT(*) FROM query_log
UNION ALL SELECT 'user_account', COUNT(*) FROM user_account;

-- ================= 特殊人群剂量规则表 =================
-- 特殊人群剂量规则表（教学示例，不构成用药建议）
DROP TABLE IF EXISTS dosage_rule;
CREATE TABLE dosage_rule (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
  population VARCHAR(32) NOT NULL COMMENT '人群：儿童/成人/老人/孕妇/哺乳期',
  age_min DECIMAL(4,2) COMMENT '年龄下限（岁）',
  age_max DECIMAL(5,2) COMMENT '年龄上限（岁）',
  factor DECIMAL(5,4) COMMENT '折算系数（相对成人量）',
  ratio_desc VARCHAR(32) COMMENT '折算比例描述',
  warning VARCHAR(512) COMMENT '警示说明'
) COMMENT='特殊人群剂量折算规则表';

INSERT INTO dosage_rule (population, age_min, age_max, factor, ratio_desc, warning) VALUES
('儿童', 0.00, 0.08, 0.0556, '1/18', '初生~1个月，脏腑娇嫩，非必要不用药；峻烈药禁用'),
('儿童', 0.08, 0.50, 0.0714, '1/14', '1~6个月，剂量宜轻，需医师指导'),
('儿童', 0.50, 1.00, 0.1429, '1/7',  '6个月~1岁，慎用发汗、攻下类药'),
('儿童', 1.00, 2.00, 0.2000, '1/5',  '1~2岁，注意煎服法与喂服方式'),
('儿童', 2.00, 4.00, 0.2500, '1/4',  '2~4岁，毒性药、峻烈药慎用或不用'),
('儿童', 4.00, 6.00, 0.3333, '1/3',  '4~6岁，可按成人量1/3折算'),
('儿童', 6.00, 9.00, 0.4000, '2/5',  '6~9岁，接近成人半量'),
('儿童', 9.00, 14.00, 0.5000, '1/2', '9~14岁，可用成人半量'),
('儿童', 14.00, 18.00, 0.6667, '2/3', '14~18岁，按成人2/3折算'),
('成人', 18.00, 60.00, 1.0000, '1',  '常规成人量，仍需辨证使用'),
('老人', 60.00, 70.00, 0.7500, '3/4', '60岁以上，脏腑功能减退，宜减量并缓服'),
('老人', 70.00, 200.00, 0.5000, '1/2', '70岁以上，多小于成人半量，慎用攻伐'),
('孕妇', NULL, NULL, NULL, '禁用/慎用', '妊娠禁用药：巴豆、牵牛、大戟、甘遂、麝香、三棱、莪术、水蛭、虻虫；慎用药：桃仁、红花、牛膝、大黄、枳实、附子、肉桂、干姜、半夏。须由执业中医师评估'),
('哺乳期', NULL, NULL, NULL, '慎用', '乳汁可分泌部分药性成分，慎用峻烈药与毒性药；服药期间建议咨询医师');

SELECT * FROM dosage_rule ORDER BY id;
