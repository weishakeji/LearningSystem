/*机构等级中，增加参数配置项*/
ALTER TABLE "OrganLevel" ADD COLUMN "Olv_Config" text COLLATE "pg_catalog"."default" DEFAULT '';