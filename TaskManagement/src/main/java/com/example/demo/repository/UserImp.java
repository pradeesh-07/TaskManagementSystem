package com.example.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.entity.Userss;

public interface UserImp extends JpaRepository<Userss,Integer>{

	Userss findByEmail(String email);

}
