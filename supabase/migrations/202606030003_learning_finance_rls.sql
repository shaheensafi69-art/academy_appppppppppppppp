-- Align lesson, quiz answer, and referral writes with authenticated ownership.

alter table public.lessons enable row level security;
drop policy if exists "Teachers can manage lessons in their courses" on public.lessons;
create policy "Teachers can manage lessons in their courses"
  on public.lessons for all to authenticated
  using (exists (
    select 1 from public.courses c
    where c.id = lessons.course_id and c.teacher_id = auth.uid()
  ))
  with check (exists (
    select 1 from public.courses c
    where c.id = lessons.course_id and c.teacher_id = auth.uid()
  ));

-- Students can only read their own answers. Teachers can read, grade, and remove
-- answers for quizzes attached to their classes or courses.
drop policy if exists "Users can view answers related to attempts" on public.quiz_student_answers;
drop policy if exists "Students and teachers can view quiz answers" on public.quiz_student_answers;
create policy "Students and teachers can view quiz answers"
  on public.quiz_student_answers for select to authenticated
  using (
    exists (
      select 1 from public.quiz_attempts qa
      where qa.id = quiz_student_answers.attempt_id
        and qa.student_id = auth.uid()
    )
    or exists (
      select 1
      from public.quiz_attempts qa
      join public.quizzes q on q.id = qa.quiz_id
      left join public.class_groups cg on cg.id = q.class_group_id
      left join public.courses c on c.id = q.course_id
      where qa.id = quiz_student_answers.attempt_id
        and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
    )
  );

drop policy if exists "Teachers can evaluate student answers" on public.quiz_student_answers;
create policy "Teachers can evaluate student answers"
  on public.quiz_student_answers for update to authenticated
  using (exists (
    select 1
    from public.quiz_attempts qa
    join public.quizzes q on q.id = qa.quiz_id
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where qa.id = quiz_student_answers.attempt_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ))
  with check (exists (
    select 1
    from public.quiz_attempts qa
    join public.quizzes q on q.id = qa.quiz_id
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where qa.id = quiz_student_answers.attempt_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ));

drop policy if exists "Teachers can delete answers for their quizzes" on public.quiz_student_answers;
create policy "Teachers can delete answers for their quizzes"
  on public.quiz_student_answers for delete to authenticated
  using (exists (
    select 1
    from public.quiz_attempts qa
    join public.quizzes q on q.id = qa.quiz_id
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where qa.id = quiz_student_answers.attempt_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ));

drop policy if exists "Teachers can view attempts of their quizzes" on public.quiz_attempts;
create policy "Teachers can view attempts of their quizzes"
  on public.quiz_attempts for select to authenticated
  using (exists (
    select 1
    from public.quizzes q
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where q.id = quiz_attempts.quiz_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ));

drop policy if exists "Teachers can grade attempts for their quizzes" on public.quiz_attempts;
create policy "Teachers can grade attempts for their quizzes"
  on public.quiz_attempts for update to authenticated
  using (exists (
    select 1
    from public.quizzes q
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where q.id = quiz_attempts.quiz_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ))
  with check (exists (
    select 1
    from public.quizzes q
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where q.id = quiz_attempts.quiz_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ));

drop policy if exists "Teachers can delete attempts for their quizzes" on public.quiz_attempts;
create policy "Teachers can delete attempts for their quizzes"
  on public.quiz_attempts for delete to authenticated
  using (exists (
    select 1
    from public.quizzes q
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where q.id = quiz_attempts.quiz_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ));

-- A referral row can only be created by the referred account itself.
drop policy if exists "Enable insert for authenticated users" on public.referrals;
drop policy if exists "Students can register their own referral" on public.referrals;
create policy "Students can register their own referral"
  on public.referrals for insert to authenticated
  with check (
    referred_student_id = auth.uid()
    and referrer_id <> auth.uid()
  );

-- Course scoped quizzes are also owned by their course teacher.
drop policy if exists "Teachers can manage quizzes in their courses" on public.quizzes;
create policy "Teachers can manage quizzes in their courses"
  on public.quizzes for all to authenticated
  using (exists (
    select 1 from public.courses c
    where c.id = quizzes.course_id and c.teacher_id = auth.uid()
  ))
  with check (exists (
    select 1 from public.courses c
    where c.id = quizzes.course_id and c.teacher_id = auth.uid()
  ));

drop policy if exists "Teachers manage their quiz questions" on public.quiz_questions;
create policy "Teachers manage their quiz questions"
  on public.quiz_questions for all to authenticated
  using (exists (
    select 1
    from public.quizzes q
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where q.id = quiz_questions.quiz_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ))
  with check (exists (
    select 1
    from public.quizzes q
    left join public.class_groups cg on cg.id = q.class_group_id
    left join public.courses c on c.id = q.course_id
    where q.id = quiz_questions.quiz_id
      and (cg.teacher_id = auth.uid() or c.teacher_id = auth.uid())
  ));

-- Finance pages use the authenticated admin client for transaction history and
-- payouts, so restrict those operations to the administration roles.
drop policy if exists "Admins can manage transactions" on public.transactions;
create policy "Admins can manage transactions"
  on public.transactions for all to authenticated
  using (exists (
    select 1 from public.profiles p
    where p.id = auth.uid()
      and lower(p.role::text) in ('admin', 'super_admin')
  ))
  with check (exists (
    select 1 from public.profiles p
    where p.id = auth.uid()
      and lower(p.role::text) in ('admin', 'super_admin')
  ));
