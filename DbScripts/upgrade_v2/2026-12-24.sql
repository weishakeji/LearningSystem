/*为单点登录的表，增加是否验证来源的选项*/
-- 1. 先添加可空列（不带默认值，避免对已有行产生隐式填充）
ALTER TABLE "SingleSignOn" ADD COLUMN "SSO_IsChkSource" BOOLEAN;
-- 2. 显式更新已有记录
UPDATE "SingleSignOn" SET "SSO_IsChkSource" = TRUE WHERE "SSO_IsChkSource" IS NULL;
-- 3. 再补上默认值和非空约束
ALTER TABLE "SingleSignOn" ALTER COLUMN "SSO_IsChkSource" SET DEFAULT TRUE;
ALTER TABLE "SingleSignOn" ALTER COLUMN "SSO_IsChkSource" SET NOT NULL;

/*为单点登录的表，增加一个临时值*/
ALTER TABLE "SingleSignOn" ADD COLUMN "SSO_Nonce" BIGINT;
UPDATE "SingleSignOn" SET "SSO_Nonce" = 0 WHERE "SSO_Nonce" IS NULL;
ALTER TABLE "SingleSignOn" ALTER COLUMN "SSO_Nonce" SET NOT NULL;