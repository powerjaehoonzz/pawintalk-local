package com.louiekury.clinic.veterinarian;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "vet_hospital_affiliation")
public class AffiliationEntity {

	@Id
	private Long id;

	@Column(name = "vet_id", nullable = false)
	private Long vetId;

	@Column(name = "hospital_id", nullable = false)
	private Long hospitalId;

	@Column(name = "ended_at")
	private LocalDateTime endedAt;

	protected AffiliationEntity() {
	}
}
