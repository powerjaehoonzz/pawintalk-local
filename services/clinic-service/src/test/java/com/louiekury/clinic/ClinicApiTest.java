package com.louiekury.clinic;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

import com.louiekury.clinic.hospital.HospitalEntity;
import com.louiekury.clinic.hospital.HospitalRepository;

@SpringBootTest
@AutoConfigureMockMvc
class ClinicApiTest {

	@Autowired
	private MockMvc mvc;

	@Autowired
	private HospitalRepository hospitals;

	@Test
	void publishesClinicOperationsAtGatewayDocsPath() throws Exception {
		mvc.perform(get("/api/docs"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.paths['/api/clinic/hospitals'].get").exists())
				.andExpect(jsonPath("$.paths['/api/clinic/veterinarians'].get").exists());
	}

	@Test
	void searchesHospitalsByName() throws Exception {
		hospitals.save(new HospitalEntity(1L, "h1000000-0000-4000-8000-000000000001", "서울", "서울특별시", null, "강남구",
				"강남동물의료센터", "서울 강남구", "02-000-0000"));

		mvc.perform(get("/api/clinic/hospitals").param("keyword", "강남"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.total").value(1))
				.andExpect(jsonPath("$.items[0].name").value("강남동물의료센터"));
	}

	@Test
	void rejectsAnInvalidPageSize() throws Exception {
		mvc.perform(get("/api/clinic/veterinarians").param("size", "0"))
				.andExpect(status().isBadRequest());
	}
}
