package com.louiekury.clinic.veterinarian;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface VeterinarianRepository extends JpaRepository<VeterinarianEntity, Long> {

	@Query(value = """
			select v from VeterinarianEntity v, AffiliationEntity a, com.louiekury.clinic.hospital.HospitalEntity h
			where a.vetId = v.id and a.hospitalId = h.id and a.endedAt is null and h.uuid = :hospitalUuid
			""", countQuery = """
			select count(v) from VeterinarianEntity v, AffiliationEntity a, com.louiekury.clinic.hospital.HospitalEntity h
			where a.vetId = v.id and a.hospitalId = h.id and a.endedAt is null and h.uuid = :hospitalUuid
			""")
	Page<VeterinarianEntity> findCurrentByHospitalUuid(@Param("hospitalUuid") String hospitalUuid, Pageable pageable);
}
