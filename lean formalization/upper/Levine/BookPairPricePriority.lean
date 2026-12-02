import Levine.BookPairPriceSearch
import Levine.BookPairPriceExpansion

/-! A decreasing list of singleton costs lets the search stop as soon
as one cost fits its allowance. All later singleton costs also fit.
Only the higher-cost endpoint patterns have to be expanded. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct Books.EdgeSearch

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

structure Ranked where
  term : PrefixEdge
  fee : ℤ

structure Priority where
  order : Square → List Ranked

structure Priority.Valid (P : Priority) (T : Table) (D : Diagram) : Prop where
  sorted : ∀ u,(P.order u).Pairwise (fun a b => b.fee≤a.fee)
  covers : ∀ u f, f∈nonloops D.count (Nat.zero_lt_succ D.last) →
    ∃ r∈P.order u,r.term=record u f ∧ T.cost [record u f]=some r.fee

private theorem Priority.classify {P : Priority} {T : Table} {D : Diagram} (V : P.Valid T D)
    {m : ℕ} (u : Square) (f : Extension m) (diff : f.pair.1≠f.pair.2) :
    ∃ r∈P.order u,r.term=singleName D.count (record u f) ∧ T.cost [r.term]=some r.fee := by
  obtain ⟨g,hg,same⟩ := canonical_class (Nat.zero_lt_succ D.last) u f diff
  obtain ⟨r,mem,eq,hit⟩ := V.covers u g hg
  exact ⟨r,mem,eq.trans same,eq ▸ hit⟩

def scan (allowed : ℤ) (test : Ranked → Bool) : List Ranked → Bool
  | [] => true
  | a::xs => if a.fee≤allowed then true else test a && scan allowed test xs

private theorem scan_hit {xs : List Ranked} {limit : ℤ} {test : Ranked → Bool}
    (order : xs.Pairwise (fun a b => b.fee≤a.fee)) (ok : scan limit test xs=true)
    {r : Ranked} (mem : r∈xs) (high : limit<r.fee) : test r=true := by
  induction xs with
  | nil => simp at mem
  | cons a xs ih =>
    obtain ⟨head,tail⟩ := List.pairwise_cons.mp order
    have big : ¬a.fee≤limit := by
      rcases List.mem_cons.mp mem with eq|part
      · exact not_le.mpr (eq ▸ high)
      · exact not_le.mpr (high.trans_le (head _ part))
    simp only [scan,big,if_false,Bool.and_eq_true] at ok
    rcases List.mem_cons.mp mem with rfl|part
    · exact ok.1
    · exact ih tail ok.2 part

def Priority.pair (P : Priority) (T : Table) (D : Diagram) (u v : Square) : Bool :=
  let B := T.pair u v
  if T.high u+T.high v≤B then true else
    scan (B-T.high v) (fun a => (expansions D.count D.count a.term).all fun f =>
      scan (B-a.fee) (fun b => (expansions D.count f.count b.term).all fun g =>
        within 0 (T.cost [record u f,record v g]) B) (P.order v)) (P.order u)

theorem Priority.pair_sound {P : Priority} {T : Table} {D : Diagram} (V : P.Valid T D)
    (u v : Square) (accepted : P.pair T D u v=true) : T.pairTest D u v=true := by
  by_cases trivial : T.high u+T.high v≤T.pair u v
  · simp only [Table.pairTest,trivial,if_true]
  simp only [Priority.pair,trivial,if_false] at accepted
  simp only [Table.pairTest,trivial,if_false]
  apply List.all_eq_true.mpr
  intro f hf
  have fd := of_decide_eq_true (List.mem_filter.mp hf).2
  obtain ⟨r,mem,eq,hit⟩ := V.covers u f hf
  simp only [hit]
  by_cases cheap : r.fee+T.high v≤T.pair u v
  · simp only [cheap,if_true]
  simp only [cheap,if_false]
  have costly : T.pair u v-T.high v<r.fee := by omega
  have first := scan_hit (V.sorted u) accepted mem costly
  have expands := mem_expansions D.count u f fd
  rw [record_name,←eq] at expands
  have second := List.all_eq_true.mp first f expands
  apply List.all_eq_true.mpr
  intro g hg
  have gd := of_decide_eq_true (List.mem_filter.mp hg).2
  obtain ⟨s,member,eq',hit'⟩ := P.classify V v g gd
  rw [←eq',hit']
  by_cases low : r.fee+s.fee≤T.pair u v
  · simp only [within,low,decide_true,Bool.true_or]
  have costly' : T.pair u v-r.fee<s.fee := by omega
  have inspect := scan_hit (V.sorted v) second member costly'
  have ex := mem_expansions D.count v g gd
  rw [←eq'] at ex
  rw [Bool.or_eq_true]
  exact Or.inr (List.all_eq_true.mp inspect g ex)

def Priority.check (P : Priority) (T : Table) (D : Diagram) :
    ℕ → ℕ → List PrefixEdge → List Square → ℤ → Bool
  | 0,_,_,todo,spent => decide (spent+T.tail todo≤target)
  | fuel+1,m,pre,todo,spent =>
    if spent+T.tail todo≤target then true else
      let u := T.next pre
      let rest := todo.erase u
      if u∈todo ∧ 0<m then
        scan (target-T.tail rest-spent) (fun a => (expansions D.count m a.term).all fun f =>
          match T.cost (pre++[record u f]) with
          | none => false
          | some z => P.check T D fuel f.count (pre++[record u f]) rest z) (P.order u)
      else false

theorem Priority.check_sound {P : Priority} {T : Table} {D : Diagram} (V : P.Valid T D)
    (fuel m : ℕ) (pre : List PrefixEdge) (todo : List Square) (spent : ℤ)
    (accepted : P.check T D fuel m pre todo spent=true) : T.check D fuel m pre todo spent=true := by
  induction fuel generalizing m pre todo spent with
  | zero => exact accepted
  | succ fuel ih =>
    by_cases done : spent+T.tail todo≤target
    · simp only [Table.check,done,if_true]
    simp only [Priority.check,done,if_false] at accepted
    by_cases sel : T.next pre∈todo ∧ 0<m
    · rw [if_pos sel] at accepted
      simp only [Table.check,done,if_false,sel.1,if_true,dif_pos sel.2]
      apply List.all_eq_true.mpr
      intro f hf
      have fd := of_decide_eq_true (List.mem_filter.mp hf).2
      obtain ⟨r,mem,eq,hit⟩ := P.classify V (T.next pre) f fd
      rw [←eq,hit]
      by_cases cheap : spent+r.fee≤target-T.tail (todo.erase (T.next pre))
      · simp only [within,cheap,decide_true,if_true]
      · simp only [within,cheap,decide_false,Bool.false_eq_true,if_false]
        have big : target-T.tail (todo.erase (T.next pre))-spent<r.fee := by omega
        have specific := scan_hit (V.sorted _) accepted mem big
        have ex := mem_expansions D.count (T.next pre) f fd
        rw [←eq] at ex
        have branch := List.all_eq_true.mp specific f ex
        cases key : T.cost (pre++[record (T.next pre) f]) with
        | none => simpa only [key] using branch
        | some h => exact ih _ _ _ _ (by simpa only [key] using branch)
    · simp only [sel,if_false,Bool.false_eq_true] at accepted

end Levine.BookPair.PriceSearch
