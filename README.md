# samsung_test

쇼핑몰 웹수집 프로젝트의 GitHub 연동 테스트용 샘플 문서입니다.

## 프로젝트 개요

Selenium 으로 삼성닷컴과 주요 쇼핑몰의 상품 정보를 수집합니다.

| 노트북 | 내용 |
|---|---|
| `삼성닷컴_테스트.ipynb` | 삼성닷컴 냉장고 페이지에서 상품 1개 수집 (용량·옵션 조합별) |
| `삼성닷컴_ProductDB.ipynb` | 삼성닷컴 냉장고 전체 상품 수집 → `삼성닷컴_ProductDB.xlsx` |
| `Product_Monitoring.ipynb` | 신규 / 단종 모니터링 (주기 실행용) → `변경사항/변경사항.xlsx` |
| `11번가/11번가_수집.ipynb` | 오늘자 신규 상품을 11번가에서 검색해 상위 3개 수집 |

## 실행 환경

- Python 3.11
- selenium, undetected-chromedriver, pandas, openpyxl
- Chrome

## 비고

- 수집 결과(`*.xlsx`)는 저장소에 올리지 않습니다.
