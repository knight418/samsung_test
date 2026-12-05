@echo off
chcp 65001 > nul
cd /d "%~dp0"

echo ============================================================
echo   삼성닷컴 냉장고 전체 상품 수집
echo ============================================================
echo.
echo   - 실행 파일 : 삼성닷컴_ProductDB.ipynb
echo   - 결과 파일 : 삼성닷컴_ProductDB.xlsx
echo   - 수집 중에는 크롬 창이 자동으로 열리고 움직입니다.
echo     창을 닫거나 클릭하지 마세요.
echo   - 중간 저장 : 삼성닷컴_ProductDB_partial.xlsx
echo.
echo   시작하려면 아무 키나 누르세요. (취소: 창 닫기)
pause > nul

echo.
echo [수집 시작] %date% %time%
echo 상품 수가 많아 몇 분 이상 걸릴 수 있습니다. 잠시 기다려 주세요...
echo.

jupyter nbconvert --to notebook --execute --inplace "삼성닷컴_ProductDB.ipynb" --ExecutePreprocessor.timeout=-1

echo.
if %errorlevel%==0 (
    echo [수집 완료] %date% %time%
    echo 결과 파일: %~dp0삼성닷컴_ProductDB.xlsx
) else (
    echo [오류] 수집 중 문제가 발생했습니다.
    echo 위의 오류 메시지를 확인하세요.
    echo 중간 저장 파일이 있으면 삼성닷컴_ProductDB_partial.xlsx 를 확인하세요.
)
echo.
echo 창을 닫으려면 아무 키나 누르세요.
pause > nul
