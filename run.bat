
@echo off
chcp 65001 > nul
setlocal

cd /d "%~dp0"

set "PYTHON=%~dp0.venv\Scripts\python.exe"

echo =======================================================
echo       ЛАБОРАТОРНАЯ РАБОТА - ВАРИАНТ 14
echo =======================================================
echo.

if not exist "%PYTHON%" (
    echo [ОШИБКА] Не найден Python в папке .venv!
    pause
    exit /b 1
)

if not exist "output" mkdir "output"

echo Версия Python:
"%PYTHON%" --version
echo.

REM =======================================================
REM ЭТАП 1-2. ТЕСТИРОВАНИЕ АССЕМБЛЕРА
REM =======================================================

echo [ЭТАП 1-2] Проверка команд по спецификации УВМ...

"%PYTHON%" "src\Assembeler.py" "tests\examplesspec tests.csv" "output\spec_test.bin" --test
if errorlevel 1 goto error

echo.
echo [УСПЕХ] Этапы 1-2 завершены.
echo.

REM =======================================================
REM ЭТАП 3. ОПЕРАЦИИ С ПАМЯТЬЮ
REM =======================================================

echo [ЭТАП 3] Копирование массива...

if exist "tests\copy_array.csv" (
    "%PYTHON%" "src\Assembeler.py" "tests\copy_array.csv" "output\copy.bin"
    if errorlevel 1 goto error

    echo Запуск интерпретатора...
    "%PYTHON%" "src\intepretator.py" "output\copy.bin" "output\copy_dump.xml" "300:305"
    if errorlevel 1 goto error

    echo [УСПЕХ] Копирование массива завершено.
) else (
    echo [ПРОПУСК] Файл tests\copy_array.csv не найден.
)

echo.

REM =======================================================
REM ЭТАП 4. ОПЕРАЦИЯ SQRT
REM =======================================================

echo [ЭТАП 4] Проверка операции SQRT...

"%PYTHON%" "src\Assembeler.py" "tests\examples_sqrt_test.csv" "output\sqrt.bin"
if errorlevel 1 goto error

echo Запуск интерпретатора...
"%PYTHON%" "src\intepretator.py" "output\sqrt.bin" "output\sqrt_dump.xml" "200:206"
if errorlevel 1 goto error

echo [УСПЕХ] Этап 4 завершен.
echo.

REM =======================================================
REM ЭТАП 5. ОБРАБОТКА ВЕКТОРОВ
REM =======================================================

echo [ЭТАП 5] Обработка векторов длины 8...
echo.

echo ---------------------------------------
echo ВЕКТОР КВАДРАТОВ
echo ---------------------------------------

"%PYTHON%" "src\Assembeler.py" "tests\examplesvec_squares.csv" "output\vec_sq.bin"
if errorlevel 1 goto error

"%PYTHON%" "src\intepretator.py" "output\vec_sq.bin" "output\vec_sq_dump.xml" "200:208"
if errorlevel 1 goto error

echo.

echo ---------------------------------------
echo ВЕКТОР СОТЕН
echo ---------------------------------------

"%PYTHON%" "src\Assembeler.py" "tests\examplesvec_hundreds.csv" "output\vec_hund.bin"
if errorlevel 1 goto error

"%PYTHON%" "src\intepretator.py" "output\vec_hund.bin" "output\vec_hund_dump.xml" "300:308"
if errorlevel 1 goto error

echo.

echo ---------------------------------------
echo СМЕШАННЫЙ ВЕКТОР
echo ---------------------------------------

"%PYTHON%" "src\Assembeler.py" "tests\examplesvec_mixed.csv" "output\vec_mix.bin"
if errorlevel 1 goto error

"%PYTHON%" "src\intepretator.py" "output\vec_mix.bin" "output\vec_mix_dump.xml" "400:408"
if errorlevel 1 goto error

echo.
echo [УСПЕХ] Этап 5 завершен.

REM =======================================================
REM АВТОМАТИЧЕСКИЕ ТЕСТЫ
REM =======================================================

echo.
echo =======================================================
echo          АВТОМАТИЧЕСКОЕ ТЕСТИРОВАНИЕ
echo =======================================================
echo.

"%PYTHON%" -m unittest discover -s src -v
if errorlevel 1 goto error

REM =======================================================
REM ЗАВЕРШЕНИЕ
REM =======================================================

echo.
echo =======================================================
echo       ВСЕ ЭТАПЫ УСПЕШНО ЗАВЕРШЕНЫ!
echo =======================================================
echo.
echo Результаты сохранены в папке output.
echo.
pause
exit /b 0

:error
echo.
echo =======================================================
echo              ОБНАРУЖЕНА ОШИБКА!
echo =======================================================
echo Проверь сообщения выше.
echo Выполнение остановлено.
echo.
pause
exit /b 1
