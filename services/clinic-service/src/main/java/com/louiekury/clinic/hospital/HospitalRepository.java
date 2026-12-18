package com.louiekury.clinic.hospital;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface HospitalRepository extends JpaRepository<HospitalEntity, Long> {

	Page<HospitalEntity> findByNameContaining(String name, Pageable pageable);
}
