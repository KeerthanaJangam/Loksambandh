package com.klef.jfsd.springboot.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.klef.jfsd.springboot.model.AadharNumber;

@Repository
public interface AadharRepository extends JpaRepository<AadharNumber, Integer>
{
	Optional<AadharNumber> findByAadharNumber(String aadharNumber);
}
