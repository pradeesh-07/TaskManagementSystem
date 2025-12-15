package com.example.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.entity.Userss;
import com.example.demo.repository.UserImp;

@Service
public class userserviceImp  implements Userservice{
	
	@Autowired
	private UserImp imp;

	@Override
	public Userss saveUser(Userss userss) {
		return  imp.save(userss);
	}

}
