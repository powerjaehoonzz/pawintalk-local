package com.louiekury.clinic.hospital;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "hospital")
public class HospitalEntity {

	@Id
	private Long id;

	@Column(nullable = false, length = 36)
	private String uuid;

	private String region;

	private String si;

	private String gun;

	private String gu;

	@Column(nullable = false, length = 100)
	private String name;

	@Column(name = "road_address")
	private String roadAddress;

	private String tel;

	protected HospitalEntity() {
	}

	public HospitalEntity(Long id, String uuid, String region, String si, String gun, String gu, String name,
			String roadAddress, String tel) {
		this.id = id;
		this.uuid = uuid;
		this.region = region;
		this.si = si;
		this.gun = gun;
		this.gu = gu;
		this.name = name;
		this.roadAddress = roadAddress;
		this.tel = tel;
	}

	public String getUuid() {
		return uuid;
	}

	public String getRegion() {
		return region;
	}

	public String getSi() {
		return si;
	}

	public String getGun() {
		return gun;
	}

	public String getGu() {
		return gu;
	}

	public String getName() {
		return name;
	}

	public String getRoadAddress() {
		return roadAddress;
	}

	public String getTel() {
		return tel;
	}
}
