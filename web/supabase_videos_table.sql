-- nihongo-master 영상 관리 테이블
-- Supabase 대시보드 SQL Editor에서 실행

-- 영상 링크 테이블
CREATE TABLE IF NOT EXISTS videos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  url TEXT NOT NULL,
  thumbnail TEXT,
  duration TEXT,
  category TEXT NOT NULL DEFAULT '학습',
  tags TEXT[] DEFAULT '{}',
  sort_order INTEGER DEFAULT 0,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 인덱스
CREATE INDEX IF NOT EXISTS idx_videos_category ON videos(category);
CREATE INDEX IF NOT EXISTS idx_videos_active ON videos(is_active);
CREATE INDEX IF NOT EXISTS idx_videos_sort ON videos(sort_order);

-- RLS 정책 (모든 사용자 접근 허용)
ALTER TABLE videos ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Allow all for videos" ON videos FOR ALL USING (true) WITH CHECK (true);

-- updated_at 자동 갱신 트리거
CREATE TRIGGER update_videos_updated_at
  BEFORE UPDATE ON videos
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();

-- 초기 데이터 삽입 (기존 하드코딩된 영상)
INSERT INTO videos (title, description, url, duration, category, tags, sort_order)
VALUES (
  '일본어 학습 영상',
  '일본어 학습에 도움이 되는 영상입니다.',
  'https://www.youtube.com/watch?v=lFAugu0X5JM&t=23680s',
  '6:34:40',
  '학습',
  ARRAY['일본어', '학습', '종합'],
  1
)
ON CONFLICT DO NOTHING;
