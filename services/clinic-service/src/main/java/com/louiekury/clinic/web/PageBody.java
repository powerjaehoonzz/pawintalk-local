package com.louiekury.clinic.web;

import java.util.List;

public record PageBody<T>(List<T> items, int page, int size, long total) {
}
