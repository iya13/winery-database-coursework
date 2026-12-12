# Данные в CSV

В папке находятся данные из [insert_data_new.sql](../sql/insert_data_new.sql) в формате CSV: по 20 строк для каждой из 11 таблиц. Их можно просматривать отдельно или использовать для импорта. Для загрузки через SQL достаточно выполнить файл вставок целиком.

## Формат

- Кодировка UTF-8 без BOM, разделитель — запятая.
- Первая строка — названия столбцов.
- `\N` обозначает SQL NULL.
- Даты записаны как `YYYY-MM-DD`, дробная часть чисел отделяется точкой.
- В файлах сохранены ID из SQL-вставок.

В Excel файлы можно открыть через «Данные → Из текста/CSV», выбрав UTF-8 и разделитель «запятая».

## Источники

[Wine Reviews — Zack Thoutt](https://www.kaggle.com/datasets/zynicide/wine-reviews), лицензия [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). С этим набором связана часть названий производителей, регионов и сортов. Точная исходная выборка и скрипт обработки не сохранены. Производители использованы в таблице `vineyards`, а площади добавлены для учебного проекта.

[Wine Quality — Cortez и соавторы, 2009](https://doi.org/10.24432/C56S3T), лицензия [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Набор также опубликован на Kaggle как [Red Wine Quality](https://www.kaggle.com/datasets/uciml/red-wine-quality-cortez-et-al-2009). Значения крепости совпадают с первыми 20 строками столбца `alcohol` в исходном [winequality-red.csv](https://archive.ics.uci.edu/ml/machine-learning-databases/wine-quality/winequality-red.csv). Названия `UCI Red Wine Sample` добавлены в проекте.

Клиенты, заказы, склады, производственные показатели и связи между записями добавлены для учебных задач. Образцы UCI не связаны с производителями Wine Reviews в исходных наборах.
