package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.demo.entity.Task;
import com.example.demo.entity.Userss;
import com.example.demo.service.taskserviceImp;

import jakarta.servlet.http.HttpSession;
@Controller
public class taskcontroller {

    @Autowired
    private taskserviceImp taskService;

    @GetMapping("/createtask")
    public String createTaskPage() {
        return "createtask";
    }

    @PostMapping("/savetask")
    public String saveTask(Task task, HttpSession session) {

        Userss u = (Userss) session.getAttribute("user");
        if (u == null) {
            return "redirect:/login";
        }

        task.setUserss(u);
        taskService.saveTask(task);
        return "redirect:/viewtasks";
    }

    @GetMapping("/viewtasks")
    public String viewTasks(Model model) {
        model.addAttribute("tasks", taskService.getAllTasks());
        return "viewtasks";
    }

    @GetMapping("/edittask")
    public String editTask(Integer id, Model model) {
        model.addAttribute("task", taskService.getTaskById(id));
        return "edittask";
    }

    @PostMapping("/updatetask")
    public String updateTask(Task task) {
        taskService.saveTask(task);
        return "redirect:/viewtasks";
    }

    @GetMapping("/deletetask")
    public String deleteTask(Integer id) {
        taskService.deleteTask(id);
        return "redirect:/viewtasks";
    }
}
