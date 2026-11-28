package com.example.catalogsearch.product;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ProductRepository extends JpaRepository<Product, UUID> {

    @Query(value = """
            SELECT *
            FROM products
            WHERE name ILIKE CONCAT('%', :term, '%')
               OR brand ILIKE CONCAT('%', :term, '%')
               OR subtitle ILIKE CONCAT('%', :term, '%')
               OR description ILIKE CONCAT('%', :term, '%')
            ORDER BY created_at DESC
            LIMIT :limit OFFSET :offset
            """, nativeQuery = true)
    List<Product> searchProducts(@Param("term") String term,
                                 @Param("limit") int limit,
                                 @Param("offset") int offset);
}
