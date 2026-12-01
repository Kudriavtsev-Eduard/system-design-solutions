-- Oracle Database 26ai
create assertion NoExtraMarks check (
  not exists (
    select * 
    from Marks M
    where M.StudentId is not null and M.CourseId is not null and M.Semester is not null
    and M.StudentId not in (
      select S.StudentId
      from Students S
      where S.StudentId is not null and S.GroupId is not null
      and S.GroupId in (
        select A.GroupId
        from Assignments A
        where A.GroupId is not null and A.CourseId is not null and A.Semester is not null
        and A.CourseId=M.CourseId and A.Semester=M.Semester
      )
    )
  )
);