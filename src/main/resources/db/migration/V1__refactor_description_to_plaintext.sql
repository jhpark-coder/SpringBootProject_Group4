-- Product 테이블 마이그레이션
-- Step 1: plainTextContent 컬럼 추가
ALTER TABLE product ADD COLUMN plain_text_content TEXT NULL COMMENT '검색용 순수 텍스트';

-- Step 2: 기존 description HTML을 plainText로 변환해서 복사
-- (HTML 태그 제거 로직은 간단하게 구현)
UPDATE product
SET plain_text_content = REGEXP_REPLACE(
    REGEXP_REPLACE(description, '<[^>]+>', ''),  -- HTML 태그 제거
    '\\s+', ' '  -- 연속된 공백을 하나로
)
WHERE description IS NOT NULL;

-- Step 3: description 컬럼 삭제
ALTER TABLE product DROP COLUMN description;

-- Auction 테이블 마이그레이션
-- Step 1: plainTextContent 컬럼 추가
ALTER TABLE auction ADD COLUMN plain_text_content TEXT NULL COMMENT '검색용 순수 텍스트';

-- Step 2: 기존 description HTML을 plainText로 변환해서 복사
UPDATE auction
SET plain_text_content = REGEXP_REPLACE(
    REGEXP_REPLACE(description, '<[^>]+>', ''),  -- HTML 태그 제거
    '\\s+', ' '  -- 연속된 공백을 하나로
)
WHERE description IS NOT NULL;

-- Step 3: description 컬럼 삭제
ALTER TABLE auction DROP COLUMN description;

-- 마이그레이션 완료 로그
-- 이 마이그레이션은 description 컬럼을 plainTextContent로 대체합니다.
-- 기존 HTML 데이터는 태그가 제거된 순수 텍스트로 변환됩니다.
