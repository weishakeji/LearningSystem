-- to PostgreSQL  --  2026-12-21 19:48:35  --

-- 创建表 Accessory --
DROP TABLE IF EXISTS "Accessory" CASCADE;
CREATE TABLE IF NOT EXISTS "Accessory"
(
	"As_Id" integer NOT NULL DEFAULT 0,
	"As_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"As_Duration" integer NOT NULL DEFAULT 0,
	"As_Extension" character varying(255) COLLATE pg_catalog."default",
	"As_FileName" text,
	"As_Height" integer NOT NULL DEFAULT 0,
	"As_IsOther" boolean NOT NULL DEFAULT false,
	"As_IsOuter" boolean NOT NULL DEFAULT false,
	"As_Name" character varying(255) COLLATE pg_catalog."default",
	"As_Size" bigint NOT NULL DEFAULT 0,
	"As_Type" character varying(50) COLLATE pg_catalog."default",
	"As_Uid" character varying(64) COLLATE pg_catalog."default",
	"As_Width" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_accessory PRIMARY KEY ("As_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Accessory_As_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Accessory_As_Id_seq" OWNED BY "Accessory"."As_Id";
ALTER TABLE "Accessory" ALTER COLUMN "As_Id" SET DEFAULT NEXTVAL('"Accessory_As_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaAccessory_PK" ON "Accessory" USING btree ("As_Id" ASC);
CREATE INDEX IF NOT EXISTS "Accessory_aaaaaAccessory_PK" ON "Accessory" USING btree ("As_Id" ASC);
CREATE INDEX IF NOT EXISTS "Accessory_As_Type" ON "Accessory" USING btree ("As_Type" ASC);
CREATE INDEX IF NOT EXISTS "Accessory_IX_As_Uid" ON "Accessory" USING btree ("As_Uid" ASC);
CREATE INDEX IF NOT EXISTS "Accessory_As_Uid_Type" ON "Accessory" USING btree ("As_Uid" ASC,"As_Type" ASC);
CREATE INDEX IF NOT EXISTS "Accessory_IX_Org_ID" ON "Accessory" USING btree ("Org_ID" ASC);


-- 创建表 Accounts --
DROP TABLE IF EXISTS "Accounts" CASCADE;
CREATE TABLE IF NOT EXISTS "Accounts"
(
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_AddrContact" character varying(255) COLLATE pg_catalog."default",
	"Ac_Address" character varying(255) COLLATE pg_catalog."default",
	"Ac_Age" integer NOT NULL DEFAULT 0,
	"Ac_Ans" character varying(255) COLLATE pg_catalog."default",
	"Ac_Birthday" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ac_CheckUID" character varying(255) COLLATE pg_catalog."default",
	"Ac_CodeNumber" character varying(50) COLLATE pg_catalog."default",
	"Ac_Coupon" integer NOT NULL DEFAULT 0,
	"Ac_CurrCourse" integer NOT NULL DEFAULT 0,
	"Ac_Dingding" character varying(100) COLLATE pg_catalog."default",
	"Ac_Education" character varying(255) COLLATE pg_catalog."default",
	"Ac_Email" character varying(50) COLLATE pg_catalog."default",
	"Ac_Gender" integer NOT NULL DEFAULT 0,
	"Ac_IDCardNumber" character varying(50) COLLATE pg_catalog."default",
	"Ac_Intro" text,
	"Ac_IsDeleted" boolean NOT NULL DEFAULT false,
	"Ac_IsOpenMobile" boolean NOT NULL DEFAULT false,
	"Ac_IsOpenTel" boolean NOT NULL DEFAULT false,
	"Ac_IsPass" boolean NOT NULL DEFAULT false,
	"Ac_IsTeacher" boolean NOT NULL DEFAULT false,
	"Ac_IsUse" boolean NOT NULL DEFAULT false,
	"Ac_Jindie" character varying(100) COLLATE pg_catalog."default",
	"Ac_LastIP" character varying(255) COLLATE pg_catalog."default",
	"Ac_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ac_LinkMan" character varying(50) COLLATE pg_catalog."default",
	"Ac_LinkManPhone" character varying(50) COLLATE pg_catalog."default",
	"Ac_Major" character varying(255) COLLATE pg_catalog."default",
	"Ac_MobiTel1" character varying(50) COLLATE pg_catalog."default",
	"Ac_MobiTel2" character varying(50) COLLATE pg_catalog."default",
	"Ac_Money" DECIMAL(18,4) NOT NULL DEFAULT 0,
	"Ac_Name" character varying(50) COLLATE pg_catalog."default",
	"Ac_Nation" character varying(50) COLLATE pg_catalog."default",
	"Ac_Native" character varying(255) COLLATE pg_catalog."default",
	"Ac_OutTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ac_PID" integer NOT NULL DEFAULT 0,
	"Ac_Photo" character varying(255) COLLATE pg_catalog."default",
	"Ac_Pinyin" character varying(50) COLLATE pg_catalog."default",
	"Ac_Point" integer NOT NULL DEFAULT 0,
	"Ac_PointAmount" integer NOT NULL DEFAULT 0,
	"Ac_Pw" character varying(100) COLLATE pg_catalog."default",
	"Ac_QiyeWeixin" character varying(100) COLLATE pg_catalog."default",
	"Ac_Qq" character varying(50) COLLATE pg_catalog."default",
	"Ac_QqOpenID" character varying(100) COLLATE pg_catalog."default",
	"Ac_Qus" character varying(255) COLLATE pg_catalog."default",
	"Ac_RegTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ac_School" character varying(255) COLLATE pg_catalog."default",
	"Ac_Signature" character varying(255) COLLATE pg_catalog."default",
	"Ac_Tel" character varying(50) COLLATE pg_catalog."default",
	"Ac_UID" character varying(255) COLLATE pg_catalog."default",
	"Ac_Weixin" character varying(100) COLLATE pg_catalog."default",
	"Ac_WeixinOpenID" character varying(100) COLLATE pg_catalog."default",
	"Ac_Zhifubao" character varying(100) COLLATE pg_catalog."default",
	"Ac_Zip" character varying(50) COLLATE pg_catalog."default",
	"Ac_ZzGongshang" character varying(100) COLLATE pg_catalog."default",
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Sts_ID" bigint NOT NULL DEFAULT 0,
	"Sts_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_accounts PRIMARY KEY ("Ac_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Accounts_Ac_ID_seq" START WITH 45 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Accounts_Ac_ID_seq" OWNED BY "Accounts"."Ac_ID";
ALTER TABLE "Accounts" ALTER COLUMN "Ac_ID" SET DEFAULT NEXTVAL('"Accounts_Ac_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Accounts_IX_AccName" ON "Accounts" USING btree ("Ac_AccName" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Ac_Birthday" ON "Accounts" USING btree ("Ac_Birthday" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Ac_Sex" ON "Accounts" USING btree ("Ac_Gender" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Ac_IDCardNumber" ON "Accounts" USING btree ("Ac_IDCardNumber" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_IsDeleted" ON "Accounts" USING btree ("Ac_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Login" ON "Accounts" USING btree ("Ac_IsUse" ASC,"Ac_IsPass" ASC,"Ac_AccName" ASC,"Ac_Pw" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Ac_LastTime" ON "Accounts" USING btree ("Ac_LastTime" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Ac_MobiTel1" ON "Accounts" USING btree ("Ac_MobiTel1" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Ac_Money" ON "Accounts" USING btree ("Ac_Money" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Ac_Name" ON "Accounts" USING btree ("Ac_Name" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Org_ID" ON "Accounts" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Sts_ID" ON "Accounts" USING btree ("Sts_ID" ASC);
CREATE INDEX IF NOT EXISTS "Accounts_IX_Sts_Name" ON "Accounts" USING btree ("Sts_Name" ASC);
INSERT INTO "Accounts"("Ac_ID","Ac_AccName","Ac_AddrContact","Ac_Address","Ac_Age","Ac_Ans","Ac_Birthday","Ac_CheckUID","Ac_CodeNumber","Ac_Coupon","Ac_CurrCourse","Ac_Dingding","Ac_Education","Ac_Email","Ac_Gender","Ac_IDCardNumber","Ac_Intro","Ac_IsDeleted","Ac_IsOpenMobile","Ac_IsOpenTel","Ac_IsPass","Ac_IsTeacher","Ac_IsUse","Ac_Jindie","Ac_LastIP","Ac_LastTime","Ac_LinkMan","Ac_LinkManPhone","Ac_Major","Ac_MobiTel1","Ac_MobiTel2","Ac_Money","Ac_Name","Ac_Nation","Ac_Native","Ac_OutTime","Ac_PID","Ac_Photo","Ac_Pinyin","Ac_Point","Ac_PointAmount","Ac_Pw","Ac_QiyeWeixin","Ac_Qq","Ac_QqOpenID","Ac_Qus","Ac_RegTime","Ac_School","Ac_Signature","Ac_Tel","Ac_UID","Ac_Weixin","Ac_WeixinOpenID","Ac_Zhifubao","Ac_Zip","Ac_ZzGongshang","Dep_Id","Org_ID","Sts_ID","Sts_Name") VALUES (2,'tester','','',1978,'13','1995-03-06 16:00:00','e7d5ac9764e621c908e99265d2ae19df','',1002,84,'','31','666@qq.com',2,'410105199503071228','3333ss',false,false,false,true,true,true,'','::1','2024-01-22 09:58:18','6','777','111','400 6015615','400 6015615',160.0000,'韩梅梅','','河南省,郑州市,金水区','1752-12-31 15:54:17',0,'523656bef604ea1b2519550ffd952802.jpg','HMM',2434,9358,'c4ca4238a0b923820dcc509a6f75849b','','111','','1在','1752-12-31 15:54:17','','我的签名，测试一下下','400 6015615','0f6305210623cffd6f966db6a3606a1c','1','','','','',0,4,15012714616000001,'默认组d');
INSERT INTO "Accounts"("Ac_ID","Ac_AccName","Ac_AddrContact","Ac_Address","Ac_Age","Ac_Ans","Ac_Birthday","Ac_CheckUID","Ac_CodeNumber","Ac_Coupon","Ac_CurrCourse","Ac_Dingding","Ac_Education","Ac_Email","Ac_Gender","Ac_IDCardNumber","Ac_Intro","Ac_IsDeleted","Ac_IsOpenMobile","Ac_IsOpenTel","Ac_IsPass","Ac_IsTeacher","Ac_IsUse","Ac_Jindie","Ac_LastIP","Ac_LastTime","Ac_LinkMan","Ac_LinkManPhone","Ac_Major","Ac_MobiTel1","Ac_MobiTel2","Ac_Money","Ac_Name","Ac_Nation","Ac_Native","Ac_OutTime","Ac_PID","Ac_Photo","Ac_Pinyin","Ac_Point","Ac_PointAmount","Ac_Pw","Ac_QiyeWeixin","Ac_Qq","Ac_QqOpenID","Ac_Qus","Ac_RegTime","Ac_School","Ac_Signature","Ac_Tel","Ac_UID","Ac_Weixin","Ac_WeixinOpenID","Ac_Zhifubao","Ac_Zip","Ac_ZzGongshang","Dep_Id","Org_ID","Sts_ID","Sts_Name") VALUES (44,'lilei','','',2017,'','2017-09-12 16:00:00','0eddf0907fb4276e31f4e1cee2d9f77a','',0,0,'','81','',1,'','',false,false,false,true,false,true,'','::1','2017-08-08 08:06:15','','','','18037155756','18037155756',0.0000,'李雷','','','1752-12-31 15:54:17',0,'','LL',1020,1020,'c4ca4238a0b923820dcc509a6f75849b','','55','','','2017-07-16 11:07:57','郑州大学','','','','ss','','','','',0,4,15012714616000001,'默认组d');


-- 创建表 Article --
DROP TABLE IF EXISTS "Article" CASCADE;
CREATE TABLE IF NOT EXISTS "Article"
(
	"Art_ID" bigint NOT NULL DEFAULT 0,
	"Acc_Id" integer NOT NULL DEFAULT 0,
	"Acc_Name" character varying(255) COLLATE pg_catalog."default",
	"Art_Author" character varying(50) COLLATE pg_catalog."default",
	"Art_Color" character varying(50) COLLATE pg_catalog."default",
	"Art_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Art_Descr" character varying(255) COLLATE pg_catalog."default",
	"Art_Details" text,
	"Art_Endnote" text,
	"Art_ErrInfo" character varying(255) COLLATE pg_catalog."default",
	"Art_Font" character varying(50) COLLATE pg_catalog."default",
	"Art_Intro" text,
	"Art_IsDel" boolean NOT NULL DEFAULT false,
	"Art_IsError" boolean NOT NULL DEFAULT false,
	"Art_IsHot" boolean NOT NULL DEFAULT false,
	"Art_IsImg" boolean NOT NULL DEFAULT false,
	"Art_IsNote" boolean NOT NULL DEFAULT false,
	"Art_IsOut" boolean NOT NULL DEFAULT false,
	"Art_IsRec" boolean NOT NULL DEFAULT false,
	"Art_IsShow" boolean NOT NULL DEFAULT false,
	"Art_IsStatic" boolean NOT NULL DEFAULT false,
	"Art_IsTop" boolean NOT NULL DEFAULT false,
	"Art_IsUse" boolean NOT NULL DEFAULT false,
	"Art_IsVerify" boolean NOT NULL DEFAULT false,
	"Art_Keywords" character varying(255) COLLATE pg_catalog."default",
	"Art_Label" character varying(255) COLLATE pg_catalog."default",
	"Art_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Art_Logo" character varying(255) COLLATE pg_catalog."default",
	"Art_Number" integer NOT NULL DEFAULT 0,
	"Art_Order" integer NOT NULL DEFAULT 0,
	"Art_OutUrl" character varying(255) COLLATE pg_catalog."default",
	"Art_PushTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Art_Source" character varying(100) COLLATE pg_catalog."default",
	"Art_Title" character varying(255) COLLATE pg_catalog."default",
	"Art_TitleAbbr" character varying(50) COLLATE pg_catalog."default",
	"Art_TitleFull" character varying(255) COLLATE pg_catalog."default",
	"Art_TitleSub" character varying(255) COLLATE pg_catalog."default",
	"Art_Uid" character varying(64) COLLATE pg_catalog."default",
	"Art_VerifyMan" character varying(50) COLLATE pg_catalog."default",
	"Art_VerifyTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Col_Name" character varying(255) COLLATE pg_catalog."default",
	"Col_UID" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"OtherData" text,
	 CONSTRAINT key_article PRIMARY KEY ("Art_ID")
);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_IsHot" ON "Article" USING btree ("Art_IsHot" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_IsImg" ON "Article" USING btree ("Art_IsImg" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_IsRec" ON "Article" USING btree ("Art_IsRec" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_IsTop" ON "Article" USING btree ("Art_IsTop" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_IsUse" ON "Article" USING btree ("Art_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_IsVerify" ON "Article" USING btree ("Art_IsVerify" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_Number" ON "Article" USING btree ("Art_Number" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_Order" ON "Article" USING btree ("Art_Order" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Art_Title" ON "Article" USING btree ("Art_Title" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Col_UID" ON "Article" USING btree ("Col_UID" ASC);
CREATE INDEX IF NOT EXISTS "Article_IX_Org_ID" ON "Article" USING btree ("Org_ID" ASC);


-- 创建表 Columns --
DROP TABLE IF EXISTS "Columns" CASCADE;
CREATE TABLE IF NOT EXISTS "Columns"
(
	"Col_ID" integer NOT NULL DEFAULT 0,
	"Col_ByName" character varying(255) COLLATE pg_catalog."default",
	"Col_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Col_Descr" character varying(255) COLLATE pg_catalog."default",
	"Col_Intro" text,
	"Col_IsChildren" boolean NOT NULL DEFAULT false,
	"Col_IsNote" boolean NOT NULL DEFAULT false,
	"Col_IsUse" boolean NOT NULL DEFAULT false,
	"Col_Keywords" character varying(255) COLLATE pg_catalog."default",
	"Col_Name" character varying(255) COLLATE pg_catalog."default",
	"Col_Order" integer NOT NULL DEFAULT 0,
	"Col_PID" character varying(255) COLLATE pg_catalog."default",
	"Col_Title" character varying(255) COLLATE pg_catalog."default",
	"Col_Type" character varying(255) COLLATE pg_catalog."default",
	"Col_UID" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_columns PRIMARY KEY ("Col_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Columns_Col_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Columns_Col_ID_seq" OWNED BY "Columns"."Col_ID";
ALTER TABLE "Columns" ALTER COLUMN "Col_ID" SET DEFAULT NEXTVAL('"Columns_Col_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Columns_aaaaaColumns_PK" ON "Columns" USING btree ("Col_ID" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaColumns_PK" ON "Columns" USING btree ("Col_ID" ASC);
CREATE INDEX IF NOT EXISTS "Columns_IX_Col_IsUse" ON "Columns" USING btree ("Col_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Columns_IX_Col_Tax" ON "Columns" USING btree ("Col_Order" ASC);
CREATE INDEX IF NOT EXISTS "Columns_IX_Col_PID" ON "Columns" USING btree ("Col_PID" ASC);
CREATE INDEX IF NOT EXISTS "Columns_IX_Col_Type" ON "Columns" USING btree ("Col_Type" ASC);
CREATE INDEX IF NOT EXISTS "Columns_IX_Org_ID" ON "Columns" USING btree ("Org_ID" ASC);


-- 创建表 CouponAccount --
DROP TABLE IF EXISTS "CouponAccount" CASCADE;
CREATE TABLE IF NOT EXISTS "CouponAccount"
(
	"Ca_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ca_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ca_From" integer NOT NULL DEFAULT 0,
	"Ca_Info" character varying(500) COLLATE pg_catalog."default",
	"Ca_Remark" character varying(1000) COLLATE pg_catalog."default",
	"Ca_Serial" character varying(100) COLLATE pg_catalog."default",
	"Ca_Source" character varying(200) COLLATE pg_catalog."default",
	"Ca_Total" integer NOT NULL DEFAULT 0,
	"Ca_TotalAmount" integer NOT NULL DEFAULT 0,
	"Ca_Type" integer NOT NULL DEFAULT 0,
	"Ca_Value" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Rc_Code" character varying(100) COLLATE pg_catalog."default",
	 CONSTRAINT key_couponaccount PRIMARY KEY ("Ca_ID")
);
CREATE SEQUENCE IF NOT EXISTS "CouponAccount_Ca_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "CouponAccount_Ca_ID_seq" OWNED BY "CouponAccount"."Ca_ID";
ALTER TABLE "CouponAccount" ALTER COLUMN "Ca_ID" SET DEFAULT NEXTVAL('"CouponAccount_Ca_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "CouponAccount_IX_Ac_ID" ON "CouponAccount" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "CouponAccount_IX_Ca_CrtTime" ON "CouponAccount" USING btree ("Ca_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "CouponAccount_IX_Ca_Type" ON "CouponAccount" USING btree ("Ca_Type" ASC);
CREATE INDEX IF NOT EXISTS "CouponAccount_IX_Org_ID" ON "CouponAccount" USING btree ("Org_ID" ASC);


-- 创建表 Course --
DROP TABLE IF EXISTS "Course" CASCADE;
CREATE TABLE IF NOT EXISTS "Course"
(
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Cou_AIAgent" text,
	"Cou_AIType" integer NOT NULL DEFAULT 0,
	"Cou_Allowedit" boolean NOT NULL DEFAULT false,
	"Cou_Content" text,
	"Cou_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Cou_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Cou_EnabledAI" boolean NOT NULL DEFAULT false,
	"Cou_ExistExam" boolean NOT NULL DEFAULT false,
	"Cou_ExistLive" boolean NOT NULL DEFAULT false,
	"Cou_FreeEnd" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Cou_FreeStart" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Cou_Intro" text,
	"Cou_IsDeleted" boolean NOT NULL DEFAULT false,
	"Cou_IsFree" boolean NOT NULL DEFAULT false,
	"Cou_IsLimitFree" boolean NOT NULL DEFAULT false,
	"Cou_IsRec" boolean NOT NULL DEFAULT false,
	"Cou_IsStudy" boolean NOT NULL DEFAULT false,
	"Cou_IsTry" boolean NOT NULL DEFAULT false,
	"Cou_IsUse" boolean NOT NULL DEFAULT false,
	"Cou_KnlCount" integer NOT NULL DEFAULT 0,
	"Cou_Level" integer NOT NULL DEFAULT 0,
	"Cou_Logo" character varying(100) COLLATE pg_catalog."default",
	"Cou_LogoSmall" character varying(100) COLLATE pg_catalog."default",
	"Cou_Name" character varying(100) COLLATE pg_catalog."default",
	"Cou_Order" integer NOT NULL DEFAULT 0,
	"Cou_OutlineCount" integer NOT NULL DEFAULT 0,
	"Cou_PID" bigint NOT NULL DEFAULT 0,
	"Cou_Price" integer NOT NULL DEFAULT 0,
	"Cou_PriceSpan" integer NOT NULL DEFAULT 0,
	"Cou_PriceUnit" character varying(100) COLLATE pg_catalog."default",
	"Cou_Prices" text,
	"Cou_QuesCount" integer NOT NULL DEFAULT 0,
	"Cou_Score" integer NOT NULL DEFAULT 0,
	"Cou_StudentSum" integer NOT NULL DEFAULT 0,
	"Cou_Target" character varying(1000) COLLATE pg_catalog."default",
	"Cou_TestCount" integer NOT NULL DEFAULT 0,
	"Cou_TryNum" integer NOT NULL DEFAULT 0,
	"Cou_Type" integer NOT NULL DEFAULT 0,
	"Cou_UID" character varying(100) COLLATE pg_catalog."default",
	"Cou_VideoCount" integer NOT NULL DEFAULT 0,
	"Cou_ViewNum" integer NOT NULL DEFAULT 0,
	"Cou_XPath" character varying(255) COLLATE pg_catalog."default",
	"Dep_CnName" character varying(100) COLLATE pg_catalog."default",
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Sbj_Name" character varying(255) COLLATE pg_catalog."default",
	"Th_ID" integer NOT NULL DEFAULT 0,
	"Th_Name" character varying(50) COLLATE pg_catalog."default",
	 CONSTRAINT key_course PRIMARY KEY ("Cou_ID")
);
CREATE INDEX IF NOT EXISTS "Course_Cou_AIAgent_key" ON "Course" USING btree ("Cou_AIAgent" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_CrtTime" ON "Course" USING btree ("Cou_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_DeleteTime" ON "Course" USING btree ("Cou_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_ExistLive" ON "Course" USING btree ("Cou_ExistLive" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_IsDeleted" ON "Course" USING btree ("Cou_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_IsFree" ON "Course" USING btree ("Cou_IsFree" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_IsRec" ON "Course" USING btree ("Cou_IsRec" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_IsUse" ON "Course" USING btree ("Cou_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_Name" ON "Course" USING btree ("Cou_Name" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_Tax" ON "Course" USING btree ("Cou_Order" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_UID" ON "Course" USING btree ("Cou_UID" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Cou_ViewNum" ON "Course" USING btree ("Cou_ViewNum" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Org_ID" ON "Course" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Sbj_ID" ON "Course" USING btree ("Sbj_ID" ASC);
CREATE INDEX IF NOT EXISTS "Course_IX_Th_ID" ON "Course" USING btree ("Th_ID" ASC);


-- 创建表 CoursePrice --
DROP TABLE IF EXISTS "CoursePrice" CASCADE;
CREATE TABLE IF NOT EXISTS "CoursePrice"
(
	"CP_ID" integer NOT NULL DEFAULT 0,
	"CP_Coupon" integer NOT NULL DEFAULT 0,
	"CP_Group" character varying(100) COLLATE pg_catalog."default",
	"CP_IsUse" boolean NOT NULL DEFAULT false,
	"CP_Order" integer NOT NULL DEFAULT 0,
	"CP_Price" integer NOT NULL DEFAULT 0,
	"CP_Span" integer NOT NULL DEFAULT 0,
	"CP_Unit" character varying(100) COLLATE pg_catalog."default",
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Cou_UID" character varying(100) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_courseprice PRIMARY KEY ("CP_ID")
);
CREATE SEQUENCE IF NOT EXISTS "CoursePrice_CP_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "CoursePrice_CP_ID_seq" OWNED BY "CoursePrice"."CP_ID";
ALTER TABLE "CoursePrice" ALTER COLUMN "CP_ID" SET DEFAULT NEXTVAL('"CoursePrice_CP_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "CoursePrice_IX_Cou_ID" ON "CoursePrice" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "CoursePrice_IX_Cou_UID" ON "CoursePrice" USING btree ("Cou_UID" ASC);
CREATE INDEX IF NOT EXISTS "CoursePrice_IX_CP_IsUse" ON "CoursePrice" USING btree ("CP_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "CoursePrice_IX_CP_Tax" ON "CoursePrice" USING btree ("CP_Order" ASC);


-- 创建表 DataOperateLog --
DROP TABLE IF EXISTS "DataOperateLog" CASCADE;
CREATE TABLE IF NOT EXISTS "DataOperateLog"
(
	"Dlog_ID" bigint NOT NULL DEFAULT 0,
	"Ac_ID" bigint,
	"Acc_ID" bigint,
	"Dlog_API" character varying(500) COLLATE pg_catalog."default",
	"Dlog_Browser" character varying(100) COLLATE pg_catalog."default",
	"Dlog_BrwUa" character varying(1000) COLLATE pg_catalog."default",
	"Dlog_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Dlog_Entity" character varying(100) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Dlog_Fields" text,
	"Dlog_IP" character varying(50) COLLATE pg_catalog."default",
	"Dlog_KeyID" bigint NOT NULL DEFAULT 0,
	"Dlog_Mark" character varying(500) COLLATE pg_catalog."default",
	"Dlog_Module" character varying(200) COLLATE pg_catalog."default",
	"Dlog_NewData" text,
	"Dlog_OS" character varying(100) COLLATE pg_catalog."default",
	"Dlog_OldData" text,
	"Dlog_Timespan" integer,
	"Dlog_Type" integer NOT NULL DEFAULT 0,
	"MM_Link" character varying(1000) COLLATE pg_catalog."default",
	"MM_UID" character varying(100) COLLATE pg_catalog."default",
	"Org_ID" bigint,
	"Th_ID" bigint,
	 CONSTRAINT key_dataoperatelog PRIMARY KEY ("Dlog_ID")
);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_AcID" ON "DataOperateLog" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_AccID" ON "DataOperateLog" USING btree ("Acc_ID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_API" ON "DataOperateLog" USING btree ("Dlog_API" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_CrtTime" ON "DataOperateLog" USING btree ("Dlog_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_Entity" ON "DataOperateLog" USING btree ("Dlog_Entity" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_ID" ON "DataOperateLog" USING btree ("Dlog_ID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_IP" ON "DataOperateLog" USING btree ("Dlog_IP" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_KeyID" ON "DataOperateLog" USING btree ("Dlog_KeyID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_Module" ON "DataOperateLog" USING btree ("Dlog_Module" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_Type" ON "DataOperateLog" USING btree ("Dlog_Type" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_MMUID" ON "DataOperateLog" USING btree ("MM_UID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_OrgID" ON "DataOperateLog" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLog_IX_ThID" ON "DataOperateLog" USING btree ("Th_ID" ASC);


-- 创建表 DataOperateLogArchive --
DROP TABLE IF EXISTS "DataOperateLogArchive" CASCADE;
CREATE TABLE IF NOT EXISTS "DataOperateLogArchive"
(
	"Dlog_ID" bigint NOT NULL DEFAULT 0,
	"Ac_ID" bigint,
	"Acc_ID" bigint,
	"Dlog_API" character varying(500) COLLATE pg_catalog."default",
	"Dlog_Browser" character varying(100) COLLATE pg_catalog."default",
	"Dlog_BrwUa" character varying(1000) COLLATE pg_catalog."default",
	"Dlog_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Dlog_Entity" character varying(100) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Dlog_Fields" text,
	"Dlog_IP" character varying(50) COLLATE pg_catalog."default",
	"Dlog_KeyID" bigint NOT NULL DEFAULT 0,
	"Dlog_Mark" character varying(500) COLLATE pg_catalog."default",
	"Dlog_Module" character varying(200) COLLATE pg_catalog."default",
	"Dlog_NewData" text,
	"Dlog_OS" character varying(100) COLLATE pg_catalog."default",
	"Dlog_OldData" text,
	"Dlog_Timespan" integer,
	"Dlog_Type" integer NOT NULL DEFAULT 0,
	"MM_Link" character varying(1000) COLLATE pg_catalog."default",
	"MM_UID" character varying(100) COLLATE pg_catalog."default",
	"Org_ID" bigint,
	"Th_ID" bigint,
	 CONSTRAINT key_dataoperatelogarchive PRIMARY KEY ("Dlog_ID")
);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_AcID" ON "DataOperateLogArchive" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_AccID" ON "DataOperateLogArchive" USING btree ("Acc_ID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_API" ON "DataOperateLogArchive" USING btree ("Dlog_API" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_CrtTime" ON "DataOperateLogArchive" USING btree ("Dlog_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_Entity" ON "DataOperateLogArchive" USING btree ("Dlog_Entity" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_ID" ON "DataOperateLogArchive" USING btree ("Dlog_ID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_IP" ON "DataOperateLogArchive" USING btree ("Dlog_IP" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_KeyID" ON "DataOperateLogArchive" USING btree ("Dlog_KeyID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_Module" ON "DataOperateLogArchive" USING btree ("Dlog_Module" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_Type" ON "DataOperateLogArchive" USING btree ("Dlog_Type" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_MMUID" ON "DataOperateLogArchive" USING btree ("MM_UID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_OrgID" ON "DataOperateLogArchive" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "DataOperateLogArchive_IX_ThID" ON "DataOperateLogArchive" USING btree ("Th_ID" ASC);


-- 创建表 Depart --
DROP TABLE IF EXISTS "Depart" CASCADE;
CREATE TABLE IF NOT EXISTS "Depart"
(
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"Dep_CnAbbr" character varying(50) COLLATE pg_catalog."default",
	"Dep_CnName" character varying(100) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Dep_Code" character varying(50) COLLATE pg_catalog."default",
	"Dep_Count" integer NOT NULL DEFAULT 0,
	"Dep_Email" character varying(255) COLLATE pg_catalog."default",
	"Dep_EnAbbr" character varying(50) COLLATE pg_catalog."default",
	"Dep_EnName" character varying(255) COLLATE pg_catalog."default",
	"Dep_Fax" character varying(255) COLLATE pg_catalog."default",
	"Dep_Func" character varying(1000) COLLATE pg_catalog."default",
	"Dep_IsAdmin" boolean NOT NULL DEFAULT false,
	"Dep_IsShow" boolean NOT NULL DEFAULT false,
	"Dep_IsUse" boolean NOT NULL DEFAULT false,
	"Dep_Level" integer NOT NULL DEFAULT 0,
	"Dep_Msn" character varying(255) COLLATE pg_catalog."default",
	"Dep_Order" integer NOT NULL DEFAULT 0,
	"Dep_PatId" integer NOT NULL DEFAULT 0,
	"Dep_Phone" character varying(255) COLLATE pg_catalog."default",
	"Dep_State" boolean NOT NULL DEFAULT false,
	"Dep_WorkAddr" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_depart PRIMARY KEY ("Dep_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Depart_Dep_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Depart_Dep_Id_seq" OWNED BY "Depart"."Dep_Id";
ALTER TABLE "Depart" ALTER COLUMN "Dep_Id" SET DEFAULT NEXTVAL('"Depart_Dep_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaDepart_PK" ON "Depart" USING btree ("Dep_Id" ASC);
CREATE INDEX IF NOT EXISTS "Depart_aaaaaDepart_PK" ON "Depart" USING btree ("Dep_Id" ASC);


-- 创建表 EmpAcc_Group --
DROP TABLE IF EXISTS "EmpAcc_Group" CASCADE;
CREATE TABLE IF NOT EXISTS "EmpAcc_Group"
(
	"Emgr_Id" integer NOT NULL DEFAULT 0,
	"Acc_Id" integer,
	"EGrp_Id" integer,
	"Org_Id" integer,
	 CONSTRAINT key_empacc_group PRIMARY KEY ("Emgr_Id")
);
CREATE SEQUENCE IF NOT EXISTS "EmpAcc_Group_Emgr_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "EmpAcc_Group_Emgr_Id_seq" OWNED BY "EmpAcc_Group"."Emgr_Id";
ALTER TABLE "EmpAcc_Group" ALTER COLUMN "Emgr_Id" SET DEFAULT NEXTVAL('"EmpAcc_Group_Emgr_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaEmpAcc_Group_PK" ON "EmpAcc_Group" USING btree ("Emgr_Id" ASC);
CREATE INDEX IF NOT EXISTS "EmpAcc_Group_aaaaaEmpAcc_Group_PK" ON "EmpAcc_Group" USING btree ("Emgr_Id" ASC);


-- 创建表 EmpAccount --
DROP TABLE IF EXISTS "EmpAccount" CASCADE;
CREATE TABLE IF NOT EXISTS "EmpAccount"
(
	"Acc_Id" integer NOT NULL DEFAULT 0,
	"Acc_AccName" character varying(255) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Acc_Age" integer NOT NULL DEFAULT 0,
	"Acc_Ans" character varying(255) COLLATE pg_catalog."default",
	"Acc_Birthday" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Acc_CheckUID" character varying(255) COLLATE pg_catalog."default",
	"Acc_Email" character varying(100) COLLATE pg_catalog."default",
	"Acc_EmpCode" character varying(255) COLLATE pg_catalog."default",
	"Acc_Gender" integer NOT NULL DEFAULT 0,
	"Acc_IDCardNumber" character varying(18) COLLATE pg_catalog."default",
	"Acc_IsAutoOut" boolean NOT NULL DEFAULT false,
	"Acc_IsOpenMobile" boolean NOT NULL DEFAULT false,
	"Acc_IsOpenTel" boolean NOT NULL DEFAULT false,
	"Acc_IsPartTime" boolean NOT NULL DEFAULT false,
	"Acc_IsUse" boolean NOT NULL DEFAULT false,
	"Acc_IsUseCard" boolean NOT NULL DEFAULT false,
	"Acc_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Acc_MobileTel" character varying(50) COLLATE pg_catalog."default",
	"Acc_Name" character varying(50) COLLATE pg_catalog."default",
	"Acc_NamePinyin" character varying(255) COLLATE pg_catalog."default",
	"Acc_OutTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Acc_Photo" character varying(255) COLLATE pg_catalog."default",
	"Acc_Pw" character varying(255) COLLATE pg_catalog."default",
	"Acc_QQ" character varying(50) COLLATE pg_catalog."default",
	"Acc_Qus" character varying(255) COLLATE pg_catalog."default",
	"Acc_RegTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Acc_Signature" character varying(255) COLLATE pg_catalog."default",
	"Acc_Tel" character varying(50) COLLATE pg_catalog."default",
	"Acc_Weixin" character varying(255) COLLATE pg_catalog."default",
	"Dep_CnName" character varying(100) COLLATE pg_catalog."default",
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"EGrp_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Posi_Id" integer NOT NULL DEFAULT 0,
	"Posi_Name" character varying(255) COLLATE pg_catalog."default",
	"Title_Id" integer NOT NULL DEFAULT 0,
	"Title_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_empaccount PRIMARY KEY ("Acc_Id")
);
CREATE SEQUENCE IF NOT EXISTS "EmpAccount_Acc_Id_seq" START WITH 24 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "EmpAccount_Acc_Id_seq" OWNED BY "EmpAccount"."Acc_Id";
ALTER TABLE "EmpAccount" ALTER COLUMN "Acc_Id" SET DEFAULT NEXTVAL('"EmpAccount_Acc_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaEmpAccount_PK" ON "EmpAccount" USING btree ("Acc_Id" ASC);
CREATE INDEX IF NOT EXISTS "EmpAccount_aaaaaEmpAccount_PK" ON "EmpAccount" USING btree ("Acc_Id" ASC);
CREATE INDEX IF NOT EXISTS "EmpAccount_IX_Acc_IsUse" ON "EmpAccount" USING btree ("Acc_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "EmpAccount_IX_Acc_Name" ON "EmpAccount" USING btree ("Acc_Name" ASC);
CREATE INDEX IF NOT EXISTS "EmpAccount_IX_Acc_RegTime" ON "EmpAccount" USING btree ("Acc_RegTime" ASC);
CREATE INDEX IF NOT EXISTS "EmpAccount_IX_Org_ID" ON "EmpAccount" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "EmpAccount_IX_Posi_Id" ON "EmpAccount" USING btree ("Posi_Id" ASC);
INSERT INTO "EmpAccount"("Acc_Id","Acc_AccName","Acc_Age","Acc_Ans","Acc_Birthday","Acc_CheckUID","Acc_Email","Acc_EmpCode","Acc_Gender","Acc_IDCardNumber","Acc_IsAutoOut","Acc_IsOpenMobile","Acc_IsOpenTel","Acc_IsPartTime","Acc_IsUse","Acc_IsUseCard","Acc_LastTime","Acc_MobileTel","Acc_Name","Acc_NamePinyin","Acc_OutTime","Acc_Photo","Acc_Pw","Acc_QQ","Acc_Qus","Acc_RegTime","Acc_Signature","Acc_Tel","Acc_Weixin","Dep_CnName","Dep_Id","EGrp_Id","Org_ID","Org_Name","Posi_Id","Posi_Name","Title_Id","Title_Name") VALUES (1,'super',1978,'南小','1752-12-31 15:48:34','81a6a7aee3f297019942eb0bd94ac8f4','5','A01',1,'',false,true,true,false,true,false,'2026-12-21 11:37:03','4006015615','超管','CG2','1752-12-31 15:48:34','','c4ca4238a0b923820dcc509a6f75849b','19303340','我就读的第一所学校的名称？','2005-01-11 16:00:00','','888','','核心开发部',32,0,4,'郑州微厦计算机科技有限公司',10,'系统管理员',3,'系统架构师');
INSERT INTO "EmpAccount"("Acc_Id","Acc_AccName","Acc_Age","Acc_Ans","Acc_Birthday","Acc_CheckUID","Acc_Email","Acc_EmpCode","Acc_Gender","Acc_IDCardNumber","Acc_IsAutoOut","Acc_IsOpenMobile","Acc_IsOpenTel","Acc_IsPartTime","Acc_IsUse","Acc_IsUseCard","Acc_LastTime","Acc_MobileTel","Acc_Name","Acc_NamePinyin","Acc_OutTime","Acc_Photo","Acc_Pw","Acc_QQ","Acc_Qus","Acc_RegTime","Acc_Signature","Acc_Tel","Acc_Weixin","Dep_CnName","Dep_Id","EGrp_Id","Org_ID","Org_Name","Posi_Id","Posi_Name","Title_Id","Title_Name") VALUES (23,'admin',1017,'没钱','2021-12-09 16:00:00','55ce58ca2e8c648d9a9b1a9ed04344a5','','',1,'',false,false,false,false,true,false,'2026-12-21 11:38:23','123','宋雷鸣','SLM','3017-01-04 12:44:42','13e240c0575e8fd657e10e4c389c8ec3.jpg','c4ca4238a0b923820dcc509a6f75849b','','我口袋里有几块钱？','2017-01-04 12:44:42','','','','科长',0,0,4,'郑州微厦计算机科技有限公司',19,'普通管理员',11,'科长');


-- 创建表 EmpGroup --
DROP TABLE IF EXISTS "EmpGroup" CASCADE;
CREATE TABLE IF NOT EXISTS "EmpGroup"
(
	"EGrp_Id" integer NOT NULL DEFAULT 0,
	"EGrp_Intro" character varying(255) COLLATE pg_catalog."default",
	"EGrp_IsSystem" boolean NOT NULL DEFAULT false,
	"EGrp_IsUse" boolean NOT NULL DEFAULT false,
	"EGrp_Name" character varying(255) COLLATE pg_catalog."default",
	"EGrp_Order" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_empgroup PRIMARY KEY ("EGrp_Id")
);
CREATE SEQUENCE IF NOT EXISTS "EmpGroup_EGrp_Id_seq" START WITH 3 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "EmpGroup_EGrp_Id_seq" OWNED BY "EmpGroup"."EGrp_Id";
ALTER TABLE "EmpGroup" ALTER COLUMN "EGrp_Id" SET DEFAULT NEXTVAL('"EmpGroup_EGrp_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaEmpGroup_PK" ON "EmpGroup" USING btree ("EGrp_Id" ASC);
CREATE INDEX IF NOT EXISTS "EmpGroup_aaaaaEmpGroup_PK" ON "EmpGroup" USING btree ("EGrp_Id" ASC);
INSERT INTO "EmpGroup"("EGrp_Id","EGrp_Intro","EGrp_IsSystem","EGrp_IsUse","EGrp_Name","EGrp_Order","Org_ID","Org_Name") VALUES (1,'d',false,true,'测试一',2,2,'');
INSERT INTO "EmpGroup"("EGrp_Id","EGrp_Intro","EGrp_IsSystem","EGrp_IsUse","EGrp_Name","EGrp_Order","Org_ID","Org_Name") VALUES (2,'',false,true,'测试二',1,2,'');


-- 创建表 EmpTitle --
DROP TABLE IF EXISTS "EmpTitle" CASCADE;
CREATE TABLE IF NOT EXISTS "EmpTitle"
(
	"Title_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Title_Intro" character varying(255) COLLATE pg_catalog."default",
	"Title_IsUse" boolean NOT NULL DEFAULT false,
	"Title_Name" character varying(255) COLLATE pg_catalog."default",
	"Title_Order" integer,
	 CONSTRAINT key_emptitle PRIMARY KEY ("Title_Id")
);
CREATE SEQUENCE IF NOT EXISTS "EmpTitle_Title_Id_seq" START WITH 13 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "EmpTitle_Title_Id_seq" OWNED BY "EmpTitle"."Title_Id";
ALTER TABLE "EmpTitle" ALTER COLUMN "Title_Id" SET DEFAULT NEXTVAL('"EmpTitle_Title_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "EmpTitle_IX_Org_ID" ON "EmpTitle" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaEmpTitle_PK" ON "EmpTitle" USING btree ("Title_Id" ASC);
CREATE INDEX IF NOT EXISTS "EmpTitle_aaaaaEmpTitle_PK" ON "EmpTitle" USING btree ("Title_Id" ASC);
CREATE INDEX IF NOT EXISTS "EmpTitle_IX_Title_IsUse" ON "EmpTitle" USING btree ("Title_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "EmpTitle_IX_Title_Name" ON "EmpTitle" USING btree ("Title_Name" ASC);
CREATE INDEX IF NOT EXISTS "EmpTitle_IX_Title_Tax" ON "EmpTitle" USING btree ("Title_Order" ASC);
INSERT INTO "EmpTitle"("Title_Id","Org_ID","Org_Name","Title_Intro","Title_IsUse","Title_Name","Title_Order") VALUES (1,2,'','',true,'大区经理',1);
INSERT INTO "EmpTitle"("Title_Id","Org_ID","Org_Name","Title_Intro","Title_IsUse","Title_Name","Title_Order") VALUES (2,2,'','',true,'测试工程师',4);
INSERT INTO "EmpTitle"("Title_Id","Org_ID","Org_Name","Title_Intro","Title_IsUse","Title_Name","Title_Order") VALUES (3,2,'','',true,'系统架构师',2);
INSERT INTO "EmpTitle"("Title_Id","Org_ID","Org_Name","Title_Intro","Title_IsUse","Title_Name","Title_Order") VALUES (4,2,'','',true,'招商经理',3);
INSERT INTO "EmpTitle"("Title_Id","Org_ID","Org_Name","Title_Intro","Title_IsUse","Title_Name","Title_Order") VALUES (10,4,'郑州微厦计算机科技有限公司','',true,'主任',1);
INSERT INTO "EmpTitle"("Title_Id","Org_ID","Org_Name","Title_Intro","Title_IsUse","Title_Name","Title_Order") VALUES (11,4,'郑州微厦计算机科技有限公司','',true,'科长',2);
INSERT INTO "EmpTitle"("Title_Id","Org_ID","Org_Name","Title_Intro","Title_IsUse","Title_Name","Title_Order") VALUES (9,4,'郑州微厦计算机科技有限公司','',true,'院长',3);
INSERT INTO "EmpTitle"("Title_Id","Org_ID","Org_Name","Title_Intro","Title_IsUse","Title_Name","Title_Order") VALUES (12,4,'郑州微厦计算机科技有限公司','',true,'处长',4);


-- 创建表 ExamGroup --
DROP TABLE IF EXISTS "ExamGroup" CASCADE;
CREATE TABLE IF NOT EXISTS "ExamGroup"
(
	"Eg_ID" integer NOT NULL DEFAULT 0,
	"Eg_Type" integer,
	"Exam_UID" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Sts_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_examgroup PRIMARY KEY ("Eg_ID")
);
CREATE SEQUENCE IF NOT EXISTS "ExamGroup_Eg_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "ExamGroup_Eg_ID_seq" OWNED BY "ExamGroup"."Eg_ID";
ALTER TABLE "ExamGroup" ALTER COLUMN "Eg_ID" SET DEFAULT NEXTVAL('"ExamGroup_Eg_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaExamGroup_PK" ON "ExamGroup" USING btree ("Eg_ID" ASC);
CREATE INDEX IF NOT EXISTS "ExamGroup_aaaaaExamGroup_PK" ON "ExamGroup" USING btree ("Eg_ID" ASC);


-- 创建表 ExamResults --
DROP TABLE IF EXISTS "ExamResults" CASCADE;
CREATE TABLE IF NOT EXISTS "ExamResults"
(
	"Exr_ID" integer NOT NULL DEFAULT 0,
	"Ac_Gender" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_IDCardNumber" character varying(50) COLLATE pg_catalog."default",
	"Ac_Name" character varying(255) COLLATE pg_catalog."default",
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"Etp_Id" bigint NOT NULL DEFAULT 0,
	"Exam_ID" bigint NOT NULL DEFAULT 0,
	"Exam_Name" character varying(255) COLLATE pg_catalog."default",
	"Exam_Title" character varying(255) COLLATE pg_catalog."default",
	"Exam_UID" character varying(255) COLLATE pg_catalog."default",
	"Exr_CalcTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Exr_Colligate" real NOT NULL DEFAULT 0,
	"Exr_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Exr_Draw" real NOT NULL DEFAULT 0,
	"Exr_IP" character varying(255) COLLATE pg_catalog."default",
	"Exr_IsCalc" boolean NOT NULL DEFAULT false,
	"Exr_IsManual" boolean NOT NULL DEFAULT false,
	"Exr_IsSubmit" boolean NOT NULL DEFAULT false,
	"Exr_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Exr_Mac" character varying(255) COLLATE pg_catalog."default",
	"Exr_OverTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Exr_Results" text,
	"Exr_Score" real NOT NULL DEFAULT 0,
	"Exr_ScoreFinal" real NOT NULL DEFAULT 0,
	"Exr_SubmitTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Sbj_Name" character varying(255) COLLATE pg_catalog."default",
	"Sts_ID" bigint NOT NULL DEFAULT 0,
	"Tp_Id" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_examresults PRIMARY KEY ("Exr_ID")
);
CREATE SEQUENCE IF NOT EXISTS "ExamResults_Exr_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "ExamResults_Exr_ID_seq" OWNED BY "ExamResults"."Exr_ID";
ALTER TABLE "ExamResults" ALTER COLUMN "Exr_ID" SET DEFAULT NEXTVAL('"ExamResults_Exr_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "ExamResults_IX_Ac_ID" ON "ExamResults" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Ac_IDCardNumber" ON "ExamResults" USING btree ("Ac_IDCardNumber" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Ac_Name" ON "ExamResults" USING btree ("Ac_Name" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Etp_Id" ON "ExamResults" USING btree ("Etp_Id" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Exam_ID" ON "ExamResults" USING btree ("Exam_ID" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Exr_CrtTime" ON "ExamResults" USING btree ("Exr_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_aaaaaExamResults_PK" ON "ExamResults" USING btree ("Exr_ID" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaExamResults_PK" ON "ExamResults" USING btree ("Exr_ID" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_IsSubmit" ON "ExamResults" USING btree ("Exr_IsSubmit" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_OverTime" ON "ExamResults" USING btree ("Exr_OverTime" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Exr_ScoreFinal" ON "ExamResults" USING btree ("Exr_ScoreFinal" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Org_ID" ON "ExamResults" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Sts_ID" ON "ExamResults" USING btree ("Sts_ID" ASC);
CREATE INDEX IF NOT EXISTS "ExamResults_IX_Tp_Id" ON "ExamResults" USING btree ("Tp_Id" ASC);


-- 创建表 ExamTestPaper --
DROP TABLE IF EXISTS "ExamTestPaper" CASCADE;
CREATE TABLE IF NOT EXISTS "ExamTestPaper"
(
	"Etp_Id" bigint NOT NULL DEFAULT 0,
	"Acc_AccName" character varying(255) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Acc_Id" integer NOT NULL DEFAULT 0,
	"Etp_Author" character varying(50) COLLATE pg_catalog."default",
	"Etp_Count" integer NOT NULL DEFAULT 0,
	"Etp_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Etp_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Etp_Diff" integer NOT NULL DEFAULT 0,
	"Etp_Diff2" integer NOT NULL DEFAULT 0,
	"Etp_FromConfig" text,
	"Etp_FromType" integer NOT NULL DEFAULT 0,
	"Etp_Intro" text,
	"Etp_IsBuild" boolean NOT NULL DEFAULT false,
	"Etp_IsDeleted" boolean NOT NULL DEFAULT false,
	"Etp_IsManual" boolean NOT NULL DEFAULT false,
	"Etp_IsRec" boolean NOT NULL DEFAULT false,
	"Etp_IsUse" boolean NOT NULL DEFAULT false,
	"Etp_Lasttime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Etp_Logo" character varying(255) COLLATE pg_catalog."default",
	"Etp_Name" character varying(255) COLLATE pg_catalog."default",
	"Etp_PassScore" integer NOT NULL DEFAULT 0,
	"Etp_Remind" text,
	"Etp_Span" integer NOT NULL DEFAULT 0,
	"Etp_SubName" character varying(255) COLLATE pg_catalog."default",
	"Etp_Total" integer NOT NULL DEFAULT 0,
	"Etp_Type" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_examtestpaper PRIMARY KEY ("Etp_Id")
);
CREATE INDEX IF NOT EXISTS "ExamTestPaper_IX_Acc_Id" ON "ExamTestPaper" USING btree ("Acc_Id" ASC);
CREATE INDEX IF NOT EXISTS "ExamTestPaper_IX_Etp_CrtTime" ON "ExamTestPaper" USING btree ("Etp_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "ExamTestPaper_IX_DeleteTime" ON "ExamTestPaper" USING btree ("Etp_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "ExamTestPaper_IX_Etp_Diff" ON "ExamTestPaper" USING btree ("Etp_Diff" ASC);
CREATE INDEX IF NOT EXISTS "ExamTestPaper_IX_Etp_IsDeleted" ON "ExamTestPaper" USING btree ("Etp_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "ExamTestPaper_Etp_IsManual" ON "ExamTestPaper" USING btree ("Etp_IsManual" ASC);
CREATE INDEX IF NOT EXISTS "ExamTestPaperr_IX_Etp_IsUse" ON "ExamTestPaper" USING btree ("Etp_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "ExamTestPaper_IX_Etp_Name" ON "ExamTestPaper" USING btree ("Etp_Name" ASC);
CREATE INDEX IF NOT EXISTS "ExamTestPaper_IX_Org_ID" ON "ExamTestPaper" USING btree ("Org_ID" ASC);


-- 创建表 Exam_Accounts --
DROP TABLE IF EXISTS "Exam_Accounts" CASCADE;
CREATE TABLE IF NOT EXISTS "Exam_Accounts"
(
	"Ea_ID" bigint NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Exam_UID" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_exam_accounts PRIMARY KEY ("Ea_ID")
);
CREATE INDEX IF NOT EXISTS "Exam_Accounts_IX_Ac_ID" ON "Exam_Accounts" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaExam_Accounts_PK" ON "Exam_Accounts" USING btree ("Ea_ID" ASC);
CREATE INDEX IF NOT EXISTS "Exam_Accounts_IX_Exam_UID" ON "Exam_Accounts" USING btree ("Exam_UID" ASC);


-- 创建表 Examination --
DROP TABLE IF EXISTS "Examination" CASCADE;
CREATE TABLE IF NOT EXISTS "Examination"
(
	"Exam_ID" bigint NOT NULL DEFAULT 0,
	"Acc_Id" integer NOT NULL DEFAULT 0,
	"Etp_Id" bigint NOT NULL DEFAULT 0,
	"Exam_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Exam_Date" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Exam_DateOver" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Exam_DateType" integer NOT NULL DEFAULT 0,
	"Exam_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Exam_GroupType" integer NOT NULL DEFAULT 0,
	"Exam_Intro" text,
	"Exam_IsAllowReview" boolean NOT NULL DEFAULT false,
	"Exam_IsDeleted" boolean NOT NULL DEFAULT false,
	"Exam_IsManual" boolean NOT NULL DEFAULT false,
	"Exam_IsRightClick" boolean NOT NULL DEFAULT false,
	"Exam_IsShowBtn" boolean NOT NULL DEFAULT false,
	"Exam_IsShowScore" boolean NOT NULL DEFAULT false,
	"Exam_IsTheme" boolean NOT NULL DEFAULT false,
	"Exam_IsToggle" boolean NOT NULL DEFAULT false,
	"Exam_IsUse" boolean NOT NULL DEFAULT false,
	"Exam_Monitor" character varying(255) COLLATE pg_catalog."default",
	"Exam_Name" character varying(255) COLLATE pg_catalog."default",
	"Exam_Order" integer NOT NULL DEFAULT 0,
	"Exam_PassScore" integer NOT NULL DEFAULT 0,
	"Exam_Purpose" integer NOT NULL DEFAULT 0,
	"Exam_QuesCount" integer NOT NULL DEFAULT 0,
	"Exam_Span" integer NOT NULL DEFAULT 0,
	"Exam_Title" character varying(255) COLLATE pg_catalog."default",
	"Exam_Total" integer NOT NULL DEFAULT 0,
	"Exam_UID" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Sbj_Name" character varying(255) COLLATE pg_catalog."default",
	"Th_ID" integer NOT NULL DEFAULT 0,
	"Th_Name" character varying(255) COLLATE pg_catalog."default",
	"Tp_Id" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_examination PRIMARY KEY ("Exam_ID")
);
CREATE INDEX IF NOT EXISTS "Examination_IX_Acc_Id" ON "Examination" USING btree ("Acc_Id" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Etp_Id" ON "Examination" USING btree ("Etp_Id" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Exam_Date" ON "Examination" USING btree ("Exam_Date" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_DeleteTime" ON "Examination" USING btree ("Exam_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_IsAllowReview" ON "Examination" USING btree ("Exam_IsAllowReview" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_IsDeleted" ON "Examination" USING btree ("Exam_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "Examination_Exam_IsManual" ON "Examination" USING btree ("Exam_IsManual" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_IsShowScore" ON "Examination" USING btree ("Exam_IsShowScore" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Exam_IsTheme" ON "Examination" USING btree ("Exam_IsTheme" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Exam_IsUse" ON "Examination" USING btree ("Exam_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Order" ON "Examination" USING btree ("Exam_Order" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Purpose" ON "Examination" USING btree ("Exam_Purpose" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Exam_Title" ON "Examination" USING btree ("Exam_Title" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Exam_UID" ON "Examination" USING btree ("Exam_UID" ASC);
CREATE INDEX IF NOT EXISTS "Examination_IX_Org_ID" ON "Examination" USING btree ("Org_ID" ASC);


-- 创建表 FuncPoint --
DROP TABLE IF EXISTS "FuncPoint" CASCADE;
CREATE TABLE IF NOT EXISTS "FuncPoint"
(
	"FPI_Id" integer NOT NULL DEFAULT 0,
	"FPI_IsShow" boolean NOT NULL DEFAULT false,
	"FPI_IsUse" boolean NOT NULL DEFAULT false,
	"FPI_Name" character varying(50) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Org_Id" integer,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_funcpoint PRIMARY KEY ("FPI_Id")
);
CREATE SEQUENCE IF NOT EXISTS "FuncPoint_FPI_Id_seq" START WITH 6 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "FuncPoint_FPI_Id_seq" OWNED BY "FuncPoint"."FPI_Id";
ALTER TABLE "FuncPoint" ALTER COLUMN "FPI_Id" SET DEFAULT NEXTVAL('"FuncPoint_FPI_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaFuncPoint_PK" ON "FuncPoint" USING btree ("FPI_Id" ASC);
CREATE INDEX IF NOT EXISTS "FuncPoint_aaaaaFuncPoint_PK" ON "FuncPoint" USING btree ("FPI_Id" ASC);
INSERT INTO "FuncPoint"("FPI_Id","FPI_IsShow","FPI_IsUse","FPI_Name","Org_Id","Org_Name") VALUES (2,true,true,'新增',0,'');
INSERT INTO "FuncPoint"("FPI_Id","FPI_IsShow","FPI_IsUse","FPI_Name","Org_Id","Org_Name") VALUES (3,true,true,'修改',0,'');
INSERT INTO "FuncPoint"("FPI_Id","FPI_IsShow","FPI_IsUse","FPI_Name","Org_Id","Org_Name") VALUES (4,true,true,'删除',0,'');
INSERT INTO "FuncPoint"("FPI_Id","FPI_IsShow","FPI_IsUse","FPI_Name","Org_Id","Org_Name") VALUES (5,true,true,'审核',0,'');


-- 创建表 Guide --
DROP TABLE IF EXISTS "Guide" CASCADE;
CREATE TABLE IF NOT EXISTS "Guide"
(
	"Gu_ID" bigint NOT NULL DEFAULT 0,
	"Acc_Id" integer,
	"Acc_Name" character varying(255) COLLATE pg_catalog."default",
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Cou_Name" character varying(255) COLLATE pg_catalog."default",
	"Gc_Title" character varying(255) COLLATE pg_catalog."default",
	"Gc_UID" character varying(255) COLLATE pg_catalog."default",
	"Gu_Author" character varying(50) COLLATE pg_catalog."default",
	"Gu_Color" character varying(50) COLLATE pg_catalog."default",
	"Gu_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Gu_Descr" character varying(255) COLLATE pg_catalog."default",
	"Gu_Details" text,
	"Gu_Endnote" text,
	"Gu_ErrInfo" character varying(255) COLLATE pg_catalog."default",
	"Gu_Font" character varying(50) COLLATE pg_catalog."default",
	"Gu_Intro" text,
	"Gu_IsDel" boolean NOT NULL DEFAULT false,
	"Gu_IsError" boolean NOT NULL DEFAULT false,
	"Gu_IsHot" boolean NOT NULL DEFAULT false,
	"Gu_IsImg" boolean NOT NULL DEFAULT false,
	"Gu_IsNote" boolean NOT NULL DEFAULT false,
	"Gu_IsOut" boolean NOT NULL DEFAULT false,
	"Gu_IsRec" boolean NOT NULL DEFAULT false,
	"Gu_IsShow" boolean NOT NULL DEFAULT false,
	"Gu_IsStatic" boolean NOT NULL DEFAULT false,
	"Gu_IsTop" boolean NOT NULL DEFAULT false,
	"Gu_IsUse" boolean NOT NULL DEFAULT false,
	"Gu_IsVerify" boolean NOT NULL DEFAULT false,
	"Gu_Keywords" character varying(255) COLLATE pg_catalog."default",
	"Gu_Label" character varying(255) COLLATE pg_catalog."default",
	"Gu_LastTime" TIMESTAMP WITH TIME ZONE,
	"Gu_Logo" character varying(255) COLLATE pg_catalog."default",
	"Gu_Number" integer NOT NULL DEFAULT 0,
	"Gu_OutUrl" character varying(255) COLLATE pg_catalog."default",
	"Gu_PushTime" TIMESTAMP WITH TIME ZONE,
	"Gu_Source" character varying(100) COLLATE pg_catalog."default",
	"Gu_Title" character varying(255) COLLATE pg_catalog."default",
	"Gu_TitleAbbr" character varying(50) COLLATE pg_catalog."default",
	"Gu_TitleFull" character varying(255) COLLATE pg_catalog."default",
	"Gu_TitleSub" character varying(255) COLLATE pg_catalog."default",
	"Gu_Uid" character varying(64) COLLATE pg_catalog."default",
	"Gu_VerifyMan" character varying(50) COLLATE pg_catalog."default",
	"Gu_VerifyTime" TIMESTAMP WITH TIME ZONE,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"OtherData" text,
	 CONSTRAINT key_guide PRIMARY KEY ("Gu_ID")
);
CREATE INDEX IF NOT EXISTS "Guide_IX_Cou_ID" ON "Guide" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Guide_IX_Gc_UID" ON "Guide" USING btree ("Gc_UID" ASC);
CREATE INDEX IF NOT EXISTS "Guide_IX_IsShow" ON "Guide" USING btree ("Gu_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "Guide_IX_Gu_IsShow" ON "Guide" USING btree ("Gu_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "Guide_IX_Gu_IsUse" ON "Guide" USING btree ("Gu_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Guide_IX_IsUse" ON "Guide" USING btree ("Gu_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Guide_IX_Gu_PushTime" ON "Guide" USING btree ("Gu_PushTime" ASC);
CREATE INDEX IF NOT EXISTS "Guide_IX_Gu_Title" ON "Guide" USING btree ("Gu_Title" ASC);
CREATE INDEX IF NOT EXISTS "Guide_IX_Org_ID" ON "Guide" USING btree ("Org_ID" ASC);


-- 创建表 GuideColumns --
DROP TABLE IF EXISTS "GuideColumns" CASCADE;
CREATE TABLE IF NOT EXISTS "GuideColumns"
(
	"Gc_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Cou_Name" character varying(255) COLLATE pg_catalog."default",
	"Gc_ByName" character varying(255) COLLATE pg_catalog."default",
	"Gc_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Gc_Descr" character varying(255) COLLATE pg_catalog."default",
	"Gc_Intro" text,
	"Gc_IsNote" boolean NOT NULL DEFAULT false,
	"Gc_IsUse" boolean NOT NULL DEFAULT false,
	"Gc_Keywords" character varying(255) COLLATE pg_catalog."default",
	"Gc_Order" integer NOT NULL DEFAULT 0,
	"Gc_PID" character varying(255) COLLATE pg_catalog."default",
	"Gc_Title" character varying(255) COLLATE pg_catalog."default",
	"Gc_Type" character varying(255) COLLATE pg_catalog."default",
	"Gc_UID" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_guidecolumns PRIMARY KEY ("Gc_ID")
);
CREATE SEQUENCE IF NOT EXISTS "GuideColumns_Gc_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "GuideColumns_Gc_ID_seq" OWNED BY "GuideColumns"."Gc_ID";
ALTER TABLE "GuideColumns" ALTER COLUMN "Gc_ID" SET DEFAULT NEXTVAL('"GuideColumns_Gc_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "GuideColumns_IX_Cou_ID" ON "GuideColumns" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaGuideColumns_PK" ON "GuideColumns" USING btree ("Gc_ID" ASC);
CREATE INDEX IF NOT EXISTS "GuideColumns_aaaaaGuideColumns_PK" ON "GuideColumns" USING btree ("Gc_ID" ASC);
CREATE INDEX IF NOT EXISTS "GuideColumns_IX_Gc_IsUse" ON "GuideColumns" USING btree ("Gc_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "GuideColumns_IX_Gc_Tax" ON "GuideColumns" USING btree ("Gc_Order" ASC);
CREATE INDEX IF NOT EXISTS "GuideColumns_IX_Gc_PID" ON "GuideColumns" USING btree ("Gc_PID" ASC);
CREATE INDEX IF NOT EXISTS "GuideColumns_IX_Gc_Title" ON "GuideColumns" USING btree ("Gc_Title" ASC);


-- 创建表 InternalLink --
DROP TABLE IF EXISTS "InternalLink" CASCADE;
CREATE TABLE IF NOT EXISTS "InternalLink"
(
	"IL_ID" integer NOT NULL DEFAULT 0,
	"IL_CrtTime" TIMESTAMP WITH TIME ZONE,
	"IL_IsUse" boolean NOT NULL DEFAULT false,
	"IL_Name" character varying(255) COLLATE pg_catalog."default",
	"IL_Target" character varying(255) COLLATE pg_catalog."default",
	"IL_Title" character varying(255) COLLATE pg_catalog."default",
	"IL_Url" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_internallink PRIMARY KEY ("IL_ID")
);
CREATE SEQUENCE IF NOT EXISTS "InternalLink_IL_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "InternalLink_IL_ID_seq" OWNED BY "InternalLink"."IL_ID";
ALTER TABLE "InternalLink" ALTER COLUMN "IL_ID" SET DEFAULT NEXTVAL('"InternalLink_IL_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaInternalLink_PK" ON "InternalLink" USING btree ("IL_ID" ASC);
CREATE INDEX IF NOT EXISTS "InternalLink_aaaaaInternalLink_PK" ON "InternalLink" USING btree ("IL_ID" ASC);


-- 创建表 Knowledge --
DROP TABLE IF EXISTS "Knowledge" CASCADE;
CREATE TABLE IF NOT EXISTS "Knowledge"
(
	"Kn_ID" bigint NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Kn_Author" character varying(50) COLLATE pg_catalog."default",
	"Kn_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Kn_Descr" character varying(255) COLLATE pg_catalog."default",
	"Kn_Details" text,
	"Kn_Intro" text,
	"Kn_IsDel" boolean NOT NULL DEFAULT false,
	"Kn_IsHot" boolean NOT NULL DEFAULT false,
	"Kn_IsNote" boolean NOT NULL DEFAULT false,
	"Kn_IsRec" boolean NOT NULL DEFAULT false,
	"Kn_IsTop" boolean NOT NULL DEFAULT false,
	"Kn_IsUse" boolean NOT NULL DEFAULT false,
	"Kn_Keywords" character varying(255) COLLATE pg_catalog."default",
	"Kn_Label" character varying(255) COLLATE pg_catalog."default",
	"Kn_LastTime" TIMESTAMP WITH TIME ZONE,
	"Kn_Logo" character varying(255) COLLATE pg_catalog."default",
	"Kn_Number" integer NOT NULL DEFAULT 0,
	"Kn_Source" character varying(100) COLLATE pg_catalog."default",
	"Kn_Title" character varying(255) COLLATE pg_catalog."default",
	"Kn_TitleFull" character varying(255) COLLATE pg_catalog."default",
	"Kn_TitleSub" character varying(255) COLLATE pg_catalog."default",
	"Kn_Uid" character varying(64) COLLATE pg_catalog."default",
	"Kns_ID" bigint NOT NULL DEFAULT 0,
	"Kns_Name" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"OtherData" text,
	"Th_ID" integer NOT NULL DEFAULT 0,
	"Th_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_knowledge PRIMARY KEY ("Kn_ID")
);
CREATE INDEX IF NOT EXISTS "Knowledge_IX_Cou_ID" ON "Knowledge" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Knowledge_IX_Kn_CrtTime" ON "Knowledge" USING btree ("Kn_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "Knowledge_IX_Kn_IsUse" ON "Knowledge" USING btree ("Kn_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Knowledge_IX_Kn_Title" ON "Knowledge" USING btree ("Kn_Title" ASC);
CREATE INDEX IF NOT EXISTS "Knowledge_IX_Kns_ID" ON "Knowledge" USING btree ("Kns_ID" ASC);


-- 创建表 KnowledgeSort --
DROP TABLE IF EXISTS "KnowledgeSort" CASCADE;
CREATE TABLE IF NOT EXISTS "KnowledgeSort"
(
	"Kns_ID" bigint NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Kns_ByName" character varying(255) COLLATE pg_catalog."default",
	"Kns_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Kns_Intro" character varying(255) COLLATE pg_catalog."default",
	"Kns_IsUse" boolean NOT NULL DEFAULT false,
	"Kns_Name" character varying(50) COLLATE pg_catalog."default",
	"Kns_Order" integer NOT NULL DEFAULT 0,
	"Kns_PID" bigint NOT NULL DEFAULT 0,
	"Kns_Type" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_knowledgesort PRIMARY KEY ("Kns_ID")
);
CREATE INDEX IF NOT EXISTS "KnowledgeSort_IX_Cou_ID" ON "KnowledgeSort" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "KnowledgeSort_IX_Kns_IsUse" ON "KnowledgeSort" USING btree ("Kns_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "KnowledgeSort_IX_Kns_Tax" ON "KnowledgeSort" USING btree ("Kns_Order" ASC);
CREATE INDEX IF NOT EXISTS "KnowledgeSort_IX_Kns_PID" ON "KnowledgeSort" USING btree ("Kns_PID" ASC);
CREATE INDEX IF NOT EXISTS "KnowledgeSort_IX_Org_ID" ON "KnowledgeSort" USING btree ("Org_ID" ASC);


-- 创建表 LearningCard --
DROP TABLE IF EXISTS "LearningCard" CASCADE;
CREATE TABLE IF NOT EXISTS "LearningCard"
(
	"Lc_ID" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Lc_Code" character varying(100) COLLATE pg_catalog."default",
	"Lc_Coupon" integer NOT NULL DEFAULT 0,
	"Lc_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lc_IsEnable" boolean NOT NULL DEFAULT false,
	"Lc_IsUsed" boolean NOT NULL DEFAULT false,
	"Lc_LimitEnd" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lc_LimitStart" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lc_Price" real NOT NULL DEFAULT 0,
	"Lc_Pw" character varying(50) COLLATE pg_catalog."default",
	"Lc_QrcodeBase64" text,
	"Lc_ReceiveTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lc_Span" integer NOT NULL DEFAULT 0,
	"Lc_State" integer NOT NULL DEFAULT 0,
	"Lc_UsedTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lcs_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_learningcard PRIMARY KEY ("Lc_ID")
);
CREATE SEQUENCE IF NOT EXISTS "LearningCard_Lc_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LearningCard_Lc_ID_seq" OWNED BY "LearningCard"."Lc_ID";
ALTER TABLE "LearningCard" ALTER COLUMN "Lc_ID" SET DEFAULT NEXTVAL('"LearningCard_Lc_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "LearningCard_IX_Ac_AccName" ON "LearningCard" USING btree ("Ac_AccName" ASC);
CREATE INDEX IF NOT EXISTS "LearningCard_IX_Ac_ID" ON "LearningCard" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "LearningCard_IX_Lc_Code" ON "LearningCard" USING btree ("Lc_Code" ASC);
CREATE INDEX IF NOT EXISTS "LearningCard_IX_Lc_IsUsed" ON "LearningCard" USING btree ("Lc_IsUsed" ASC);
CREATE INDEX IF NOT EXISTS "LearningCard_IX_Lc_Pw" ON "LearningCard" USING btree ("Lc_Pw" ASC);
CREATE INDEX IF NOT EXISTS "LearningCard_IX_Lc_State" ON "LearningCard" USING btree ("Lc_State" ASC);
CREATE INDEX IF NOT EXISTS "LearningCard_IX_Lcs_ID" ON "LearningCard" USING btree ("Lcs_ID" ASC);
CREATE INDEX IF NOT EXISTS "LearningCard_IX_Org_ID" ON "LearningCard" USING btree ("Org_ID" ASC);


-- 创建表 LearningCardSet --
DROP TABLE IF EXISTS "LearningCardSet" CASCADE;
CREATE TABLE IF NOT EXISTS "LearningCardSet"
(
	"Lcs_ID" integer NOT NULL DEFAULT 0,
	"Lcs_BuildCount" integer NOT NULL DEFAULT 0,
	"Lcs_CodeLength" integer NOT NULL DEFAULT 0,
	"Lcs_Count" integer NOT NULL DEFAULT 0,
	"Lcs_Coupon" integer NOT NULL DEFAULT 0,
	"Lcs_CoursesCount" integer NOT NULL DEFAULT 0,
	"Lcs_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lcs_Intro" character varying(500) COLLATE pg_catalog."default",
	"Lcs_IsEnable" boolean NOT NULL DEFAULT false,
	"Lcs_IsFixed" boolean NOT NULL DEFAULT false,
	"Lcs_LimitEnd" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lcs_LimitStart" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lcs_MaxCount" integer NOT NULL DEFAULT 0,
	"Lcs_Price" real NOT NULL DEFAULT 0,
	"Lcs_PwLength" integer NOT NULL DEFAULT 0,
	"Lcs_RelatedCourses" text,
	"Lcs_SecretKey" character varying(100) COLLATE pg_catalog."default",
	"Lcs_Span" integer NOT NULL DEFAULT 0,
	"Lcs_Theme" character varying(200) COLLATE pg_catalog."default",
	"Lcs_Unit" character varying(50) COLLATE pg_catalog."default",
	"Lsc_UsedCount" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_learningcardset PRIMARY KEY ("Lcs_ID")
);
CREATE SEQUENCE IF NOT EXISTS "LearningCardSet_Lcs_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LearningCardSet_Lcs_ID_seq" OWNED BY "LearningCardSet"."Lcs_ID";
ALTER TABLE "LearningCardSet" ALTER COLUMN "Lcs_ID" SET DEFAULT NEXTVAL('"LearningCardSet_Lcs_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "LearningCardSet_IX_Lcs_Count" ON "LearningCardSet" USING btree ("Lcs_Count" ASC);
CREATE INDEX IF NOT EXISTS "LearningCardSet_IX_Lcs_CoursesCount" ON "LearningCardSet" USING btree ("Lcs_CoursesCount" ASC);
CREATE INDEX IF NOT EXISTS "LearningCardSet_IX_Lcs_CrtTime" ON "LearningCardSet" USING btree ("Lcs_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "LearningCardSet_IX_Lcs_IsEnable" ON "LearningCardSet" USING btree ("Lcs_IsEnable" ASC);
CREATE INDEX IF NOT EXISTS "LearningCardSet_IX_Lcs_Price" ON "LearningCardSet" USING btree ("Lcs_Price" ASC);
CREATE INDEX IF NOT EXISTS "LearningCardSet_IX_Lcs_Theme" ON "LearningCardSet" USING btree ("Lcs_Theme" ASC);
CREATE INDEX IF NOT EXISTS "LearningCardSet_IX_Lsc_UsedCount" ON "LearningCardSet" USING btree ("Lsc_UsedCount" ASC);
CREATE INDEX IF NOT EXISTS "LearningCardSet_IX_Org_ID" ON "LearningCardSet" USING btree ("Org_ID" ASC);


-- 创建表 LimitDomain --
DROP TABLE IF EXISTS "LimitDomain" CASCADE;
CREATE TABLE IF NOT EXISTS "LimitDomain"
(
	"LD_ID" integer NOT NULL DEFAULT 0,
	"LD_Intro" character varying(500) COLLATE pg_catalog."default",
	"LD_IsUse" boolean NOT NULL DEFAULT false,
	"LD_Name" character varying(50) COLLATE pg_catalog."default",
	 CONSTRAINT key_limitdomain PRIMARY KEY ("LD_ID")
);
CREATE SEQUENCE IF NOT EXISTS "LimitDomain_LD_ID_seq" START WITH 8 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LimitDomain_LD_ID_seq" OWNED BY "LimitDomain"."LD_ID";
ALTER TABLE "LimitDomain" ALTER COLUMN "LD_ID" SET DEFAULT NEXTVAL('"LimitDomain_LD_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "LimitDomain_IX_LD_IsUse" ON "LimitDomain" USING btree ("LD_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "LimitDomain_IX_LD_Name" ON "LimitDomain" USING btree ("LD_Name" ASC);
INSERT INTO "LimitDomain"("LD_ID","LD_Intro","LD_IsUse","LD_Name") VALUES (1,'邮件服务器2',true,'email');
INSERT INTO "LimitDomain"("LD_ID","LD_Intro","LD_IsUse","LD_Name") VALUES (2,'',true,'bbs');
INSERT INTO "LimitDomain"("LD_ID","LD_Intro","LD_IsUse","LD_Name") VALUES (3,'',true,'student');
INSERT INTO "LimitDomain"("LD_ID","LD_Intro","LD_IsUse","LD_Name") VALUES (4,'',true,'admin');
INSERT INTO "LimitDomain"("LD_ID","LD_Intro","LD_IsUse","LD_Name") VALUES (5,'',true,'teacher');
INSERT INTO "LimitDomain"("LD_ID","LD_Intro","LD_IsUse","LD_Name") VALUES (6,'',false,'course');
INSERT INTO "LimitDomain"("LD_ID","LD_Intro","LD_IsUse","LD_Name") VALUES (7,'',true,'classone');


-- 创建表 Links --
DROP TABLE IF EXISTS "Links" CASCADE;
CREATE TABLE IF NOT EXISTS "Links"
(
	"Lk_Id" integer NOT NULL DEFAULT 0,
	"Lk_Email" character varying(255) COLLATE pg_catalog."default",
	"Lk_Explain" character varying(255) COLLATE pg_catalog."default",
	"Lk_IsApply" boolean NOT NULL DEFAULT false,
	"Lk_IsShow" boolean NOT NULL DEFAULT false,
	"Lk_IsUse" boolean NOT NULL DEFAULT false,
	"Lk_IsVerify" boolean NOT NULL DEFAULT false,
	"Lk_Logo" character varying(255) COLLATE pg_catalog."default",
	"Lk_LogoSmall" character varying(255) COLLATE pg_catalog."default",
	"Lk_Mobile" character varying(255) COLLATE pg_catalog."default",
	"Lk_Name" character varying(255) COLLATE pg_catalog."default",
	"Lk_Order" integer,
	"Lk_QQ" character varying(255) COLLATE pg_catalog."default",
	"Lk_SiteMaster" character varying(255) COLLATE pg_catalog."default",
	"Lk_Tootip" character varying(255) COLLATE pg_catalog."default",
	"Lk_Url" character varying(255) COLLATE pg_catalog."default",
	"Ls_Id" integer,
	"Ls_Name" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_links PRIMARY KEY ("Lk_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Links_Lk_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Links_Lk_Id_seq" OWNED BY "Links"."Lk_Id";
ALTER TABLE "Links" ALTER COLUMN "Lk_Id" SET DEFAULT NEXTVAL('"Links_Lk_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaLinks_PK" ON "Links" USING btree ("Lk_Id" ASC);
CREATE INDEX IF NOT EXISTS "Links_aaaaaLinks_PK" ON "Links" USING btree ("Lk_Id" ASC);
CREATE INDEX IF NOT EXISTS "Links_IX_Lk_IsShow" ON "Links" USING btree ("Lk_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "Links_IX_Lk_IsUse" ON "Links" USING btree ("Lk_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Links_IX_Lk_Name" ON "Links" USING btree ("Lk_Name" ASC);
CREATE INDEX IF NOT EXISTS "Links_IX_Lk_Tax" ON "Links" USING btree ("Lk_Order" ASC);
CREATE INDEX IF NOT EXISTS "Links_IX_Lk_Url" ON "Links" USING btree ("Lk_Url" ASC);
CREATE INDEX IF NOT EXISTS "Links_IX_Ls_Id" ON "Links" USING btree ("Ls_Id" ASC);
CREATE INDEX IF NOT EXISTS "Links_IX_Org_ID" ON "Links" USING btree ("Org_ID" ASC);


-- 创建表 LinksSort --
DROP TABLE IF EXISTS "LinksSort" CASCADE;
CREATE TABLE IF NOT EXISTS "LinksSort"
(
	"Ls_Id" integer NOT NULL DEFAULT 0,
	"Ls_IsImg" boolean NOT NULL DEFAULT false,
	"Ls_IsShow" boolean NOT NULL DEFAULT false,
	"Ls_IsText" boolean NOT NULL DEFAULT false,
	"Ls_IsUse" boolean NOT NULL DEFAULT false,
	"Ls_Logo" character varying(255) COLLATE pg_catalog."default",
	"Ls_Name" character varying(255) COLLATE pg_catalog."default",
	"Ls_Order" integer,
	"Ls_PatId" integer,
	"Ls_Tootip" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_linkssort PRIMARY KEY ("Ls_Id")
);
CREATE SEQUENCE IF NOT EXISTS "LinksSort_Ls_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LinksSort_Ls_Id_seq" OWNED BY "LinksSort"."Ls_Id";
ALTER TABLE "LinksSort" ALTER COLUMN "Ls_Id" SET DEFAULT NEXTVAL('"LinksSort_Ls_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaLinksSort_PK" ON "LinksSort" USING btree ("Ls_Id" ASC);
CREATE INDEX IF NOT EXISTS "LinksSort_aaaaaLinksSort_PK" ON "LinksSort" USING btree ("Ls_Id" ASC);
CREATE INDEX IF NOT EXISTS "LinksSort_IX_Ls_IsShow" ON "LinksSort" USING btree ("Ls_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "LinksSort_IX_Ls_IsUse" ON "LinksSort" USING btree ("Ls_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "LinksSort_IX_Ls_Name" ON "LinksSort" USING btree ("Ls_Name" ASC);
CREATE INDEX IF NOT EXISTS "LinksSort_IX_Ls_Tax" ON "LinksSort" USING btree ("Ls_Order" ASC);
CREATE INDEX IF NOT EXISTS "LinksSort_IX_Org_ID" ON "LinksSort" USING btree ("Org_ID" ASC);


-- 创建表 LlmRecords --
DROP TABLE IF EXISTS "LlmRecords" CASCADE;
CREATE TABLE IF NOT EXISTS "LlmRecords"
(
	"Llr_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Llr_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Llr_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Llr_Records" text,
	"Llr_Topic" character varying(500) COLLATE pg_catalog."default",
	 CONSTRAINT key_llmrecords PRIMARY KEY ("Llr_ID")
);
CREATE SEQUENCE IF NOT EXISTS "LlmRecords_Llr_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LlmRecords_Llr_ID_seq" OWNED BY "LlmRecords"."Llr_ID";
ALTER TABLE "LlmRecords" ALTER COLUMN "Llr_ID" SET DEFAULT NEXTVAL('"LlmRecords_Llr_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "LlmRecords_IX_Ac_ID" ON "LlmRecords" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "LlmRecords_IX_Cou_ID" ON "LlmRecords" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "LlmRecords_IX_Llr_CrtTime" ON "LlmRecords" USING btree ("Llr_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "LlmRecords_aaaaaLlmRecords_PK" ON "LlmRecords" USING btree ("Llr_ID" ASC);
CREATE INDEX IF NOT EXISTS "LlmRecords_IX_Llr_LastTimee" ON "LlmRecords" USING btree ("Llr_LastTime" ASC);


-- 创建表 LogForStudentExercise --
DROP TABLE IF EXISTS "LogForStudentExercise" CASCADE;
CREATE TABLE IF NOT EXISTS "LogForStudentExercise"
(
	"Lse_ID" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_Name" character varying(50) COLLATE pg_catalog."default",
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Lse_Answer" integer NOT NULL DEFAULT 0,
	"Lse_Browser" character varying(255) COLLATE pg_catalog."default",
	"Lse_Correct" integer NOT NULL DEFAULT 0,
	"Lse_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lse_GeogData" text,
	"Lse_IP" character varying(50) COLLATE pg_catalog."default",
	"Lse_JsonData" text,
	"Lse_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lse_OS" character varying(255) COLLATE pg_catalog."default",
	"Lse_Platform" character varying(255) COLLATE pg_catalog."default",
	"Lse_Rate" DECIMAL(18,12) NOT NULL DEFAULT 0,
	"Lse_Sum" integer NOT NULL DEFAULT 0,
	"Lse_Wrong" integer NOT NULL DEFAULT 0,
	"Ol_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_logforstudentexercise PRIMARY KEY ("Lse_ID")
);
CREATE SEQUENCE IF NOT EXISTS "LogForStudentExercise_Lse_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LogForStudentExercise_Lse_ID_seq" OWNED BY "LogForStudentExercise"."Lse_ID";
ALTER TABLE "LogForStudentExercise" ALTER COLUMN "Lse_ID" SET DEFAULT NEXTVAL('"LogForStudentExercise_Lse_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "LogForStudentExercise_IX_Ac_ID" ON "LogForStudentExercise" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentExercise_IX_Cou_ID" ON "LogForStudentExercise" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentExercise_IX_Lse_LastTime" ON "LogForStudentExercise" USING btree ("Lse_LastTime" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentExercise_IX_Ol_ID" ON "LogForStudentExercise" USING btree ("Ol_ID" ASC);


-- 创建表 LogForStudentOnline --
DROP TABLE IF EXISTS "LogForStudentOnline" CASCADE;
CREATE TABLE IF NOT EXISTS "LogForStudentOnline"
(
	"Lso_ID" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_Name" character varying(50) COLLATE pg_catalog."default",
	"Lso_Address" character varying(255) COLLATE pg_catalog."default",
	"Lso_BrowseTime" integer NOT NULL DEFAULT 0,
	"Lso_Browser" character varying(255) COLLATE pg_catalog."default",
	"Lso_City" character varying(255) COLLATE pg_catalog."default",
	"Lso_Code" integer NOT NULL DEFAULT 0,
	"Lso_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lso_District" character varying(255) COLLATE pg_catalog."default",
	"Lso_GeogType" integer NOT NULL DEFAULT 0,
	"Lso_IP" character varying(50) COLLATE pg_catalog."default",
	"Lso_Info" character varying(255) COLLATE pg_catalog."default",
	"Lso_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lso_Latitude" DECIMAL(20,15) NOT NULL DEFAULT 0,
	"Lso_LoginDate" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lso_LoginTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lso_LogoutTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lso_Longitude" DECIMAL(20,15) NOT NULL DEFAULT 0,
	"Lso_OS" character varying(255) COLLATE pg_catalog."default",
	"Lso_OnlineTime" integer NOT NULL DEFAULT 0,
	"Lso_Platform" character varying(255) COLLATE pg_catalog."default",
	"Lso_Province" character varying(255) COLLATE pg_catalog."default",
	"Lso_Source" character varying(255) COLLATE pg_catalog."default",
	"Lso_UID" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_logforstudentonline PRIMARY KEY ("Lso_ID")
);
CREATE SEQUENCE IF NOT EXISTS "LogForStudentOnline_Lso_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LogForStudentOnline_Lso_ID_seq" OWNED BY "LogForStudentOnline"."Lso_ID";
ALTER TABLE "LogForStudentOnline" ALTER COLUMN "Lso_ID" SET DEFAULT NEXTVAL('"LogForStudentOnline_Lso_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "LogForStudentOnline_IX_Ac_ID" ON "LogForStudentOnline" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentOnline_IX_CrtTime" ON "LogForStudentOnline" USING btree ("Lso_CrtTime" ASC);


-- 创建表 LogForStudentQuestions --
DROP TABLE IF EXISTS "LogForStudentQuestions" CASCADE;
CREATE TABLE IF NOT EXISTS "LogForStudentQuestions"
(
	"Lsq_ID" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Lsq_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lsq_Index" integer NOT NULL DEFAULT 0,
	"Lsq_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ol_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_logforstudentquestions PRIMARY KEY ("Lsq_ID")
);
CREATE SEQUENCE IF NOT EXISTS "LogForStudentQuestions_Lsq_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LogForStudentQuestions_Lsq_ID_seq" OWNED BY "LogForStudentQuestions"."Lsq_ID";
ALTER TABLE "LogForStudentQuestions" ALTER COLUMN "Lsq_ID" SET DEFAULT NEXTVAL('"LogForStudentQuestions_Lsq_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "LogForStudentQuestions_IX_Ac_ID" ON "LogForStudentQuestions" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentQuestions_IX_Cou_ID" ON "LogForStudentQuestions" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentQuestions_IX_Ol_ID" ON "LogForStudentQuestions" USING btree ("Ol_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentQuestions_IX_Org_ID" ON "LogForStudentQuestions" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentQuestions_IX_Qus_ID" ON "LogForStudentQuestions" USING btree ("Qus_ID" ASC);


-- 创建表 LogForStudentStudy --
DROP TABLE IF EXISTS "LogForStudentStudy" CASCADE;
CREATE TABLE IF NOT EXISTS "LogForStudentStudy"
(
	"Lss_ID" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_Name" character varying(50) COLLATE pg_catalog."default",
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Lss_Browser" character varying(255) COLLATE pg_catalog."default",
	"Lss_Complete" real NOT NULL DEFAULT 0,
	"Lss_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lss_Details" text,
	"Lss_Duration" integer NOT NULL DEFAULT 0,
	"Lss_GeogData" text,
	"Lss_IP" character varying(50) COLLATE pg_catalog."default",
	"Lss_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Lss_OS" character varying(255) COLLATE pg_catalog."default",
	"Lss_Platform" character varying(255) COLLATE pg_catalog."default",
	"Lss_PlayTime" integer NOT NULL DEFAULT 0,
	"Lss_StudyTime" integer NOT NULL DEFAULT 0,
	"Lss_UID" character varying(255) COLLATE pg_catalog."default",
	"Ol_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_logforstudentstudy PRIMARY KEY ("Lss_ID")
);
CREATE SEQUENCE IF NOT EXISTS "LogForStudentStudy_Lss_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "LogForStudentStudy_Lss_ID_seq" OWNED BY "LogForStudentStudy"."Lss_ID";
ALTER TABLE "LogForStudentStudy" ALTER COLUMN "Lss_ID" SET DEFAULT NEXTVAL('"LogForStudentStudy_Lss_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "LogForStudentStudy_IX_Ac_Ol_Cou" ON "LogForStudentStudy" USING btree ("Ac_ID" ASC,"Ol_ID" ASC,"Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentStudy_IX_Cou_ID" ON "LogForStudentStudy" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentStudy_IX_Lss_LastTime" ON "LogForStudentStudy" USING btree ("Lss_LastTime" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentStudy_IX_Ol_ID" ON "LogForStudentStudy" USING btree ("Ol_ID" ASC);
CREATE INDEX IF NOT EXISTS "LogForStudentStudy_IX_Org_ID" ON "LogForStudentStudy" USING btree ("Org_ID" ASC);


-- 创建表 Logs --
DROP TABLE IF EXISTS "Logs" CASCADE;
CREATE TABLE IF NOT EXISTS "Logs"
(
	"Log_Id" integer NOT NULL DEFAULT 0,
	"Acc_Id" integer,
	"Acc_Name" character varying(50) COLLATE pg_catalog."default",
	"Log_Browser" character varying(50) COLLATE pg_catalog."default",
	"Log_FileName" character varying(255) COLLATE pg_catalog."default",
	"Log_IP" character varying(50) COLLATE pg_catalog."default",
	"Log_MenuId" integer,
	"Log_MenuName" character varying(50) COLLATE pg_catalog."default",
	"Log_OS" character varying(50) COLLATE pg_catalog."default",
	"Log_Time" TIMESTAMP WITH TIME ZONE,
	"Log_Type" character varying(50) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_logs PRIMARY KEY ("Log_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Logs_Log_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Logs_Log_Id_seq" OWNED BY "Logs"."Log_Id";
ALTER TABLE "Logs" ALTER COLUMN "Log_Id" SET DEFAULT NEXTVAL('"Logs_Log_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaLogs_PK" ON "Logs" USING btree ("Log_Id" ASC);
CREATE INDEX IF NOT EXISTS "Logs_aaaaaLogs_PK" ON "Logs" USING btree ("Log_Id" ASC);


-- 创建表 ManageMenu --
DROP TABLE IF EXISTS "ManageMenu" CASCADE;
CREATE TABLE IF NOT EXISTS "ManageMenu"
(
	"MM_Id" integer NOT NULL DEFAULT 0,
	"MM_AbbrName" character varying(255) COLLATE pg_catalog."default",
	"MM_Color" character varying(50) COLLATE pg_catalog."default",
	"MM_Complete" integer NOT NULL DEFAULT 0,
	"MM_Font" character varying(50) COLLATE pg_catalog."default",
	"MM_Func" character varying(50) COLLATE pg_catalog."default",
	"MM_Help" character varying(1000) COLLATE pg_catalog."default",
	"MM_IcoCode" character varying(50) COLLATE pg_catalog."default",
	"MM_IcoColor" character varying(100) COLLATE pg_catalog."default",
	"MM_IcoSize" integer NOT NULL DEFAULT 0,
	"MM_IcoX" integer NOT NULL DEFAULT 0,
	"MM_IcoY" integer NOT NULL DEFAULT 0,
	"MM_Intro" text,
	"MM_IsBold" boolean NOT NULL DEFAULT false,
	"MM_IsChilds" boolean NOT NULL DEFAULT false,
	"MM_IsFixed" boolean NOT NULL DEFAULT false,
	"MM_IsItalic" boolean NOT NULL DEFAULT false,
	"MM_IsShow" boolean NOT NULL DEFAULT false,
	"MM_IsUse" boolean NOT NULL DEFAULT false,
	"MM_Link" character varying(255) COLLATE pg_catalog."default",
	"MM_Marker" character varying(255) COLLATE pg_catalog."default",
	"MM_Name" character varying(100) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"MM_Order" integer NOT NULL DEFAULT 0,
	"MM_PatId" character varying(255) COLLATE pg_catalog."default",
	"MM_Root" integer NOT NULL DEFAULT 0,
	"MM_Type" character varying(50) COLLATE pg_catalog."default",
	"MM_UID" character varying(255) COLLATE pg_catalog."default",
	"MM_WinHeight" integer NOT NULL DEFAULT 0,
	"MM_WinID" character varying(255) COLLATE pg_catalog."default",
	"MM_WinMax" boolean NOT NULL DEFAULT false,
	"MM_WinMin" boolean NOT NULL DEFAULT false,
	"MM_WinMove" boolean NOT NULL DEFAULT false,
	"MM_WinResize" boolean NOT NULL DEFAULT false,
	"MM_WinWidth" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_managemenu PRIMARY KEY ("MM_Id")
);
CREATE SEQUENCE IF NOT EXISTS "ManageMenu_MM_Id_seq" START WITH 52132 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "ManageMenu_MM_Id_seq" OWNED BY "ManageMenu"."MM_Id";
ALTER TABLE "ManageMenu" ALTER COLUMN "MM_Id" SET DEFAULT NEXTVAL('"ManageMenu_MM_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "ManageMenu_IX_MM_Func" ON "ManageMenu" USING btree ("MM_Func" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaManageMenu_PK" ON "ManageMenu" USING btree ("MM_Id" ASC);
CREATE INDEX IF NOT EXISTS "ManageMenu_aaaaaManageMenu_PK" ON "ManageMenu" USING btree ("MM_Id" ASC);
CREATE INDEX IF NOT EXISTS "ManageMenu_IX_MM_IsShow" ON "ManageMenu" USING btree ("MM_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "ManageMenu_IX_MM_IsUse" ON "ManageMenu" USING btree ("MM_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "ManageMenu_IX_MM_Tax" ON "ManageMenu" USING btree ("MM_Order" ASC);
CREATE INDEX IF NOT EXISTS "ManageMenu_IX_MM_PatId" ON "ManageMenu" USING btree ("MM_PatId" ASC);
CREATE INDEX IF NOT EXISTS "ManageMenu_IX_MM_UID" ON "ManageMenu" USING btree ("MM_UID" ASC);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46530,'','',100,'','func','','e813','',0,0,0,'已经选学的课程',false,true,false,false,false,true,'/student/course/index','','我的课程',0,'547',547,'item','99e3c10a6ff4c0af38d4ad6551662222',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46531,'','',100,'','func','','a034','',0,0,0,'',false,false,false,false,false,true,'','','555',0,'99e3c10a6ff4c0af38d4ad6551662222',547,'item','1793237260967',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46532,'','rgb(1, 159, 200)',100,'','func','','e6f1','',0,0,0,'',false,true,false,false,false,true,'','','学习回顾',1,'547',547,'item','8f2fedf0d52426d8107380eb60af23cb',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46533,'','',0,'','func','','e634','',0,0,0,'已经选学的课程',false,false,false,false,false,false,'/Student/Test/Archives','','测试成绩',0,'8f2fedf0d52426d8107380eb60af23cb',547,'item','e61b2ed6eed9cb98323eadfde84d1d99',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46534,'','',100,'','func','','e810','',0,0,0,'已经选学的课程',false,false,false,false,false,true,'/Student/exam/Results','','专项考试',1,'8f2fedf0d52426d8107380eb60af23cb',547,'item','0df6f2c3642c081462a35f1f1ada550a',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46535,'','',100,'','func','','e6b0','',0,0,0,'已经选学的课程',false,false,false,false,false,true,'/student/Question/errors','','错题回顾',2,'8f2fedf0d52426d8107380eb60af23cb',547,'item','caedac420273252de2dadfd450a98382',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46536,'','',0,'','func','','e667','',0,0,0,'',false,false,false,false,false,false,'/student/study/certificate','','学习证明',3,'8f2fedf0d52426d8107380eb60af23cb',547,'item','9570d28a7c77d0137551fa4d499e9988',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46537,'','rgb(2, 128, 29)',100,'','func','','e639','',0,0,0,'',false,false,false,false,false,true,'/student/study/Certificate','','学习证明',2,'547',547,'item','1642663352817',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46538,'','',100,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','--分隔线-',3,'547',547,'hr','1641613171019',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46539,'','',100,'','func','','e68f','',0,0,0,'',false,true,false,false,false,true,'','','个人信息',4,'547',547,'node','c1d2a8cba0766a36dafa91f43a581f18',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46540,'','',100,'','func','','a043','',0,0,0,'已经选学的课程',false,false,false,false,false,true,'/student/Self/info','','基本信息',0,'c1d2a8cba0766a36dafa91f43a581f18',547,'item','7c5f1c92ee9e6c364a46c755df860b26',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46541,'','',100,'','func','','e71a','',0,0,0,'已经选学的课程',false,false,false,false,false,true,'/student/Self/link','','联系方式',1,'c1d2a8cba0766a36dafa91f43a581f18',547,'item','22475af5e44f46286660708fb4f2c4c9',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46542,'','',100,'','func','','e669','',0,0,0,'',false,false,false,false,false,true,'/student/Self/Intro','','个人介绍',2,'c1d2a8cba0766a36dafa91f43a581f18',547,'item','1641735504763',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46543,'','',100,'','func','','e76a','',0,0,0,'已经选学的课程',false,false,false,false,false,true,'/student/Self/safe','','安全管理',3,'c1d2a8cba0766a36dafa91f43a581f18',547,'item','501e00e137aebb030d30b8de30edec06',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46544,'','',100,'','func','','a01d','',30,5,2,'',false,false,false,false,false,true,'/student/self/loginlog','','登录日志',4,'c1d2a8cba0766a36dafa91f43a581f18',547,'item','1704957895680',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46545,'','',0,'','func','','a039','',0,0,0,'',false,false,false,false,false,false,'/manage/student/online.aspx','','在线时间',5,'c1d2a8cba0766a36dafa91f43a581f18',547,'item','4cbafbacb24a146eb1e03cca80d32db6',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46546,'','',100,'','func','','e81c','',0,0,0,'',false,true,false,false,false,true,'','','充值/资金',5,'547',547,'node','f4c2e87c58a014d0eaaed7ba1a459314',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46547,'','',100,'','func','','e749','',0,0,0,'',false,false,false,false,false,true,'/Student/Money/recharge','','充值',0,'f4c2e87c58a014d0eaaed7ba1a459314',547,'item','ca6c8e9988678ea4bc089a98d64dbe43',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46548,'','',100,'','func','','e824','',0,0,0,'',false,false,false,false,false,true,'/Student/Money/Details','','资金',1,'f4c2e87c58a014d0eaaed7ba1a459314',547,'item','02d9f63ce76365a7d986e0b0a0ea70e4',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46549,'','',100,'','func','','e847','',0,0,0,'',false,false,false,false,false,true,'/Student/Coupon/index','','卡券',2,'f4c2e87c58a014d0eaaed7ba1a459314',547,'item','b632ee17275095c13cfb8055129c59cd',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46550,'','',100,'','func','','e88a','',0,0,0,'',false,false,false,false,false,true,'/Student/Point/index','','积分',3,'f4c2e87c58a014d0eaaed7ba1a459314',547,'item','17ed5191fd4a3b9d3fc366a1cda5b4dc',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46551,'','',100,'','func','','e666','',0,0,0,'',false,false,false,false,false,true,'/Student/Money/Profit','','收益',4,'f4c2e87c58a014d0eaaed7ba1a459314',547,'item','3ed08ea8c3a6dbbb0b14535e27357061',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46552,'','',100,'','func','','e685','',0,0,0,'',false,true,false,false,false,true,'','','学习卡',6,'547',547,'node','dff9c491a3f3e5493cec04abf7244b69',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46553,'','',100,'','func','','e685','',0,0,0,'',false,false,false,false,false,true,'/student/Learningcard/index','','我的学习卡',0,'dff9c491a3f3e5493cec04abf7244b69',547,'item','3a108c8fbb70ddb57532149a214bc427',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46554,'','',100,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','newnode-6141',7,'547',547,'hr','1641640249725',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46555,'','',100,'','func','','e690','',0,0,0,'',false,true,false,false,false,true,'','','分享',8,'547',547,'item','2a3233d51cbc815b00bce3e9d7788dbb',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46556,'','',100,'','func','','e67d','',0,0,0,'',false,true,false,false,false,true,'/student/share/subordinates','','我的朋友',0,'2a3233d51cbc815b00bce3e9d7788dbb',547,'item','83f7721be4b7779ce3f097a59b81adb9',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (46557,'','',100,'','func','','e73e','',0,0,0,'',false,false,false,false,false,true,'/student/share/link','','分享链接',1,'2a3233d51cbc815b00bce3e9d7788dbb',547,'item','82809d1a369ab3c44c330c909a532866',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51983,'课程','',100,'','func','','e813','',5,0,2,'',false,true,false,false,false,true,'22','','课程学习',0,'522',522,'item','cba85fde312efe019f9acafe32038fe4',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51984,'','',100,'','func','','e813','rgb(42, 130, 3)',0,0,0,'',false,true,false,false,false,true,'','','学习内容',0,'cba85fde312efe019f9acafe32038fe4',522,'item','a76471634c09b23347199ee23682d1ed',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51985,'','rgb(66, 163, 6)',100,'','func','','e813','',0,0,0,'课程管理，包括课程章节、视频、试题、价格等',false,false,false,false,false,true,'/orgadmin/course/list','','课程',0,'a76471634c09b23347199ee23682d1ed',522,'item','a2d8c81ec24efe439b4c9b2d139e99fe',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51986,'','rgb(3, 121, 180)',100,'','func','','e750','rgb(5, 74, 191)',3,0,0,'',false,false,false,false,false,true,'/orgadmin/Subject/list','','专业',1,'a76471634c09b23347199ee23682d1ed',522,'item','f9b11e7920f6ab15ead04eeafb511830',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51987,'','rgb(107, 8, 210)',100,'','func','','e755','',-4,0,0,'',false,false,false,false,false,true,'/orgadmin/Question/list','','试题库',2,'a76471634c09b23347199ee23682d1ed',522,'item','8546016f8e1c6e078b5dddd0eab7920d',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51988,'','',100,'','func','','e68f','rgb(183, 56, 4)',1,0,-2,'',false,false,false,false,false,true,'/orgadmin/setup/Stamp','','学习证明',1,'cba85fde312efe019f9acafe32038fe4',522,'item','1639658295720',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (547,'','',0,'','func','','e804','',0,0,0,'学员登录后看到的菜单项',false,false,true,false,false,true,'','student','学员个人中心的菜单项',4,'0',547,'item','547',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (569,'','',0,'','func','','e647','',0,0,0,'教师进入教学管理时看到的菜单项',false,false,true,false,false,true,'','teacher','教师的管理菜单',5,'0',569,'item','569',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (522,'','',0,'','func','','a00c','',0,0,0,'用于机构管理员操作',false,false,true,false,false,true,'','organAdmin','功能模块',3,'0',522,'item','522',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51989,'','',100,'','func','','e76b','rgb(3, 137, 62)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/setup/study','','学习权重',2,'cba85fde312efe019f9acafe32038fe4',522,'item','1695313546693',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51990,'','rgb(222, 132, 5)',100,'','func','','e800','',0,0,0,'',false,true,false,false,false,true,'','','回收站',3,'cba85fde312efe019f9acafe32038fe4',522,'item','1775653699715',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51991,'','rgb(222, 132, 5)',100,'','func','','e750','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/subject/Recycle','','专业回收',0,'1775653699715',522,'item','1775653763690',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51992,'','rgb(222, 132, 5)',100,'','func','','e813','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/course/Recycle','','课程回收',1,'1775653699715',522,'item','1775653719848',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51993,'','rgb(222, 132, 5)',100,'','func','','e755','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/Question/Recycle','','试题回收',2,'1775653699715',522,'item','1775653721098',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51994,'','rgb(222, 132, 5)',100,'','func','','e735','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/TestPaper/Recycle','','试卷回收',3,'1775653699715',522,'item','1775653721791',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51995,'计划','',0,'','func','','b008','',16,0,2,'',false,true,false,false,false,false,'','','学习计划',1,'522',522,'item','1760761396972',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51996,'','',0,'','func','','b008','',16,0,2,'展示字段：
计划名称 | 计划类型（必修/选修） | 适用人群（部门/岗位/标签） | 时间（建议/强制截止日） | 完成率 | 状态（草稿/进行中/已结束） | 操作 核心操作： •  新建计划（含从模板创建）  •  编辑/复制/删除/归档  •  启停状态（暂停后员工无法继续学习）  •  指派人员（支持按部门/岗位/标签/具体人员）  •  催学（批量发送消息）  •  查看进度（跳转到「进度监控」并自动筛选该计划）   设计细节： •  状态用不同颜色圆点标识（进行中=绿色，已结束=灰色，草稿=橙色）  •  完成率显示进度条 + 数字（如 68%）  •  支持按计划类型、状态、创建时间筛选  •  支持列排序（如按完成率倒序）',false,false,false,false,false,true,'','','学习计划',0,'1760761396972',522,'item','1760761437196',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51997,'','',0,'','func','','e732','',-5,0,0,'',false,false,false,false,false,true,'','','计划模板库',1,'1760761396972',522,'item','1775652453638',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51998,'','',0,'','func','','e60d','',-5,0,-2,'',false,false,false,false,false,true,'','','指派记录',2,'1760761396972',522,'item','1775652479804',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (51999,'','',0,'','func','','e650','',0,0,0,'',false,true,false,false,false,true,'','','我的任务/审批',3,'1760761396972',522,'item','1775652603541',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52000,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','审批列表',0,'1775652603541',522,'item','1775653164700',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52001,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','签到审核',1,'1775652603541',522,'item','1775653195426',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52002,'','',0,'','func','','e808','',0,0,0,'',false,true,false,false,false,true,'','','进度监控',4,'1760761396972',522,'item','1775652647655',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52003,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','计划看板',0,'1775652647655',522,'item','1775652927141',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52004,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','逾期未完成',1,'1775652647655',522,'item','1775652940361',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52005,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','成绩分析',2,'1775652647655',522,'item','1775652957718',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52006,'','',0,'','func','','e81e','',0,0,0,'',false,true,false,false,false,true,'','','证书/学分',5,'1760761396972',522,'item','1775652972583',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52007,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','证书模板设计',0,'1775652972583',522,'item','1775652978238',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52008,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,true,'','','学分规则配置',1,'1775652972583',522,'item','1775653000837',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52009,'','',0,'','func','','a022','',0,0,0,'',false,false,false,false,false,true,'','','学习档案',6,'1760761396972',522,'item','1775653114961',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52010,'考试','',100,'','func','','e810','',10,0,0,'',false,true,false,false,false,true,'','','在线考试',2,'522',522,'item','1665903171969',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52011,'','',100,'','func','','e810','rgb(82, 4, 242)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/exam/list','','考试管理',0,'1665903171969',569,'item','606b87e461d6b43e1ff789ad9b1b11c2',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52012,'','',100,'','func','','e810','',0,0,0,'',false,true,false,false,false,true,'','','成绩管理',1,'1665903171969',522,'item','1757318503094',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52013,'','',100,'','func','','e639','rgb(5, 137, 0)',0,0,-2,'',false,false,false,false,false,true,'/orgadmin/exam/results','','考试成绩',0,'1757318503094',569,'item','f2b59e41fb0d29f16707ad11b590e686',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52014,'','',100,'','func','','e76d','rgb(183, 2, 2)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/exam/Manual','','人工批阅',1,'1757318503094',522,'item','1757317508389',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52015,'','',0,'','func','','e7cb','',3,2,0,'',false,false,false,false,false,false,'/orgadmin/exam/Archives','','考试档案',2,'1757318503094',522,'item','1764256512439',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52016,'','rgb(208, 0, 0)',100,'','func','','e735','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/ExamTestPaper/Index','','智能组卷',2,'1665903171969',522,'item','1757319969934',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52017,'','',100,'','func','','e62b','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/ExamTestPaper/MyTestpaper','','我的组卷',3,'1665903171969',522,'item','1757319970671',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52018,'','',100,'','func','','a066','',0,0,0,'',false,true,false,false,false,true,'','','考试题库',4,'1665903171969',522,'item','1757317512109',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52019,'','',100,'','func','','e75e','rgb(3, 137, 204)',-2,0,0,'',false,false,false,false,false,true,'/orgadmin/examques/questions','','题库管理',0,'1757317512109',522,'item','1757318007165',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52020,'','',100,'','func','','e747','rgb(230, 149, 3)',5,-2,-2,'',false,false,false,false,false,true,'/orgadmin/examques/QuestionsCollect','','我的收藏',1,'1757317512109',522,'item','1759977594461',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52021,'','',100,'','func','','a015','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/examques/parts','','试题分类',2,'1757317512109',522,'item','1757318005955',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52022,'','',100,'','func','','e6fd','',-1,0,-2,'',false,false,false,false,false,true,'/orgadmin/examques/Knowledge','','知识点',3,'1757317512109',522,'item','1759977495782',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52023,'','',100,'','func','','e841','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/examques/tags','','关键字',4,'1757317512109',522,'item','1759977530546',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52024,'','',0,'','func','','e654','',0,0,-4,'',false,true,false,false,false,false,'','','统计与报表',5,'1665903171969',522,'item','1757319217629',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52025,'','',0,'','func','','e6ef','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/exam/Analysis','','统计分析',0,'1757319217629',522,'item','1757320001336',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52026,'','',0,'','func','','a01d','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/Logs/exam','','操作日志',1,'1757319217629',522,'item','1757320002263',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52027,'','rgb(222, 132, 5)',100,'','func','','e800','rgb(237, 142, 25)',0,-2,0,'',false,true,false,false,false,true,'/orgadmin/examques/Recyclebin','','回收站',6,'1665903171969',522,'item','1757319950113',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52028,'','rgb(222, 132, 5)',100,'','func','','e732','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/examques/QuestionsRecy','','试题回收站',0,'1757319950113',522,'item','1761195522050',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52029,'','rgb(222, 132, 5)',100,'','func','','a015','rgb(238, 143, 25)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/examques/PartsRecy','','试题分类回收',1,'1757319950113',522,'item','1760936396164',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52030,'','rgb(222, 132, 5)',100,'','func','','e6fd','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/examques/KnlRecy','','知识点回收',2,'1757319950113',522,'item','1760759436265',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52031,'','rgb(222, 132, 5)',100,'','func','','e735','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/ExamTestPaper/Recycle','','试卷回收站',3,'1757319950113',522,'item','1760759437081',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52032,'','rgb(222, 132, 5)',100,'','func','','e841','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/examques/TagsRecy','','关键字回收',4,'1757319950113',522,'item','1761641814790',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52033,'学情','',100,'','func','','e6f1','',12,0,0,'',false,true,false,false,false,true,'','','学情数据',3,'522',522,'item','1697428052534',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52034,'','',100,'','func','','e824','rgb(255, 123, 0)',0,0,0,'',false,true,false,false,false,true,'','','资金管理',0,'1697428052534',522,'item','1697791565174',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52035,'','',100,'','func','','e749','rgb(235, 160, 0)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/Capital/Records','','资金流水',0,'1697791565174',522,'item','1697428808320',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52036,'','',100,'','func','','e607','rgb(0, 154, 19)',10,0,0,'',false,false,false,false,false,true,'/orgadmin/Capital/Accounts','','人工充值',1,'1697791565174',522,'item','1697791615582',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52037,'数据','',100,'','func','','e6ef','',0,0,2,'',false,true,false,false,false,true,'','','数据分析',1,'1697428052534',522,'item','2b858af35952ad4106e1f97b10b20ff9',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52038,'','',100,'','func','','e81c','rgb(213, 25, 4)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/Capital/Summary','','收入汇总',0,'2b858af35952ad4106e1f97b10b20ff9',522,'item','1697791007226',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52039,'','',100,'','func','','e856','rgb(255, 66, 18)',0,0,0,'选课最多的专业',false,false,false,false,false,true,'/orgadmin/Statis/CourseHot','','热门课程',1,'2b858af35952ad4106e1f97b10b20ff9',522,'item','5f81b3a13ce40cdc0525d3346bcdc682',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52040,'','',100,'','func','','e746','rgb(230, 145, 10)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/Statis/CourseAmount','','课程收入',2,'2b858af35952ad4106e1f97b10b20ff9',522,'item','1697790883366',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52041,'','',100,'','func','','e6a4','rgb(22, 127, 183)',-6,0,0,'',false,false,false,false,false,true,'/orgadmin/Statis/Storage','','资源存储',3,'2b858af35952ad4106e1f97b10b20ff9',522,'item','1697791356432',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52042,'','',0,'','func','','e650','',0,0,0,'',false,false,false,false,false,false,'','','热门教师',4,'2b858af35952ad4106e1f97b10b20ff9',522,'item','ee0d5748fa5855398e9d2a0ba5ac5651',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52043,'','',0,'','func','','e8c9','',0,0,0,'',false,false,false,false,false,false,'/manage/teacher/order.aspx','','优秀教师',5,'2b858af35952ad4106e1f97b10b20ff9',522,'item','53308789bf582bb1e60583d0df808580',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52044,'','',0,'','func','','e67d','',0,0,0,'',false,false,false,false,false,false,'/manage/orgadmin/stonline.aspx','','学员在线',6,'2b858af35952ad4106e1f97b10b20ff9',522,'item','a24cbf78d35248503adfaa03ff60ca11',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52045,'','',0,'','func','','e81b','',0,0,0,'',false,false,false,false,false,false,'/manage/teacher/Comments.aspx','','教师评价',7,'2b858af35952ad4106e1f97b10b20ff9',522,'item','843c0827d3d2810782adda9aaa6f409a',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52046,'','',0,'','func','','e6f1','',0,0,0,'',false,false,false,false,false,false,'/web/viewport/Index','','数据大屏',8,'2b858af35952ad4106e1f97b10b20ff9',522,'item','1701256457042',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52047,'','',100,'','func','','a01d','',15,5,0,'',false,true,false,false,false,true,'','','学员登录',2,'1697428052534',522,'item','1705109474971',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52048,'','',100,'','func','','e61d','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/logs/login','','登录日志',0,'1705109474971',522,'item','1705402993842',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52049,'','',100,'','func','','a04a','',0,0,0,'',false,false,false,false,false,true,'/web/viewport/login','','地域分布',1,'1705109474971',522,'item','1705403019261',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52050,'教务','',100,'','func','','e6a4','',3,0,2,'',false,true,false,false,false,true,'','','教务管理',4,'522',522,'item','d42f434639edecdbd7f7f5919e6d086a',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52051,'','',100,'','func','','e804','rgb(220, 51, 6)',8,0,0,'',false,true,false,false,false,true,'','','学员管理',0,'d42f434639edecdbd7f7f5919e6d086a',522,'item','fc20f555f70b93019964a391d33a14d5',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52052,'','',100,'','func','','e808','rgb(2, 122, 20)',2,0,0,'',false,false,false,false,false,true,'/orgadmin/Student/list','','学员信息',0,'fc20f555f70b93019964a391d33a14d5',522,'item','b50ea4a3ed65be9d39651c1f1ecf014c',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52053,'','',100,'','func','','e723','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/Student/Activation','','活跃度',1,'fc20f555f70b93019964a391d33a14d5',522,'item','1708482766944',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52054,'','',100,'','func','','e67d','rgb(34, 0, 252)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/Student/sort','','学员组',2,'fc20f555f70b93019964a391d33a14d5',522,'item','53774f25cbb2a6248bdc4b5783d1f842',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52055,'','',100,'','func','','e685','rgb(0, 130, 30)',5,0,-2,'',false,false,false,false,false,true,'/orgadmin/Learningcard/cardset','','学习卡',1,'d42f434639edecdbd7f7f5919e6d086a',522,'item','1697428791888',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52056,'','',100,'','func','','e60f','rgb(196, 32, 2)',5,0,-2,'',false,false,false,false,false,true,'/orgadmin/Rechargecode/Codeset','','充值卡',2,'d42f434639edecdbd7f7f5919e6d086a',522,'item','1697428790833',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52057,'','',100,'','func','','e650','rgb(0, 85, 169)',0,0,0,'',false,true,false,false,false,true,'','','教师管理',3,'d42f434639edecdbd7f7f5919e6d086a',522,'item','bc07d10b0c411cab2e14f60328e8e4ad',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52058,'','',100,'','func','','e6a1','rgb(1, 143, 36)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/teacher/list','','教师信息',0,'bc07d10b0c411cab2e14f60328e8e4ad',522,'item','19c839b6968161696712b7e7b76c9772',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52059,'','',100,'','func','','e669','rgb(173, 20, 238)',2,0,-2,'',false,false,false,false,false,true,'/orgadmin/Teacher/titles','','教师职称',1,'bc07d10b0c411cab2e14f60328e8e4ad',522,'item','651397af8465c643284ff8e137fd8079',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52060,'','',100,'','func','','a038','rgb(208, 107, 0)',0,0,0,'',false,true,false,false,false,true,'/orgadmin/setup/function','','功能设置',4,'d42f434639edecdbd7f7f5919e6d086a',522,'item','acc513b05fe589c27716631c54ef30f8',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52061,'','',0,'','func','','a053','',0,0,0,'',false,false,false,false,false,false,'/orgadmin/setup/qrcode','','二维码',0,'acc513b05fe589c27716631c54ef30f8',522,'item','95aca19ba38c02a7b9f3d2b7a7e0c7e5',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52062,'','',100,'','func','','a035','rgb(8, 113, 166)',-3,0,0,'',false,false,false,false,false,true,'/orgadmin/setup/Register','','登录注册',1,'acc513b05fe589c27716631c54ef30f8',522,'item','1695313545347',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52063,'','',100,'','func','','e79b','rgb(64, 88, 0)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/setup/device','','终端设备',2,'acc513b05fe589c27716631c54ef30f8',522,'item','1695313569415',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52064,'','',100,'','func','','e79e','rgb(102, 4, 214)',10,0,0,'',false,true,false,false,false,true,'','','数据校正',5,'d42f434639edecdbd7f7f5919e6d086a',522,'item','1697789368523',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52065,'','',100,'','func','','e6d8','rgb(245, 74, 0)',-6,0,2,'',false,false,false,false,false,true,'/manage/ques/itemrepeat','','试题修复',0,'1697789368523',522,'item','1697789410970',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52066,'','',100,'','func','','a049','rgb(15, 134, 197)',0,0,0,'人工修正视频学习进度、试题练习完成度',false,false,false,false,false,true,'/orgadmin/data/VideoProgress','','学习进度',1,'1697789368523',522,'item','1697789613476',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52067,'','',0,'','func','','e6b0','rgb(75, 2, 197)',-6,0,0,'',false,false,false,false,false,false,'/orgadmin/data/Exercise','','试题练习',2,'1697789368523',522,'item','1697789631914',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52068,'运维','',100,'','func','','a030','',0,0,3,'',false,true,false,false,false,true,'','','运营维护',5,'522',522,'item','abf085d525ccc320ed7b6d05cd02f161',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52069,'','',100,'','func','','e697','rgb(1, 163, 29)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/notice/list','','通知公告',0,'abf085d525ccc320ed7b6d05cd02f161',522,'item','7505573f225da91c421b31e8e950aa16',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52070,'','',100,'','func','','e75c','rgb(244, 56, 0)',0,0,0,'',false,true,false,false,false,true,'','','新闻管理',1,'abf085d525ccc320ed7b6d05cd02f161',522,'item','d001a8ab9566b79e46dc6d81fb7fa213',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52071,'','',100,'','func','','e71c','rgb(201, 101, 6)',-5,0,-2,'新闻管理',false,false,false,false,false,true,'/orgadmin/news/list','','新闻发布',0,'d001a8ab9566b79e46dc6d81fb7fa213',522,'item','fdffc2a7aa807909b9c259169c70794d',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52072,'','',100,'','func','','e668','rgb(7, 120, 201)',0,0,-2,'',false,false,false,false,false,true,'/orgadmin/news/Columns','','新闻栏目',1,'d001a8ab9566b79e46dc6d81fb7fa213',522,'item','e3346bd15202ce654c42f126d2153a41',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52073,'','',100,'','func','','e609','rgb(3, 39, 239)',0,0,0,'',false,true,false,false,false,true,'','','Web端风格',2,'abf085d525ccc320ed7b6d05cd02f161',522,'item','65af6428b0ff12160d40e372ae5b8337',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52074,'','',100,'','func','','a044','rgb(74, 163, 6)',-5,-2,-2,'',false,false,false,false,false,true,'/orgadmin/template/select.web','','Web端模板',0,'65af6428b0ff12160d40e372ae5b8337',522,'item','4be6e84aeacaec7514680b72499b7c19',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52075,'','',100,'','func','','a009','rgb(7, 78, 142)',0,-2,0,'',false,false,false,false,false,true,'/orgadmin/template/Navigation.web','','导航菜单',1,'65af6428b0ff12160d40e372ae5b8337',522,'item','185d53f8d69610c63281766012d17a8d',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52076,'','',100,'','func','','a045','rgb(22, 132, 210)',1,0,-1,'',false,false,false,false,false,true,'/orgadmin/template/ShowPicture.web','','轮播图片',2,'65af6428b0ff12160d40e372ae5b8337',522,'item','e99f9b903ccc0bdefdbca97abcc9f4b1',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52077,'','',100,'','func','','e622','rgb(204, 103, 5)',2,0,-2,'',false,true,false,false,false,true,'','','移动端风格',3,'abf085d525ccc320ed7b6d05cd02f161',522,'item','bc979c4b488eaffbf119e6ab518f7689',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52078,'','',100,'','func','','e677','rgb(1, 174, 73)',5,-2,-2,'',false,false,false,false,false,true,'/orgadmin/template/select.mobi','','移动端模板',0,'bc979c4b488eaffbf119e6ab518f7689',522,'item','df3455c4a980c841604b55dc6651a92f',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52079,'','',100,'','func','','e632','rgb(7, 134, 159)',-9,-2,-1,'',false,false,false,false,false,true,'/orgadmin/template/Navigation.mobi','','导航按钮',1,'bc979c4b488eaffbf119e6ab518f7689',522,'item','9bbdcbde47d569e6a9d5c59a8947a445',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52080,'','',100,'','func','','a045','rgb(159, 65, 7)',1,0,-2,'',false,false,false,false,false,true,'/orgadmin/template/ShowPicture.mobi','','轮播图片',2,'bc979c4b488eaffbf119e6ab518f7689',522,'item','5469dba2b4b8d54745500eea8c1ba089',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52081,'','',100,'','func','','a029','rgb(2, 89, 111)',0,0,0,'',false,true,false,false,false,true,'','','友情链接',4,'abf085d525ccc320ed7b6d05cd02f161',522,'item','2f1359ccc50792dbf8c75483a6f508fb',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52082,'','',100,'','func','','a03d','rgb(4, 103, 177)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/links/list','','所有链接',0,'2f1359ccc50792dbf8c75483a6f508fb',522,'item','c68451aaa777687e559756c9f02f68d3',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52083,'','',100,'','func','','a015','rgb(132, 59, 7)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/links/sort','','链接分类',1,'2f1359ccc50792dbf8c75483a6f508fb',522,'item','8a539ecff79b6ede1b38b2a8380e86cd',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52084,'','',100,'','func','','e67d','rgb(175, 3, 196)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/setup/about','','关于我们',5,'abf085d525ccc320ed7b6d05cd02f161',522,'item','1697103541077',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52085,'','',100,'','func','','e732','rgb(237, 104, 9)',-5,0,0,'',false,false,false,false,false,true,'/orgadmin/setup/General','','基础信息',6,'abf085d525ccc320ed7b6d05cd02f161',522,'item','fc60823be11ec1b67cbc8865085928ca',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52086,'','',100,'','func','','e770','rgb(4, 109, 173)',10,0,-1,'当前机构的管理人员',false,true,false,false,false,true,'','','组织成员',7,'abf085d525ccc320ed7b6d05cd02f161',522,'item','76d02763628ceb20715ff8700f93d711',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52087,'','',100,'','func','','e812','rgb(2, 120, 71)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/admin/Employee','','管理人员',0,'76d02763628ceb20715ff8700f93d711',522,'item','5f8650559e67d7aee0865ab46abc57e5',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52088,'','',100,'','func','','e635','rgb(168, 2, 177)',5,0,-2,'',false,false,false,false,false,true,'/orgadmin/admin/Position','purview','角色/岗位',1,'76d02763628ceb20715ff8700f93d711',522,'item','5f3a00f6661e44c530939cb7ad74845f',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52089,'','',0,'','func','','e67d','rgb(2, 57, 85)',0,0,0,'',false,false,false,false,false,false,'/manage/Platform/EmpGroup','purview','工作组',2,'76d02763628ceb20715ff8700f93d711',522,'item','8238df6e47c88762ba42a7995e547f3e',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52090,'','',100,'','func','','e645','rgb(2, 119, 177)',-1,0,-1,'',false,false,false,false,false,true,'/orgadmin/admin/EmpTitle','','职务',3,'76d02763628ceb20715ff8700f93d711',522,'item','1639834362028',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52091,'','',100,'','func','','e770','',0,0,0,'',false,true,false,false,false,true,'','','分机构管理',8,'abf085d525ccc320ed7b6d05cd02f161',651,'item','dbda24c276292d3229c7df766a890ca1',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52092,'','',100,'','func','','a02a','',0,0,0,'',false,false,false,false,false,true,'/manage/Organs/list','','机构列表',0,'dbda24c276292d3229c7df766a890ca1',651,'item','a93acf4d1572ef78fa2d748a69b58738',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52093,'','',0,'','func','','a042','',0,0,0,'',false,false,false,false,false,false,'/manage/Organs/Verify','','机构审核',1,'dbda24c276292d3229c7df766a890ca1',651,'item','ee61424a18a1b5544124b197dad6142e',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52094,'','',100,'','func','','e81b','',0,0,0,'',false,false,false,false,false,true,'/manage/Organs/Level','','机构等级',2,'dbda24c276292d3229c7df766a890ca1',651,'item','3f9df262b89e46fa930b4369a5e239bd',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52095,'','',100,'','func','','e699','',0,0,0,'',false,false,false,false,false,false,'/manage/Platform/ProfitSharing','','分润设置',3,'dbda24c276292d3229c7df766a890ca1',651,'item','9fba648f72cf773e0a560c421aae8420',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52096,'','',100,'','func','','a033','rgb(131, 4, 194)',0,0,0,'',false,false,false,false,false,true,'/orgadmin/setup/Extracode','','附加代码',9,'abf085d525ccc320ed7b6d05cd02f161',522,'item','1697103633401',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52097,'','',100,'','func','','a038','',0,0,0,'',false,true,false,false,false,true,'','','系统设置',6,'522',522,'item','1756610266585',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (45967,'','',100,'','func','','e813','',0,0,3,'',false,true,false,false,false,true,'/teacher/course/list','','课程管理',0,'569',569,'item','6b83ad54dc5319393f4eaf23b6ae14c8',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (45968,'','',100,'','func','','e817','',0,0,0,'',false,false,false,false,false,true,'/teacher/course/Messages','','课程交流',1,'569',569,'item','cc6e884e86541560bddc33e539cfdbc7',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (45969,'','',0,'','func','','e67d','',0,0,0,'',false,false,false,false,false,false,'/teacher/student/list','','我的学员',2,'569',569,'item','a4c7e947718555647d5c033409812101',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (45970,'','',100,'','func','','e816','',0,0,0,'',false,true,false,false,false,true,'','','测试/考试',3,'569',569,'item','ceef164ede5ac404041250eb01c46be3',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (45971,'','',100,'','func','','e6b0','',0,0,0,'',false,false,false,false,false,true,'/teacher/testpaper/list','','试卷管理',0,'ceef164ede5ac404041250eb01c46be3',569,'item','e32ff65ff0db40c9d569a80d95550c25',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (45972,'','',100,'','func','','e810','',0,0,0,'',false,false,false,false,false,true,'/orgadmin/exam/results','','专项考试成绩',1,'ceef164ede5ac404041250eb01c46be3',569,'item','1673081413592',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (45973,'','',100,'','func','','e669','',0,0,0,'',false,true,false,false,false,true,'/teacher/self/index','','个人信息',4,'569',569,'item','b486c9a4eca4cc594585bd6639e281fe',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52098,'','',100,'','func','','e63d','',0,0,-2,'',false,false,false,false,false,true,'/manage/Platform/Platinfo','','常规',0,'1756610266585',88,'item','6362b3b6a38c5c7b976fa64e40219e46',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52099,'','',100,'','func','','a01c','rgb(0, 157, 255)',-1,-2,0,'',false,true,false,false,false,true,'','','接口管理',1,'1756610266585',88,'item','742f03375a49149ef533668189ec0777',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52100,'','',100,'','func','','e824','',0,0,0,'',false,false,false,false,false,true,'/manage/pay/list','','支付接口',0,'742f03375a49149ef533668189ec0777',88,'item','a19b1b08a06bac9d0adc044e0055a53b',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52101,'','',100,'','func','','e645','',0,-2,-2,'微信登录、QQ登录，等等',false,false,false,false,false,true,'/manage/OtherLogin/setup','','第三方登录',1,'742f03375a49149ef533668189ec0777',88,'item','6a47cb4dcaff0fe97b45c0347139f438',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52102,'','',100,'','func','','e76e','',0,0,0,'',false,false,false,false,false,true,'/manage/SMS/Setup','','短信接口',2,'742f03375a49149ef533668189ec0777',88,'item','f4c77daf1be33a237f6e5ee64da40c63',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52103,'','',100,'','func','','e639','',0,0,0,'',false,false,false,false,false,true,'/manage/Sso/Setup','','单点登录',3,'742f03375a49149ef533668189ec0777',88,'item','8b60275871e44251d0712030ec9a44e7',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52104,'','',100,'','func','','e661','',0,0,0,'',false,false,false,false,false,true,'/manage/live/qiniuyun','','七牛云直播',4,'742f03375a49149ef533668189ec0777',88,'item','8d34c9389a5dd4ec6ab6c3bf50060b10',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52105,'','',100,'','func','','e64c','',0,0,0,'',false,false,false,false,false,true,'/manage/setup/BaiduLBS','','百度地图',5,'742f03375a49149ef533668189ec0777',88,'item','1701333322013',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52106,'','',100,'','func','','e820','',5,2,0,'',false,false,false,false,false,true,'/manage/setup/LargeLanguageModel','','大语言模型',6,'742f03375a49149ef533668189ec0777',88,'item','1749396749753',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52107,'','',100,'','func','','a009','rgb(228, 62, 13)',0,0,0,'',false,true,false,false,false,true,'','','菜单管理',2,'1756610266585',88,'item','9e4d9f97f71fc3a076e9893449bea4be',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52108,'','',100,'','func','','a024','',0,0,0,'管理界面左侧的菜单',false,false,false,false,false,false,'/manage/Platform/menuroot','MenuTree','所有菜单',0,'9e4d9f97f71fc3a076e9893449bea4be',88,'item','33f1cd7ad494a32c5a061babf4d62599',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52109,'','',100,'','func','','a00c','rgb(3, 93, 139)',0,0,-2,'所有的菜单项的设置',false,false,false,false,false,true,'/manage/Platform/Menutree.522','','功能模块',1,'9e4d9f97f71fc3a076e9893449bea4be',522,'item','1756707171111',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48991,'','',0,'','sys','','a020','',0,0,0,'系统首页',false,false,true,false,true,true,'/','','首页',0,'0',103,'link','d9ffe1150602ac1fd987007396520189',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48992,'','',0,'','sys','','a034','',0,0,0,'',false,true,true,false,true,true,'#','','源代码',1,'0',103,'item','5f241cb3015f4e6ba505ae9243feef99',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48993,'','',0,'','sys','','e691','',0,0,0,'支持二次开发',false,false,false,false,true,true,'https://github.com/weishakeji/LearningSystem','','产品源码',0,'5f241cb3015f4e6ba505ae9243feef99',103,'link','b6570c588539269c6de5ac06b7438e70',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48994,'','',0,'','sys','','a010','',0,0,0,'',false,false,false,false,true,true,'https://github.com/weishakeji/WebdeskUI','','WebUI源码',1,'5f241cb3015f4e6ba505ae9243feef99',103,'link','e680f05fce7d34c783286d98e2beeb97',450,'',false,false,false,false,640);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48995,'','',0,'','sys','','e686','',0,0,0,'国内Gitee开源镜像',false,false,false,false,true,true,'https://gitee.com/weishakeji','','国内镜像',2,'5f241cb3015f4e6ba505ae9243feef99',103,'link','c834f537e216e4b529ef7d4449593524',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48996,'','',0,'','sys','','','',0,0,0,'',false,false,false,false,true,true,'','','null',3,'5f241cb3015f4e6ba505ae9243feef99',103,'hr','b6936694735702ccacb76f692444f547',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48997,'','',0,'','sys','','a022','',0,0,0,'',false,true,false,false,true,true,'','','开发文档',4,'5f241cb3015f4e6ba505ae9243feef99',103,'item','36851ec244b58c6e893a788c049298e5',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48998,'','',0,'','sys','','a01c','',0,0,0,'',false,false,false,false,true,true,'/help/#7','','ViewData API 说明',0,'36851ec244b58c6e893a788c049298e5',103,'link','7bfaf2ad62853302824b625c926a5a2f',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (48999,'','',0,'','sys','','e6a4','',0,0,0,'',false,false,false,false,true,true,'/help/#12','','数据字典',1,'36851ec244b58c6e893a788c049298e5',103,'link','d14c2127edbccdaf73490709d0cf78c2',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49000,'','',0,'','sys','','a010','',0,0,0,'',false,false,false,false,true,true,'http://webdesk.weisha100.cn/','','WebUI 开发文档',2,'36851ec244b58c6e893a788c049298e5',103,'link','5e4e303706b7d0583453a3ada7f267bf',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49001,'','',0,'','sys','','e600','',0,0,0,'',false,false,false,false,true,true,'','','newnode-7879',3,'36851ec244b58c6e893a788c049298e5',103,'hr','0d73063295412838f39d31e015036d40',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49002,'','',0,'','sys','','e610','',0,0,0,'',false,false,false,false,true,true,'/help/#8','','图标库',4,'36851ec244b58c6e893a788c049298e5',103,'link','23f7e9cf86ce216020ab6251693d49b1',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49003,'','',0,'','sys','','e836','',0,0,0,'',false,false,false,false,true,true,'http://www.weishakeji.net/download.html','','升级日志',5,'5f241cb3015f4e6ba505ae9243feef99',103,'link','f268a63814cc7500123950307b3faa4f',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49004,'','',0,'','sys','','a015','',0,0,0,'',false,false,false,false,true,false,'','','开发指引',2,'0',103,'item','d928deaf57bc2a70388b8043a6f76648',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49005,'','',0,'','sys','','a026','',0,0,0,'',false,true,true,false,true,true,'','','帮助',3,'0',103,'item','83c860c6e6d9efc97c1d643a69562a0a',200,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49006,'','',0,'','sys','','a026','',0,0,0,'在线学习教程',false,false,false,false,true,true,'/help','','帮助中心',0,'83c860c6e6d9efc97c1d643a69562a0a',103,'link','8eb4784b53887148a45bc80fc16a19c1',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49007,'','',0,'','sys','','a022','',0,0,0,'',false,false,false,false,true,true,'/readme.html','','自述文件',1,'83c860c6e6d9efc97c1d643a69562a0a',103,'link','4a0ba13c193afd931459fe4422fe2284',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49008,'','',0,'','sys','','e7d4','',0,0,0,'',false,false,false,false,true,true,'http://www.weisha100.net/','','在线教程',2,'83c860c6e6d9efc97c1d643a69562a0a',103,'link','f5383ee2e50f234d322ec3e6c6ab22ec',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49009,'','',0,'','sys','','','',0,0,0,'',false,false,false,false,true,true,'','','newnode-5338',3,'83c860c6e6d9efc97c1d643a69562a0a',103,'hr','26de70c3a084bf45bba3d1108abf2144',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49010,'','',0,'','sys','','a034','',0,0,0,'',false,false,false,false,true,true,'/help/License.html','','开源协议',4,'83c860c6e6d9efc97c1d643a69562a0a',103,'open','a2980cfee1ad6268ab5a3af56b8b3b64',600,'PublicLicense',false,false,true,true,1000);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49011,'','',0,'','sys','','a027','',0,0,0,'',false,false,false,false,true,true,'/manage/Platform/copyright','','版权信息',5,'83c860c6e6d9efc97c1d643a69562a0a',103,'open','60a81a51602ea583adc3d086d10a5424',600,'',true,true,true,true,800);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49012,'','',0,'','sys','','','',0,0,0,'',false,false,false,false,true,true,'','','newnode-7595',6,'83c860c6e6d9efc97c1d643a69562a0a',103,'hr','b39062b640c982317666591ac7481a2d',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49013,'','',0,'','sys','','a031','',0,0,0,'',false,true,false,false,true,false,'','','关于',7,'83c860c6e6d9efc97c1d643a69562a0a',103,'open','8b6bd638621686c382eb11d1d6759ad7',400,'about',false,false,true,true,600);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (49014,'','',0,'','sys','','a001','',0,0,0,'微厦科技官网',false,false,false,false,true,false,'http://www.weishakeji.net','','微厦科技',8,'83c860c6e6d9efc97c1d643a69562a0a',103,'link','8fcb85b04376833dc6fb8a2fda5abab8',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52110,'','',100,'','func','','e804','rgb(2, 159, 50)',10,0,0,'学员的个人中心',false,false,false,false,false,true,'/manage/Platform/Menutree.547','','学员中心',2,'9e4d9f97f71fc3a076e9893449bea4be',522,'item','1756706734272',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52111,'','',100,'','func','','e6a1','rgb(18, 124, 221)',8,1,-2,'',false,false,false,false,false,true,'/manage/Platform/Menutree.569','','教师菜单项',3,'9e4d9f97f71fc3a076e9893449bea4be',522,'item','1756706904623',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52112,'','',100,'','func','','a005','rgb(232, 123, 7)',0,0,0,'位于管理界面左上方的下拉菜单',false,false,false,false,false,true,'/manage/Platform/sysmenu','','系统菜单',4,'9e4d9f97f71fc3a076e9893449bea4be',88,'item','26c139b82c6c9455864a56a4c8ba0f6f',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52113,'','',0,'','func','','a025','',0,0,0,'',false,true,false,false,false,false,'','','系统日志',3,'1756610266585',88,'item','485d923c64b7a076861d2189d31bc52b',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52114,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,false,'','','数据清理',0,'485d923c64b7a076861d2189d31bc52b',88,'item','ef5ed2135cec3915a022d5f8d6d91b45',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52115,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,false,'','','登录日志',1,'485d923c64b7a076861d2189d31bc52b',88,'item','da544360c2d541f501758b826d1ca510',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52116,'','',0,'','func','','','',0,0,0,'',false,false,false,false,false,false,'','','操作记录',2,'485d923c64b7a076861d2189d31bc52b',88,'item','4635221fa43b3a4f0a55e39cc0d5772c',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52117,'','',100,'','func','','e67e','',-5,0,0,'',false,true,false,false,false,true,'','','其它',4,'1756610266585',522,'item','1757316377252',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52118,'','',100,'','func','','e88a','',0,0,0,'',false,false,false,false,false,false,'/manage/Platform/PointSetup','','积分设置',0,'1757316377252',651,'item','2ad779650365a880c345016b15ed9401',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52119,'','',100,'','func','','e7d4','',0,0,0,'',false,false,false,false,false,false,'/manage/Platform/limitdomain','','保留域名',1,'1757316377252',88,'item','70c20a152062c09c598384f35d9cde36',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52120,'','',100,'','func','','a022','',0,0,0,'',false,true,false,false,false,true,'/manage/Platform/Agreement','','注册协议',2,'1757316377252',651,'item','69475b3d3dfff2e4470402686bbe9393',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52121,'','',100,'','func','','e667','',0,0,0,'',false,false,false,false,false,true,'/manage/Platform/SystemPara','','系统参数',3,'1757316377252',88,'item','b918a2008b0d5adb9e852b6bb113cf9c',300,'',false,false,false,false,400);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52122,'','',100,'','func','','e6a4','',0,0,0,'',false,true,false,false,false,true,'','','数据库管理',5,'1756610266585',522,'item','1793689117697',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52123,'','',100,'','func','','a017','',0,0,0,'',false,false,false,false,false,true,'/admin/database/tables','','表结构',0,'1793689117697',522,'item','1793689245538',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52124,'','',100,'','func','','b006','',0,0,0,'',false,false,false,false,false,true,'/admin/database/DbIndex','','索引查询',1,'1793689117697',522,'item','1793689321986',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52125,'','',100,'','func','','e6cb','',0,0,0,'',false,false,false,false,false,true,'/admin/database/Field','','查询字段',2,'1793689117697',522,'item','1793689756729',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52126,'','',100,'','func','','e675','',0,0,0,'',false,false,false,false,false,true,'/admin/database/Export','','数据字典导出',3,'1793689117697',522,'item','1793689944154',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52127,'','',0,'','func','','b012','',0,0,0,'',false,false,false,false,false,false,'/admin/database/QuerySpeed','','慢查询跟踪',4,'1793689117697',522,'item','1794197420092',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52128,'','',100,'','func','','a01c','',0,0,0,'',false,true,false,false,false,true,'','','RESTful API',6,'1756610266585',522,'item','1793689388411',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52129,'','',100,'','func','','e6b0','',0,0,0,'',false,false,false,false,false,true,'/admin/RESTfulAPI/APIList','','接口查询',0,'1793689388411',522,'item','1793689466525',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52130,'','',100,'','func','','a025','',0,0,0,'',false,false,false,false,false,true,'/admin/RESTfulAPI/Export','','导出接口文档',1,'1793689388411',522,'item','1793690005196',0,'',false,false,false,false,0);
INSERT INTO "ManageMenu"("MM_Id","MM_AbbrName","MM_Color","MM_Complete","MM_Font","MM_Func","MM_Help","MM_IcoCode","MM_IcoColor","MM_IcoSize","MM_IcoX","MM_IcoY","MM_Intro","MM_IsBold","MM_IsChilds","MM_IsFixed","MM_IsItalic","MM_IsShow","MM_IsUse","MM_Link","MM_Marker","MM_Name","MM_Order","MM_PatId","MM_Root","MM_Type","MM_UID","MM_WinHeight","MM_WinID","MM_WinMax","MM_WinMin","MM_WinMove","MM_WinResize","MM_WinWidth") VALUES (52131,'','',0,'','func','','e70e','',0,0,0,'',false,false,false,false,false,false,'/admin/RESTfulAPI/Exception','','异常查询',2,'1793689388411',522,'item','1794197393060',0,'',false,false,false,false,0);


-- 创建表 ManageMenu_Point --
DROP TABLE IF EXISTS "ManageMenu_Point" CASCADE;
CREATE TABLE IF NOT EXISTS "ManageMenu_Point"
(
	"MMP_Id" integer NOT NULL DEFAULT 0,
	"FPI_Id" integer,
	"MMP_FileName" character varying(150) COLLATE pg_catalog."default",
	"MMP_IsShow" boolean NOT NULL DEFAULT false,
	"MMP_IsUse" boolean NOT NULL DEFAULT false,
	"MM_Id" integer,
	 CONSTRAINT key_managemenu_point PRIMARY KEY ("MMP_Id")
);
CREATE SEQUENCE IF NOT EXISTS "ManageMenu_Point_MMP_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "ManageMenu_Point_MMP_Id_seq" OWNED BY "ManageMenu_Point"."MMP_Id";
ALTER TABLE "ManageMenu_Point" ALTER COLUMN "MMP_Id" SET DEFAULT NEXTVAL('"ManageMenu_Point_MMP_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaManageMenu_Point_PK" ON "ManageMenu_Point" USING btree ("MMP_Id" ASC);
CREATE INDEX IF NOT EXISTS "ManageMenu_Point_aaaaaManageMenu_Point_PK" ON "ManageMenu_Point" USING btree ("MMP_Id" ASC);


-- 创建表 Message --
DROP TABLE IF EXISTS "Message" CASCADE;
CREATE TABLE IF NOT EXISTS "Message"
(
	"Msg_Id" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_Name" character varying(50) COLLATE pg_catalog."default",
	"Ac_Photo" character varying(255) COLLATE pg_catalog."default",
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Msg_Context" character varying(255) COLLATE pg_catalog."default",
	"Msg_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Msg_Del" boolean NOT NULL DEFAULT false,
	"Msg_IP" character varying(200) COLLATE pg_catalog."default",
	"Msg_IsReply" boolean NOT NULL DEFAULT false,
	"Msg_Likenum" integer NOT NULL DEFAULT 0,
	"Msg_Phone" character varying(255) COLLATE pg_catalog."default",
	"Msg_PlayTime" integer NOT NULL DEFAULT 0,
	"Msg_QQ" character varying(255) COLLATE pg_catalog."default",
	"Msg_ReContext" character varying(1000) COLLATE pg_catalog."default",
	"Msg_ReadTime" TIMESTAMP WITH TIME ZONE,
	"Msg_State" integer,
	"Msg_Title" character varying(100) COLLATE pg_catalog."default",
	"Ol_ID" bigint NOT NULL DEFAULT 0,
	"Org_Id" integer,
	 CONSTRAINT key_message PRIMARY KEY ("Msg_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Message_Msg_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Message_Msg_Id_seq" OWNED BY "Message"."Msg_Id";
ALTER TABLE "Message" ALTER COLUMN "Msg_Id" SET DEFAULT NEXTVAL('"Message_Msg_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Message_IX_Ac_ID" ON "Message" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "Message_IX_Cou_ID" ON "Message" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Message_IX_Msg_CrtTime" ON "Message" USING btree ("Msg_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "Message_aaaaaMessage_PK" ON "Message" USING btree ("Msg_Id" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaMessage_PK" ON "Message" USING btree ("Msg_Id" ASC);
CREATE INDEX IF NOT EXISTS "Message_IX_Ol_ID" ON "Message" USING btree ("Ol_ID" ASC);
CREATE INDEX IF NOT EXISTS "Message_IX_Org_Id" ON "Message" USING btree ("Org_Id" ASC);


-- 创建表 MessageBoard --
DROP TABLE IF EXISTS "MessageBoard" CASCADE;
CREATE TABLE IF NOT EXISTS "MessageBoard"
(
	"Mb_Id" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_Name" character varying(255) COLLATE pg_catalog."default",
	"Ac_Photo" character varying(255) COLLATE pg_catalog."default",
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Mb_AnsTime" TIMESTAMP WITH TIME ZONE,
	"Mb_Answer" text,
	"Mb_At" integer,
	"Mb_Content" text,
	"Mb_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Mb_Email" character varying(255) COLLATE pg_catalog."default",
	"Mb_FluxNumber" integer,
	"Mb_IP" character varying(255) COLLATE pg_catalog."default",
	"Mb_IsAns" boolean NOT NULL DEFAULT false,
	"Mb_IsDel" boolean NOT NULL DEFAULT false,
	"Mb_IsShow" boolean NOT NULL DEFAULT false,
	"Mb_IsTheme" boolean NOT NULL DEFAULT false,
	"Mb_PID" integer,
	"Mb_Phone" character varying(255) COLLATE pg_catalog."default",
	"Mb_QQ" character varying(50) COLLATE pg_catalog."default",
	"Mb_ReplyNumber" integer,
	"Mb_Title" character varying(255) COLLATE pg_catalog."default",
	"Mb_UID" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Th_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_messageboard PRIMARY KEY ("Mb_Id")
);
CREATE SEQUENCE IF NOT EXISTS "MessageBoard_Mb_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "MessageBoard_Mb_Id_seq" OWNED BY "MessageBoard"."Mb_Id";
ALTER TABLE "MessageBoard" ALTER COLUMN "Mb_Id" SET DEFAULT NEXTVAL('"MessageBoard_Mb_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "MessageBoard_IX_Cou_ID" ON "MessageBoard" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "MessageBoard_IX_Mb_CrtTime" ON "MessageBoard" USING btree ("Mb_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaMessageBoard_PK" ON "MessageBoard" USING btree ("Mb_Id" ASC);
CREATE INDEX IF NOT EXISTS "MessageBoard_aaaaaMessageBoard_PK" ON "MessageBoard" USING btree ("Mb_Id" ASC);
CREATE INDEX IF NOT EXISTS "MessageBoard_IX_Mb_IsTheme" ON "MessageBoard" USING btree ("Mb_IsTheme" ASC);
CREATE INDEX IF NOT EXISTS "MessageBoard_IX_Org_Id" ON "MessageBoard" USING btree ("Org_ID" ASC);


-- 创建表 MoneyAccount --
DROP TABLE IF EXISTS "MoneyAccount" CASCADE;
CREATE TABLE IF NOT EXISTS "MoneyAccount"
(
	"Ma_ID" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_Name" character varying(50) COLLATE pg_catalog."default",
	"Ma_Buyer" character varying(255) COLLATE pg_catalog."default",
	"Ma_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ma_From" integer NOT NULL DEFAULT 0,
	"Ma_Info" character varying(500) COLLATE pg_catalog."default",
	"Ma_IsSuccess" boolean NOT NULL DEFAULT false,
	"Ma_Money" DECIMAL(18,4) NOT NULL DEFAULT 0,
	"Ma_Remark" character varying(1000) COLLATE pg_catalog."default",
	"Ma_Seller" character varying(255) COLLATE pg_catalog."default",
	"Ma_Serial" character varying(100) COLLATE pg_catalog."default",
	"Ma_Source" character varying(200) COLLATE pg_catalog."default",
	"Ma_Status" integer NOT NULL DEFAULT 0,
	"Ma_Total" DECIMAL(18,4) NOT NULL DEFAULT 0,
	"Ma_Type" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Pai_ID" integer NOT NULL DEFAULT 0,
	"Rc_Code" character varying(100) COLLATE pg_catalog."default",
	 CONSTRAINT key_moneyaccount PRIMARY KEY ("Ma_ID")
);
CREATE SEQUENCE IF NOT EXISTS "MoneyAccount_Ma_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "MoneyAccount_Ma_ID_seq" OWNED BY "MoneyAccount"."Ma_ID";
ALTER TABLE "MoneyAccount" ALTER COLUMN "Ma_ID" SET DEFAULT NEXTVAL('"MoneyAccount_Ma_ID_seq"'::regclass);



-- 创建表 Navigation --
DROP TABLE IF EXISTS "Navigation" CASCADE;
CREATE TABLE IF NOT EXISTS "Navigation"
(
	"Nav_ID" integer NOT NULL DEFAULT 0,
	"Nav_Child" integer NOT NULL DEFAULT 0,
	"Nav_Color" character varying(255) COLLATE pg_catalog."default",
	"Nav_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Nav_EnName" character varying(255) COLLATE pg_catalog."default",
	"Nav_Event" text,
	"Nav_Font" character varying(255) COLLATE pg_catalog."default",
	"Nav_Icon" character varying(50) COLLATE pg_catalog."default",
	"Nav_Image" character varying(255) COLLATE pg_catalog."default",
	"Nav_Intro" character varying(255) COLLATE pg_catalog."default",
	"Nav_IsBold" boolean NOT NULL DEFAULT false,
	"Nav_IsShow" boolean NOT NULL DEFAULT false,
	"Nav_Logo" character varying(255) COLLATE pg_catalog."default",
	"Nav_Name" character varying(255) COLLATE pg_catalog."default",
	"Nav_Order" integer NOT NULL DEFAULT 0,
	"Nav_PID" character varying(255) COLLATE pg_catalog."default",
	"Nav_Site" character varying(255) COLLATE pg_catalog."default",
	"Nav_Target" character varying(255) COLLATE pg_catalog."default",
	"Nav_Title" character varying(255) COLLATE pg_catalog."default",
	"Nav_Type" character varying(255) COLLATE pg_catalog."default",
	"Nav_UID" character varying(255) COLLATE pg_catalog."default",
	"Nav_Url" character varying(1000) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_navigation PRIMARY KEY ("Nav_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Navigation_Nav_ID_seq" START WITH 760 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Navigation_Nav_ID_seq" OWNED BY "Navigation"."Nav_ID";
ALTER TABLE "Navigation" ALTER COLUMN "Nav_ID" SET DEFAULT NEXTVAL('"Navigation_Nav_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaNavigation_PK" ON "Navigation" USING btree ("Nav_ID" ASC);
CREATE INDEX IF NOT EXISTS "Navigation_aaaaaNavigation_PK" ON "Navigation" USING btree ("Nav_ID" ASC);
CREATE INDEX IF NOT EXISTS "Navigation_IX_Nav_IsShow" ON "Navigation" USING btree ("Nav_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "Navigation_Nav_Tax" ON "Navigation" USING btree ("Nav_Order" ASC);
CREATE INDEX IF NOT EXISTS "Navigation_Nav_PID" ON "Navigation" USING btree ("Nav_PID" ASC);
CREATE INDEX IF NOT EXISTS "Navigation_IX_Nav_Site" ON "Navigation" USING btree ("Nav_Site" ASC);
CREATE INDEX IF NOT EXISTS "Navigation_IX_Nav_Type" ON "Navigation" USING btree ("Nav_Type" ASC);
CREATE INDEX IF NOT EXISTS "Navigation_IX_Org_ID" ON "Navigation" USING btree ("Org_ID" ASC);
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (2,0,'','2014-05-31 03:12:22','','','','','','',false,true,'201608240908032030.jpg','首页',1,'','web','','','main','2','/default.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (6,0,'','2014-05-31 06:05:13','','','','','','',false,true,'','课程中心',18,'','web','','课程中心','main','6','/Courses.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (11,0,'','2014-06-01 08:44:56','','','','','','',false,true,'','通知公告',5,'','web','','','foot','11','/notices.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (12,0,'','2014-06-01 08:45:22','','','','','','',false,true,'','新闻资讯',6,'','web','','','foot','12','/news.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (13,0,'#003562','2014-06-01 08:45:44','','','','','','',true,true,'','机构管理',7,'','web','_blank','','foot','13','/admin/index.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (14,0,'','2014-06-01 08:46:07','','','','','','',false,true,'','友情链接',8,'','web','','','foot','14','/links.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (15,0,'','2014-06-01 08:46:30','','','','','','',false,true,'','关于我们',9,'','web','','','foot','15','/about.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (16,0,'','2014-06-01 08:46:55','','','','','','',false,true,'','联系我们',12,'','web','','','foot','16','/Contactus.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (21,0,'','2014-06-01 09:23:39','','','','','','',false,false,'','教师',19,'','web','','','main','21','/teacher/List.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (22,0,'','2014-06-01 09:24:39','','','','','','',false,true,'','在线练习',20,'','web','','','main','22','/Training.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (26,0,'','2014-06-01 09:30:11','','','','','','',false,false,'','测试',22,'','web','','','main','26','/test.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (27,0,'','2014-06-01 09:30:23','','','','','','',false,true,'','在线考试',21,'','web','','','main','27','/exam.ashx',3,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (47,0,'','2016-09-11 02:48:07','','','','','','',false,true,'','工作动态',17,'','web','','','main','47','/newslist.ashx?colid=5',3,'郑州市司法局网络培训学院');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (48,0,'','2016-09-11 02:48:19','','','','','','',false,true,'','新闻中心',4,'','web','','','main','48','/news.ashx',3,'郑州市司法局网络培训学院');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (49,0,'','2016-09-11 02:48:32','','','','','','',false,false,'','在线帮助',23,'','web','','','main','49','/newslist.ashx?colid=11',3,'郑州市司法局网络培训学院');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (50,0,'','2016-09-11 02:48:40','','','','','','',false,true,'','关于我们',24,'','web','','','main','50','/about.ashx',3,'郑州市司法局网络培训学院');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (51,0,'','2016-09-11 02:51:12','','','','','','',false,true,'','政策法规',15,'','web','','','main','51','/newslist.ashx?colid=6',3,'郑州市司法局网络培训学院');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (52,0,'','2016-09-26 12:54:24','','','','','','',false,true,'','国内新闻',0,'48','web','','','main','52','/newslist.ashx?colid=8',3,'郑州市司法系统学法用法平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (53,0,'','2016-09-26 12:59:29','','','','','','',false,true,'','省内新闻',1,'48','web','','','main','53','/newslist.ashx?colid=9',3,'郑州市司法系统学法用法平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (54,0,'','2016-09-26 12:59:49','','','','','','',false,true,'','工作动态',2,'48','web','','','main','54','/newslist.ashx?colid=5',3,'郑州市司法系统学法用法平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (57,0,'','2016-09-28 15:10:09','','','','','','',false,true,'','十八届五中全会精神',0,'6','web','','','main','57','/Courses.ashx?sbjid=94',3,'郑州市司法系统学法用法平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (58,0,'','2016-09-28 15:10:51','','','','','','',false,true,'','两学一做',1,'6','web','','','main','58','/Courses.ashx?sbjid=92',3,'郑州市司法系统学法用法平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (59,0,'','2016-09-28 15:12:08','','','','','','',false,true,'','通知公告',14,'','web','','','main','59','/notices.ashx',3,'郑州市司法系统学法用法平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (60,0,'','2016-09-29 07:41:41','','','','','','',false,false,'','司法资讯',0,'52','web','','','main','60','',3,'郑州市司法系统学法用法平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (61,0,'','2016-11-27 03:21:15','','','','','','',false,false,'','首页',0,'','web','','','main','61','/default.ashx',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (62,0,'','2016-11-27 03:22:11','','','','','','',false,true,'','课程',1,'','web','','课程中心','main','62','/Courses.ashx',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (63,0,'','2016-11-27 03:25:23','','','','','','',false,true,'','新闻',2,'','web','','','main','63','/news.ashx',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (646,0,'','1752-12-31 15:48:34','','','','e697','','',false,true,'','通知公告',0,'','web','','','foot','80','/web/notice',4,'云课堂网校平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (712,0,'','1752-12-31 15:48:34','','','','','','',false,true,'8b02af6b2a354d763c3ba675f93bf962.jpg','通识教育',0,'','mobi','','','main','7e633c90bc559c11c790f456a61c6c2d','',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (713,0,'','1752-12-31 15:48:34','','','','','','',false,true,'0339ed733bd128ec8f014e096ab48f77.jpg','商学院',1,'','mobi','','','main','64c24fd216b69632838b5cf4dcf67d61','',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (714,0,'','1752-12-31 15:48:34','','','','','','',false,true,'1b29ae68388c1c73e9547086d014f75e.jpg','工学院',2,'','mobi','','','main','74480d93694b103acef5580bc09c5932','',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (715,0,'','1752-12-31 15:48:34','','','','','','',false,true,'2413d47891849ee65467b10c2dc7c739.jpg','信息工程',3,'','mobi','','','main','1d3c195d5a68e7eeb3d25f342b253884','',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (647,0,'','1752-12-31 15:48:34','','','','e75c','','',false,true,'','新闻资讯',1,'','web','','','foot','81','/web/news',4,'云课堂网校平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (91,0,'','2017-02-25 08:57:27','','','','','','',false,true,'201702250523350090.jpg','自定义菜单2',1,'','mobi','','','main','91','',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (92,0,'','2017-02-25 08:57:47','','','','','','',false,true,'','自定义菜单1',0,'','mobi','','','main','92','',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (93,0,'','2017-02-25 09:10:00','','','','','','',false,true,'201702250524198570.jpg','自定义菜单3',2,'','mobi','','','main','93','',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (64,0,'','2016-11-27 03:25:49','','','','','','',false,false,'','教师',3,'','web','','','main','64','/teacher/List.ashx',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (65,0,'','2016-11-27 03:26:09','','','','','','',false,false,'','练习',4,'','web','','','main','65','/Training.ashx',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (66,0,'','2016-11-27 03:26:31','','','','','','',false,true,'','测试',5,'','web','','','main','66','/test.ashx',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (67,0,'','2016-11-27 03:27:09','','','','','','',false,true,'','考试',6,'','web','','','main','67','/exam.ashx',2,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (648,0,'','1752-12-31 15:48:34','','','','a038','','',false,true,'','机构管理',2,'','web','','','foot','82','/orgadmin',4,'云课堂网校平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (649,0,'','1752-12-31 15:48:34','','','','e67d','','',false,true,'','关于我们',3,'','web','','','foot','83','/web/about',4,'云课堂网校平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (650,1,'','1752-12-31 15:48:34','','','','e751','','',false,false,'','联系我们',4,'','web','','','foot','84','/web/conn',4,'云课堂网校平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (634,0,'','1752-12-31 15:48:34','','','','','','',false,true,'','newnode-7713',0,'','mobi','','11','foot','df133f5a9d69cae7809d5c35f141cc75','11',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (716,0,'','1752-12-31 15:48:34','','','','','','',false,true,'aed7a992d2efefd28ca473546798ace9.jpg','财税学院',4,'','mobi','','','main','41af5f9eb64c55316dd0dca234608eb7','',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (717,0,'','1752-12-31 15:48:34','','','','','','',false,true,'f557e0b0851620eb2eb8bc370acf771a.jpg','文法学院',5,'','mobi','','','main','d887ba740639d996d4b9b20c1b7adb66','',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (719,0,'','1752-12-31 15:48:34','','','','','','',false,true,'f1db1fadb34bc3fe87327f369f891ac9.jpg','体育学院',7,'','mobi','','','main','8ae5aa2ebd9fa254efd21e10baf6ba98','',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (718,0,'','1752-12-31 15:48:34','','','','','','',false,true,'65bd85189787754ae462e1c05717848d.jpg','艺术学院',6,'','mobi','','','main','cf4e6ebdaf5898608475e1d82d3b122b','',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (752,0,'','2026-12-21 11:39:28','','','','a020','','',true,true,'','首页',0,'','web','','','main','8b6a174de0e1ecceede7106127e7d83a','/',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (753,0,'','2026-12-21 11:39:28','','','','e813','','',true,true,'','课程中心',1,'','web','','','main','68','/web/Course',4,'云课堂网校平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (754,0,'rgb(242, 25, 16)','2026-12-21 11:39:28','','','','e6be','','',true,true,'','DeepSeek',2,'','web','','','main','e30b11717b1c5ae1ab8527616f4a73aa','/web/llm',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (755,0,'','2026-12-21 11:39:28','','','','e84a','','',true,true,'','直播中心',3,'','web','','','main','110','/live',4,'郑州微厦计算机科技有限公司');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (756,0,'','2026-12-21 11:39:28','','','','e810','','',true,true,'','考务中心',4,'','web','','','main','72','/web/exam',4,'云课堂网校平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (757,1,'','2026-12-21 11:39:28','','','','e75c','','',true,true,'','新闻资讯',5,'','web','','','main','73','/web/news',4,'云课堂网校平台');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (758,0,'','2026-12-21 11:39:28','','','','e697','','',true,true,'','通知公告',6,'','web','','','main','8106f4b832995ffcd174b5274c85a40e','/web/notice',4,'');
INSERT INTO "Navigation"("Nav_ID","Nav_Child","Nav_Color","Nav_CrtTime","Nav_EnName","Nav_Event","Nav_Font","Nav_Icon","Nav_Image","Nav_Intro","Nav_IsBold","Nav_IsShow","Nav_Logo","Nav_Name","Nav_Order","Nav_PID","Nav_Site","Nav_Target","Nav_Title","Nav_Type","Nav_UID","Nav_Url","Org_ID","Org_Name") VALUES (759,0,'','2026-12-21 11:39:28','','','','e67d','','',false,false,'','关于我们',7,'','web','','','main','f883521693b859158123f9bd9e835d99','/web/about',4,'');


-- 创建表 NewsNote --
DROP TABLE IF EXISTS "NewsNote" CASCADE;
CREATE TABLE IF NOT EXISTS "NewsNote"
(
	"Nn_Id" integer NOT NULL DEFAULT 0,
	"Art_Id" bigint NOT NULL DEFAULT 0,
	"Nn_City" character varying(255) COLLATE pg_catalog."default",
	"Nn_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Nn_Details" character varying(50) COLLATE pg_catalog."default",
	"Nn_Email" character varying(100) COLLATE pg_catalog."default",
	"Nn_IP" character varying(50) COLLATE pg_catalog."default",
	"Nn_IsShow" boolean NOT NULL DEFAULT false,
	"Nn_Name" character varying(50) COLLATE pg_catalog."default",
	"Nn_Province" character varying(255) COLLATE pg_catalog."default",
	"Nn_Title" character varying(100) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_newsnote PRIMARY KEY ("Nn_Id")
);
CREATE SEQUENCE IF NOT EXISTS "NewsNote_Nn_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "NewsNote_Nn_Id_seq" OWNED BY "NewsNote"."Nn_Id";
ALTER TABLE "NewsNote" ALTER COLUMN "Nn_Id" SET DEFAULT NEXTVAL('"NewsNote_Nn_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaNewsNote_PK" ON "NewsNote" USING btree ("Nn_Id" ASC);
CREATE INDEX IF NOT EXISTS "NewsNote_aaaaaNewsNote_PK" ON "NewsNote" USING btree ("Nn_Id" ASC);


-- 创建表 Notice --
DROP TABLE IF EXISTS "Notice" CASCADE;
CREATE TABLE IF NOT EXISTS "Notice"
(
	"No_Id" bigint NOT NULL DEFAULT 0,
	"Acc_Id" integer,
	"Acc_Name" character varying(50) COLLATE pg_catalog."default",
	"No_BgImage" text,
	"No_Context" text,
	"No_CrtTime" TIMESTAMP WITH TIME ZONE,
	"No_EndTime" TIMESTAMP WITH TIME ZONE,
	"No_Height" integer NOT NULL DEFAULT 0,
	"No_Interval" text,
	"No_IsShow" boolean NOT NULL DEFAULT false,
	"No_IsTop" boolean NOT NULL DEFAULT false,
	"No_Linkurl" text,
	"No_OpenCount" integer NOT NULL DEFAULT 0,
	"No_Order" integer NOT NULL DEFAULT 0,
	"No_Organ" character varying(50) COLLATE pg_catalog."default",
	"No_Page" character varying(200) COLLATE pg_catalog."default",
	"No_Range" integer NOT NULL DEFAULT 0,
	"No_StartTime" TIMESTAMP WITH TIME ZONE,
	"No_StudentSort" text,
	"No_Timespan" integer NOT NULL DEFAULT 0,
	"No_Ttl" character varying(255) COLLATE pg_catalog."default",
	"No_Type" integer NOT NULL DEFAULT 0,
	"No_ViewNum" integer NOT NULL DEFAULT 0,
	"No_Width" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_notice PRIMARY KEY ("No_Id")
);
CREATE INDEX IF NOT EXISTS "Notice_IX_No_EndTime" ON "Notice" USING btree ("No_EndTime" ASC);
CREATE INDEX IF NOT EXISTS "Notice_IX_No_IsShow" ON "Notice" USING btree ("No_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "Notice_IX_No_IsTop" ON "Notice" USING btree ("No_IsTop" ASC);
CREATE INDEX IF NOT EXISTS "Notice_IX_No_Orde" ON "Notice" USING btree ("No_Order" ASC);
CREATE INDEX IF NOT EXISTS "Notice_IX_No_Page" ON "Notice" USING btree ("No_Page" ASC);
CREATE INDEX IF NOT EXISTS "Notice_IX_No_StartTime" ON "Notice" USING btree ("No_StartTime" ASC);
CREATE INDEX IF NOT EXISTS "Notice_IX_No_Ttl" ON "Notice" USING btree ("No_Ttl" ASC);
CREATE INDEX IF NOT EXISTS "Notice_IX_No_Type" ON "Notice" USING btree ("No_Type" ASC);
CREATE INDEX IF NOT EXISTS "Notice_IX_Org_ID" ON "Notice" USING btree ("Org_ID" ASC);


-- 创建表 OrganLevel --
DROP TABLE IF EXISTS "OrganLevel" CASCADE;
CREATE TABLE IF NOT EXISTS "OrganLevel"
(
	"Olv_ID" integer NOT NULL DEFAULT 0,
	"Olv_Config" text,
	"Olv_Intro" character varying(1000) COLLATE pg_catalog."default",
	"Olv_IsDefault" boolean NOT NULL DEFAULT false,
	"Olv_IsUse" boolean NOT NULL DEFAULT false,
	"Olv_Level" integer NOT NULL DEFAULT 0,
	"Olv_Name" character varying(255) COLLATE pg_catalog."default",
	"Olv_Order" integer NOT NULL DEFAULT 0,
	"Olv_Tag" character varying(255) COLLATE pg_catalog."default",
	"Ps_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_organlevel PRIMARY KEY ("Olv_ID")
);
CREATE SEQUENCE IF NOT EXISTS "OrganLevel_Olv_ID_seq" START WITH 6 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "OrganLevel_Olv_ID_seq" OWNED BY "OrganLevel"."Olv_ID";
ALTER TABLE "OrganLevel" ALTER COLUMN "Olv_ID" SET DEFAULT NEXTVAL('"OrganLevel_Olv_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "OrganLevel_IX_Olv_IsUse" ON "OrganLevel" USING btree ("Olv_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "OrganLevel_IX_Olv_Tax" ON "OrganLevel" USING btree ("Olv_Order" ASC);
INSERT INTO "OrganLevel"("Olv_ID","Olv_Config","Olv_Intro","Olv_IsDefault","Olv_IsUse","Olv_Level","Olv_Name","Olv_Order","Olv_Tag","Ps_ID") VALUES (1,'','',false,true,1,'VIP',2,'vip0',1);
INSERT INTO "OrganLevel"("Olv_ID","Olv_Config","Olv_Intro","Olv_IsDefault","Olv_IsUse","Olv_Level","Olv_Name","Olv_Order","Olv_Tag","Ps_ID") VALUES (2,'','',false,true,0,'钻石级',1,'vip1',1);
INSERT INTO "OrganLevel"("Olv_ID","Olv_Config","Olv_Intro","Olv_IsDefault","Olv_IsUse","Olv_Level","Olv_Name","Olv_Order","Olv_Tag","Ps_ID") VALUES (5,'','',true,true,0,'默认机构',0,'default',14);


-- 创建表 Organization --
DROP TABLE IF EXISTS "Organization" CASCADE;
CREATE TABLE IF NOT EXISTS "Organization"
(
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Olv_ID" integer NOT NULL DEFAULT 0,
	"Olv_Name" character varying(255) COLLATE pg_catalog."default",
	"Org_AbbrEnName" character varying(255) COLLATE pg_catalog."default",
	"Org_AbbrName" character varying(255) COLLATE pg_catalog."default",
	"Org_Address" character varying(255) COLLATE pg_catalog."default",
	"Org_BankAcc" character varying(255) COLLATE pg_catalog."default",
	"Org_City" character varying(255) COLLATE pg_catalog."default",
	"Org_CoBank" character varying(255) COLLATE pg_catalog."default",
	"Org_Config" text,
	"Org_CourseCount" integer NOT NULL DEFAULT 0,
	"Org_Description" character varying(1000) COLLATE pg_catalog."default",
	"Org_District" character varying(255) COLLATE pg_catalog."default",
	"Org_Email" character varying(255) COLLATE pg_catalog."default",
	"Org_EnName" character varying(255) COLLATE pg_catalog."default",
	"Org_ExtraMobi" text,
	"Org_ExtraWeb" text,
	"Org_Fax" character varying(255) COLLATE pg_catalog."default",
	"Org_GonganBeian" character varying(255) COLLATE pg_catalog."default",
	"Org_ICP" character varying(255) COLLATE pg_catalog."default",
	"Org_Intro" text,
	"Org_IsDefault" boolean NOT NULL DEFAULT false,
	"Org_IsPass" boolean NOT NULL DEFAULT false,
	"Org_IsRoot" boolean NOT NULL DEFAULT false,
	"Org_IsShow" boolean NOT NULL DEFAULT false,
	"Org_IsUse" boolean NOT NULL DEFAULT false,
	"Org_Keywords" character varying(1000) COLLATE pg_catalog."default",
	"Org_Lang" character varying(50) COLLATE pg_catalog."default",
	"Org_Latitude" character varying(255) COLLATE pg_catalog."default",
	"Org_Linkman" character varying(255) COLLATE pg_catalog."default",
	"Org_LinkmanPhone" character varying(255) COLLATE pg_catalog."default",
	"Org_LinkmanQQ" character varying(255) COLLATE pg_catalog."default",
	"Org_Logo" character varying(255) COLLATE pg_catalog."default",
	"Org_Longitude" character varying(255) COLLATE pg_catalog."default",
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Org_Owner" character varying(50) COLLATE pg_catalog."default",
	"Org_Phone" character varying(255) COLLATE pg_catalog."default",
	"Org_PlatformName" character varying(255) COLLATE pg_catalog."default",
	"Org_Province" character varying(255) COLLATE pg_catalog."default",
	"Org_QuesCount" integer NOT NULL DEFAULT 0,
	"Org_RegTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Org_Street" character varying(255) COLLATE pg_catalog."default",
	"Org_Template" character varying(255) COLLATE pg_catalog."default",
	"Org_TemplateMobi" character varying(255) COLLATE pg_catalog."default",
	"Org_TwoDomain" character varying(255) COLLATE pg_catalog."default",
	"Org_USCI" character varying(255) COLLATE pg_catalog."default",
	"Org_WebSite" character varying(255) COLLATE pg_catalog."default",
	"Org_Weixin" character varying(255) COLLATE pg_catalog."default",
	"Org_Zip" character varying(20) COLLATE pg_catalog."default",
	 CONSTRAINT key_organization PRIMARY KEY ("Org_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Organization_Org_ID_seq" START WITH 5 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Organization_Org_ID_seq" OWNED BY "Organization"."Org_ID";
ALTER TABLE "Organization" ALTER COLUMN "Org_ID" SET DEFAULT NEXTVAL('"Organization_Org_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Organization_IX_Olv_ID" ON "Organization" USING btree ("Olv_ID" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaOrganization_PK" ON "Organization" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Organization_aaaaaOrganization_PK" ON "Organization" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Organization_IX_Org_IsDefault" ON "Organization" USING btree ("Org_IsDefault" ASC);
CREATE INDEX IF NOT EXISTS "Organization_IX_Org_IsPass" ON "Organization" USING btree ("Org_IsPass" ASC);
CREATE INDEX IF NOT EXISTS "Organization_IX_Org_IsRoot" ON "Organization" USING btree ("Org_IsRoot" ASC);
CREATE INDEX IF NOT EXISTS "Organization_IX_Org_IsShow" ON "Organization" USING btree ("Org_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "Organization_IX_Org_IsUse" ON "Organization" USING btree ("Org_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Organization_IX_Org_Name" ON "Organization" USING btree ("Org_Name" ASC);
CREATE INDEX IF NOT EXISTS "Organization_IX_Org_PlatformName" ON "Organization" USING btree ("Org_PlatformName" ASC);
CREATE INDEX IF NOT EXISTS "Organization_IX_Org_TwoDomain" ON "Organization" USING btree ("Org_TwoDomain" ASC);
INSERT INTO "Organization"("Org_ID","Olv_ID","Olv_Name","Org_AbbrEnName","Org_AbbrName","Org_Address","Org_BankAcc","Org_City","Org_CoBank","Org_Config","Org_CourseCount","Org_Description","Org_District","Org_Email","Org_EnName","Org_ExtraMobi","Org_ExtraWeb","Org_Fax","Org_GonganBeian","Org_ICP","Org_Intro","Org_IsDefault","Org_IsPass","Org_IsRoot","Org_IsShow","Org_IsUse","Org_Keywords","Org_Lang","Org_Latitude","Org_Linkman","Org_LinkmanPhone","Org_LinkmanQQ","Org_Logo","Org_Longitude","Org_Name","Org_Owner","Org_Phone","Org_PlatformName","Org_Province","Org_QuesCount","Org_RegTime","Org_Street","Org_Template","Org_TemplateMobi","Org_TwoDomain","Org_USCI","Org_WebSite","Org_Weixin","Org_Zip") VALUES (2,2,'钻石级','WeiSha','微厦科技','郑州市农科路鑫苑世家二号楼606室','','郑州市','','',0,'','金水区','','WeiShaKeji','','','','','','<div class="TRS_Editor" style="font-size: 16px; color: rgb(0, 0, 0); line-height: 28px; overflow: hidden; font-family: 瀹嬩綋;"><div class="Custom_UnionStyle" style="color: rgb(67, 67, 67); line-height: 28px; overflow: hidden;"><p align="justify" style="line-height: 28px; color: black;">经济日报-中国经济网北京3月21日讯（记者吴佳佳）国务院联防联控机制今天召开新闻发布会介绍，当前国内疫情防控总体保持良好态势，我国重点人群新冠疫苗接种工作顺利推进，截至3月20日24时，全国累计报告接种7495.6万剂次，下一步全国将大规模开展60岁以上老年人群的疫苗接种。</p><p align="justify" style="line-height: 28px; color: black;">　　国家卫健委宣传司副司长、新闻发言人米锋指出，各地正在全面抓好常态化疫情防控，保障群众安全、顺畅出行。当前，国内低风险地区持健康通行“绿码”，在测温正常且做好个人防护的前提下可有序出行，各地不得擅自加码。对新增散发病例，要发现一起、扑灭一起，确保不出现规模性反弹。</p><p align="justify" style="line-height: 28px; color: black;">　　关于60岁以上人群新冠疫苗接种的情况，国家卫生健康委员会疾控局一级巡视员贺青华在会上表示，部分地区在充分评估健康状况的情况下和被感染风险的前提下，已经开始为60岁以上身体条件比较好的老人接种新冠疫苗。同时，疫苗研发单位也在加快推进研发，在临床试验取得足够安全性、有效性数据以后，将大规模开展60岁以上老年人群的疫苗接种。</p><p align="justify" style="line-height: 28px; color: black;">　　既然疫苗需要大规模接种，那么产量如何保证？工业和信息化部消费品工业司副司长毛俊锋表示，目前疫苗产量与2月初相比已经有了大幅度提高，下一步还会进一步提升。全年疫苗产量完全可以满足全国人民的接种需求。目前，我国已有5款疫苗获批了附条件上市或者是获准了紧急使用，其他技术路线的疫苗也会陆续上市，一旦产品获批，就会启动生产、上市供应。</p><p align="justify" style="line-height: 28px; color: black;">　　“疫苗生产周期长，涉及环节多，技术含量更高，特别是对它的监管要求也更为严格，尤其是新冠病毒疫苗，现在疫苗生产总量、扩产增产速度在我国都是前所未有的，企业在增产扩能过程中要始终把质量安全放在第一位。”毛俊锋说，企业要切实履行疫苗质量安全的主体责任，严格落实质量管理体系。</p><p align="justify" style="line-height: 28px; color: black;">　　针对国产疫苗不良反应情况，中国疾控中心免疫规划首席专家王华庆介绍，现在监测的不良反应主要包括局部反应和全身反应。局部的不良反应包括如疼痛、红肿、硬结的情况，这些无须处理，会自行痊愈；全身的不良反应包括如头痛、乏力、低热的情况。他介绍，当前接到的不良反应报告为疑似不良反应，也就是说，属于怀疑和疫苗有关的反应。后续将继续开展较为严重的不良反应调查，通过补充调查、了解接种史、疾病情况等，再由专家组做出诊断。</p><p align="justify" style="line-height: 28px; color: black;">　　不少人关心，接种疫苗后可以摘下口罩吗？对此，中国疾控中心副主任冯子健说，由于当前全球新冠疫情仍在持续流行，国内疫苗接种率较低，来自高流行地区的人员或物品入境，仍有导致在境内传播的风险。因此，我国在人群疫苗接种达到较高免疫水平之前，无论是否接种疫苗，在人群聚集的室内或封闭场所，仍然需要继续佩戴口罩，并严格遵循当地具体的防控措施要求。</p></div></div><p style="font-size: 16px; line-height: 28px; color: rgb(0, 0, 0); font-family: 瀹嬩綋; float: right;">（责任编辑：符仲明）</p>',false,true,false,true,true,'','','34.7969676989','','','','201809030230274008.jpg','113.681890337','郑州微厦计算机科技有限公司','','王','微厦在线学习平台','河南省',0,'1752-12-31 15:48:34','农科路','School','','root','','','','');
INSERT INTO "Organization"("Org_ID","Olv_ID","Olv_Name","Org_AbbrEnName","Org_AbbrName","Org_Address","Org_BankAcc","Org_City","Org_CoBank","Org_Config","Org_CourseCount","Org_Description","Org_District","Org_Email","Org_EnName","Org_ExtraMobi","Org_ExtraWeb","Org_Fax","Org_GonganBeian","Org_ICP","Org_Intro","Org_IsDefault","Org_IsPass","Org_IsRoot","Org_IsShow","Org_IsUse","Org_Keywords","Org_Lang","Org_Latitude","Org_Linkman","Org_LinkmanPhone","Org_LinkmanQQ","Org_Logo","Org_Longitude","Org_Name","Org_Owner","Org_Phone","Org_PlatformName","Org_Province","Org_QuesCount","Org_RegTime","Org_Street","Org_Template","Org_TemplateMobi","Org_TwoDomain","Org_USCI","Org_WebSite","Org_Weixin","Org_Zip") VALUES (4,5,'默认机构','icloud','网校平台','郑州市45','','','','<?xml version="1.0" encoding="UTF-8"?><items><item key="IsLoginForPw" value="True" /><item key="IsLoginForSms" value="True" /><item key="IsSwitchPlay" value="False" /><item key="VideoTolerance" value="6" /><item key="Stamp" value="a9fd754c1b5a257130d2c50c615a1af1.png" /><item key="StampPosition" value="right-top" /><item key="IsVerifyStudent" value="False" /><item key="IsRegStudent" value="False" /><item key="IsDisableChat" value="True" /><item key="finaltest_condition_video" value="0" /><item key="finaltest_weight_video" value="40" /><item key="finaltest_weight_ques" value="0" /><item key="finaltest_weight_exam" value="60" /><item key="finaltest_score_pass" value="60" /><item key="finaltest_condition_ques" value="0" /><item key="finaltest_count" value="5" /><item key="IsMobileRemoveMoney" value="False" /><item key="IsWebRemoveMoney" value="False" /><item key="Disenable_Mobi_Fastplay" value="True" /><item key="Disenable_Mobi_Fullplay" value="True" /><item key="Disenable_Web_Fastplay" value="True" /><item key="Disenable_Web_Fullplay" value="True" /></items>',0,'2','','','icloud','','','在','','','关于我们！	<div>该信息由管理员后台录入；</div><div>管理菜单路径：</div><div>管理中心（管理员）=&gt;&nbsp; 平台管理=&gt;&nbsp; 参数设置=&gt;&nbsp; 基础信息</div>',true,true,true,true,true,'1','','34.819187','','','','1dbe8af7f46970b502d8ba89e207c900.jpg','113.757022','郑州微厦计算机科技有限公司','','400-6015615','微厦在线学习考试系统','',26939,'2016-12-28 08:45:12','','Default','Default','exam','','','','');


-- 创建表 Outline --
DROP TABLE IF EXISTS "Outline" CASCADE;
CREATE TABLE IF NOT EXISTS "Outline"
(
	"Ol_ID" bigint NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Ol_Courseware" text,
	"Ol_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ol_Intro" text,
	"Ol_IsAccessory" boolean NOT NULL DEFAULT false,
	"Ol_IsChecked" boolean NOT NULL DEFAULT false,
	"Ol_IsFinish" boolean NOT NULL DEFAULT false,
	"Ol_IsFree" boolean NOT NULL DEFAULT false,
	"Ol_IsLive" boolean NOT NULL DEFAULT false,
	"Ol_IsNode" boolean NOT NULL DEFAULT false,
	"Ol_IsUse" boolean NOT NULL DEFAULT false,
	"Ol_IsVideo" boolean NOT NULL DEFAULT false,
	"Ol_LessonPlan" text,
	"Ol_Level" integer NOT NULL DEFAULT 0,
	"Ol_LiveID" character varying(200) COLLATE pg_catalog."default",
	"Ol_LiveSpan" integer NOT NULL DEFAULT 0,
	"Ol_LiveTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ol_ModifyTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ol_Name" character varying(500) COLLATE pg_catalog."default",
	"Ol_Order" integer NOT NULL DEFAULT 0,
	"Ol_PID" bigint NOT NULL DEFAULT 0,
	"Ol_QuesCount" integer NOT NULL DEFAULT 0,
	"Ol_UID" character varying(200) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Ol_Video" text,
	"Ol_XPath" character varying(255) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_outline PRIMARY KEY ("Ol_ID")
);
CREATE INDEX IF NOT EXISTS "Outline_IX_Cou_ID2" ON "Outline" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Cou_ID" ON "Outline" USING btree ("Cou_ID" ASC,"Ol_Order" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Ol_IsFinish" ON "Outline" USING btree ("Ol_IsFinish" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Ol_IsUse" ON "Outline" USING btree ("Ol_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Ol_IsVideo" ON "Outline" USING btree ("Ol_IsVideo" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Ol_Name" ON "Outline" USING btree ("Ol_Name" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Ol_Tax" ON "Outline" USING btree ("Ol_Order" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Ol_PID" ON "Outline" USING btree ("Ol_PID" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Org_ID" ON "Outline" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Outline_IX_Sbj_ID" ON "Outline" USING btree ("Sbj_ID" ASC);


-- 创建表 OutlineEvent --
DROP TABLE IF EXISTS "OutlineEvent" CASCADE;
CREATE TABLE IF NOT EXISTS "OutlineEvent"
(
	"Oe_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Oe_Answer" character varying(500) COLLATE pg_catalog."default",
	"Oe_Context" text,
	"Oe_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Oe_Datatable" text,
	"Oe_EventType" integer NOT NULL DEFAULT 0,
	"Oe_Height" integer NOT NULL DEFAULT 0,
	"Oe_IsUse" boolean NOT NULL DEFAULT false,
	"Oe_Questype" integer NOT NULL DEFAULT 0,
	"Oe_Title" character varying(500) COLLATE pg_catalog."default",
	"Oe_TriggerPoint" integer NOT NULL DEFAULT 0,
	"Oe_Width" integer NOT NULL DEFAULT 0,
	"Ol_ID" bigint NOT NULL DEFAULT 0,
	"Ol_UID" character varying(200) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_outlineevent PRIMARY KEY ("Oe_ID")
);
CREATE SEQUENCE IF NOT EXISTS "OutlineEvent_Oe_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "OutlineEvent_Oe_ID_seq" OWNED BY "OutlineEvent"."Oe_ID";
ALTER TABLE "OutlineEvent" ALTER COLUMN "Oe_ID" SET DEFAULT NEXTVAL('"OutlineEvent_Oe_ID_seq"'::regclass);



-- 创建表 PayInterface --
DROP TABLE IF EXISTS "PayInterface" CASCADE;
CREATE TABLE IF NOT EXISTS "PayInterface"
(
	"Pai_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Pai_Config" text,
	"Pai_Currency" character varying(255) COLLATE pg_catalog."default",
	"Pai_Feerate" real NOT NULL DEFAULT 0,
	"Pai_InterfaceType" character varying(255) COLLATE pg_catalog."default",
	"Pai_Intro" character varying(1000) COLLATE pg_catalog."default",
	"Pai_IsEnable" boolean NOT NULL DEFAULT false,
	"Pai_Key" character varying(255) COLLATE pg_catalog."default",
	"Pai_Name" character varying(255) COLLATE pg_catalog."default",
	"Pai_Order" integer NOT NULL DEFAULT 0,
	"Pai_ParterID" character varying(255) COLLATE pg_catalog."default",
	"Pai_Pattern" character varying(255) COLLATE pg_catalog."default",
	"Pai_Platform" character varying(255) COLLATE pg_catalog."default",
	"Pai_Returl" character varying(500) COLLATE pg_catalog."default",
	"Pai_Scene" character varying(500) COLLATE pg_catalog."default",
	 CONSTRAINT key_payinterface PRIMARY KEY ("Pai_ID")
);
CREATE SEQUENCE IF NOT EXISTS "PayInterface_Pai_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "PayInterface_Pai_ID_seq" OWNED BY "PayInterface"."Pai_ID";
ALTER TABLE "PayInterface" ALTER COLUMN "Pai_ID" SET DEFAULT NEXTVAL('"PayInterface_Pai_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "PayInterface_IX_Org_ID" ON "PayInterface" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "PayInterface_IX_Pai_InterfaceType" ON "PayInterface" USING btree ("Pai_InterfaceType" ASC);
CREATE INDEX IF NOT EXISTS "PayInterface_IX_Pai_IsEnable" ON "PayInterface" USING btree ("Pai_IsEnable" ASC);
CREATE INDEX IF NOT EXISTS "PayInterface_IX_Pai_Name" ON "PayInterface" USING btree ("Pai_Name" ASC);
CREATE INDEX IF NOT EXISTS "PayInterface_IX_Pai_Tax" ON "PayInterface" USING btree ("Pai_Order" ASC);
CREATE INDEX IF NOT EXISTS "PayInterface_IX_Pai_Platform" ON "PayInterface" USING btree ("Pai_Platform" ASC);


-- 创建表 PointAccount --
DROP TABLE IF EXISTS "PointAccount" CASCADE;
CREATE TABLE IF NOT EXISTS "PointAccount"
(
	"Pa_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Pa_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Pa_From" integer NOT NULL DEFAULT 0,
	"Pa_Info" character varying(500) COLLATE pg_catalog."default",
	"Pa_Remark" character varying(1000) COLLATE pg_catalog."default",
	"Pa_Serial" character varying(100) COLLATE pg_catalog."default",
	"Pa_Source" character varying(200) COLLATE pg_catalog."default",
	"Pa_Total" integer NOT NULL DEFAULT 0,
	"Pa_TotalAmount" integer NOT NULL DEFAULT 0,
	"Pa_Type" integer NOT NULL DEFAULT 0,
	"Pa_Value" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_pointaccount PRIMARY KEY ("Pa_ID")
);
CREATE SEQUENCE IF NOT EXISTS "PointAccount_Pa_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "PointAccount_Pa_ID_seq" OWNED BY "PointAccount"."Pa_ID";
ALTER TABLE "PointAccount" ALTER COLUMN "Pa_ID" SET DEFAULT NEXTVAL('"PointAccount_Pa_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "PointAccount_IX_Ac_ID" ON "PointAccount" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "PointAccount_IX_Org_ID" ON "PointAccount" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "PointAccount_IX_Pa_CrtTime" ON "PointAccount" USING btree ("Pa_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "PointAccount_IX_Pa_Info" ON "PointAccount" USING btree ("Pa_Info" ASC);
CREATE INDEX IF NOT EXISTS "PointAccount_IX_Pa_Type" ON "PointAccount" USING btree ("Pa_Type" ASC);


-- 创建表 Position --
DROP TABLE IF EXISTS "Position" CASCADE;
CREATE TABLE IF NOT EXISTS "Position"
(
	"Posi_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Posi_Intro" character varying(255) COLLATE pg_catalog."default",
	"Posi_IsAdmin" boolean NOT NULL DEFAULT false,
	"Posi_IsUse" boolean NOT NULL DEFAULT false,
	"Posi_Name" character varying(255) COLLATE pg_catalog."default",
	"Posi_Order" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_position PRIMARY KEY ("Posi_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Position_Posi_Id_seq" START WITH 20 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Position_Posi_Id_seq" OWNED BY "Position"."Posi_Id";
ALTER TABLE "Position" ALTER COLUMN "Posi_Id" SET DEFAULT NEXTVAL('"Position_Posi_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Position_IX_Org_ID" ON "Position" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaPosition_PK" ON "Position" USING btree ("Posi_Id" ASC);
CREATE INDEX IF NOT EXISTS "Position_aaaaaPosition_PK" ON "Position" USING btree ("Posi_Id" ASC);
CREATE INDEX IF NOT EXISTS "Position_IX_Posi_IsUse" ON "Position" USING btree ("Posi_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Position_IX_Posi_Tax" ON "Position" USING btree ("Posi_Order" ASC);
INSERT INTO "Position"("Posi_Id","Org_ID","Org_Name","Posi_Intro","Posi_IsAdmin","Posi_IsUse","Posi_Name","Posi_Order") VALUES (2,2,'','',false,true,'财务',3);
INSERT INTO "Position"("Posi_Id","Org_ID","Org_Name","Posi_Intro","Posi_IsAdmin","Posi_IsUse","Posi_Name","Posi_Order") VALUES (3,2,'','jjj',true,true,'管理员',5);
INSERT INTO "Position"("Posi_Id","Org_ID","Org_Name","Posi_Intro","Posi_IsAdmin","Posi_IsUse","Posi_Name","Posi_Order") VALUES (4,2,'','',false,true,'总经理',0);
INSERT INTO "Position"("Posi_Id","Org_ID","Org_Name","Posi_Intro","Posi_IsAdmin","Posi_IsUse","Posi_Name","Posi_Order") VALUES (5,2,'','',false,true,'员工',4);
INSERT INTO "Position"("Posi_Id","Org_ID","Org_Name","Posi_Intro","Posi_IsAdmin","Posi_IsUse","Posi_Name","Posi_Order") VALUES (6,2,'','',false,true,'部门经理',2);
INSERT INTO "Position"("Posi_Id","Org_ID","Org_Name","Posi_Intro","Posi_IsAdmin","Posi_IsUse","Posi_Name","Posi_Order") VALUES (7,2,'','',false,true,'副总',1);
INSERT INTO "Position"("Posi_Id","Org_ID","Org_Name","Posi_Intro","Posi_IsAdmin","Posi_IsUse","Posi_Name","Posi_Order") VALUES (10,4,'中国珠宝网','',true,true,'系统管理员',0);
INSERT INTO "Position"("Posi_Id","Org_ID","Org_Name","Posi_Intro","Posi_IsAdmin","Posi_IsUse","Posi_Name","Posi_Order") VALUES (19,4,'','',false,true,'普通管理员',1);


-- 创建表 ProfitSharing --
DROP TABLE IF EXISTS "ProfitSharing" CASCADE;
CREATE TABLE IF NOT EXISTS "ProfitSharing"
(
	"Ps_ID" integer NOT NULL DEFAULT 0,
	"Ps_CouponValue" integer NOT NULL DEFAULT 0,
	"Ps_Couponratio" integer NOT NULL DEFAULT 0,
	"Ps_Intro" character varying(500) COLLATE pg_catalog."default",
	"Ps_IsTheme" boolean NOT NULL DEFAULT false,
	"Ps_IsUse" boolean NOT NULL DEFAULT false,
	"Ps_Level" integer NOT NULL DEFAULT 0,
	"Ps_MoneyValue" DECIMAL(18,4) NOT NULL DEFAULT 0,
	"Ps_Moneyratio" integer NOT NULL DEFAULT 0,
	"Ps_Name" character varying(100) COLLATE pg_catalog."default",
	"Ps_PID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_profitsharing PRIMARY KEY ("Ps_ID")
);
CREATE SEQUENCE IF NOT EXISTS "ProfitSharing_Ps_ID_seq" START WITH 21 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "ProfitSharing_Ps_ID_seq" OWNED BY "ProfitSharing"."Ps_ID";
ALTER TABLE "ProfitSharing" ALTER COLUMN "Ps_ID" SET DEFAULT NEXTVAL('"ProfitSharing_Ps_ID_seq"'::regclass);

INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (1,0,0,'含自身，则为三级',true,true,1,0.0000,0,'二级分润',0);
INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (4,0,30,'',false,true,1,0.0000,40,'',1);
INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (9,0,20,'',false,true,7,0.0000,18,'',1);
INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (13,0,0,'含自身，则为四级',true,false,2,0.0000,0,'三级分润',0);
INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (14,0,0,'只有直接下线购买课程有提成',true,true,0,0.0000,0,'一级分润',0);
INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (15,0,50,'',false,true,1,0.0000,35,'',14);
INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (17,0,30,'',false,true,0,0.0000,35,'',13);
INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (18,0,30,'',false,true,2,0.0000,20,'',13);
INSERT INTO "ProfitSharing"("Ps_ID","Ps_CouponValue","Ps_Couponratio","Ps_Intro","Ps_IsTheme","Ps_IsUse","Ps_Level","Ps_MoneyValue","Ps_Moneyratio","Ps_Name","Ps_PID") VALUES (20,0,20,'',false,true,1,0.0000,5,'',13);


-- 创建表 Purview --
DROP TABLE IF EXISTS "Purview" CASCADE;
CREATE TABLE IF NOT EXISTS "Purview"
(
	"Pur_Id" integer NOT NULL DEFAULT 0,
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"EGrp_Id" integer NOT NULL DEFAULT 0,
	"MM_UID" character varying(50) COLLATE pg_catalog."default",
	"Olv_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Posi_Id" integer NOT NULL DEFAULT 0,
	"Pur_State" character varying(50) COLLATE pg_catalog."default",
	"Pur_Type" character varying(50) COLLATE pg_catalog."default",
	 CONSTRAINT key_purview PRIMARY KEY ("Pur_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Purview_Pur_Id_seq" START WITH 4758 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Purview_Pur_Id_seq" OWNED BY "Purview"."Pur_Id";
ALTER TABLE "Purview" ALTER COLUMN "Pur_Id" SET DEFAULT NEXTVAL('"Purview_Pur_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Purview_IX_Olv_ID" ON "Purview" USING btree ("Olv_ID" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaPurview_PK" ON "Purview" USING btree ("Pur_Id" ASC);
CREATE INDEX IF NOT EXISTS "Purview_aaaaaPurview_PK" ON "Purview" USING btree ("Pur_Id" ASC);
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4223,0,0,'a2d8c81ec24efe439b4c9b2d139e99fe',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4224,0,0,'f9b11e7920f6ab15ead04eeafb511830',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4225,0,0,'8546016f8e1c6e078b5dddd0eab7920d',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4226,0,0,'1639658295720',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4227,0,0,'1695313546693',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4228,0,0,'606b87e461d6b43e1ff789ad9b1b11c2',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4229,0,0,'1697428808320',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4230,0,0,'1697791615582',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4231,0,0,'1697791007226',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4232,0,0,'5f81b3a13ce40cdc0525d3346bcdc682',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4233,0,0,'1697790883366',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4234,0,0,'1697791356432',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4235,0,0,'1705402993842',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4236,0,0,'1705403019261',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4237,0,0,'b50ea4a3ed65be9d39651c1f1ecf014c',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4238,0,0,'1708482766944',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4239,0,0,'53774f25cbb2a6248bdc4b5783d1f842',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4240,0,0,'1697428791888',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4241,0,0,'1697428790833',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (3720,0,0,'606b87e461d6b43e1ff789ad9b1b11c2',10,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (3721,0,0,'f2b59e41fb0d29f16707ad11b590e686',10,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4242,0,0,'19c839b6968161696712b7e7b76c9772',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4243,0,0,'651397af8465c643284ff8e137fd8079',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4244,0,0,'1695313545347',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4245,0,0,'1695313569415',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4246,0,0,'1697789410970',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4247,0,0,'1697789613476',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4248,0,0,'7505573f225da91c421b31e8e950aa16',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4249,0,0,'fdffc2a7aa807909b9c259169c70794d',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4250,0,0,'e3346bd15202ce654c42f126d2153a41',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4251,0,0,'4be6e84aeacaec7514680b72499b7c19',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4252,0,0,'185d53f8d69610c63281766012d17a8d',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4253,0,0,'e99f9b903ccc0bdefdbca97abcc9f4b1',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4254,0,0,'df3455c4a980c841604b55dc6651a92f',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4255,0,0,'9bbdcbde47d569e6a9d5c59a8947a445',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4256,0,0,'5469dba2b4b8d54745500eea8c1ba089',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4257,0,0,'c68451aaa777687e559756c9f02f68d3',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4258,0,0,'8a539ecff79b6ede1b38b2a8380e86cd',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4259,0,0,'1697103541077',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4260,0,0,'fc60823be11ec1b67cbc8865085928ca',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4261,0,0,'5f8650559e67d7aee0865ab46abc57e5',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4262,0,0,'5f3a00f6661e44c530939cb7ad74845f',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4263,0,0,'1639834362028',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4264,0,0,'1697103633401',0,0,21,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4265,0,0,'a2d8c81ec24efe439b4c9b2d139e99fe',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4266,0,0,'f9b11e7920f6ab15ead04eeafb511830',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4267,0,0,'8546016f8e1c6e078b5dddd0eab7920d',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4268,0,0,'1639658295720',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4269,0,0,'1695313546693',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4270,0,0,'1775653763690',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4271,0,0,'1775653719848',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4272,0,0,'1775653721098',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4273,0,0,'1775653721791',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4274,0,0,'606b87e461d6b43e1ff789ad9b1b11c2',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4275,0,0,'f2b59e41fb0d29f16707ad11b590e686',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4276,0,0,'1757317508389',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4277,0,0,'1757319969934',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4278,0,0,'1757319970671',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4279,0,0,'1757318007165',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4280,0,0,'1759977594461',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4281,0,0,'1757318005955',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4282,0,0,'1759977495782',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4283,0,0,'1759977530546',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4284,0,0,'1761195522050',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4285,0,0,'1760936396164',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4286,0,0,'1760759436265',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4287,0,0,'1760759437081',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4288,0,0,'1761641814790',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4289,0,0,'1697428808320',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4290,0,0,'1697791615582',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4291,0,0,'1697791007226',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4292,0,0,'5f81b3a13ce40cdc0525d3346bcdc682',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4293,0,0,'1697790883366',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4570,0,0,'53774f25cbb2a6248bdc4b5783d1f842',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4571,0,0,'1697428791888',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4572,0,0,'1697428790833',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4573,0,0,'19c839b6968161696712b7e7b76c9772',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4574,0,0,'651397af8465c643284ff8e137fd8079',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4575,0,0,'1695313545347',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4576,0,0,'1695313569415',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4577,0,0,'1697789410970',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4578,0,0,'1697789613476',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4579,0,0,'7505573f225da91c421b31e8e950aa16',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4580,0,0,'fdffc2a7aa807909b9c259169c70794d',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4581,0,0,'e3346bd15202ce654c42f126d2153a41',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4582,0,0,'4be6e84aeacaec7514680b72499b7c19',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4583,0,0,'185d53f8d69610c63281766012d17a8d',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4584,0,0,'e99f9b903ccc0bdefdbca97abcc9f4b1',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4585,0,0,'df3455c4a980c841604b55dc6651a92f',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4586,0,0,'9bbdcbde47d569e6a9d5c59a8947a445',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4587,0,0,'5469dba2b4b8d54745500eea8c1ba089',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4588,0,0,'c68451aaa777687e559756c9f02f68d3',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4589,0,0,'8a539ecff79b6ede1b38b2a8380e86cd',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4590,0,0,'1697103541077',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4591,0,0,'fc60823be11ec1b67cbc8865085928ca',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4592,0,0,'5f8650559e67d7aee0865ab46abc57e5',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4593,0,0,'5f3a00f6661e44c530939cb7ad74845f',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4594,0,0,'1639834362028',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4595,0,0,'a93acf4d1572ef78fa2d748a69b58738',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4596,0,0,'3f9df262b89e46fa930b4369a5e239bd',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4597,0,0,'1697103633401',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4598,0,0,'6362b3b6a38c5c7b976fa64e40219e46',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4294,0,0,'1697791356432',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4295,0,0,'1705402993842',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4296,0,0,'1705403019261',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4297,0,0,'b50ea4a3ed65be9d39651c1f1ecf014c',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4298,0,0,'1708482766944',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4299,0,0,'53774f25cbb2a6248bdc4b5783d1f842',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4300,0,0,'1697428791888',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4301,0,0,'1697428790833',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4302,0,0,'19c839b6968161696712b7e7b76c9772',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4303,0,0,'651397af8465c643284ff8e137fd8079',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4304,0,0,'1695313545347',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4305,0,0,'1695313569415',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4306,0,0,'1697789410970',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4307,0,0,'1697789613476',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4308,0,0,'7505573f225da91c421b31e8e950aa16',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4309,0,0,'fdffc2a7aa807909b9c259169c70794d',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4310,0,0,'e3346bd15202ce654c42f126d2153a41',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4311,0,0,'4be6e84aeacaec7514680b72499b7c19',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4312,0,0,'185d53f8d69610c63281766012d17a8d',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4313,0,0,'e99f9b903ccc0bdefdbca97abcc9f4b1',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4314,0,0,'df3455c4a980c841604b55dc6651a92f',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4315,0,0,'9bbdcbde47d569e6a9d5c59a8947a445',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4316,0,0,'5469dba2b4b8d54745500eea8c1ba089',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4317,0,0,'c68451aaa777687e559756c9f02f68d3',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4318,0,0,'8a539ecff79b6ede1b38b2a8380e86cd',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4319,0,0,'1697103541077',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4320,0,0,'fc60823be11ec1b67cbc8865085928ca',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4321,0,0,'5f8650559e67d7aee0865ab46abc57e5',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4322,0,0,'5f3a00f6661e44c530939cb7ad74845f',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4323,0,0,'1639834362028',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4324,0,0,'a93acf4d1572ef78fa2d748a69b58738',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4325,0,0,'3f9df262b89e46fa930b4369a5e239bd',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4326,0,0,'1697103633401',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4327,0,0,'6362b3b6a38c5c7b976fa64e40219e46',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4328,0,0,'a19b1b08a06bac9d0adc044e0055a53b',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4329,0,0,'6a47cb4dcaff0fe97b45c0347139f438',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4330,0,0,'f4c77daf1be33a237f6e5ee64da40c63',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4331,0,0,'8b60275871e44251d0712030ec9a44e7',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4332,0,0,'8d34c9389a5dd4ec6ab6c3bf50060b10',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4333,0,0,'1701333322013',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4334,0,0,'1749396749753',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4335,0,0,'1756707171111',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4336,0,0,'1756706734272',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4337,0,0,'1756706904623',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4338,0,0,'26c139b82c6c9455864a56a4c8ba0f6f',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4339,0,0,'69475b3d3dfff2e4470402686bbe9393',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4340,0,0,'b918a2008b0d5adb9e852b6bb113cf9c',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4341,0,0,'99e3c10a6ff4c0af38d4ad6551662222',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4342,0,0,'0df6f2c3642c081462a35f1f1ada550a',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4343,0,0,'caedac420273252de2dadfd450a98382',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4344,0,0,'1642663352817',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4345,0,0,'1641613171019',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4346,0,0,'7c5f1c92ee9e6c364a46c755df860b26',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4347,0,0,'22475af5e44f46286660708fb4f2c4c9',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4348,0,0,'1641735504763',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4349,0,0,'501e00e137aebb030d30b8de30edec06',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4350,0,0,'1704957895680',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4351,0,0,'ca6c8e9988678ea4bc089a98d64dbe43',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4352,0,0,'02d9f63ce76365a7d986e0b0a0ea70e4',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4353,0,0,'b632ee17275095c13cfb8055129c59cd',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4354,0,0,'17ed5191fd4a3b9d3fc366a1cda5b4dc',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4355,0,0,'3ed08ea8c3a6dbbb0b14535e27357061',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4356,0,0,'3a108c8fbb70ddb57532149a214bc427',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4357,0,0,'1641640249725',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4358,0,0,'83f7721be4b7779ce3f097a59b81adb9',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4359,0,0,'82809d1a369ab3c44c330c909a532866',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4360,0,0,'6b83ad54dc5319393f4eaf23b6ae14c8',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4361,0,0,'cc6e884e86541560bddc33e539cfdbc7',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4362,0,0,'e32ff65ff0db40c9d569a80d95550c25',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4363,0,0,'1673081413592',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4364,0,0,'b486c9a4eca4cc594585bd6639e281fe',5,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4599,0,0,'a19b1b08a06bac9d0adc044e0055a53b',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4600,0,0,'6a47cb4dcaff0fe97b45c0347139f438',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4601,0,0,'f4c77daf1be33a237f6e5ee64da40c63',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4602,0,0,'8b60275871e44251d0712030ec9a44e7',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4603,0,0,'8d34c9389a5dd4ec6ab6c3bf50060b10',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4604,0,0,'1701333322013',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4605,0,0,'1749396749753',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4606,0,0,'1756707171111',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4607,0,0,'1756706734272',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4608,0,0,'1756706904623',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4609,0,0,'26c139b82c6c9455864a56a4c8ba0f6f',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4610,0,0,'69475b3d3dfff2e4470402686bbe9393',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4611,0,0,'b918a2008b0d5adb9e852b6bb113cf9c',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4612,0,0,'1793237260967',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4613,0,0,'0df6f2c3642c081462a35f1f1ada550a',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4614,0,0,'caedac420273252de2dadfd450a98382',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4615,0,0,'1642663352817',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4616,0,0,'1641613171019',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4617,0,0,'7c5f1c92ee9e6c364a46c755df860b26',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4618,0,0,'22475af5e44f46286660708fb4f2c4c9',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4619,0,0,'1641735504763',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4620,0,0,'501e00e137aebb030d30b8de30edec06',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4621,0,0,'1704957895680',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4622,0,0,'ca6c8e9988678ea4bc089a98d64dbe43',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4623,0,0,'02d9f63ce76365a7d986e0b0a0ea70e4',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4624,0,0,'b632ee17275095c13cfb8055129c59cd',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4625,0,0,'17ed5191fd4a3b9d3fc366a1cda5b4dc',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4626,0,0,'3ed08ea8c3a6dbbb0b14535e27357061',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4474,0,0,'a2d8c81ec24efe439b4c9b2d139e99fe',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4475,0,0,'f9b11e7920f6ab15ead04eeafb511830',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4476,0,0,'8546016f8e1c6e078b5dddd0eab7920d',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4477,0,0,'1639658295720',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4478,0,0,'1695313546693',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4479,0,0,'1775653763690',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4480,0,0,'1775653719848',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4481,0,0,'1775653721098',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4482,0,0,'1775653721791',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4483,0,0,'606b87e461d6b43e1ff789ad9b1b11c2',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4484,0,0,'f2b59e41fb0d29f16707ad11b590e686',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4485,0,0,'1757317508389',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4486,0,0,'1757319969934',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4487,0,0,'1757319970671',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4488,0,0,'1757318007165',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4489,0,0,'1759977594461',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4490,0,0,'1757318005955',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4491,0,0,'1759977495782',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4492,0,0,'1759977530546',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4493,0,0,'1761195522050',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4494,0,0,'1760936396164',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4495,0,0,'1760759436265',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4496,0,0,'1760759437081',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4497,0,0,'1761641814790',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4498,0,0,'1697428808320',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4499,0,0,'1697791615582',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4500,0,0,'1697791007226',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4501,0,0,'5f81b3a13ce40cdc0525d3346bcdc682',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4502,0,0,'1697790883366',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4503,0,0,'1697791356432',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4504,0,0,'1705402993842',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4505,0,0,'1705403019261',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4506,0,0,'b50ea4a3ed65be9d39651c1f1ecf014c',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4507,0,0,'1708482766944',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4508,0,0,'53774f25cbb2a6248bdc4b5783d1f842',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4509,0,0,'1697428791888',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4510,0,0,'1697428790833',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4511,0,0,'19c839b6968161696712b7e7b76c9772',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4512,0,0,'651397af8465c643284ff8e137fd8079',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4513,0,0,'1695313545347',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4514,0,0,'1695313569415',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4515,0,0,'1697789410970',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4516,0,0,'1697789613476',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4517,0,0,'7505573f225da91c421b31e8e950aa16',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4518,0,0,'fdffc2a7aa807909b9c259169c70794d',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4519,0,0,'e3346bd15202ce654c42f126d2153a41',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4520,0,0,'4be6e84aeacaec7514680b72499b7c19',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4521,0,0,'185d53f8d69610c63281766012d17a8d',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4522,0,0,'e99f9b903ccc0bdefdbca97abcc9f4b1',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4523,0,0,'df3455c4a980c841604b55dc6651a92f',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4524,0,0,'9bbdcbde47d569e6a9d5c59a8947a445',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4525,0,0,'5469dba2b4b8d54745500eea8c1ba089',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4526,0,0,'c68451aaa777687e559756c9f02f68d3',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4527,0,0,'8a539ecff79b6ede1b38b2a8380e86cd',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4528,0,0,'1697103541077',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4529,0,0,'fc60823be11ec1b67cbc8865085928ca',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4530,0,0,'5f8650559e67d7aee0865ab46abc57e5',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4531,0,0,'5f3a00f6661e44c530939cb7ad74845f',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4532,0,0,'1639834362028',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4533,0,0,'a93acf4d1572ef78fa2d748a69b58738',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4534,0,0,'3f9df262b89e46fa930b4369a5e239bd',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4535,0,0,'1697103633401',0,0,22,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4627,0,0,'3a108c8fbb70ddb57532149a214bc427',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4628,0,0,'1641640249725',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4629,0,0,'83f7721be4b7779ce3f097a59b81adb9',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4630,0,0,'82809d1a369ab3c44c330c909a532866',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4631,0,0,'6b83ad54dc5319393f4eaf23b6ae14c8',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4632,0,0,'cc6e884e86541560bddc33e539cfdbc7',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4633,0,0,'e32ff65ff0db40c9d569a80d95550c25',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4634,0,0,'1673081413592',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4635,0,0,'b486c9a4eca4cc594585bd6639e281fe',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4536,0,0,'a2d8c81ec24efe439b4c9b2d139e99fe',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4537,0,0,'f9b11e7920f6ab15ead04eeafb511830',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4538,0,0,'8546016f8e1c6e078b5dddd0eab7920d',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4539,0,0,'1639658295720',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4540,0,0,'1695313546693',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4541,0,0,'1775653763690',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4542,0,0,'1775653719848',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4543,0,0,'1775653721098',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4544,0,0,'1775653721791',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4545,0,0,'606b87e461d6b43e1ff789ad9b1b11c2',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4546,0,0,'f2b59e41fb0d29f16707ad11b590e686',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4547,0,0,'1757317508389',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4548,0,0,'1757319969934',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4549,0,0,'1757319970671',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4550,0,0,'1757318007165',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4551,0,0,'1759977594461',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4552,0,0,'1757318005955',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4553,0,0,'1759977495782',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4554,0,0,'1759977530546',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4555,0,0,'1761195522050',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4556,0,0,'1760936396164',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4557,0,0,'1760759436265',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4558,0,0,'1760759437081',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4559,0,0,'1761641814790',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4560,0,0,'1697428808320',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4561,0,0,'1697791615582',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4562,0,0,'1697791007226',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4563,0,0,'5f81b3a13ce40cdc0525d3346bcdc682',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4564,0,0,'1697790883366',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4565,0,0,'1697791356432',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4566,0,0,'1705402993842',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4567,0,0,'1705403019261',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4568,0,0,'b50ea4a3ed65be9d39651c1f1ecf014c',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4569,0,0,'1708482766944',1,0,0,'','orglevel');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4698,0,0,'a2d8c81ec24efe439b4c9b2d139e99fe',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4699,0,0,'f9b11e7920f6ab15ead04eeafb511830',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4700,0,0,'8546016f8e1c6e078b5dddd0eab7920d',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4701,0,0,'1639658295720',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4702,0,0,'1695313546693',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4703,0,0,'1775653763690',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4704,0,0,'1775653719848',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4705,0,0,'1775653721098',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4706,0,0,'1775653721791',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4707,0,0,'606b87e461d6b43e1ff789ad9b1b11c2',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4708,0,0,'f2b59e41fb0d29f16707ad11b590e686',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4709,0,0,'1757317508389',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4710,0,0,'1757319969934',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4711,0,0,'1757319970671',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4712,0,0,'1757318007165',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4713,0,0,'1759977594461',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4714,0,0,'1757318005955',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4715,0,0,'1759977495782',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4716,0,0,'1759977530546',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4717,0,0,'1761195522050',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4718,0,0,'1760936396164',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4719,0,0,'1760759436265',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4720,0,0,'1760759437081',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4721,0,0,'1761641814790',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4722,0,0,'1697428808320',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4723,0,0,'1697791615582',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4724,0,0,'1697791007226',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4725,0,0,'5f81b3a13ce40cdc0525d3346bcdc682',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4726,0,0,'1697790883366',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4727,0,0,'1697791356432',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4728,0,0,'1705402993842',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4729,0,0,'1705403019261',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4730,0,0,'b50ea4a3ed65be9d39651c1f1ecf014c',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4731,0,0,'1708482766944',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4732,0,0,'53774f25cbb2a6248bdc4b5783d1f842',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4733,0,0,'1697428791888',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4734,0,0,'1697428790833',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4735,0,0,'19c839b6968161696712b7e7b76c9772',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4736,0,0,'651397af8465c643284ff8e137fd8079',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4737,0,0,'1695313545347',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4738,0,0,'1695313569415',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4739,0,0,'1697789410970',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4740,0,0,'1697789613476',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4741,0,0,'7505573f225da91c421b31e8e950aa16',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4742,0,0,'fdffc2a7aa807909b9c259169c70794d',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4743,0,0,'e3346bd15202ce654c42f126d2153a41',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4744,0,0,'4be6e84aeacaec7514680b72499b7c19',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4745,0,0,'185d53f8d69610c63281766012d17a8d',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4746,0,0,'e99f9b903ccc0bdefdbca97abcc9f4b1',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4747,0,0,'df3455c4a980c841604b55dc6651a92f',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4748,0,0,'9bbdcbde47d569e6a9d5c59a8947a445',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4749,0,0,'5469dba2b4b8d54745500eea8c1ba089',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4750,0,0,'c68451aaa777687e559756c9f02f68d3',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4751,0,0,'8a539ecff79b6ede1b38b2a8380e86cd',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4752,0,0,'1697103541077',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4753,0,0,'fc60823be11ec1b67cbc8865085928ca',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4754,0,0,'5f8650559e67d7aee0865ab46abc57e5',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4755,0,0,'5f3a00f6661e44c530939cb7ad74845f',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4756,0,0,'1639834362028',0,0,19,'','posi');
INSERT INTO "Purview"("Pur_Id","Dep_Id","EGrp_Id","MM_UID","Olv_ID","Org_ID","Posi_Id","Pur_State","Pur_Type") VALUES (4757,0,0,'1697103633401',0,0,19,'','posi');


-- 创建表 QuesAnswer --
DROP TABLE IF EXISTS "QuesAnswer" CASCADE;
CREATE TABLE IF NOT EXISTS "QuesAnswer"
(
	"Ans_Context" text,
	"Ans_ID" bigint NOT NULL DEFAULT 0,
	"Ans_IsCorrect" boolean NOT NULL DEFAULT false,
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	"Qus_UID" character varying(255) COLLATE pg_catalog."default"
);
CREATE SEQUENCE IF NOT EXISTS "QuesAnswer_Ans_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "QuesAnswer_Ans_ID_seq" OWNED BY "QuesAnswer"."Ans_ID";
ALTER TABLE "QuesAnswer" ALTER COLUMN "Ans_ID" SET DEFAULT NEXTVAL('"QuesAnswer_Ans_ID_seq"'::regclass);



-- 创建表 QuesCollect --
DROP TABLE IF EXISTS "QuesCollect" CASCADE;
CREATE TABLE IF NOT EXISTS "QuesCollect"
(
	"Qcl_ID" bigint NOT NULL DEFAULT 0,
	"Acc_ID" bigint NOT NULL DEFAULT 0,
	"Qcl_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_quescollect PRIMARY KEY ("Qcl_ID")
);
CREATE INDEX IF NOT EXISTS "QuesCollect_IX_AccID" ON "QuesCollect" USING btree ("Acc_ID" ASC);
CREATE INDEX IF NOT EXISTS "QuesCollect_IX_CrtTime" ON "QuesCollect" USING btree ("Qcl_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "QuesCollect_IX_QuesID" ON "QuesCollect" USING btree ("Qus_ID" ASC);


-- 创建表 QuesKnowledge --
DROP TABLE IF EXISTS "QuesKnowledge" CASCADE;
CREATE TABLE IF NOT EXISTS "QuesKnowledge"
(
	"Qk_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Qk_Count" integer NOT NULL DEFAULT 0,
	"Qk_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qk_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qk_Details" text,
	"Qk_Intro" text,
	"Qk_IsDeleted" boolean NOT NULL DEFAULT false,
	"Qk_IsUse" boolean NOT NULL DEFAULT false,
	"Qk_Name" character varying(1000) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Qk_Order" integer NOT NULL DEFAULT 0,
	"Qk_PID" bigint NOT NULL DEFAULT 0,
	"Qk_UpdateTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qk_Weight" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_quesknowledge PRIMARY KEY ("Qk_ID")
);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_OrgID" ON "QuesKnowledge" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_Org_ID" ON "QuesKnowledge" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_Qk_Count" ON "QuesKnowledge" USING btree ("Qk_Count" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_DeleteTime" ON "QuesKnowledge" USING btree ("Qk_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_Qk_IsDeleted" ON "QuesKnowledge" USING btree ("Qk_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_IsUse" ON "QuesKnowledge" USING btree ("Qk_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_Name" ON "QuesKnowledge" USING btree ("Qk_Name" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_Order" ON "QuesKnowledge" USING btree ("Qk_Order" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_PID" ON "QuesKnowledge" USING btree ("Qk_PID" ASC);
CREATE INDEX IF NOT EXISTS "QuesKnowledge_IX_PID_Order" ON "QuesKnowledge" USING btree ("Qk_PID" ASC,"Qk_Order" ASC);


-- 创建表 QuesPart --
DROP TABLE IF EXISTS "QuesPart" CASCADE;
CREATE TABLE IF NOT EXISTS "QuesPart"
(
	"Qp_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"QP_Count" integer NOT NULL DEFAULT 0,
	"Qp_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qp_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qp_Intro" text,
	"Qp_IsDeleted" boolean NOT NULL DEFAULT false,
	"Qp_IsUse" boolean NOT NULL DEFAULT false,
	"Qp_Name" character varying(1000) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Qp_Order" integer NOT NULL DEFAULT 0,
	"Qp_PID" bigint NOT NULL DEFAULT 0,
	"Qp_UpdateTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	 CONSTRAINT key_quespart PRIMARY KEY ("Qp_ID")
);
CREATE INDEX IF NOT EXISTS "QuesPart_IX_Org_ID" ON "QuesPart" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "QuesPart_IX_DeleteTime" ON "QuesPart" USING btree ("Qp_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "QuesPart_IX_Qp_IsDeleted" ON "QuesPart" USING btree ("Qp_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "QuesPart_IX_Qp_IsUse" ON "QuesPart" USING btree ("Qp_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "QuesPart_IX_Qp_Name" ON "QuesPart" USING btree ("Qp_Name" ASC);
CREATE INDEX IF NOT EXISTS "QuesPart_IX_Qp_Order" ON "QuesPart" USING btree ("Qp_Order" ASC);
CREATE INDEX IF NOT EXISTS "QuesPart_IX_Qp_PID" ON "QuesPart" USING btree ("Qp_PID" ASC);


-- 创建表 QuesTags --
DROP TABLE IF EXISTS "QuesTags" CASCADE;
CREATE TABLE IF NOT EXISTS "QuesTags"
(
	"Qtag_ID" bigint NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Qtag_Count" integer NOT NULL DEFAULT 0,
	"Qtag_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qtag_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qtag_IsDeleted" boolean NOT NULL DEFAULT false,
	"Qtag_Name" character varying(255) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Qtag_Order" integer NOT NULL DEFAULT 0,
	"Qtag_PID" bigint NOT NULL DEFAULT 0,
	"Qtag_UpdateTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qtag_Weight" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_questags PRIMARY KEY ("Qtag_ID")
);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_CouID" ON "QuesTags" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_OrgID" ON "QuesTags" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_Count" ON "QuesTags" USING btree ("Qtag_Count" ASC);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_DeleteTime" ON "QuesTags" USING btree ("Qtag_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_IsDeleted" ON "QuesTags" USING btree ("Qtag_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_Name" ON "QuesTags" USING btree ("Qtag_Name" ASC);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_Order" ON "QuesTags" USING btree ("Qtag_Order" ASC);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_PID" ON "QuesTags" USING btree ("Qtag_PID" ASC);
CREATE INDEX IF NOT EXISTS "QuesTags_IX_Weight" ON "QuesTags" USING btree ("Qtag_Weight" ASC);


-- 创建表 QuesTypes --
DROP TABLE IF EXISTS "QuesTypes" CASCADE;
CREATE TABLE IF NOT EXISTS "QuesTypes"
(
	"Qt_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Qt_Count" integer NOT NULL DEFAULT 0,
	"Qt_Intro" text,
	"Qt_IsUse" boolean NOT NULL DEFAULT false,
	"Qt_Name" character varying(300) COLLATE pg_catalog."default",
	"Qt_Order" integer NOT NULL DEFAULT 0,
	"Qt_Type" integer NOT NULL DEFAULT 0,
	"Qt_TypeName" character varying(100) COLLATE pg_catalog."default",
	 CONSTRAINT key_questypes PRIMARY KEY ("Qt_ID")
);
CREATE SEQUENCE IF NOT EXISTS "QuesTypes_Qt_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "QuesTypes_Qt_ID_seq" OWNED BY "QuesTypes"."Qt_ID";
ALTER TABLE "QuesTypes" ALTER COLUMN "Qt_ID" SET DEFAULT NEXTVAL('"QuesTypes_Qt_ID_seq"'::regclass);



-- 创建表 Questions --
DROP TABLE IF EXISTS "Questions" CASCADE;
CREATE TABLE IF NOT EXISTS "Questions"
(
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Kn_Uid" character varying(255) COLLATE pg_catalog."default",
	"Ol_ID" bigint NOT NULL DEFAULT 0,
	"Ol_Name" character varying(500) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Qt_ID" integer NOT NULL DEFAULT 0,
	"Qus_Answer" text,
	"Qus_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qus_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qus_Diff" integer NOT NULL DEFAULT 0,
	"Qus_ErrorInfo" character varying(255) COLLATE pg_catalog."default",
	"Qus_Errornum" integer NOT NULL DEFAULT 0,
	"Qus_Explain" text,
	"Qus_IsCorrect" boolean NOT NULL DEFAULT false,
	"Qus_IsDeleted" boolean NOT NULL DEFAULT false,
	"Qus_IsError" boolean NOT NULL DEFAULT false,
	"Qus_IsTitle" boolean NOT NULL DEFAULT false,
	"Qus_IsUse" boolean NOT NULL DEFAULT false,
	"Qus_IsWrong" boolean NOT NULL DEFAULT false,
	"Qus_Items" text,
	"Qus_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Qus_Number" real NOT NULL DEFAULT 0,
	"Qus_Order" integer NOT NULL DEFAULT 0,
	"Qus_Purpose" integer NOT NULL DEFAULT 0,
	"Qus_Title" text,
	"Qus_Type" integer NOT NULL DEFAULT 0,
	"Qus_UID" character varying(255) COLLATE pg_catalog."default",
	"Qus_WrongInfo" text,
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Sbj_Name" character varying(500) COLLATE pg_catalog."default",
	 CONSTRAINT key_questions PRIMARY KEY ("Qus_ID")
);
CREATE INDEX IF NOT EXISTS "Questions_IX_Cou_ID" ON "Questions" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Ol_ID" ON "Questions" USING btree ("Ol_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Org_ID" ON "Questions" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_DeleteTime" ON "Questions" USING btree ("Qus_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Qus_Diff" ON "Questions" USING btree ("Qus_Diff" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_IsDeleted" ON "Questions" USING btree ("Qus_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Qus_IsError" ON "Questions" USING btree ("Qus_IsError" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Qus_IsUse" ON "Questions" USING btree ("Qus_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Qus_IsWrong" ON "Questions" USING btree ("Qus_IsWrong" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Purpose" ON "Questions" USING btree ("Qus_Purpose" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Qus_Type" ON "Questions" USING btree ("Qus_Type" ASC);
CREATE INDEX IF NOT EXISTS "Questions_IX_Sbj_ID" ON "Questions" USING btree ("Sbj_ID" ASC);


-- 创建表 Questions_QKnl --
DROP TABLE IF EXISTS "Questions_QKnl" CASCADE;
CREATE TABLE IF NOT EXISTS "Questions_QKnl"
(
	"Qqk_ID" bigint NOT NULL DEFAULT 0,
	"Qk_ID" bigint NOT NULL DEFAULT 0,
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_questions_qknl PRIMARY KEY ("Qqk_ID")
);
CREATE INDEX IF NOT EXISTS "Questions_QKnl_Qk_ID" ON "Questions_QKnl" USING btree ("Qk_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QKnl_IX_QkID_QuesID" ON "Questions_QKnl" USING btree ("Qk_ID" ASC,"Qus_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QKnl_IX_ID" ON "Questions_QKnl" USING btree ("Qqk_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QKnl_IX_QuesID" ON "Questions_QKnl" USING btree ("Qus_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QKnl_IX_QuesID_QkID" ON "Questions_QKnl" USING btree ("Qus_ID" ASC,"Qk_ID" ASC);


-- 创建表 Questions_QPart --
DROP TABLE IF EXISTS "Questions_QPart" CASCADE;
CREATE TABLE IF NOT EXISTS "Questions_QPart"
(
	"Qqp_ID" bigint NOT NULL DEFAULT 0,
	"Qp_ID" bigint NOT NULL DEFAULT 0,
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_questions_qpart PRIMARY KEY ("Qqp_ID")
);
CREATE INDEX IF NOT EXISTS "Questions_QPart_IX_Qp_ID" ON "Questions_QPart" USING btree ("Qp_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QPart_IX_Qus_ID" ON "Questions_QPart" USING btree ("Qus_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QPart_IX_QuesQp" ON "Questions_QPart" USING btree ("Qus_ID" ASC,"Qp_ID" ASC);


-- 创建表 Questions_QTags --
DROP TABLE IF EXISTS "Questions_QTags" CASCADE;
CREATE TABLE IF NOT EXISTS "Questions_QTags"
(
	"Qqt_ID" bigint NOT NULL DEFAULT 0,
	"Qtag_ID" bigint NOT NULL DEFAULT 0,
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_questions_qtags PRIMARY KEY ("Qqt_ID")
);
CREATE INDEX IF NOT EXISTS "Questions_QTags_IX_TagID" ON "Questions_QTags" USING btree ("Qtag_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QTags_IX_TagID_QuesID" ON "Questions_QTags" USING btree ("Qtag_ID" ASC,"Qus_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QTags_IX_QuesID" ON "Questions_QTags" USING btree ("Qus_ID" ASC);
CREATE INDEX IF NOT EXISTS "Questions_QTags_IX_QuesID_TagID" ON "Questions_QTags" USING btree ("Qus_ID" ASC,"Qtag_ID" ASC);


-- 创建表 RechargeCode --
DROP TABLE IF EXISTS "RechargeCode" CASCADE;
CREATE TABLE IF NOT EXISTS "RechargeCode"
(
	"Rc_ID" integer NOT NULL DEFAULT 0,
	"Ac_AccName" character varying(50) COLLATE pg_catalog."default",
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Rc_Code" character varying(100) COLLATE pg_catalog."default",
	"Rc_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Rc_IsEnable" boolean,
	"Rc_IsUsed" boolean NOT NULL DEFAULT false,
	"Rc_LimitEnd" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Rc_LimitStart" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Rc_Price" integer NOT NULL DEFAULT 0,
	"Rc_Pw" character varying(20) COLLATE pg_catalog."default",
	"Rc_QrcodeBase64" text,
	"Rc_Type" integer NOT NULL DEFAULT 0,
	"Rc_UsedTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Rs_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_rechargecode PRIMARY KEY ("Rc_ID")
);
CREATE SEQUENCE IF NOT EXISTS "RechargeCode_Rc_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "RechargeCode_Rc_ID_seq" OWNED BY "RechargeCode"."Rc_ID";
ALTER TABLE "RechargeCode" ALTER COLUMN "Rc_ID" SET DEFAULT NEXTVAL('"RechargeCode_Rc_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Ac_AccName" ON "RechargeCode" USING btree ("Ac_AccName" ASC);
CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Org_ID" ON "RechargeCode" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Rc_Code" ON "RechargeCode" USING btree ("Rc_Code" ASC);
CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Rc_CrtTime" ON "RechargeCode" USING btree ("Rc_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Rc_IsEnable" ON "RechargeCode" USING btree ("Rc_IsEnable" ASC);
CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Rc_IsUsed" ON "RechargeCode" USING btree ("Rc_IsUsed" ASC);
CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Rc_Pw" ON "RechargeCode" USING btree ("Rc_Pw" ASC);
CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Rc_UsedTime" ON "RechargeCode" USING btree ("Rc_UsedTime" ASC);
CREATE INDEX IF NOT EXISTS "RechargeCode_IX_Rs_ID" ON "RechargeCode" USING btree ("Rs_ID" ASC);


-- 创建表 RechargeSet --
DROP TABLE IF EXISTS "RechargeSet" CASCADE;
CREATE TABLE IF NOT EXISTS "RechargeSet"
(
	"Rs_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Rs_CodeLength" integer NOT NULL DEFAULT 0,
	"Rs_Count" integer NOT NULL DEFAULT 0,
	"Rs_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Rs_Intro" character varying(1000) COLLATE pg_catalog."default",
	"Rs_IsEnable" boolean NOT NULL DEFAULT false,
	"Rs_LimitEnd" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Rs_LimitStart" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Rs_Price" integer NOT NULL DEFAULT 0,
	"Rs_Pw" character varying(100) COLLATE pg_catalog."default",
	"Rs_PwLength" integer NOT NULL DEFAULT 0,
	"Rs_Theme" character varying(200) COLLATE pg_catalog."default",
	"Rs_UsedCount" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_rechargeset PRIMARY KEY ("Rs_ID")
);
CREATE SEQUENCE IF NOT EXISTS "RechargeSet_Rs_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "RechargeSet_Rs_ID_seq" OWNED BY "RechargeSet"."Rs_ID";
ALTER TABLE "RechargeSet" ALTER COLUMN "Rs_ID" SET DEFAULT NEXTVAL('"RechargeSet_Rs_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "RechargeSet_IX_Org_ID" ON "RechargeSet" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "RechargeSet_IX_Rs_Count" ON "RechargeSet" USING btree ("Rs_Count" ASC);
CREATE INDEX IF NOT EXISTS "RechargeSet_IX_Rs_CrtTime" ON "RechargeSet" USING btree ("Rs_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "RechargeSet_IX_Rs_Intro" ON "RechargeSet" USING btree ("Rs_Intro" ASC);
CREATE INDEX IF NOT EXISTS "RechargeSet_IX_Rs_IsEnable" ON "RechargeSet" USING btree ("Rs_IsEnable" ASC);
CREATE INDEX IF NOT EXISTS "RechargeSet_IX_Rs_Price" ON "RechargeSet" USING btree ("Rs_Price" ASC);
CREATE INDEX IF NOT EXISTS "RechargeSet_IX_Rs_Theme" ON "RechargeSet" USING btree ("Rs_Theme" ASC);
CREATE INDEX IF NOT EXISTS "RechargeSet_IX_Rs_UsedCount" ON "RechargeSet" USING btree ("Rs_UsedCount" ASC);


-- 创建表 ShowPicture --
DROP TABLE IF EXISTS "ShowPicture" CASCADE;
CREATE TABLE IF NOT EXISTS "ShowPicture"
(
	"Shp_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Shp_BgColor" character varying(50) COLLATE pg_catalog."default",
	"Shp_File" character varying(100) COLLATE pg_catalog."default",
	"Shp_Intro" text,
	"Shp_IsShow" boolean NOT NULL DEFAULT false,
	"Shp_Order" integer NOT NULL DEFAULT 0,
	"Shp_Site" character varying(50) COLLATE pg_catalog."default",
	"Shp_Target" character varying(100) COLLATE pg_catalog."default",
	"Shp_Url" character varying(500) COLLATE pg_catalog."default",
	 CONSTRAINT key_showpicture PRIMARY KEY ("Shp_ID")
);
CREATE SEQUENCE IF NOT EXISTS "ShowPicture_Shp_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "ShowPicture_Shp_ID_seq" OWNED BY "ShowPicture"."Shp_ID";
ALTER TABLE "ShowPicture" ALTER COLUMN "Shp_ID" SET DEFAULT NEXTVAL('"ShowPicture_Shp_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "ShowPicture_IX_Org_ID" ON "ShowPicture" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "ShowPicture_IX_Shp_IsShow" ON "ShowPicture" USING btree ("Shp_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "ShowPicture_IX_Shp_Tax" ON "ShowPicture" USING btree ("Shp_Order" ASC);
CREATE INDEX IF NOT EXISTS "ShowPicture_IX_Shp_Site" ON "ShowPicture" USING btree ("Shp_Site" ASC);


-- 创建表 SingleSignOn --
DROP TABLE IF EXISTS "SingleSignOn" CASCADE;
CREATE TABLE IF NOT EXISTS "SingleSignOn"
(
	"SSO_ID" integer NOT NULL DEFAULT 0,
	"SSO_APPID" character varying(500) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"SSO_Config" text,
	"SSO_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"SSO_Direction" character varying(50) COLLATE pg_catalog."default",
	"SSO_Domain" character varying(500) COLLATE pg_catalog."default",
	"SSO_Email" character varying(50) COLLATE pg_catalog."default",
	"SSO_Info" character varying(500) COLLATE pg_catalog."default",
	"SSO_IsAdd" boolean NOT NULL DEFAULT false,
	"SSO_IsAddSort" boolean NOT NULL DEFAULT false,
	"SSO_IsUse" boolean NOT NULL DEFAULT false,
	"SSO_Name" character varying(100) COLLATE pg_catalog."default",
	"SSO_Phone" character varying(50) COLLATE pg_catalog."default",
	"SSO_Power" character varying(50) COLLATE pg_catalog."default",
	 CONSTRAINT key_singlesignon PRIMARY KEY ("SSO_ID")
);
CREATE SEQUENCE IF NOT EXISTS "SingleSignOn_SSO_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "SingleSignOn_SSO_ID_seq" OWNED BY "SingleSignOn"."SSO_ID";
ALTER TABLE "SingleSignOn" ALTER COLUMN "SSO_ID" SET DEFAULT NEXTVAL('"SingleSignOn_SSO_ID_seq"'::regclass);



-- 创建表 SmsFault --
DROP TABLE IF EXISTS "SmsFault" CASCADE;
CREATE TABLE IF NOT EXISTS "SmsFault"
(
	"Smf_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Smf_Company" character varying(255) COLLATE pg_catalog."default",
	"Smf_Context" character varying(255) COLLATE pg_catalog."default",
	"Smf_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Smf_MobileTel" character varying(255) COLLATE pg_catalog."default",
	"Smf_SendName" character varying(255) COLLATE pg_catalog."default",
	"Smf_SendTime" TIMESTAMP WITH TIME ZONE,
	 CONSTRAINT key_smsfault PRIMARY KEY ("Smf_Id")
);
CREATE SEQUENCE IF NOT EXISTS "SmsFault_Smf_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "SmsFault_Smf_Id_seq" OWNED BY "SmsFault"."Smf_Id";
ALTER TABLE "SmsFault" ALTER COLUMN "Smf_Id" SET DEFAULT NEXTVAL('"SmsFault_Smf_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaSmsFault_PK" ON "SmsFault" USING btree ("Smf_Id" ASC);
CREATE INDEX IF NOT EXISTS "SmsFault_aaaaaSmsFault_PK" ON "SmsFault" USING btree ("Smf_Id" ASC);


-- 创建表 SmsMessage --
DROP TABLE IF EXISTS "SmsMessage" CASCADE;
CREATE TABLE IF NOT EXISTS "SmsMessage"
(
	"SMS_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sms_Context" character varying(255) COLLATE pg_catalog."default",
	"Sms_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Sms_MailBox" integer,
	"Sms_SendId" integer,
	"Sms_SendName" character varying(255) COLLATE pg_catalog."default",
	"Sms_SendTime" TIMESTAMP WITH TIME ZONE,
	"Sms_State" integer,
	"Sms_Type" integer,
	 CONSTRAINT key_smsmessage PRIMARY KEY ("SMS_Id")
);
CREATE SEQUENCE IF NOT EXISTS "SmsMessage_SMS_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "SmsMessage_SMS_Id_seq" OWNED BY "SmsMessage"."SMS_Id";
ALTER TABLE "SmsMessage" ALTER COLUMN "SMS_Id" SET DEFAULT NEXTVAL('"SmsMessage_SMS_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaSmsMessage_PK" ON "SmsMessage" USING btree ("SMS_Id" ASC);
CREATE INDEX IF NOT EXISTS "SmsMessage_aaaaaSmsMessage_PK" ON "SmsMessage" USING btree ("SMS_Id" ASC);


-- 创建表 Special --
DROP TABLE IF EXISTS "Special" CASCADE;
CREATE TABLE IF NOT EXISTS "Special"
(
	"Sp_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"OtherData" text,
	"Sp_Banner" character varying(255) COLLATE pg_catalog."default",
	"Sp_Descr" character varying(255) COLLATE pg_catalog."default",
	"Sp_Details" text,
	"Sp_Intro" text,
	"Sp_IsOut" boolean NOT NULL DEFAULT false,
	"Sp_IsShow" boolean NOT NULL DEFAULT false,
	"Sp_IsUse" boolean NOT NULL DEFAULT false,
	"Sp_Keywords" character varying(255) COLLATE pg_catalog."default",
	"Sp_Label" character varying(255) COLLATE pg_catalog."default",
	"Sp_Logo" character varying(255) COLLATE pg_catalog."default",
	"Sp_Name" character varying(255) COLLATE pg_catalog."default",
	"Sp_Order" integer,
	"Sp_OutUrl" character varying(255) COLLATE pg_catalog."default",
	"Sp_PatId" integer,
	"Sp_PushTime" TIMESTAMP WITH TIME ZONE,
	"Sp_QrCode" character varying(255) COLLATE pg_catalog."default",
	"Sp_Tootip" character varying(255) COLLATE pg_catalog."default",
	"Sp_Uid" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_special PRIMARY KEY ("Sp_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Special_Sp_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Special_Sp_Id_seq" OWNED BY "Special"."Sp_Id";
ALTER TABLE "Special" ALTER COLUMN "Sp_Id" SET DEFAULT NEXTVAL('"Special_Sp_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaSpecial_PK" ON "Special" USING btree ("Sp_Id" ASC);
CREATE INDEX IF NOT EXISTS "Special_aaaaaSpecial_PK" ON "Special" USING btree ("Sp_Id" ASC);


-- 创建表 Special_Article --
DROP TABLE IF EXISTS "Special_Article" CASCADE;
CREATE TABLE IF NOT EXISTS "Special_Article"
(
	"Spa_Id" integer NOT NULL DEFAULT 0,
	"Art_Id" bigint NOT NULL DEFAULT 0,
	"Org_Id" integer,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sp_Id" integer,
	 CONSTRAINT key_special_article PRIMARY KEY ("Spa_Id")
);
CREATE SEQUENCE IF NOT EXISTS "Special_Article_Spa_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Special_Article_Spa_Id_seq" OWNED BY "Special_Article"."Spa_Id";
ALTER TABLE "Special_Article" ALTER COLUMN "Spa_Id" SET DEFAULT NEXTVAL('"Special_Article_Spa_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaSpecial_Article_PK" ON "Special_Article" USING btree ("Spa_Id" ASC);
CREATE INDEX IF NOT EXISTS "Special_Article_aaaaaSpecial_Article_PK" ON "Special_Article" USING btree ("Spa_Id" ASC);


-- 创建表 StudentSort --
DROP TABLE IF EXISTS "StudentSort" CASCADE;
CREATE TABLE IF NOT EXISTS "StudentSort"
(
	"Sts_ID" bigint NOT NULL DEFAULT 0,
	"Dep_CnName" character varying(100) COLLATE pg_catalog."default",
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sts_Count" integer NOT NULL DEFAULT 0,
	"Sts_Intro" text,
	"Sts_IsDefault" boolean NOT NULL DEFAULT false,
	"Sts_IsUse" boolean NOT NULL DEFAULT false,
	"Sts_Name" character varying(255) COLLATE pg_catalog."default",
	"Sts_Order" integer NOT NULL DEFAULT 0,
	"Sts_SwitchPlay" boolean NOT NULL DEFAULT false,
	 CONSTRAINT key_studentsort PRIMARY KEY ("Sts_ID")
);
CREATE INDEX IF NOT EXISTS "StudentSort_IX_Org_ID" ON "StudentSort" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "StudentSort_IX_Count" ON "StudentSort" USING btree ("Sts_Count" ASC);
CREATE INDEX IF NOT EXISTS "StudentSort_IX_Sts_IsUse" ON "StudentSort" USING btree ("Sts_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "StudentSort_IX_Sts_Name" ON "StudentSort" USING btree ("Sts_Name" ASC);
CREATE INDEX IF NOT EXISTS "StudentSort_IX_Sts_Tax" ON "StudentSort" USING btree ("Sts_Order" ASC);
INSERT INTO "StudentSort"("Sts_ID","Dep_CnName","Dep_Id","Org_ID","Org_Name","Sts_Count","Sts_Intro","Sts_IsDefault","Sts_IsUse","Sts_Name","Sts_Order","Sts_SwitchPlay") VALUES (15012714616000001,'',0,4,'郑州微厦计算机科技有限公司',2,'',true,true,'默认组d',1,false);


-- 创建表 StudentSort_Course --
DROP TABLE IF EXISTS "StudentSort_Course" CASCADE;
CREATE TABLE IF NOT EXISTS "StudentSort_Course"
(
	"Ssc_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Ssc_EndTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Ssc_IsEnable" boolean NOT NULL DEFAULT false,
	"Ssc_StartTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Sts_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_studentsort_course PRIMARY KEY ("Ssc_ID")
);
CREATE SEQUENCE IF NOT EXISTS "StudentSort_Course_Ssc_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "StudentSort_Course_Ssc_ID_seq" OWNED BY "StudentSort_Course"."Ssc_ID";
ALTER TABLE "StudentSort_Course" ALTER COLUMN "Ssc_ID" SET DEFAULT NEXTVAL('"StudentSort_Course_Ssc_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "StudentSort_Course_IX_Cou_ID" ON "StudentSort_Course" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "StudentSort_Course_IX_Ssc_IsEnable" ON "StudentSort_Course" USING btree ("Ssc_IsEnable" ASC);
CREATE INDEX IF NOT EXISTS "StudentSort_Course_IX_Sts_ID" ON "StudentSort_Course" USING btree ("Sts_ID" ASC);


-- 创建表 Student_Collect --
DROP TABLE IF EXISTS "Student_Collect" CASCADE;
CREATE TABLE IF NOT EXISTS "Student_Collect"
(
	"Stc_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Qus_Diff" integer NOT NULL DEFAULT 0,
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	"Qus_Title" text,
	"Qus_Type" integer NOT NULL DEFAULT 0,
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Stc_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Stc_Level" integer NOT NULL DEFAULT 0,
	"Stc_Strange" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_student_collect PRIMARY KEY ("Stc_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Student_Collect_Stc_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Student_Collect_Stc_ID_seq" OWNED BY "Student_Collect"."Stc_ID";
ALTER TABLE "Student_Collect" ALTER COLUMN "Stc_ID" SET DEFAULT NEXTVAL('"Student_Collect_Stc_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Student_Collect_IX_Ac_ID" ON "Student_Collect" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Collect_IX_Cou_ID" ON "Student_Collect" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Collect_IX_Qus_ID" ON "Student_Collect" USING btree ("Qus_ID" ASC);


-- 创建表 Student_Course --
DROP TABLE IF EXISTS "Student_Course" CASCADE;
CREATE TABLE IF NOT EXISTS "Student_Course"
(
	"Stc_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Lc_Code" character varying(100) COLLATE pg_catalog."default",
	"Lc_Pw" character varying(50) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Rc_Code" character varying(100) COLLATE pg_catalog."default",
	"Stc_Coupon" integer NOT NULL DEFAULT 0,
	"Stc_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Stc_EndTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Stc_ExamScore" real NOT NULL DEFAULT 0,
	"Stc_IsEnable" boolean NOT NULL DEFAULT false,
	"Stc_IsFree" boolean NOT NULL DEFAULT false,
	"Stc_IsTry" boolean NOT NULL DEFAULT false,
	"Stc_Money" DECIMAL(24,0) NOT NULL DEFAULT 0,
	"Stc_QuesScore" real NOT NULL DEFAULT 0,
	"Stc_ResultScore" real NOT NULL DEFAULT 0,
	"Stc_StartTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Stc_StudyScore" real NOT NULL DEFAULT 0,
	"Stc_Type" integer NOT NULL DEFAULT 0,
	"Sts_ID" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_student_course PRIMARY KEY ("Stc_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Student_Course_Stc_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Student_Course_Stc_ID_seq" OWNED BY "Student_Course"."Stc_ID";
ALTER TABLE "Student_Course" ALTER COLUMN "Stc_ID" SET DEFAULT NEXTVAL('"Student_Course_Stc_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Student_Course_IX_Ac_ID" ON "Student_Course" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Course_IX_Cou_ID" ON "Student_Course" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Course_IX_Lc_Code" ON "Student_Course" USING btree ("Lc_Code" ASC);
CREATE INDEX IF NOT EXISTS "Student_Course_IX_Org_ID" ON "Student_Course" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Course_IX_Stc_EndTime" ON "Student_Course" USING btree ("Stc_EndTime" ASC);
CREATE INDEX IF NOT EXISTS "Student_Course_IX_Stc_ResultScore" ON "Student_Course" USING btree ("Stc_ResultScore" ASC);
CREATE INDEX IF NOT EXISTS "Student_Course_IX_Stc_StartTime" ON "Student_Course" USING btree ("Stc_StartTime" ASC);
CREATE INDEX IF NOT EXISTS "Student_Course_IX_Stc_Type" ON "Student_Course" USING btree ("Stc_Type" ASC);


-- 创建表 Student_Notes --
DROP TABLE IF EXISTS "Student_Notes" CASCADE;
CREATE TABLE IF NOT EXISTS "Student_Notes"
(
	"Stn_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	"Qus_Title" text,
	"Qus_Type" integer NOT NULL DEFAULT 0,
	"Stn_Context" character varying(1000) COLLATE pg_catalog."default",
	"Stn_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Stn_PID" integer,
	"Stn_Title" character varying(100) COLLATE pg_catalog."default",
	 CONSTRAINT key_student_notes PRIMARY KEY ("Stn_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Student_Notes_Stn_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Student_Notes_Stn_ID_seq" OWNED BY "Student_Notes"."Stn_ID";
ALTER TABLE "Student_Notes" ALTER COLUMN "Stn_ID" SET DEFAULT NEXTVAL('"Student_Notes_Stn_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Student_Notes_IX_Ac_ID" ON "Student_Notes" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Notes_IX_Cou_ID" ON "Student_Notes" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Notes_IX_Qus_ID" ON "Student_Notes" USING btree ("Qus_ID" ASC);


-- 创建表 Student_Ques --
DROP TABLE IF EXISTS "Student_Ques" CASCADE;
CREATE TABLE IF NOT EXISTS "Student_Ques"
(
	"Squs_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Qus_Diff" integer NOT NULL DEFAULT 0,
	"Qus_ID" bigint NOT NULL DEFAULT 0,
	"Qus_Type" integer NOT NULL DEFAULT 0,
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Squs_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Squs_Level" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_student_ques PRIMARY KEY ("Squs_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Student_Ques_Squs_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Student_Ques_Squs_ID_seq" OWNED BY "Student_Ques"."Squs_ID";
ALTER TABLE "Student_Ques" ALTER COLUMN "Squs_ID" SET DEFAULT NEXTVAL('"Student_Ques_Squs_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Student_Ques_IX_Ac_ID" ON "Student_Ques" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Ques_IX_Cou_ID" ON "Student_Ques" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Ques_IX_Qus_Diff" ON "Student_Ques" USING btree ("Qus_Diff" ASC);
CREATE INDEX IF NOT EXISTS "Student_Ques_IX_Qus_ID" ON "Student_Ques" USING btree ("Qus_ID" ASC);
CREATE INDEX IF NOT EXISTS "Student_Ques_IX_Qus_Type" ON "Student_Ques" USING btree ("Qus_Type" ASC);


-- 创建表 Subject --
DROP TABLE IF EXISTS "Subject" CASCADE;
CREATE TABLE IF NOT EXISTS "Subject"
(
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Dep_CnName" character varying(100) COLLATE pg_catalog."default",
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sbj_ByName" character varying(255) COLLATE pg_catalog."default",
	"Sbj_CourseCount" integer NOT NULL DEFAULT 0,
	"Sbj_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Sbj_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Sbj_Details" text,
	"Sbj_Intro" text,
	"Sbj_IsDeleted" boolean NOT NULL DEFAULT false,
	"Sbj_IsRec" boolean NOT NULL DEFAULT false,
	"Sbj_IsUse" boolean NOT NULL DEFAULT false,
	"Sbj_Level" integer NOT NULL DEFAULT 0,
	"Sbj_Logo" character varying(100) COLLATE pg_catalog."default",
	"Sbj_LogoSmall" character varying(100) COLLATE pg_catalog."default",
	"Sbj_Name" character varying(255) COLLATE pg_catalog."default",
	"Sbj_Order" integer NOT NULL DEFAULT 0,
	"Sbj_PID" bigint NOT NULL DEFAULT 0,
	"Sbj_PassScore" integer NOT NULL DEFAULT 0,
	"Sbj_QuesCount" integer NOT NULL DEFAULT 0,
	"Sbj_TestCount" integer NOT NULL DEFAULT 0,
	"Sbj_XPath" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_subject PRIMARY KEY ("Sbj_ID")
);
CREATE INDEX IF NOT EXISTS "Subject_IX_Org_ID" ON "Subject" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Subject_IX_DeleteTime" ON "Subject" USING btree ("Sbj_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "Subject_IX_IsDeleted" ON "Subject" USING btree ("Sbj_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "Subject_IX_Sbj_IsRec" ON "Subject" USING btree ("Sbj_IsRec" ASC);
CREATE INDEX IF NOT EXISTS "Subject_IX_Sbj_IsUse" ON "Subject" USING btree ("Sbj_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Subject_IX_Sbj_Name" ON "Subject" USING btree ("Sbj_Name" ASC);
CREATE INDEX IF NOT EXISTS "Subject_IX_Sbj_Tax" ON "Subject" USING btree ("Sbj_Order" ASC);
CREATE INDEX IF NOT EXISTS "Subject_IX_Sbj_PID" ON "Subject" USING btree ("Sbj_PID" ASC);


-- 创建表 SystemPara --
DROP TABLE IF EXISTS "SystemPara" CASCADE;
CREATE TABLE IF NOT EXISTS "SystemPara"
(
	"Sys_Id" integer NOT NULL DEFAULT 0,
	"Org_Id" integer,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sys_Default" character varying(255) COLLATE pg_catalog."default",
	"Sys_Key" character varying(255) COLLATE pg_catalog."default",
	"Sys_ParaIntro" character varying(255) COLLATE pg_catalog."default",
	"Sys_SelectUnit" character varying(255) COLLATE pg_catalog."default",
	"Sys_Unit" character varying(255) COLLATE pg_catalog."default",
	"Sys_Value" text,
	 CONSTRAINT key_systempara PRIMARY KEY ("Sys_Id")
);
CREATE SEQUENCE IF NOT EXISTS "SystemPara_Sys_Id_seq" START WITH 265 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "SystemPara_Sys_Id_seq" OWNED BY "SystemPara"."Sys_Id";
ALTER TABLE "SystemPara" ALTER COLUMN "Sys_Id" SET DEFAULT NEXTVAL('"SystemPara_Sys_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaSystemPara_PK" ON "SystemPara" USING btree ("Sys_Id" ASC);
CREATE INDEX IF NOT EXISTS "SystemPara_aaaaaSystemPara_PK" ON "SystemPara" USING btree ("Sys_Id" ASC);
CREATE INDEX IF NOT EXISTS "SystemPara_IX_Sys_Key" ON "SystemPara" USING btree ("Sys_Key" ASC);
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (204,0,'','','Agreement_accounts','','','','<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
请务必认真阅读和理解本《用户服务协议》（以下简称《协议》）中规定的所有权利和限制。除非您接受本《协议》条款，否则您无权注册、登录或使用本协议所涉及的相关服务。您一旦注册、登录、使用或以任何方式使用本《协议》所涉及的相关服务的行为将视为对本《协议》的接受，即表示您同意接受本《协议》各项条款的约束。如果您不同意本《协议》中的条款，请不要注册、登录或使用本《协议》相关服务。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
一、服务内容</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
1. {platform}为{platform}网站（网址：{domain}，以下简称“{platform}”）的所有者及经营者，完全按照其发布的服务条款和操作规则提供基于互联网以及移动互联网的相关服务（以下简称“网络服务”）。{platform}网站网络服务的具体内容由{platform}根据实际情况提供。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
2. 您一旦注册成功成为用户，您将得到一个密码和账号，您需要对自己在账户中的所有活动和事件负全责。如果由于您的过失导致您的账号和密码脱离您的控制，则由此导致的针对您、{platform}或任何第三方造成的损害，您将承担全部责任。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
3. 用户应输入账号和密码登录{platform}账户。若您使用第三方登录使用我们的服务，在进行账号设置时，需要注册{platform}账户。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
4. 用户理解并接受，{platform}仅提供相关的网络服务，除此之外与相关网络服务有关的设备（如个人电脑、手机、及其他与接入互联网或移动互联网有关的装置）及所需的费用（如为接入互联网而支付的电话费及上网费、为使用移动网而支付的手机费）均应由用户自行负担。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
二、用户使用规则</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
1. 用户在申请使用{platform}网站网络服务时，必须向{platform}提供准确的个人资料，如个人资料有任何变动，必须及时更新。因用户提供个人资料不准确、不真实而引发的一切后果由用户承担。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
2. 用户不应将其账号、密码转让、出借或以任何脱离用户控制的形式交由他人使用。如用户发现其账号遭他人非法使用，应立即通知{platform}。因黑客行为或用户的保管疏忽导致账号、密码遭他人非法使用，{platform}不承担任何责任。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
3. 用户应当为自身注册账户下的一切行为负责，因用户行为而导致的用户自身或其他任何第三方的任何损失或损害，{platform}不承担责任。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
4. 用户理解并接受{platform}网站提供的服务中可能包括广告，同意在使用网络服务的过程中显示{platform}和第三方供应商、合作伙伴提供的广告。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
5. 用户在使用{platform}网络服务过程中，必须遵循以下原则：</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（1）遵守中国有关的法律和法规；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（2）遵守所有与网络服务有关的网络协议、规定和程序；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（3）不得为任何非法目的而使用网络服务系统；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（4） 不得利用{platform}网络服务系统进行任何可能对互联网或移动网正常运转造成不利影响的行为；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（5） 不得利用{platform}提供的网络服务上传、展示或传播任何虚假的、骚扰性的、中伤他人的、辱骂性的、恐吓性的、庸俗淫秽的或其他任何非法的信息资料；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（6）不得侵犯{platform}和其他任何第三方的专利权、著作权、商标权、名誉权或其他任何合法权益；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（7） 不得利用{platform}网络服务系统进行任何不利于{platform}的行为；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（8） 如发现任何非法使用用户账号或账号出现安全漏洞的情况，应立即通告{platform}。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
6. 如用户在使用网络服务时违反任何上述规定，{platform}或其授权的人有权要求用户改正或直接采取一切必要的措施（包括但不限于更改或删除用户收藏的内容等、暂停或终止用户使用网络服务的权利）以减轻用户不当行为造成的影响。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
三、服务变更、中断或终止</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
1. 鉴于网络服务的特殊性，用户同意{platform}有权根据业务发展情况随时变更、中断或终止部分或全部的网络服务而无需通知用户，也无需对任何用户或任何第三方承担任何责任；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
2. 用户理解，{platform}需要定期或不定期地对提供网络服务的平台（如互联网网站、移动网络等）或相关的设备进行检修或者维护，如因此类情况而造成网络服务在合理时间内的中断，{platform}无需为此承担任何责任，但{platform}应尽可能事先进行通告。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
3. 如发生下列任何一种情形，{platform}有权随时中断或终止向用户提供本《协议》项下的网络服务（包括收费网络服务）而无需对用户或任何第三方承担任何责任：</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（1）用户提供的个人资料不真实；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（2）用户违反本《协议》中规定的使用规则。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
四、知识产权</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
1. {platform}提供的网络服务中包含的任何文本、图片、图形、音频和/或视频资料均受版权、商标和/或其它财产所有权法律的保护，未经相关权利人同意，上述资料均不得用于任何商业目的。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
2. {platform}为提供网络服务而使用的任何软件（包括但不限于软件中所含的任何图像、照片、动画、录像、录音、音乐、文字和附加程序、随附的帮助材料）的一切权利均属于该软件的著作权人，未经该软件的著作权人许可，用户不得对该软件进行反向工程（reverse engineer）、反向编译（decompile）或反汇编（disassemble）。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
五、隐私保护</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
1. 保护用户隐私是{platform}的一项基本政策，{platform}保证不对外公开或向第三方提供单个用户的注册资料及用户在使用网络服务时存储在{platform}的非公开内容，但下列情况除外：</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（1）事先获得用户的明确授权；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（2）根据有关的法律法规要求；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（3）按照相关政府主管部门的要求；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（4）为维护社会公众的利益；</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
（5）为维护{platform}的合法权益。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
2. {platform}可能会与第三方合作向用户提供相关的网络服务，在此情况下，如该第三方同意承担与{platform}同等的保护用户隐私的责任，则{platform}有权将用户的注册资料等提供给该第三方。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
3. 在不透露单个用户隐私资料的前提下，{platform}有权对整个用户数据库进行分析并对用户数据库进行商业上的利用。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
六、免责声明</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
1. {platform}不担保网络服务一定能满足用户的要求，也不担保网络服务不会中断，对网络服务的及时性、安全性、准确性也都不作担保。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
2. {platform}不保证为向用户提供便利而设置的外部链接的准确性和完整性，同时，对于该等外部链接指向的不由{platform}实际控制的任何网页上的内容，{platform}不承担任何责任。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
3. 对于因电信系统或互联网网络故障、计算机故障或病毒、信息损坏或丢失、计算机系统问题或其它任何不可抗力原因而产生损失，{platform}不承担任何责任，但将尽力减少因此而给用户造成的损失和影响。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
七、法律及争议解决</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
1. 本协议适用中华人民共和国法律。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
2. 因本协议引起的或与本协议有关的任何争议，各方应友好协商解决；协商不成的，任何一方均可将有关争议提交至上海仲裁委员会并按照其届时有效的仲裁规则仲裁；仲裁裁决是终局的，对各方均有约束力。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
八、其他条款</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
1. 如果本协议中的任何条款无论因何种原因完全或部分无效或不具有执行力，或违反任何适用的法律，则该条款被视为删除，但本协议的其余条款仍应有效并且有约束力。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
2. {platform}有权随时根据有关法律、法规的变化以及公司经营状况和经营策略的调整等修改本协议，而无需另行单独通知用户。修改后的协议会在{platform}网站（{domain}）上公布。用户可随时通过{platform}网站浏览最新服务协议条款。当发生有关争议时，以最新的协议文本为准。如果不同意{platform}对本协议相关条款所做的修改，用户有权停止使用网络服务。如果用户继续使用网络服务，则视为用户接受{platform}对本协议相关条款所做的修改。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<span style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
3. {platform}在法律允许最大范围对本协议拥有解释权与修改权。</span>
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">
<br style="color: rgb(0, 0, 0); font-family: &quot;sans serif&quot;, tahoma, verdana, helvetica; font-size: 12px;">');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (205,0,'','','Agreement_teacher','','','','{platform}教师注册协议&nbsp;<br />
<br />
导言&nbsp;<br />
<br />
欢迎您使用{platform}提供的服务！&nbsp;<br />
<br />
为使用{platform}（网址：{domain}）提供的服务（以下简称：本服务），您应当阅读并遵守《{platform}教师注册协议》（以下简称：本协议）相关协议、规则。&nbsp;<br />
<br />
请您务必审慎阅读、充分理解各条款内容，特别是免除或者限制责任的条款，以及开通或使用某项服务的单独协议、规则。&nbsp;<br />
<br />
除非您已阅读并接受本协议及相关协议、规则等所有条款，否则，您无权使用{org}提供的本服务。您使用{org}的本服务，即视为您已阅读并同意上述协议、规则等的约束。&nbsp;<br />
<br />
您有违反本协议的任何行为时，{org}有权依照违反情况，随时单方限制、中止或终止向您提供本服务，并有权追究您的相关责任。&nbsp;<br />
<br />
1.术语含义&nbsp;<br />
<br />
如无特别说明，下列术语在本协议中的含义为：&nbsp;<br />
<br />
1.1 课程发布者：指经有效注册、申请后，将其享有相应权利的各种课程接入{platform}并向用户提供各种免费或收费类的在线直播、录播服务以实现与用户进行在线交流与学习目的的个人、法人或其他组织，因前述主体的不同，课程发布者在对外展现上也称“机构”或“老师”，本协议中简称为“您”。&nbsp;<br />
<br />
1.2 课程：指由课程发布者开发，或课程开发者经权利人授权，通过{platform}向相关用户提供各种免费或收费类的在线直播、录播形式的交流与学习服务，包括但不限于网络营销类、语言类、公务员考试类、小学/初中/高中教育辅导类（非学历教育）等现存的各种培训服务及今后可能出现的各种培训服务。课程是否收费、课程收费的数额及课程收费方式等均由课程发布者自行决定。&nbsp;<br />
<br />
1.3 {platform}：指由{org}所拥有、控制、经营的{org}其他平台或网站及前述各平台网站的下属子页面，以下简称为“{org}平台”、“{platform}”、“平台”。{org}通过{platform}向您提供的服务包括但不限于提供课程运营平台、费用支付服务、广点通推广服务等服务，具体以{org}提供和您选择的服务为准，前述服务称为{platform}服务、平台服务、本服务。&nbsp;<br />
<br />
{org}、课程发布者均同意和理解：&nbsp;<br />
<br />
（1）{platform}是一个中立的平台服务提供者，仅向课程发布者提供信息存储空间、链接等中立的网络服务或相关中立的技术支持服务，以供课程发布者在中立的平台上自主发布、运营、推广其课程等；&nbsp;<br />
<br />
（2）课程发布者的课程由课程发布者自主开发、独立运营并独立承担全部责任。{org}不会、也不可能参与课程发布者课程的研发、运营等任何活动，{org}也不会对课程发布者的课程进行任何的修改、编辑或整理等；&nbsp;<br />
<br />
（3）因课程发布者课程及服务产生的任何纠纷、责任等，以及开发者违反相关法律法规或本协议约定引发的任何后果，均由课程发布者独立承担责任、赔偿损失，与{org}无关。如侵害到{org}或他人权益的，课程发布者须自行承担全部责任和赔偿一切损失。&nbsp;<br />
<br />
1.4 {platform}运营数据：是指用户、课程发布者在使用{platform}相关服务中产生的相关运营数据，包括但不限于用户或课程发布者操作行为形成的数据、各类交易数据等，“{platform}数据”、“平台数据、“运营数据”。“{platform}运营数据”的所有权及其他相关权利属于{org}，且是{org}的商业秘密，未经{org}书面授权您不得使用。但依法属于用户、课程发布者享有相关权利的数据或课程内容等除外。&nbsp;<br />
<br />
2.课程发布者的权利和义务&nbsp;<br />
<br />
2.1 帐户注册&nbsp;<br />
<br />
2.1.1 您应当通过登录{platform}网站或{org}其他指定途径，注册课程发布者帐户（下简称：账户）以成为课程发布者，课程发布者帐户一经注册成功，相应的账号不得变更，且该帐户不可转让、不可赠予、不可继承等。&nbsp;<br />
<br />
2.1.2您注册帐号时，应使用您拥有合法使用权的手机号码。&nbsp;<br />
<br />
2.1.3 您不得违反本协议约定将您的账户用于其他目的。否则，{org}有权随时单方限制、中止或终止向您提供本服务，且未经{org}同意您不得再次使用本服务。&nbsp;<br />
<br />
2.1.4 您注册帐号使用的手机号，是您登录及使用本服务的凭证。您应当做好手机号、密码，以及进入和管理本服务中的各类产品与服务的口令、密码等的保密措施。因您保密措施不当或您的其他行为，致使上述口令、密码等丢失或泄漏所引起的一切损失和后果，均由您自行承担。&nbsp;<br />
<br />
2.1.5 {org}可能会向您提供添加其他QQ账号以成为您注册账号的账号管理员的功能，如{org}向您提供账号管理员功能后，您可以根据自己的需求，在使用相应手机号注册成您账号的账号管理员后，进行您指定或授权的操作。&nbsp;<br />
<br />
2.1.6 您保证：您注册本服务账户的手机号及您添加的账号管理员使用的手机号的使用权均是合法获取的。前述全部手机号在本服务中进行的包括但不限于以下事项：注册本服务帐户、提交相应资质材料、确认和同意相关协议和规则、选择具体服务类别以及进行费用结算等事项，均是您自行或您授权他人进行的行为，对您均有约束力。同时，您承担以前述全部手机号为标识进行的全部行为的法律责任。&nbsp;<br />
<br />
2.1.7 若您发现有他人冒用或盗用您的账户及密码、或任何其他未经您合法授权的情形时，您应立即以有效方式通知{org}并提供{org}所需的相关材料（包括但不限于提供您的身份信息和相关身份资料、相关事实情况及您的要求等）。{org}收到您的有效请求并核实身份后，会根据不同情况采取相应措施。若您提供的信息不完全，导致{org}无法核实您的身份或{org}无法判断您的需求等，而导致{org}无法进行及时处理，给您带来的损失，您应自行承担。同时，{org}对您的请求采取措施需要合理期限，对于您通知{org}以及{org}根据您的有效通知采取措施之前，由于他人行为给您造成的损失，{org}不承担任何责任。&nbsp;<br />
<br />
2.2 资质材料&nbsp;<br />
<br />
2.2.1 您保证：您具备使用本服务、接入和运营课程或提供相关服务等行为的相关合法资质或已经过了相关政府部门的审核批准；您提供的主体资质材料、相关资质或证明以及其他任何文件等信息真实、准确、完整，并在信息发生变更后，及时进行更新；您具备履行本协议项下之义务、各种行为的能力；您履行相关义务、从事相关行为不违反任何对您的有约束力的法律文件。否则，您应不使用{org}提供的相关服务，且应独自承担由此带来的一切责任及给用户、{org}造成的全部损失。&nbsp;<br />
<br />
2.2.2 您保证：您会依法及按照{org}要求提交使用本服务所必须的真实、准确的经过您签章确认的主体资质材料以及联系人姓名（名称）、地址、电子邮箱等相关资料。&nbsp;<br />
<br />
2.2.3 您保证：您在{platform}上通过您的课程提供的各种服务，依法已经具有相关的合法资质或获得了有关部门的许可或批准，并会向{org}提交相关资质或证明文件。&nbsp;<br />
<br />
2.2.4 您保证：您在{platform}上通过您的课程提供的各种服务，符合国家相关法规的规定，不违反任何相关法规及相关协议、规则，也不会侵犯任何人的合法权益，同时，会依法、依约或按照{org}的要求提供版权、专利权等相关证明文件。&nbsp;<br />
<br />
2.3 服务费用&nbsp;<br />
<br />
2.3.1 目前，{org}向您提供{platform}服务是免费的，如后续{org}可能会对服务进行调整，并有权根据运营情况单独决定是否向您收取相应服务费用。&nbsp;<br />
<br />
2.3.2 如后续{org}向您收取相应服务费用的，您因使用{org}提供的相关服务而产生的所有服务费用由您自行承担，您应按相关协议、规则等的规定支付费用，否则，{org}有权不提供相关服务。您选择使用相关服务并支付费用后，在服务未到期之前，若您单方要求提前解除服务的，{org}有权将您未使用的服务对应的费用不予退还而作为您单方违约的违约金予以没收。&nbsp;<br />
<br />
在本服务中，{org}如需对服务收取相应服务费用的，{org}有权单方根据实际需要对收费服务的收费标准、方式进行修改和变更，前述修改、变更前，{org}将在相应服务页面进行通知或公告。如果您不同意上述修改、变更，则应立即停止使用相应服务，否则，您的任何使用行为，即视为您同意上述修改、变更。&nbsp;<br />
<br />
您若对{org}提供的收费标准、服务使用期限等费用结算事项的通知内容有异议的，应在收到{org}通知后及时以书面形式告知{org}，{org}收到您的书面告知会进行核实，否则，视为您认可{org}提供的费用结算事项的通知内容，双方应按照{org}提供的费用结算事项的通知内容，进行费用的结算及支付等。&nbsp;<br />
<br />
您理解并同意：若{org}按照前述约定对于本服务是否收费、收费标准等单方做出调整、变化的，您会予以全部遵守、同意，但您依法或按照约定终止使用本服务的除外。&nbsp;<br />
<br />
2.4 课程要求&nbsp;<br />
<br />
2.4.1 您应自行负责您课程的开发、创建、上课、管理、运营等工作，并且自行承担相应的费用。&nbsp;<br />
<br />
2.4.2 您的课程，应符合相关法规、技术规范或标准等，同时，还应符合{platform}的对接入课程在内容、服务等方面的统一要求和您在课程介绍页面对课程的介绍，以确保课程可以在{platform}真实、安全、稳定的运营。&nbsp;<br />
<br />
2.4.3 您不得在课程内宣传与本课程无关的任何其他信息，包括但不限于广告、其他的课程产品信息等（除非双方另有约定），也不得在课程内添加指向非{org}拥有或控制或{org}书面同意的网站链接。&nbsp;<br />
<br />
2.4.4 您课程在{platform}上运营期间，您需向用户提供及时有效的客户服务，客户服务形式包括但不限于通过明确且合理的方式告知用户客户服务渠道、提供QQ/电话等，并自行承担客服费用。&nbsp;<br />
<br />
2.4.5 您应当在课程中向相关权利人提供投诉途径，确保权利人在认为您侵犯其合法权益时可以向您主张权利。&nbsp;<br />
<br />
2.4.6 如果您的课程符合{platform}支付接入的相关要求时，则可依相关规范、流程等接入到{org}的支付系统。&nbsp;<br />
<br />
2.5 课程运营&nbsp;<br />
<br />
2.5.1 您应自行按照相关法规，运营您的课程，履行相关义务，并自行承担全部责任，包括但不限于：&nbsp;<br />
<br />
（1）依照相关法律法规的规定，保留相应的访问、使用等日志记录；&nbsp;<br />
<br />
（2）国家有权机关向您依法查询相关信息时，应积极配合提供；&nbsp;<br />
<br />
（3）主动履行其他您依法应履行的义务。&nbsp;<br />
<br />
2.5.2 您保证：&nbsp;<br />
<br />
（1）您的课程、提供给用户的相关服务及发布的相关信息、内容等，不违反相关法律、法规、政策等的规定及本协议或相关协议、规则等，也不会侵犯任何人的合法权益；&nbsp;<br />
<br />
（2）课程上课过程中应尊重用户知情权、选择权，应当坚持诚信原则，不误导、欺诈、混淆用户，尊重用户的隐私，不骚扰用户，不制造垃圾信息。&nbsp;<br />
<br />
（3）如您的股东或高级管理人员（包括但不限于董事长、总经理、财务总监等）同时也为{org}及{org}关联公司的员工（包括{org}的试用期员工、正式员工、劳务派遣形式的员工及其他受{org}及{org}关联公司管理的其他性质的员工或人员）时，您应当在注册时主动书面告知{org}。&nbsp;<br />
<br />
2.5.3 您不得从事任何包括但不限于以下的违反法规的行为，也不得为以下违反法规的行为提供便利（包括但不限于为您课程的用户的行为提供便利等）：&nbsp;<br />
<br />
（1）反对宪法所确定的基本原则的行为；&nbsp;<br />
<br />
（2）危害国家安全，泄露国家秘密，颠覆国家政权，破坏国家统一的行为；&nbsp;<br />
<br />
（3）损害国家荣誉和利益的行为；&nbsp;<br />
<br />
（4）煽动民族仇恨、民族歧视，破坏民族团结的行为；&nbsp;<br />
<br />
（5）破坏国家宗教政策，宣扬邪教和封建迷信的行为；&nbsp;<br />
<br />
（6）散布谣言，扰乱社会秩序，破坏社会稳定的行为；&nbsp;<br />
<br />
（7）散布淫秽、色情、赌博、暴力、凶杀、恐怖或者教唆犯罪的行为；&nbsp;<br />
<br />
（8）侮辱或者诽谤他人，侵害他人合法权益的行为；&nbsp;<br />
<br />
（9）侵害他人知识产权、商业秘密等合法权利的行为；&nbsp;<br />
<br />
（10）恶意虚构事实、隐瞒真相以误导、欺骗他人的行为；&nbsp;<br />
<br />
（11）发布、传送、传播广告信息及垃圾信息；（12）其他法律法规禁止的行为。&nbsp;<br />
<br />
2.5.4 您不得从事包括但不限于以下行为，也不得为以下行为提供便利（包括但不限于为您的用户的行为提供便利等）：&nbsp;<br />
<br />
（1）删除、隐匿、改变{platform}显示或其中包含的任何专利、著作权、商标或其他所有权声明；&nbsp;<br />
<br />
（2）以任何方式干扰或企图干扰{org}任何产品、任何部分或功能的正常运行，或者制作、发布、传播上述工具、方法等；&nbsp;<br />
<br />
（3）避开、尝试避开或声称能够避开任何内容保护机制，或导致用户认为其直接与{org}{platform}及{org}相关产品进行交互；&nbsp;<br />
<br />
（4）在未获得{org}书面许可的情况下，以任何方式使用{org}URL地址、技术接口等；&nbsp;<br />
<br />
（5）在未经过用户同意的情况下，向任何其他用户及他方显示或以其他任何方式提供该用户的任何信息；&nbsp;<br />
<br />
（6）请求、收集、索取或以其他方式获取用户QQ、{org}朋友或QQ空间等{org}服务的登录帐号、密码或其他任何身份验证凭据；&nbsp;<br />
<br />
（7）在没有获得用户明示同意的情况下，直接联系用户，或向用户发布任何商业广告及骚扰信息；&nbsp;<br />
<br />
（8）为任何用户自动登录到{org}{platform}提供代理身份验证凭据；&nbsp;<br />
<br />
（9）提供跟踪功能，包括但不限于识别其他用户在个人主页上查看、点击等操作行为；&nbsp;<br />
<br />
（10）自动将浏览器窗口定向到其他网页；&nbsp;<br />
<br />
（11）未经授权获取对{org}产品或服务的访问权；&nbsp;<br />
<br />
（12）课程服务内容中含有计算机病毒、木马或其他恶意程序等任何可能危害{org}或用户权益和终端信息安全等的内容；&nbsp;<br />
<br />
（13）设置或发布任何违反相关法规、公序良俗、社会公德等的玩法、内容等；&nbsp;<br />
<br />
（14）公开表达或暗示，您与{org}之间存在合作关系，包括但不限于相互持股、商业往来或合作关系等，或声称{org}对您的认可；&nbsp;<br />
<br />
（15）未经{org}许可，实施包括但不限于以赠送、发售等方式使用{org}或第三方的任何虚拟货币或品牌服务（例如Q币、Q点、黄钻等）的行为；&nbsp;<br />
<br />
（16）其他{org}认为不应该、不适当的行为、内容。&nbsp;<br />
<br />
2.5.5 本服务中可能会使用第三方软件或技术，若有使用，前述第三方软件或技术相关协议或其他文件，均是本协议不可分割的组成部分，与本协议具有同等的法律效力，您应当遵守这些要求。否则，因此带来的一切责任您应自行承担。如因本服务使用的第三方软件或技术引发的任何纠纷，由该第三方负责解决。&nbsp;<br />
<br />
2.6 课程的下线规则&nbsp;<br />
<br />
2.6.1 您发布课程后，无论课程是否收费，在课程未按照您发布课程时的安排履行完毕的，或课程有用户已经报名但未学习完的，在未经已报名但未学习完用户和{org}都同意的前提下，您不得擅自终止课程的运营或服务的提供。&nbsp;<br />
<br />
2.6.2 您发布课程后，无论课程是否收费，在课程未按照您发布课程时的安排，或课程有用户已经报名但仍未学习完的，若您确须要提前终止课程运营或服务提供，您应至少提前通知用户和{org}，同时，您在取得已报名但未学习完用户同意并妥善处理相关退费或各类用户损失等事宜后，并经{org}同意后，方可终止相关课程的运营或服务的提供。&nbsp;<br />
<br />
2.6.3 您发布课程后，无论课程是否收费，在课程未按照您发布课程时的安排，或课程有用户已经报名但仍未学习完的，若您发布的课程由于违反相关法规或本协议相关约定时，您应该按照{org}的要求终止课程的运营或{org}有权随时终止课程的运营或服务的提供，同时，您应妥善处理已报名但未学习完用户的退费、各类用户损失等问题，若由此造成用户、{org}损失或有纠纷的，您应负责解决相关纠纷并自行承担全部责任。&nbsp;<br />
<br />
2.6.4 若课程因为任何原因需要下线的，在课程下线过程中，您应积极与用用户联系并妥善处理已报名但未学习完用户的退费、各类用户损失等事宜，依法保护用户的合法权益不受损害，否则，若由此造成用户、{org}损失或有纠纷的，您应负责解决相关纠纷并自行承担全部责任。同时，您应发布下线公告直至课程下线（下线公告应当包含但不限于下线时间、退费方式、用户补偿方案、客服联系电话等内容），且您不得强制用户切换到其他第三方平台进行学习，亦不得免除自身对未结束课程进行退款责任等义务。如您选择退还用户已支付的课程相应费用、补偿用户损失的，您同意{org}在您的账户结算额中直接扣除前述退还给用户的课程相应费用、补偿用户损失费用等全部费用。&nbsp;<br />
<br />
2.6.5 您同意，无论课程因为任何原因需要下线的，{org}有权单方冻结尚未支付给您的所有款项，并从前述冻结款项中直接扣除应当退还给用户的费用、补偿用户损失费用等，其他条款与该条有不一致的，以该条为准。&nbsp;<br />
<br />
2.7 关于用户数据的规则&nbsp;<br />
<br />
2.7.1 您的课程或服务对于用户数据的收集、保存、使用等必须满足以下要求：（1）您的课程或服务需要收集用户任何数据的，必须事先获得用户的明确同意，且仅应当收集为课程运行而必要的用户数据，同时应当告知用户相关数据收集的目的、范围及使用方式等，保障用户知情权；（2）您收集用户的数据后，必须采取必要的保护措施，防止用户数据被盗、泄漏等；（3）您在特定课程中收集的用户数据仅可以在该特定课程中使用，不得将其使用在该特定课程之外或为其他任何目的进行使用，也不得以任何方式将其提供给他人；（4）您应向用户提供隐私保护政策。隐私保护政策须在课程界面上明显位置向用户展示。&nbsp;<br />
<br />
2.7.2 您不得收集用户的隐私信息数据及其他{org}认为属于敏感信息范畴的数据，包括但不限于不得收集或要求用户提供任何手机号、QQ密码、用户关系链、好友列表数据、银行账号和密码等。&nbsp;<br />
<br />
2.7.3 您不得使用{platform}数据用于向用户进行广告宣传使用。&nbsp;<br />
<br />
2.7.4 如果{org}认为您收集、使用用户数据的方式，可能损害用户体验，{org}有权要求您删除相关数据并不得再以该方式收集、使用用户数据。&nbsp;<br />
<br />
2.7.5 {org}有权限制或阻止您获取用户数据及{platform}数据。&nbsp;<br />
<br />
2.7.6 未经{org}事先书面同意，您不得为本协议约定之外的目的使用用户数据或平台运营数据，亦不得以任何形式将前述数据提供给他人。&nbsp;<br />
<br />
2.7.7 一旦课程发布者停止使用{platform}，或{org}基于任何原因终止您使用本服务，您必须立即删除全部从{platform}中获得的数据（包括各种备份），且不得再以任何方式进行使用。&nbsp;<br />
<br />
2.7.8 您应自行对因使用本服务而存储在{org}服务器的各类数据等信息，在本服务之外，采取合理、安全的技术措施，确保其安全性，并对自己的行为（包括但不限于自行安装软件、采取加密措施或进行其他安全措施等）所引起的结果承担全部责任。<br />
<br />
2.8 法律责任&nbsp;<br />
<br />
2.8.1 您保证：如果您使用本服务产生相应费用的，您会按照本协议及相关协议、规则等支付相关费用。否则，您理解并同意：每延期一日，您应当向{org}支付所欠费用千分之一的违约金。同时，{org}有权随时单方采取包括但不限于以下措施中的一种或多种，以维护自己的合法权益。&nbsp;<br />
<br />
（1）从其他{org}应支付给您或您关联公司的任何费用中直接抵扣；&nbsp;<br />
<br />
（2）暂停向您或您关联公司结算或支付任何费用；&nbsp;<br />
<br />
（3）中止、终止您或您关联公司使用本服务；&nbsp;<br />
<br />
（4）中止、终止您或您关联公司的后台管理权限；&nbsp;<br />
<br />
（5）删除您或您关联公司在使用本服务中存储的任何数据；&nbsp;<br />
<br />
（6）禁止您今后将您的任何新课程接入{platform}；&nbsp;<br />
<br />
（7）其他{org}可以采取的为维护自己权益的措施。&nbsp;<br />
<br />
2.8.2 您保证：您使用本服务及您的任何行为，不违反任何相关法规、本协议和相关协议、规则等。您理解并同意：若{org}自行发现或根据相关部门的信息、权利人的投诉等发现您可能存在违反前述保证情形的，{org}有权根据一般人的认识自己独立判断，以认定您是否存在违反前述保证情形，若{org}经过判断认为您存在违反前述保证情形的，{org}有权随时单方采取以下一项或多项措施。&nbsp;<br />
<br />
（1）要求您立即更换、修改违反前述保证情形的相关内容；&nbsp;<br />
<br />
（2）对存在违反前述保证情形的课程、您或您关联公司名下的全部课程或任何一款课程采取下线措施即终止课程在{platform}的运营；&nbsp;<br />
<br />
（3）禁止您或您关联公司今后将任何新课程接入{platform}；&nbsp;<br />
<br />
（4）中止、终止向违反前述保证情形的课程、您或您关联公司名下的全部课程或任何一款课程，或您或您关联公司提供部分或全部本服务；&nbsp;<br />
<br />
（5）冻结{org}尚未支付给您的所有款项,并将前述冻结款项予以没收，作为您向{org}承担违约责任的违约金而不再向您支付；&nbsp;<br />
<br />
（6）将您的行为对外予以公告；&nbsp;<br />
<br />
（7）其他{org}认为适合的处理措施。&nbsp;<br />
<br />
2.8.3 如在{org}告知您或您自行得知您存在任何违法情形后，您应按法律法规或{org}的规定向{org}提出反通知。但是，无论{org}是否告知您、您是否提出反通知或反通知是否符合相关法规、{org}要求等，均不影响{org}进行自己的独立判断和采取相关措施。&nbsp;<br />
<br />
2.8.4 若{org}按照上述条款、本协议的其他相关约定或因您违反相关法律的规定，对您或您的课程采取任何行为或措施，所引起的纠纷、责任等一概由您自行负责，造成您损失的，您应自行全部承担，造成{org}或他人损失的，您也应自行承担全部责任。&nbsp;<br />
<br />
2.8.5 若{org}按照上述条款、本协议的其他相关约定或因您违反相关法律的规定，对您或您的课程采取任何行为或措施后，导致您没有使用到相应服务但已经缴纳相应费用的，对该部分费用，{org}有权不予退还，而作为您违反约定的违约金予以没收。&nbsp;<br />
<br />
3.{org}的权利义务&nbsp;<br />
<br />
3.1 {org}会根据您选择的服务向您提供相应的服务，如后续{org}提供服务需要收费的，您应向{org}支付相应费用，{org}在您支付相应费用后，会向您提供相应的服务。&nbsp;<br />
<br />
3.2 保护您的信息的安全是{org}的一项基本原则，未经您的同意，{org}不会向{org}以外的任何公司、组织和个人披露、提供您的信息，但下列情形除外：&nbsp;<br />
<br />
（1）据本协议或其他相关协议、规则等规定可以提供的；&nbsp;<br />
<br />
（2）依据法律法规的规定可以提供的；&nbsp;<br />
<br />
（3）行政、司法等政府部门要求提供的；&nbsp;<br />
<br />
（4）您同意{org}向第三方提供；&nbsp;<br />
<br />
（5）为解决举报事件、提起诉讼而需要提供的；&nbsp;<br />
<br />
（6）为防止严重违法行为或涉嫌犯罪行为发生而采取必要合理行动所必须提供的。&nbsp;<br />
<br />
3.3 尽管{org}对您的信息保护做了极大的努力，但是仍然不能保证在现有的安全技术措施下，您的信息可能会因为不可抗力或非{org}因素造成泄漏、窃取等，由此给您造成损失的，您同意{org}可以免责。&nbsp;<br />
<br />
3.4 {org}有权开发、运营与您课程相似或相竞争的课程，同时{org}也不保证平台上不会出现其他课程发布者提供的与您课程相竞争的课程。&nbsp;<br />
<br />
3.5 {org}有权在包括但不限于课程介绍页等，向用户阐述该课程为您开发以及由您向用户提供客户服务等。&nbsp;<br />
<br />
3.6 {org}可将本协议下的权利和义务的部分或全部转让给他人，如果您不同意{org}的该转让，则有权停止使用本协议下服务。否则，视为您对此予以接受。&nbsp;<br />
<br />
3.7 除了另行有约定外，{org}无需为按照本协议享有的权益而向您支付任何费用。&nbsp;<br />
<br />
3.8 您理解并同意：为向更多互联网使用者推广您的课程，{org}有权采取以下行为，而无须再取得您的同意。&nbsp;<br />
<br />
（1）在{org}{platform}以外的平台、网站等采取各种形式对课程进行宣传、推广；&nbsp;<br />
<br />
（2）{org}可根据整体运营安排，自主选择向整个或部分全世界范围内的互联网用户提供您的课程；&nbsp;<br />
<br />
（3）有权为本协议目的使用您课程的LOGO、标识、名称、图片等相关素材。&nbsp;<br />
<br />
4.广点通服务&nbsp;<br />
<br />
4.1 广点通服务，指{org}向您提供的，供您将您所接入的课程或您提供的服务在QQ空间、朋友及其他{org}平台上进行推广的服务，是{org}向您提供的本服务的一部分，是否使用该服务由您自行选择。该服务的相关协议、规则、公告、提示等，请见相应页面，您若选择使用该服务的，应按照广点通的要求进行开通，并遵守前述相关协议、规则、公告、提示等。&nbsp;<br />
<br />
4.2 您以任何形式登录、使用广点通服务，即表示您已理解并接受广点通服务的相关协议、规则、公告、提示等的约束。&nbsp;<br />
<br />
4.3 您同意{org}有权无须经您同意或提前通知而直接对广点通服务的相关协议、规则等进行修改，修改后的内容一旦在网页上公布即有效代替原来的条款，对您产生约束力。&nbsp;<br />
<br />
5.关于免责&nbsp;<br />
<br />
5.1 您理解并同意：鉴于网络服务的特殊性，{org}有权在无需通知您的情况下根据{org}{platform}的整体运营情况或相关运营规范、规则等，可以随时变更、中止或终止部分或全部的服务，若由此给您造成损失的，您同意放弃追究{org}的责任。&nbsp;<br />
<br />
5.2 您理解并同意：为了向您提供更完善的服务，{org}有权定期或不定期地对提供本服务的平台或相关设备进行检修、维护、升级等，此类情况可能会造成相关服务在合理时间内中断或暂停的，若由此给您造成损失的，您同意放弃追究{org}的责任。&nbsp;<br />
<br />
5.3 您理解并同意：{org}的服务是按照现有技术和条件所能达到的现状提供的。{org}会尽最大努力向您提供服务，确保服务的连贯性和安全性；但{org}不能保证其所提供的服务毫无瑕疵，也无法随时预见和防范法律、技术以及其他风险，包括但不限于不可抗力、病毒、木马、黑客攻击、系统不稳定、第三方服务瑕疵、政府行为等原因可能导致的服务中断、数据丢失以及其他的损失和风险。所以您也同意：即使{org}提供的服务存在瑕疵，但上述瑕疵是当时行业技术水平所无法避免的，其将不被视为{org}违约，同时，由此给您造成的数据或信息丢失等损失的，您同意放弃追究{org}的责任。&nbsp;<br />
<br />
5.4 您理解并同意：在使用本服务的过程中，可能会遇到不可抗力等风险因素，使本服务发生中断。不可抗力是指不能预见、不能克服并不能避免且对一方或双方造成重大影响的客观事件，包括但不限于自然灾害如洪水、地震、瘟疫流行和风暴等以及社会事件如战争、动乱、政府行为等。出现上述情况时，{org}将努力在第一时间与相关单位配合，及时进行修复，若由此给您造成损失的，您同意放弃追究{org}的责任。&nbsp;<br />
<br />
5.5 您理解并同意：若由于对以下情形导致的服务中断或受阻，给您造成损失的，您同意放弃追究{org}的责任：&nbsp;<br />
<br />
（1）受到计算机病毒、木马或其他恶意程序、黑客攻击的破坏；&nbsp;<br />
<br />
（2）您或{org}的电脑软件、系统、硬件和通信线路出现故障；&nbsp;<br />
<br />
（3）您操作不当；&nbsp;<br />
<br />
（4）您通过非{org}授权的方式使用本服务；&nbsp;<br />
<br />
（5）其他{org}无法控制或合理预见的情形。&nbsp;<br />
6.服务的中止或终止&nbsp;<br />
<br />
6.1 如您书面通知{org}不接受本协议或对其的修改，{org}有权随时中止或终止向您提供本服务。&nbsp;<br />
<br />
6.2 因不可抗力因素导致您无法继续使用本服务或{org}无法提供本服务的，{org}有权随时终止协议。&nbsp;<br />
<br />
6.3 本协议约定的其他中止或终止条件发生或实现的，{org}有权随时中止或终止向您提供本服务。&nbsp;<br />
<br />
6.4 由于您违反本协议约定，{org}依约终止向您提供本服务后，如您后续再直接或间接，或以他人名义注册使用本服务的，{org}有权直接单方面暂停或终止提供本服务。&nbsp;<br />
<br />
6.5 如本协议或本服务因为任何原因终止的，对于您的帐号中的全部数据或您因使用本服务而存储在{org}服务器中的数据等任何信息，{org}可将该等信息保留或删除，包括服务终止前您尚未完成的任何数据。&nbsp;<br />
<br />
6.6 如本协议或本服务因为任何原因终止的，您应自行处理好关于数据等信息的备份以及与您的用户之间的相关事项的处理等，由此造成{org}损失的，您应负责赔偿。&nbsp;<br />
<br />
7.关于通知&nbsp;<br />
<br />
7.1 {org}可能会以网页公告、网页提示、电子邮箱、手机短信、常规的信件传送、您注册的本服务账户的管理系统内发送站内信等方式中的一种或多种，向您送达关于本服务的各种规则、通知、提示等信息，该等信息一经{org}采取前述任何一种方式公布或发送，即视为您已经接受并同意，对您产生约束力。若您不接受的，请您书面通知{org}并停止使用本服务，否则视为您已经接受、同意。&nbsp;<br />
<br />
7.2 若由于您提供的电子邮箱、手机号码、通讯地址等信息错误，导致您未收到相关规则、通知、提示等信息的，您同意仍然视为您已经收到相关信息并受其约束，一切后果及责任由您自行承担。&nbsp;<br />
<br />
7.3 您也同意{org}或合作伙伴可以向您的电子邮件、手机号码等发送可能与本服务不相关的其他各类信息包括但不限于商业广告等。&nbsp;<br />
<br />
7.4 若您有事项需要通知{org}的，应当按照本服务对外正式公布的联系方式书面通知{org}。&nbsp;<br />
<br />
8.知识产权&nbsp;<br />
<br />
8.1 {org}在本服务中提供的信息内容（包括但不限于网页、文字、图片、音频、视频、图表等）的知识产权均归{org}所有，依法属于用户、课程发布者及其他第三方所有的除外。除另有特别声明外，{org}提供本服务时所依托软件的著作权、专利权及其他知识产权均归{org}所有。上述及其他任何{org}依法拥有的知识产权均受到法律保护，未经{org}书面许可，您不得以任何形式进行使用或创造相关衍生作品。&nbsp;<br />
<br />
8.2 您仅拥有依照本协议约定合法使用本服务或相关API的权利，与本服务相关的API相关的著作权、专利权等相关全部权利归{org}所有。未经{org}书面许可，您不得违约或违法使用，不得向任何单位或个人出售、转让、转授权{org}的代码、API及开发工具等。&nbsp;<br />
<br />
9.其他&nbsp;<br />
<br />
9.1 若您和{org}之间发生任何纠纷或争议，首先应友好协商解决；协商不成功的，双方均同意将纠纷或争议提交本协议签订地有管辖权的人民法院解决。&nbsp;<br />
<br />
9.2 本协议所有条款的标题仅为阅读方便，本身并无实际涵义，不能作为本协议涵义解释的依据。&nbsp;<br />
<br />');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (5,0,'','','NewsSourceItem','','','','新浪,网易,腾讯');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (7,0,'','','SysIsLoginLogs','','','','False');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (8,0,'','','SysIsWorkLogs','','','','False');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (10,0,'','','SysLoginTimeSpan','','','','10');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (12,0,'','','IsWebsiteSatatic','','','','True');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (206,0,'','','LoginPoint','','','','10');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (30,0,'','','IsAllowMobile','','','','True');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (31,0,'','','IsAllowMobileVerifyCode','','','','False');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (207,0,'','','LoginPointMax','','','','30');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (208,0,'','','SharePoint','','','','3');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (197,0,'','','SmsCurrent','','','','河南腾信');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (209,0,'','','SharePointMax','','','','12');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (217,0,'','','RegFirst','','','','2000');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (228,0,'','','QQLoginIsUse','','','','True');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (193,0,'','','flowNumber','','','','222');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (194,0,'','','SubjectForAccout_1','','','','8,');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (196,0,'','','SysWorkTimeSpan','','','','10');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (210,0,'','','RegPoint','','','','100');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (211,0,'','','RegPointMax','','','','500');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (212,0,'','','PointConvert','','','','1000');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (229,0,'','','WeixinLoginIsUse','','','','True');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (256,0,'','','Qiniuyun_AccessKey','','','','w73mGtg3uNL_mv_bTtF4VVXeHZGjI8gCmVW5hM4h');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (257,0,'','','Qiniuyun_SecretKey','','','','FNVO1yJTM9mvSOEZbiLBiqcsa_uQeH2o4Wm6nHIG');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (258,0,'','','Qiniuyun_pace','','','','ceshi5');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (259,0,'','','Qiniuyun_Protocol','','','','http');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (260,0,'','','Qiniuyun_Snapshot','','','','pili-snapshot.zhibo.weisha100.cn');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (261,0,'','','Qiniuyun_Vod','','','','pili-vod.zhibo.weisha100.cn');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (262,0,'','','LLM_aliyun_APIKey','阿里云百炼','','','');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (263,0,'','','LLM_aliyun_model','','','','qwen-turbo-latest');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (264,0,'','','MultiOrgan','','','','1');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (255,0,'','','PlatInfo_intro','','','','');
INSERT INTO "SystemPara"("Sys_Id","Org_Id","Org_Name","Sys_Default","Sys_Key","Sys_ParaIntro","Sys_SelectUnit","Sys_Unit","Sys_Value") VALUES (9,0,'','','SystemName','','','','学习考试系统');


-- 创建表 Teacher --
DROP TABLE IF EXISTS "Teacher" CASCADE;
CREATE TABLE IF NOT EXISTS "Teacher"
(
	"Th_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_UID" character varying(100) COLLATE pg_catalog."default",
	"Dep_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default" NOT NULL DEFAULT '',
	"Th_AccName" character varying(50) COLLATE pg_catalog."default",
	"Th_AddrContact" character varying(255) COLLATE pg_catalog."default",
	"Th_Address" character varying(255) COLLATE pg_catalog."default",
	"Th_Age" integer NOT NULL DEFAULT 0,
	"Th_Anwser" character varying(255) COLLATE pg_catalog."default",
	"Th_Birthday" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Th_CodeNumber" character varying(50) COLLATE pg_catalog."default",
	"Th_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Th_Education" character varying(255) COLLATE pg_catalog."default",
	"Th_Email" character varying(50) COLLATE pg_catalog."default",
	"Th_Gender" integer NOT NULL DEFAULT 0,
	"Th_IDCardNumber" character varying(50) COLLATE pg_catalog."default",
	"Th_Intro" text,
	"Th_IsOpenMobi" boolean NOT NULL DEFAULT false,
	"Th_IsOpenPhone" boolean NOT NULL DEFAULT false,
	"Th_IsPass" boolean NOT NULL DEFAULT false,
	"Th_IsShow" boolean NOT NULL DEFAULT false,
	"Th_IsUse" boolean NOT NULL DEFAULT false,
	"Th_Job" character varying(255) COLLATE pg_catalog."default",
	"Th_LastTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Th_LinkMan" character varying(50) COLLATE pg_catalog."default",
	"Th_LinkManPhone" character varying(50) COLLATE pg_catalog."default",
	"Th_Major" character varying(255) COLLATE pg_catalog."default",
	"Th_Name" character varying(50) COLLATE pg_catalog."default",
	"Th_Nation" character varying(50) COLLATE pg_catalog."default",
	"Th_Native" character varying(255) COLLATE pg_catalog."default",
	"Th_Order" integer NOT NULL DEFAULT 0,
	"Th_Phone" character varying(50) COLLATE pg_catalog."default",
	"Th_PhoneMobi" character varying(50) COLLATE pg_catalog."default",
	"Th_Photo" character varying(255) COLLATE pg_catalog."default",
	"Th_Pinyin" character varying(50) COLLATE pg_catalog."default",
	"Th_Pw" character varying(100) COLLATE pg_catalog."default",
	"Th_Qq" character varying(50) COLLATE pg_catalog."default",
	"Th_Qus" character varying(255) COLLATE pg_catalog."default",
	"Th_RegTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Th_Score" integer NOT NULL DEFAULT 0,
	"Th_Signature" character varying(255) COLLATE pg_catalog."default",
	"Th_Title" character varying(100) COLLATE pg_catalog."default",
	"Th_ViewNum" integer NOT NULL DEFAULT 0,
	"Th_Weixin" character varying(100) COLLATE pg_catalog."default",
	"Th_Zip" character varying(50) COLLATE pg_catalog."default",
	"Ths_ID" integer NOT NULL DEFAULT 0,
	"Ths_Name" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_teacher PRIMARY KEY ("Th_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Teacher_Th_ID_seq" START WITH 29 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Teacher_Th_ID_seq" OWNED BY "Teacher"."Th_ID";
ALTER TABLE "Teacher" ALTER COLUMN "Th_ID" SET DEFAULT NEXTVAL('"Teacher_Th_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "Teacher_IX_Org_ID" ON "Teacher" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_AccName" ON "Teacher" USING btree ("Th_AccName" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_Sex" ON "Teacher" USING btree ("Th_Gender" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_IDCardNumber" ON "Teacher" USING btree ("Th_IDCardNumber" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_IsShow" ON "Teacher" USING btree ("Th_IsShow" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_IsUse" ON "Teacher" USING btree ("Th_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_Name" ON "Teacher" USING btree ("Th_Name" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_Phone" ON "Teacher" USING btree ("Th_Phone" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_PhoneMobi" ON "Teacher" USING btree ("Th_PhoneMobi" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Th_Pinyin" ON "Teacher" USING btree ("Th_Pinyin" ASC);
CREATE INDEX IF NOT EXISTS "Teacher_IX_Ths_ID" ON "Teacher" USING btree ("Ths_ID" ASC);
INSERT INTO "Teacher"("Th_ID","Ac_ID","Ac_UID","Dep_Id","Org_ID","Org_Name","Th_AccName","Th_AddrContact","Th_Address","Th_Age","Th_Anwser","Th_Birthday","Th_CodeNumber","Th_CrtTime","Th_Education","Th_Email","Th_Gender","Th_IDCardNumber","Th_Intro","Th_IsOpenMobi","Th_IsOpenPhone","Th_IsPass","Th_IsShow","Th_IsUse","Th_Job","Th_LastTime","Th_LinkMan","Th_LinkManPhone","Th_Major","Th_Name","Th_Nation","Th_Native","Th_Order","Th_Phone","Th_PhoneMobi","Th_Photo","Th_Pinyin","Th_Pw","Th_Qq","Th_Qus","Th_RegTime","Th_Score","Th_Signature","Th_Title","Th_ViewNum","Th_Weixin","Th_Zip","Ths_ID","Ths_Name") VALUES (28,2,'0f6305210623cffd6f966db6a3606a1c',0,4,'郑州微厦计算机科技有限公司','tester','','',1995,'','1995-03-06 16:00:00','','2016-11-26 09:40:41','31','',2,'410105199503071228','如今，WIFI已经成为我们日常生活中一个必不可少的元素，无论走到哪里你都会下意识的去用手机搜索无线信号，更有WIFI重度依赖症的用户坦言，没有WIFI的地方感觉都不能呼吸，事实上，现在无论是商家也好，公共区域也罢，都会提供WIFI信号，可是正如大家所知道，WIFI的覆盖能力始终是比较有限，而房屋结构复杂也是WIFI的直接杀手，有时候你就隔着一堵墙，却因为WIFI的信号问题让你跟世界离得那么远，所以，各种增强的方案都出现了，比如说多个路由器，这样的好处是信号会好，可是缺点很明显，信号之间的互相干扰会让上网的质量大打折扣，相比之下桥接的方案显得比较给力，首先是信号经过桥接后明显有增强，其次是单一信号融合并不会让你有去到哪里得用哪个WIFI的困扰，那么问题来了，你会选择传统路由器桥接还是更简便的方案进行桥接呢？如今，WIFI已经成为我们日常生活中一个必不可少的元素，无论走到哪里你都会下意识的去用手机搜索无线信号，更有WIFI重度依赖症的用户坦言，没有WIFI的地方感觉都不能呼吸，事实上，现在无论是商家也好，公共区域也罢，都会提供WIFI信号，可是正如大家所知道，WIFI的覆盖能力始终是比较有限，而房屋结构复杂也是WIFI的直接杀手，有时候你就隔着一堵墙，却因为WIFI的信号问题让你跟世界离得那么远，所以，各种增强的方案都出现了，比如说多个路由器，这样的好处是信号会好，可是缺点很明显，信号之间的互相干扰会让上网的质量大打折扣，相比之下桥接的方案显得比较给力，首先是信号经过桥接后明显有增强，其次是单一信号融合并不会让你有去到哪里得用哪个WIFI的困扰，那么问题来了，你会选择传统路由器桥接还是更简便的方案进行桥接呢？',true,false,true,false,true,'','2025-09-12 04:02:00','','','','韩晓梅','汉','河南省,郑州市,金水区',0,'','400 6015615','','HXM','e10adc3949ba59abbe56e057f20f883e','','','1752-12-31 15:48:34',0,'','',6,'','',1,'讲师');


-- 创建表 TeacherComment --
DROP TABLE IF EXISTS "TeacherComment" CASCADE;
CREATE TABLE IF NOT EXISTS "TeacherComment"
(
	"Thc_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Th_ID" integer NOT NULL DEFAULT 0,
	"Th_Name" character varying(50) COLLATE pg_catalog."default",
	"Thc_Comment" character varying(1000) COLLATE pg_catalog."default",
	"Thc_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Thc_Device" character varying(50) COLLATE pg_catalog."default",
	"Thc_IP" character varying(100) COLLATE pg_catalog."default",
	"Thc_IsShow" boolean NOT NULL DEFAULT false,
	"Thc_IsUse" boolean NOT NULL DEFAULT false,
	"Thc_Reply" character varying(1000) COLLATE pg_catalog."default",
	"Thc_Score" real NOT NULL DEFAULT 0,
	 CONSTRAINT key_teachercomment PRIMARY KEY ("Thc_ID")
);
CREATE SEQUENCE IF NOT EXISTS "TeacherComment_Thc_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "TeacherComment_Thc_ID_seq" OWNED BY "TeacherComment"."Thc_ID";
ALTER TABLE "TeacherComment" ALTER COLUMN "Thc_ID" SET DEFAULT NEXTVAL('"TeacherComment_Thc_ID_seq"'::regclass);



-- 创建表 TeacherHistory --
DROP TABLE IF EXISTS "TeacherHistory" CASCADE;
CREATE TABLE IF NOT EXISTS "TeacherHistory"
(
	"Thh_ID" integer NOT NULL DEFAULT 0,
	"Th_ID" integer NOT NULL DEFAULT 0,
	"Th_Name" character varying(50) COLLATE pg_catalog."default",
	"Thh_Compay" character varying(200) COLLATE pg_catalog."default",
	"Thh_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Thh_Education" character varying(200) COLLATE pg_catalog."default",
	"Thh_EndTime" TIMESTAMP WITH TIME ZONE,
	"Thh_Intro" text,
	"Thh_Job" character varying(200) COLLATE pg_catalog."default",
	"Thh_Major" character varying(200) COLLATE pg_catalog."default",
	"Thh_Post" character varying(200) COLLATE pg_catalog."default",
	"Thh_School" character varying(200) COLLATE pg_catalog."default",
	"Thh_StartTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Thh_Success" character varying(1000) COLLATE pg_catalog."default",
	"Thh_Theme" character varying(100) COLLATE pg_catalog."default",
	"Thh_Type" character varying(50) COLLATE pg_catalog."default",
	 CONSTRAINT key_teacherhistory PRIMARY KEY ("Thh_ID")
);
CREATE SEQUENCE IF NOT EXISTS "TeacherHistory_Thh_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "TeacherHistory_Thh_ID_seq" OWNED BY "TeacherHistory"."Thh_ID";
ALTER TABLE "TeacherHistory" ALTER COLUMN "Thh_ID" SET DEFAULT NEXTVAL('"TeacherHistory_Thh_ID_seq"'::regclass);



-- 创建表 TeacherSort --
DROP TABLE IF EXISTS "TeacherSort" CASCADE;
CREATE TABLE IF NOT EXISTS "TeacherSort"
(
	"Ths_ID" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Ths_Count" integer NOT NULL DEFAULT 0,
	"Ths_Intro" text,
	"Ths_IsDefault" boolean NOT NULL DEFAULT false,
	"Ths_IsUse" boolean NOT NULL DEFAULT false,
	"Ths_Name" character varying(255) COLLATE pg_catalog."default",
	"Ths_Order" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_teachersort PRIMARY KEY ("Ths_ID")
);
CREATE SEQUENCE IF NOT EXISTS "TeacherSort_Ths_ID_seq" START WITH 8 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "TeacherSort_Ths_ID_seq" OWNED BY "TeacherSort"."Ths_ID";
ALTER TABLE "TeacherSort" ALTER COLUMN "Ths_ID" SET DEFAULT NEXTVAL('"TeacherSort_Ths_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "TeacherSort_IX_Org_ID" ON "TeacherSort" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "TeacherSort_IX_Ths_Count" ON "TeacherSort" USING btree ("Ths_Count" ASC);
CREATE INDEX IF NOT EXISTS "TeacherSort_IX_Ths_IsUse" ON "TeacherSort" USING btree ("Ths_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "TeacherSort_IX_Ths_Name" ON "TeacherSort" USING btree ("Ths_Name" ASC);
CREATE INDEX IF NOT EXISTS "TeacherSort_IX_Ths_Tax" ON "TeacherSort" USING btree ("Ths_Order" ASC);
INSERT INTO "TeacherSort"("Ths_ID","Org_ID","Org_Name","Ths_Count","Ths_Intro","Ths_IsDefault","Ths_IsUse","Ths_Name","Ths_Order") VALUES (1,4,'郑州微厦计算机科技有限公司',0,'中级（讲师、中学一级教师、小学高级教师、实验师）',true,true,'讲师',2);
INSERT INTO "TeacherSort"("Ths_ID","Org_ID","Org_Name","Ths_Count","Ths_Intro","Ths_IsDefault","Ths_IsUse","Ths_Name","Ths_Order") VALUES (4,4,'郑州微厦计算机科技有限公司',0,'初级（助教、助理讲师、教员、中学二级教师、中学三级教师、小学一级教师、小学二级教师、助理实验师、实验员）',false,true,'助教',1);
INSERT INTO "TeacherSort"("Ths_ID","Org_ID","Org_Name","Ths_Count","Ths_Intro","Ths_IsDefault","Ths_IsUse","Ths_Name","Ths_Order") VALUES (5,4,'郑州微厦计算机科技有限公司',0,'副高（副教授、中学高级教师、高级讲师、高级实验师）',false,true,'副教授',3);
INSERT INTO "TeacherSort"("Ths_ID","Org_ID","Org_Name","Ths_Count","Ths_Intro","Ths_IsDefault","Ths_IsUse","Ths_Name","Ths_Order") VALUES (6,4,'郑州微厦计算机科技有限公司',0,'正高级（教授、中学研究员级教师）',false,true,'正教授',4);
INSERT INTO "TeacherSort"("Ths_ID","Org_ID","Org_Name","Ths_Count","Ths_Intro","Ths_IsDefault","Ths_IsUse","Ths_Name","Ths_Order") VALUES (7,4,'郑州微厦计算机科技有限公司',0,'',false,false,'金牌大师',5);


-- 创建表 Teacher_Course --
DROP TABLE IF EXISTS "Teacher_Course" CASCADE;
CREATE TABLE IF NOT EXISTS "Teacher_Course"
(
	"Thc_ID" integer NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Th_ID" integer NOT NULL DEFAULT 0,
	 CONSTRAINT key_teacher_course PRIMARY KEY ("Thc_ID")
);
CREATE SEQUENCE IF NOT EXISTS "Teacher_Course_Thc_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "Teacher_Course_Thc_ID_seq" OWNED BY "Teacher_Course"."Thc_ID";
ALTER TABLE "Teacher_Course" ALTER COLUMN "Thc_ID" SET DEFAULT NEXTVAL('"Teacher_Course_Thc_ID_seq"'::regclass);



-- 创建表 TestPaper --
DROP TABLE IF EXISTS "TestPaper" CASCADE;
CREATE TABLE IF NOT EXISTS "TestPaper"
(
	"Tp_Id" bigint NOT NULL DEFAULT 0,
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Cou_Name" character varying(100) COLLATE pg_catalog."default",
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Sbj_Name" character varying(255) COLLATE pg_catalog."default",
	"Th_ID" integer NOT NULL DEFAULT 0,
	"Th_Name" character varying(255) COLLATE pg_catalog."default",
	"Tp_Author" character varying(50) COLLATE pg_catalog."default",
	"Tp_Count" integer NOT NULL DEFAULT 0,
	"Tp_CrtTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Tp_DeleteTime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Tp_Diff" integer NOT NULL DEFAULT 0,
	"Tp_Diff2" integer NOT NULL DEFAULT 0,
	"Tp_FromConfig" text,
	"Tp_FromType" integer NOT NULL DEFAULT 0,
	"Tp_Intro" text,
	"Tp_IsBuild" boolean NOT NULL DEFAULT false,
	"Tp_IsDeleted" boolean NOT NULL DEFAULT false,
	"Tp_IsFinal" boolean NOT NULL DEFAULT false,
	"Tp_IsManual" boolean NOT NULL DEFAULT false,
	"Tp_IsRec" boolean NOT NULL DEFAULT false,
	"Tp_IsUse" boolean NOT NULL DEFAULT false,
	"Tp_Lasttime" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"Tp_Logo" character varying(255) COLLATE pg_catalog."default",
	"Tp_Name" character varying(255) COLLATE pg_catalog."default",
	"Tp_PassScore" integer NOT NULL DEFAULT 0,
	"Tp_Remind" text,
	"Tp_Span" integer NOT NULL DEFAULT 0,
	"Tp_SubName" character varying(255) COLLATE pg_catalog."default",
	"Tp_Total" integer NOT NULL DEFAULT 0,
	"Tp_Type" integer NOT NULL DEFAULT 0,
	"Tp_UID" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_testpaper PRIMARY KEY ("Tp_Id")
);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_Cou_ID" ON "TestPaper" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_Org_ID" ON "TestPaper" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_Sbj_ID" ON "TestPaper" USING btree ("Sbj_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_Tp_CrtTime" ON "TestPaper" USING btree ("Tp_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_DeleteTime" ON "TestPaper" USING btree ("Tp_DeleteTime" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_Tp_Diff" ON "TestPaper" USING btree ("Tp_Diff" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_IsDeleted" ON "TestPaper" USING btree ("Tp_IsDeleted" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_Tp_IsManual" ON "TestPaper" USING btree ("Tp_IsManual" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_Tp_IsUse" ON "TestPaper" USING btree ("Tp_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "TestPaper_IX_Tp_Name" ON "TestPaper" USING btree ("Tp_Name" ASC);


-- 创建表 TestPaperItem --
DROP TABLE IF EXISTS "TestPaperItem" CASCADE;
CREATE TABLE IF NOT EXISTS "TestPaperItem"
(
	"TPI_ID" integer NOT NULL DEFAULT 0,
	"Ol_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"TPI_Count" integer NOT NULL DEFAULT 0,
	"TPI_Number" integer NOT NULL DEFAULT 0,
	"TPI_Percent" integer NOT NULL DEFAULT 0,
	"TPI_Type" integer NOT NULL DEFAULT 0,
	"TPI_TypeName" character varying(1000) COLLATE pg_catalog."default",
	"Tp_Id" bigint NOT NULL DEFAULT 0,
	 CONSTRAINT key_testpaperitem PRIMARY KEY ("TPI_ID")
);
CREATE SEQUENCE IF NOT EXISTS "TestPaperItem_TPI_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "TestPaperItem_TPI_ID_seq" OWNED BY "TestPaperItem"."TPI_ID";
ALTER TABLE "TestPaperItem" ALTER COLUMN "TPI_ID" SET DEFAULT NEXTVAL('"TestPaperItem_TPI_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaTestPagerItem_PK" ON "TestPaperItem" USING btree ("TPI_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestPaperItem_aaaaaTestPagerItem_PK" ON "TestPaperItem" USING btree ("TPI_ID" ASC);


-- 创建表 TestPaperQues --
DROP TABLE IF EXISTS "TestPaperQues" CASCADE;
CREATE TABLE IF NOT EXISTS "TestPaperQues"
(
	"Tq_Id" integer NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Qk_Id" integer,
	"Tp_Id" bigint NOT NULL DEFAULT 0,
	"Tq_Number" real,
	"Tq_Percent" integer,
	"Tq_Type" integer,
	 CONSTRAINT key_testpaperques PRIMARY KEY ("Tq_Id")
);
CREATE SEQUENCE IF NOT EXISTS "TestPaperQues_Tq_Id_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "TestPaperQues_Tq_Id_seq" OWNED BY "TestPaperQues"."Tq_Id";
ALTER TABLE "TestPaperQues" ALTER COLUMN "Tq_Id" SET DEFAULT NEXTVAL('"TestPaperQues_Tq_Id_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaTestPaperQues_PK" ON "TestPaperQues" USING btree ("Tq_Id" ASC);
CREATE INDEX IF NOT EXISTS "TestPaperQues_aaaaaTestPaperQues_PK" ON "TestPaperQues" USING btree ("Tq_Id" ASC);


-- 创建表 TestResults --
DROP TABLE IF EXISTS "TestResults" CASCADE;
CREATE TABLE IF NOT EXISTS "TestResults"
(
	"Tr_ID" integer NOT NULL DEFAULT 0,
	"Ac_Gender" integer NOT NULL DEFAULT 0,
	"Ac_ID" integer NOT NULL DEFAULT 0,
	"Ac_Name" character varying(255) COLLATE pg_catalog."default",
	"Cou_ID" bigint NOT NULL DEFAULT 0,
	"Org_ID" integer NOT NULL DEFAULT 0,
	"Org_Name" character varying(255) COLLATE pg_catalog."default",
	"Sbj_ID" bigint NOT NULL DEFAULT 0,
	"Sbj_Name" character varying(255) COLLATE pg_catalog."default",
	"St_IDCardNumber" character varying(50) COLLATE pg_catalog."default",
	"Sts_ID" bigint NOT NULL DEFAULT 0,
	"Sts_Name" character varying(255) COLLATE pg_catalog."default",
	"Tp_Id" bigint NOT NULL DEFAULT 0,
	"Tp_Name" character varying(255) COLLATE pg_catalog."default",
	"Tr_Colligate" real,
	"Tr_CrtTime" TIMESTAMP WITH TIME ZONE,
	"Tr_Draw" real,
	"Tr_IP" character varying(255) COLLATE pg_catalog."default",
	"Tr_IsSubmit" boolean NOT NULL DEFAULT false,
	"Tr_Mac" character varying(255) COLLATE pg_catalog."default",
	"Tr_Name" character varying(255) COLLATE pg_catalog."default",
	"Tr_Results" text,
	"Tr_Score" real NOT NULL DEFAULT 0,
	"Tr_ScoreFinal" real,
	"Tr_UID" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_testresults PRIMARY KEY ("Tr_ID")
);
CREATE SEQUENCE IF NOT EXISTS "TestResults_Tr_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "TestResults_Tr_ID_seq" OWNED BY "TestResults"."Tr_ID";
ALTER TABLE "TestResults" ALTER COLUMN "Tr_ID" SET DEFAULT NEXTVAL('"TestResults_Tr_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "TestResults_IX_Ac_ID" ON "TestResults" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_Ac_Name" ON "TestResults" USING btree ("Ac_Name" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_Cou_ID" ON "TestResults" USING btree ("Cou_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_Org_ID" ON "TestResults" USING btree ("Org_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_Sbj_ID" ON "TestResults" USING btree ("Sbj_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_St_IDCardNumber" ON "TestResults" USING btree ("St_IDCardNumber" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_Tp_Id" ON "TestResults" USING btree ("Tp_Id" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_Tp_Name" ON "TestResults" USING btree ("Tp_Name" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_Tr_CrtTime" ON "TestResults" USING btree ("Tr_CrtTime" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaTestResults_PK" ON "TestResults" USING btree ("Tr_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_aaaaaTestResults_PK" ON "TestResults" USING btree ("Tr_ID" ASC);
CREATE INDEX IF NOT EXISTS "TestResults_IX_Tr_Score" ON "TestResults" USING btree ("Tr_Score" ASC);


-- 创建表 ThirdpartyAccounts --
DROP TABLE IF EXISTS "ThirdpartyAccounts" CASCADE;
CREATE TABLE IF NOT EXISTS "ThirdpartyAccounts"
(
	"Ta_ID" integer NOT NULL DEFAULT 0,
	"Ac_ID" bigint NOT NULL DEFAULT 0,
	"Ta_Headimgurl" character varying(500) COLLATE pg_catalog."default",
	"Ta_NickName" character varying(255) COLLATE pg_catalog."default",
	"Ta_Openid" character varying(255) COLLATE pg_catalog."default",
	"Ta_Tag" character varying(100) COLLATE pg_catalog."default",
	 CONSTRAINT key_thirdpartyaccounts PRIMARY KEY ("Ta_ID")
);
CREATE SEQUENCE IF NOT EXISTS "ThirdpartyAccounts_Ta_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "ThirdpartyAccounts_Ta_ID_seq" OWNED BY "ThirdpartyAccounts"."Ta_ID";
ALTER TABLE "ThirdpartyAccounts" ALTER COLUMN "Ta_ID" SET DEFAULT NEXTVAL('"ThirdpartyAccounts_Ta_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "ThirdpartyAccounts_IX_Ac_ID" ON "ThirdpartyAccounts" USING btree ("Ac_ID" ASC);
CREATE INDEX IF NOT EXISTS "ThirdpartyAccounts_IX_ACID_Tag" ON "ThirdpartyAccounts" USING btree ("Ac_ID" ASC,"Ta_Tag" ASC);
CREATE INDEX IF NOT EXISTS "aaaaaThirdpartyAccounts_PK" ON "ThirdpartyAccounts" USING btree ("Ta_ID" ASC);
CREATE INDEX IF NOT EXISTS "ThirdpartyAccounts_aaaaaThirdpartyAccounts_PK" ON "ThirdpartyAccounts" USING btree ("Ta_ID" ASC);
CREATE INDEX IF NOT EXISTS "ThirdpartyAccounts_IX_Ta_Openid" ON "ThirdpartyAccounts" USING btree ("Ta_Openid" ASC);
CREATE INDEX IF NOT EXISTS "ThirdpartyAccounts_IX_Ta_Tag" ON "ThirdpartyAccounts" USING btree ("Ta_Tag" ASC);


-- 创建表 ThirdpartyLogin --
DROP TABLE IF EXISTS "ThirdpartyLogin" CASCADE;
CREATE TABLE IF NOT EXISTS "ThirdpartyLogin"
(
	"Tl_ID" integer NOT NULL DEFAULT 0,
	"Tl_APPID" character varying(255) COLLATE pg_catalog."default",
	"Tl_Account" character varying(255) COLLATE pg_catalog."default",
	"Tl_Config" text,
	"Tl_Domain" character varying(500) COLLATE pg_catalog."default",
	"Tl_IsRegister" boolean NOT NULL DEFAULT false,
	"Tl_IsUse" boolean NOT NULL DEFAULT false,
	"Tl_Name" character varying(255) COLLATE pg_catalog."default",
	"Tl_Order" integer NOT NULL DEFAULT 0,
	"Tl_Returl" character varying(1000) COLLATE pg_catalog."default",
	"Tl_Secret" text,
	"Tl_Tag" character varying(255) COLLATE pg_catalog."default",
	 CONSTRAINT key_thirdpartylogin PRIMARY KEY ("Tl_ID")
);
CREATE SEQUENCE IF NOT EXISTS "ThirdpartyLogin_Tl_ID_seq" START WITH 1 INCREMENT BY 1 MINVALUE 1  MAXVALUE 9223372036854775807  CYCLE;
ALTER SEQUENCE IF EXISTS "ThirdpartyLogin_Tl_ID_seq" OWNED BY "ThirdpartyLogin"."Tl_ID";
ALTER TABLE "ThirdpartyLogin" ALTER COLUMN "Tl_ID" SET DEFAULT NEXTVAL('"ThirdpartyLogin_Tl_ID_seq"'::regclass);

CREATE INDEX IF NOT EXISTS "aaaaaThirdpartyLogin_PK" ON "ThirdpartyLogin" USING btree ("Tl_ID" ASC);
CREATE INDEX IF NOT EXISTS "ThirdpartyLogin_aaaaaThirdpartyLogin_PK" ON "ThirdpartyLogin" USING btree ("Tl_ID" ASC);
CREATE INDEX IF NOT EXISTS "ThirdpartyLogin_IX_Tl_IsUse" ON "ThirdpartyLogin" USING btree ("Tl_IsUse" ASC);
CREATE INDEX IF NOT EXISTS "ThirdpartyLogin_IX_Tl_Tag" ON "ThirdpartyLogin" USING btree ("Tl_Tag" ASC);
