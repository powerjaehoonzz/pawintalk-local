package com.louiekury.clinic.veterinarian;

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
public class VeterinarianController {

	private final VeterinarianRepository veterinarians;

	public VeterinarianController(VeterinarianRepository veterinarians) {
		this.veterinarians = veterinarians;
	}

	@GetMapping("/api/clinic/veterinarians")
	public PageBody<VeterinarianResponse> search(
			@RequestParam(name = "hospitalUuid", required = false) String hospitalUuid,
			@RequestParam(name = "page", defaultValue = "0") int page,
			@RequestParam(name = "size", defaultValue = "20") int size) {
		int pageNumber = pageNumber(page);
		int pageSize = pageSize(size);
		var pageable = PageRequest.of(pageNumber, pageSize, Sort.by("name").and(Sort.by("id")));
		var found = hospitalUuid == null || hospitalUuid.isBlank()
				? veterinarians.findAll(pageable)
				: veterinarians.findCurrentByHospitalUuid(hospitalUuid.trim(),
						PageRequest.of(pageNumber, pageSize));
		List<VeterinarianResponse> items = found.stream().map(VeterinarianResponse::from).toList();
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
