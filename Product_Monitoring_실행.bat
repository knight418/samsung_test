@echo off
chcp 65001 > nul
cd /d "%~dp0"

echo ============================================================
echo   삼성닷컴 냉장고 신규 / 단종 모니터링
echo ============================================================
echo.
echo   - 실행 파일 : Product_Monitoring.ipynb
echo   - 잠시 후 브라우저에 쥬피터가 열립니다.
echo.
echo   [실행 방법]
echo     쥬피터 상단 메뉴  Run  -^>  Run All Cells
echo     (또는  Kernel  -^>  Restart Kernel and Run All Cells)
echo.
echo   - 각 셀 아래에 진행 상황이 표시됩니다. (약 10분 소요)
echo   - 수집 중에는 크롬 창이 자동으로 열리고 움직입니다.
echo     크롬 창을 닫거나 클릭하지 마세요.
echo   - 결과
echo       변경 있음 : 삼성닷컴Product_DB연_월_일.xlsx 생성
echo       변경 기록 : 변경사항\변경사항.xlsx
echo.
echo   [주의] 이 검은 창을 닫으면 쥬피터가 종료됩니다.
echo          수집이 끝난 뒤에 닫으세요.
echo ============================================================
echo.

jupyter notebook "Product_Monitoring.ipynb"

echo.
echo 쥬피터가 종료되었습니다. 창을 닫으려면 아무 키나 누르세요.
pause > nul
