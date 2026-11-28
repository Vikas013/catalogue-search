package com.example.catalogsearch.product;

import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.UUID;

public record ProductSummaryDto(
        UUID id,
        String sku,
        String slug,
        String name,
        String subtitle,
        String brand,
        BigDecimal price,
        String currency,
        String thumbnailUrl,
        BigDecimal ratingAvg,
        int reviewCount,
        OffsetDateTime createdAt) {

    static ProductSummaryDto from(Product p) {
        return new ProductSummaryDto(
                p.getId(),
                p.getSku(),
                p.getSlug(),
                p.getName(),
                p.getSubtitle(),
                p.getBrand(),
                p.getPrice(),
                p.getCurrency(),
                p.getThumbnailUrl(),
                p.getRatingAvg(),
                p.getReviewCount(),
                p.getCreatedAt());
    }
}
