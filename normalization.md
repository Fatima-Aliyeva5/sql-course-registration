\# Normalization



\## Mövcud dizaynın problemləri



\### Daxil etmə anomaliyası

Məsələn, yeni bir course əlavə olunacaq, amma hələ heç bir tələbə ora yazılmayıbsa biz bu kursu cədvələ əlavə edə bilməyəcəyik çünki "Student ID", "Student Name", "Student Email", "Phones" sütünları boş qalacaq. Yəni kurs tələbə yoxdursa saxlanıla bilmir.



\### Yeniləmə anomaliyası

Bu cədvəldə tələbələr hər biri iki sətir təkrarlanır. Məsələn Leylanın email adresi dəyişibsə biz Leyla Hüseynova olan sətirlərin hər birində yeni emaili dəyişməliyik. Əgər biri unudulsa, eyni tələbənin iki fərqli e-poçtu qalır və məlumat ziddiyyətli olur.



\### Silmə anomaliyası

Cədvələ baxsaq, "ECON110" kursunu ancaq Leyla götürüb. Əgər Leyla kursdan imtina etsə və silinməli olsa, "Mikroiqtisadiyyat" kursunun məlumatı tamamilə silinəcək və bu problem yaradır.İtən məlumatlar: kursun adı, krediti, müəllimi və fakültəsi.



\#----------------------------------------------------------



\## 1NF



\### Problem

1NF ə görə xanada bir dəyər olmalıdır. Vergüllə ayrılıbsa bu 1NF qaydasını pozur. "Phones"sütunu bu qaydanı pozur.



\### İzah

Həlli budur ki, biz telefonları ayrı cədvələ çıxarmalıyıq.

Cədvəl adı: student\_phones

Sütunlar: StudentID, Phone

Primary key: (StudentID, Phone) - çünki StudentID sətirdə təkrarlandığı üçün tək başına primary key ola bilmir.



Cədvəl: registrations (qalan bütün sütunlar)

Tələbə eyni kursu başqa semestrdə yenidən götürə bilər.

Sütunlar: StudentID, StudentName, StudentEmail, CourseCode, CourseTitle,

Credits, DeptName, DeptBuilding, Instructor, Semester, Grade

Primary Key: (StudentID, CourseCode, Semester)




\#----------------------------------------------------------


## 2NF





\### Problem

2NF-ə görəcədvəldə bir neçə sütundan ibarət əsas açar varsa, digər sütunlar həmin açarın hamısından asılı olmalıdır.Amma registrations cədvəlinin açarı

(StudentID, CourseCode, Semester) olduğu üçün bu qayda pozulur:

\- StudentID -> StudentName, StudentEmail (açarın yalnız bir hissəsindən asılıdır)

\- CourseCode -> CourseTitle, Credits, DeptName, DeptBuilding, Instructor

&#x20; (açarın yalnız bir hissəsindən asılıdır)

\- Grade isə açarın hamısından asılıdır (hansı tələbə, hansı kurs, hansı semestr).



\### Həll

students(StudentID PK, StudentName, StudentEmail)

student\_phones(StudentID, Phone) PK: (StudentID, Phone)

courses(CourseCode PK, CourseTitle, Credits, DeptName, DeptBuilding, Instructor)

enrollments(StudentID, CourseCode, Semester, Grade)

PK: (StudentID, CourseCode, Semester)



\### İzah

Tələbə və kurs məlumatlarını ayrı cədvəllərə böldüm, çünki bu məlumatlar qeydiyyatın bütün məlumatlarından yox, yalnız bir hissəsindən asılıdır. Beləliklə, tələbənin adı və kursun məlumatları hər qeydiyyatda təkrar yazılmayacaq. Bu da məlumatların təkrarlanmasının qarşısını alır və cədvəlləri daha səliqəli saxlayır.


\#-------------------------------------------------------


## 3NF



\### Problem

3NF-ə görə bir qeyri-açar sütun başqa əsas açar olmayan sütundan asılı olmamalıdır.(tranzitiv asılılıq). courses cədvəlində belə asılılıqlar var:

\- CourseCode -> DeptName -> DeptBuilding (bina kursdan yox, fakültədən asılıdır)

\- CourseCode -> Instructor, və müəllim bir fakültəyə aiddir



\### Həll

departments(DeptID PK, DeptName, DeptBuilding)

instructors(InstructorID PK, InstructorName, DeptID FK)

courses(CourseCode PK, CourseTitle, Credits, DeptID FK, InstructorID FK)

students(StudentID PK, StudentName, StudentEmail)

student\_phones(StudentID FK, Phone) PK: (StudentID, Phone)

enrollments(StudentID FK, CourseCode FK, Semester, Grade)

PK: (StudentID, CourseCode, Semester)



\### İzah

Fakültə və müəllim məlumatlarını ayrı cədvəllərə çıxardım ki, eyni məlumatlar hər kursda təkrar yazılmasın. Beləliklə, fakültənin binası dəyişəndə bütün kurslarda dəyişiklik etmək lazım olmayacaq, yalnız bir yerdə yeniləmək kifayət edəcək. DeptID və InstructorID əlavə etdim ki, fakültə və müəllimləri özünəməxsus ID ilə tanımaq və cədvəllər arasında əlaqə yaratmaq mümkün olsun.

