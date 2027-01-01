package com.pratik.app;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

class AppTest {

    @Test
    void testGetGreeting() {
        assertEquals("Automated CI/CD Pipeline Deployment Successful!", App.getGreeting());
    }
}
