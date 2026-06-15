package ie.stuartgrimes.pensionmanager.repository;

import ie.stuartgrimes.pensionmanager.model.Member;

import java.util.List;

public interface MemberRepository {

  List<Member> listMembers();

}
