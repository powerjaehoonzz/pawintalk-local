package com.louiekury.clinic.veterinarian;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "veterinarian")
public class VeterinarianEntity {

	@Id
	private Long id;

	@Column(nullable = false, length = 36)
	private String uuid;

	@Column(nullable = false, length = 50)
	private String name;

	@Column(nullable = false, length = 100)
	private String major;

	@Column(nullable = false, length = 100)
	private String specialty;

	@Column(nullable = false, length = 20)
	private String status;

	@Column(name = "is_available", nullable = false)
	private boolean available;

	protected VeterinarianEntity() {
	}

	public VeterinarianEntity(Long id, String uuid, String name, String major, String specialty, String status,
			boolean available) {
		this.id = id;
		this.uuid = uuid;
		this.name = name;
		this.major = major;
		this.specialty = specialty;
		this.status = status;
		this.available = available;
	}

	public String getUuid() {
		return uuid;
	}

	public String getName() {
		return name;
	}

	public String getMajor() {
		return major;
	}

	public String getSpecialty() {
		return specialty;
	}

	public String getStatus() {
		return status;
	}

	public boolean isAvailable() {
		return available;
	}
}
