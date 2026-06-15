package ie.stuartgrimes.pensionmanager.controllers;

import ie.stuartgrimes.pensionmanager.model.Member;
import ie.stuartgrimes.pensionmanager.services.MembersService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class MainController {

  @Autowired
  private MembersService memberService;

  @GetMapping("/")
  public String index(Model model) {
    List<Member> members = memberService.listMembers();
    model.addAttribute("members", members);
    return "index";
  }


}
