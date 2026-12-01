-- Oracle Database 26ai
create assertion SameMarks check (
  not exists (
    select * 
    from Students S1, Students S2
    where S1.StudentId is not null and S1.GroupId is not null
    and S2.StudentId is not null and S2.GroupId is not null
    and S1.GroupId=S2.GroupId
    and (S1.StudentId, S2.StudentId) in (
      select M1.StudentId, M2.StudentId
      from Marks M1, Marks M2
      where M1.StudentId is not null and M1.CourseId is not null and M1.Semester is not null
      and M2.StudentId is not null and M2.CourseId is not null and M2.Semester is not null
      and (M1.CourseId<>M2.CourseId or M1.Semester<>M2.Semester)
    )
  )
);