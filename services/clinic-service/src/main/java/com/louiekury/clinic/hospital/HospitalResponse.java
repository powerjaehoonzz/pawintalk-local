package com.louiekury.clinic.hospital;

public record HospitalResponse(
		String uuid,
		String name,
		String region,
		String si,
		String gun,
		String gu,
		String roadAddress,
		String tel) {

	static HospitalResponse from(HospitalEntity hospital) {
		return new HospitalResponse(hospital.getUuid(), hospital.getName(), hospital.getRegion(), hospital.getSi(),
				hospital.getGun(), hospital.getGu(), hospital.getRoadAddress(), hospital.getTel());
	}
}
