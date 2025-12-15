package com.example.demo.service;

import java.util.List;
import com.example.demo.entity.Task;

public interface taskserviceImp {
    Task saveTask(Task task);
    
    
    List<Task> getAllTasks();
    
    
	Task getTaskById(Integer id);
	
	
	void deleteTask(Integer id);
}
