package com.conduitApp.ui;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class UiRunner {

    @Test
    void testUiOnly() {
        Results results = Runner.path("classpath:com/conduitApp/ui")
                .outputCucumberJson(true)
                .parallel(2);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
