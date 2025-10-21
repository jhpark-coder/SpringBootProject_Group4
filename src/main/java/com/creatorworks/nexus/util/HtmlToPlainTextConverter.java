package com.creatorworks.nexus.util;

/**
 * HTML을 순수 텍스트로 변환하는 유틸리티 클래스
 * 검색 최적화를 위해 HTML 태그를 제거하고 순수 텍스트만 추출합니다.
 */
public class HtmlToPlainTextConverter {

    /**
     * HTML 문자열에서 모든 태그를 제거하고 순수 텍스트만 반환합니다.
     * @param html HTML 문자열
     * @return 순수 텍스트
     */
    public static String convert(String html) {
        if (html == null || html.trim().isEmpty()) {
            return "";
        }

        return html
                // HTML 태그 제거
                .replaceAll("<[^>]+>", "")
                // HTML 엔티티 디코딩
                .replace("&nbsp;", " ")
                .replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&amp;", "&")
                .replace("&quot;", "\"")
                .replace("&#39;", "'")
                // 연속된 공백을 하나로
                .replaceAll("\\s+", " ")
                // 앞뒤 공백 제거
                .trim();
    }
}
