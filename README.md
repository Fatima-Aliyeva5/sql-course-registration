# SQL Course Registration

Müəlliflər:
- Fatima Aliyeva, Tələbə ID: M2026200793
- Mehriban Isagova, Tələbə ID: M2026200794
- Agazade Vefa, Tələbə ID: M2026200779



DBMS: PostgreSQL

## Fayllar

1. `normalization.pdf`: anomaliyalar və 1NF → 2NF → 3NF addımları.
2. `er_diagram.png`: son sxemin ER diaqramı.
3. `schema.sql`: cədvəlləri yaradır (əvvəl köhnələrini silir).
4. `data.sql`: nümunə məlumatları daxil edir.
5. `queries.sql`: Q1-Q12 sorğuları.


## Faylların işləmə ardıcıllığı:

Boş PostgreSQL bazası yaradın və faylları bu ardıcıllıqla işlədin:

```
createdb course_registration
psql -d course_registration -f schema.sql
psql -d course_registration -f data.sql
psql -d course_registration -f queries.sql
```

