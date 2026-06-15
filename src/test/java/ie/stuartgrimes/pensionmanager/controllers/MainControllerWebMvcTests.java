package ie.stuartgrimes.pensionmanager.controllers;

import ie.stuartgrimes.pensionmanager.model.Member;
import ie.stuartgrimes.pensionmanager.services.MembersService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import java.util.List;

import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.hasProperty;
import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.is;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.model;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

@WebMvcTest(MainController.class)
class MainControllerWebMvcTests {

  @Autowired
  private MockMvc mockMvc;

  @MockitoBean
  private MembersService membersService;

  @Test
  void indexShouldAddMembersToModelAndReturnIndexView() throws Exception {
    Member member = new Member();
    member.setFirstName("John");
    member.setLastName("Doe");
    member.setPpsNumber("123456789");

    when(membersService.listMembers()).thenReturn(List.of(member));

    mockMvc.perform(get("/"))
            .andExpect(status().isOk())
            .andExpect(view().name("index"))
            .andExpect(model().attributeExists("members"))
            .andExpect(model().attribute("members", hasSize(1)))
            .andExpect(model().attribute("members", hasItem(
                    org.hamcrest.Matchers.allOf(
                            hasProperty("firstName", is("John")),
                            hasProperty("lastName", is("Doe")),
                            hasProperty("ppsNumber", is("123456789"))
                    )
            )))
            .andExpect(content().string(org.hamcrest.Matchers.containsString("John")));

    verify(membersService).listMembers();
  }
}
