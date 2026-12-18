package com.louiekury.clinic.veterinarian;

public record VeterinarianResponse(
		String uuid,
		String name,
		String major,
		String specialty,
		String status,
		boolean available) {

	static VeterinarianResponse from(VeterinarianEntity veterinarian) {
		return new VeterinarianResponse(veterinarian.getUuid(), veterinarian.getName(), veterinarian.getMajor(),
				veterinarian.getSpecialty(), veterinarian.getStatus(), veterinarian.isAvailable());
	}
}
