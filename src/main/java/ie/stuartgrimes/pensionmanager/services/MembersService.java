package ie.stuartgrimes.pensionmanager.services;

import ie.stuartgrimes.pensionmanager.model.Member;
import ie.stuartgrimes.pensionmanager.repository.MemberRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class MembersService {

  private final MemberRepository memberRepository;

  public MembersService(MemberRepository memberRepository) {
    this.memberRepository = memberRepository;
  }

  public List<Member> listMembers() {
    return memberRepository.listMembers();
  }

//  public void addMember(String name) {
//    memberRepository.save(name);
//  }
//
//  public void deleteMember(String name) {
//    memberRepository.delete(name);
//  }
//
//  public void updateMember(String oldName, String newName) {
//    memberRepository.update(oldName, newName);
//  }
}
