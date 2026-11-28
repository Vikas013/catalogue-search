package com.example.catalogsearch.product;

import static org.assertj.core.api.Assertions.assertThat;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.client.TestRestTemplate;
import org.springframework.boot.testcontainers.service.connection.ServiceConnection;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.test.context.jdbc.Sql;
import org.testcontainers.containers.PostgreSQLContainer;
import org.testcontainers.junit.jupiter.Container;
import org.testcontainers.junit.jupiter.Testcontainers;

@Testcontainers
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@Sql(scripts = "file:db/seed_products.sql", executionPhase = Sql.ExecutionPhase.BEFORE_TEST_CLASS)
class ProductSearchIntegrationTest {

    @Container
    @ServiceConnection
    static PostgreSQLContainer<?> postgres = new PostgreSQLContainer<>("postgres:17");

    @Autowired
    private TestRestTemplate restTemplate;

    @Autowired
    private ObjectMapper objectMapper;

    @Test
    void searchReturnsJsonContract() throws Exception {
        ResponseEntity<String> response = search("AeroPulse");

        assertThat(response.getStatusCode()).isEqualTo(HttpStatus.OK);
        assertThat(response.getHeaders().getContentType()).isNotNull();
        assertThat(response.getHeaders().getContentType().isCompatibleWith(MediaType.APPLICATION_JSON)).isTrue();

        JsonNode body = objectMapper.readTree(response.getBody());
        assertThat(body.get("query").asText()).isEqualTo("AeroPulse");
        assertThat(body.get("page").asInt()).isZero();
        assertThat(body.get("size").asInt()).isEqualTo(20);
        assertThat(body.has("count")).isTrue();
        assertThat(body.get("elapsedMs").isNumber()).isTrue();
        assertThat(body.get("items").isArray()).isTrue();
        assertThat(body.get("items")).isNotEmpty();
        assertThat(body.get("count").asInt()).isEqualTo(body.get("items").size());

        JsonNode first = body.get("items").get(0);
        assertThat(first.hasNonNull("id")).isTrue();
        assertThat(first.hasNonNull("name")).isTrue();
        assertThat(first.hasNonNull("brand")).isTrue();
        assertThat(first.hasNonNull("price")).isTrue();
    }

    @Test
    @Disabled("Phase 1 baseline gap - enable after refactor")
    void singularQueryMatchesPluralTitles() throws Exception {
        JsonNode body = objectMapper.readTree(search("running shoe").getBody());

        assertThat(body.get("items")).isNotEmpty();
    }

    @Test
    @Disabled("Phase 1 baseline gap - enable after refactor")
    void titleAndBrandMatchesOutrankDescriptionOnlyMatches() throws Exception {
        JsonNode body = objectMapper.readTree(search("AeroPulse").getBody());

        assertThat(body.get("items")).isNotEmpty();
        assertThat(body.get("items").get(0).get("brand").asText()).isEqualTo("AeroPulse");
    }

    private ResponseEntity<String> search(String q) {
        return restTemplate.getForEntity("/api/products/search?q={q}&page=0&size=20", String.class, q);
    }
}
