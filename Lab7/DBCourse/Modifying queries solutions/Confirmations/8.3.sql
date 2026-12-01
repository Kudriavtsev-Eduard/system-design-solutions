-- SQLite 3
create trigger PreserveMarks
after update on Marks
begin
update Marks set Mark=max(old.Mark, new.Mark) 
where StudentId=old.StudentId and CourseId=old.CourseId and Semester=old.Semester and Mark=new.Mark;
end;