package ie.stuartgrimes.pensionmanager.controllers;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

import static org.hamcrest.Matchers.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
public class MainControllerTests {

  @Autowired
  private MockMvc mockMvc;

  @BeforeEach
  void setUp() {
  }

  @Test
  void indexTest() throws Exception {
    mockMvc.perform(get("/"))
            .andExpect(status().isOk())
            .andExpect(view().name("index"))
            .andExpect(model().attributeExists("members"))
            .andExpect(model().attribute("members", hasSize(1)))
            .andExpect(model().attribute("members", org.hamcrest.Matchers.hasItem(
                    org.hamcrest.Matchers.allOf(
                            hasProperty("firstName", is("John")),
                            hasProperty("lastName", is("Doe")),
                            hasProperty("ppsNumber", is("123456789"))
                    )
            )))
            .andExpect(content().string(org.hamcrest.Matchers.containsString("John")));
  }
}
