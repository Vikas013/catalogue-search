package com.example.catalogsearch.product;

import java.util.List;

public record ProductSearchResponse(
        String query,
        int page,
        int size,
        int count,
        long elapsedMs,
        List<ProductSummaryDto> items) {
}
