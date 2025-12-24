-- 오라클 관련 디버깅은 토드 틀을 사용하는 것이 유리함. 

-- 부서 조회 - 1건 조회(SelectOne(), DeptVO, Map) 
-- n건 조회 (List<DeptVO>, List<Map> -> selectList())

select deptno, dname, loc
from dept;

-- 부서 등록 -> insert("쿼리문아이디", 파라미터주소번지)

insert into dept(deptno, dname, loc)
values(:deptno, :dname, :loc);

rollback; 

commit;

-- 부서 수정

update dept set dname =:dname, loc =:loc
where deptno =:deptno;

select * from dept;

-- 부서 삭제 

delete from dept
where deptno =:deptno;
