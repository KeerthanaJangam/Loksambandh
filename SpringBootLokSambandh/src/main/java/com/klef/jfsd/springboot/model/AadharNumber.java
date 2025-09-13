package com.klef.jfsd.springboot.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "aadharno")
public class AadharNumber 
{
	 @Id
	 @GeneratedValue(strategy = GenerationType.IDENTITY)
	 private int id;
     @Column(name = "aadharno", unique = true, nullable = false)
	 private String aadharNumber;
     
	public int getId()
	{
		return id;
	}
	public void setId(int id) 
	{
		this.id = id;
	}
	public String getAadharNumber() 
	{
		return aadharNumber;
	}
	public void setAadharNumber(String aadharNumber) 
	{
		this.aadharNumber = aadharNumber;
	}
}
