package com.example.catalogsearch.product;

import java.util.List;
import java.util.concurrent.TimeUnit;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class ProductSearchService {

    static final int MAX_PAGE_SIZE = 100;

    private final ProductRepository productRepository;

    public ProductSearchService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    @Transactional(readOnly = true)
    public ProductSearchResponse search(String query, int page, int size) {
        String term = query.trim();
        int safePage = Math.max(page, 0);
        int safeSize = Math.clamp(size, 1, MAX_PAGE_SIZE);

        long start = System.nanoTime();
        List<Product> products = productRepository.searchProducts(term, safeSize, safePage * safeSize);
        long elapsedMs = TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - start);

        List<ProductSummaryDto> items = products.stream().map(ProductSummaryDto::from).toList();
        return new ProductSearchResponse(term, safePage, safeSize, items.size(), elapsedMs, items);
    }
}
