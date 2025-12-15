package com.example.demo.service;

import java.util.List;

import org.jspecify.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.entity.Task;
import com.example.demo.repository.TaskImp;
@Service
public class taskservice implements taskserviceImp {

    @Autowired
    private TaskImp repo;

    @Override
    public Task saveTask(Task task) {
        return repo.save(task);
    }

    @Override
    public List<Task> getAllTasks() {
        return repo.findAll();
    }


    @Override
    public Task getTaskById(Integer id) {
        return repo.findById(id).orElse(null);
    }

    @Override
    public void deleteTask(Integer id) {
        repo.deleteById(id);
    }
}
