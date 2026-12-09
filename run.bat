@echo off
setlocal

echo === Запуск тестов ===
python -m unittest discover -p "test_*.py" -v

echo === Сборка примера ===
python Assembeler.py examples/spec_tests.csv out.bin --test

echo === Выполнение в ВМ ===
python intepretator.py out.bin dump.xml 0:100

echo === Кое что ещё ===
python Assembeler.py source.csv output.bin [--test]

echo === Готово ===
pause