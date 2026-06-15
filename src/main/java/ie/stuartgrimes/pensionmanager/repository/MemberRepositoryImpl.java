package ie.stuartgrimes.pensionmanager.repository;

import ie.stuartgrimes.pensionmanager.model.Member;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class MemberRepositoryImpl implements MemberRepository{

  private final EntityManager em;

  public MemberRepositoryImpl(EntityManager em) {
    this.em = em;
  }

  @Override
  public List<Member> listMembers() {
    return em.createQuery("SELECT m FROM Member m", Member.class).getResultList();
  }

  public List<Member> list2Members() {
    TypedQuery<Member> query = em.createQuery("SELECT m FROM Member m", Member.class);
    return query.getResultList();
  }

}
