package com.emp;

import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;

public class EmployeeDAO {

	private JdbcTemplate jdbcTemplate;

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public int createEmployee(Employee e) {
		String sql = "insert into employee68(name,age,salary,phone,city) values(?,?,?,?,?)";
		return jdbcTemplate.update(sql, e.getName(), e.getAge(), e.getSalary(), e.getPhone(), e.getCity());
	}

	public List<Employee> getAllEmployees() {
		return jdbcTemplate.query("select * from employee68", new RowMapperImpl());
	}

	public int deleteEmployee(int id) {
		return jdbcTemplate.update("delete from employee68 where eid=?", id);
	}

	public Employee getEmployeeById(int id) {
		return jdbcTemplate.queryForObject("select * from employee68 where eid=?", new Object[] { id },
				new RowMapperImpl());
	}

	public int updateEmployee(Employee e) {
		return jdbcTemplate.update("update employee68 set name=?,age=?,salary=?,phone=?,city=? where eid=?",
				e.getName(), e.getAge(), e.getSalary(), e.getPhone(), e.getCity(), e.getEid());
	}
}