package com.louiekury.clinic.hospital;

import java.util.List;

import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

import com.louiekury.clinic.web.PageBody;

@RestController
public class HospitalController {

	private final HospitalRepository hospitals;

	public HospitalController(HospitalRepository hospitals) {
		this.hospitals = hospitals;
	}

	@GetMapping("/api/clinic/hospitals")
	public PageBody<HospitalResponse> search(
			@RequestParam(name = "keyword", required = false) String keyword,
			@RequestParam(name = "page", defaultValue = "0") int page,
			@RequestParam(name = "size", defaultValue = "20") int size) {
		var pageable = PageRequest.of(pageNumber(page), pageSize(size), Sort.by("name").and(Sort.by("id")));
		var found = keyword == null || keyword.isBlank()
				? hospitals.findAll(pageable)
				: hospitals.findByNameContaining(keyword.trim(), pageable);
		List<HospitalResponse> items = found.stream().map(HospitalResponse::from).toList();
		return new PageBody<>(items, found.getNumber(), found.getSize(), found.getTotalElements());
	}

	private static int pageNumber(int page) {
		if (page < 0) {
			throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "페이지 값이 올바르지 않습니다.");
		}
		return page;
	}

	private static int pageSize(int size) {
		if (size < 1 || size > 100) {
			throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "페이지 값이 올바르지 않습니다.");
		}
		return size;
	}
}
