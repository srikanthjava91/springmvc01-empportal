package com.emp;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class EmployeeController {

	@Autowired
	EmployeeDAO dao;

	@RequestMapping("/")
	public String home() {
		return "index";
	}

//	Step 1: Created Empty Object and sent that Object to empployeeform as model attribute with emp reference
//	In empployeeform,jsp data is filled(set) with values and Given to Controller 
	@RequestMapping("/employeeform")
	String showForm(Model m) {
		m.addAttribute("emp", new Employee());
		return "employeeform";
	}

	// Step2 : Already Data is Set to Employee Object so, I am sending Employee
	// Object to DAO
	@RequestMapping("/saveEmployee")
	public String createEmployee(@ModelAttribute Employee emp) {
		dao.createEmployee(emp);
		return "redirect:/view";

	}

	// Step3: Retrieval
	@RequestMapping("/view")
	public String view(Model m) {
		m.addAttribute("empList", dao.getAllEmployees());
		return "viewemployees";
	}

	
//	Step 4: 
	@RequestMapping("/edit/{id}")
	public String edit(@PathVariable("id") int id, Model m) {
		m.addAttribute("employee", dao.getEmployeeById(id));
		return "editemployee";
	}

	@RequestMapping(value = "/edit/update", method = RequestMethod.POST)
	public String update(@ModelAttribute Employee e) {
		System.out.println("message: -----------" + e);
		dao.updateEmployee(e);
		return "redirect:/view";
	}

	@RequestMapping("/delete/{id}")
	public String delete(@PathVariable("id") int id) {
		dao.deleteEmployee(id);
		return "redirect:/view";
	}
}