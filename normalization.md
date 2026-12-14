\# Normalization



* Mövcud dizaynın problemləri



\- Daxil etmə anomaliyası

Məsələn, yeni bir course əlavə olunacaq, amma hələ heç bir tələbə ora yazılmayıbsa biz bu kursu cədvələ əlavə edə bilməyəcəyik çünki "Student ID", "Student Name", "Student Email", "Phones" sütünları boş qalacaq. Yəni kurs tələbə yoxdursa saxlanıla bilmir.



\- Yeniləmə anomaliyası

Bu cədvəldə şagirdlər hər biri iki sətir təkrarlanır. Məsələn Leylanın email adresi dəyişibsə biz Leyla Hüseynova olan sətirlərin hər birində yeni emaili dəyişməliyik. Əgər biri unudulsa məlumat almaqda problem yaşana bilər.



\### Silmə anomaliyası

Cədvələ baxsaq, "ECON110" kursunu ancaq Leyla götürübş Əgər Leyla kursdan imtina etsə və silinməli olsa, "Mikroiqtisadiyyat" kursunun məlumatı tamamilə silinəcək və bu problem yaradır.



\## 1NF



\### Problem

1NF ə görə xanada bir dəyər olmalıdır. Vergüllə ayrılıbsa bu 1NF qaydasını pozur. "Phones"sütunu bu qaydanı pozur.

Həlli budur ki, biz telefonları ayrı sətirdə yazmalıyıq.

Cədvəl adı: student\_phones

Sütunlar: StudentID, Phone

Primary key: (StudentID, Phone) - çünki StudentID sətirdə təkrarlandığı üçün tək başına primary key ola bilmir



Cədvəl: registrations (qalan bütün sütunlar)

Sütunlar: StudentID, StudentName, StudentEmail, CourseCode, CourseTitle,

Credits, DeptName, DeptBuilding, Instructor, Semester, Grade

Primary Key: (StudentID, CourseCode, Semester)










