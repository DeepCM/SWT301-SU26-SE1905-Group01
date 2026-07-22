package com.shashi.test;

import org.junit.runner.RunWith;
import io.cucumber.junit.Cucumber;
import io.cucumber.junit.CucumberOptions;

@RunWith(Cucumber.class)
@CucumberOptions(tags = "not @ignore", features = "src/test/resources/features",
    glue = "com.shashi.test",
    plugin = {"pretty"}
)
public class RunCucumberTest {
}