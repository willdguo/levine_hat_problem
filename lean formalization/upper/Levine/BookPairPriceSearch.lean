import Levine.BookPairPriceTails

/-! The next slot may depend on the ordered prefix. The search can
retain the price already paid for that prefix and pay for a singleton,
or replace the entire prefix by a joint price. Every unexplored suffix
has its own certified disjoint partition. -/

namespace Levine.BookPair.PriceSearch

open FiniteGame SevenProduct Books.EdgeSearch
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

def target : ℤ := 1536*unit

def Table.check (T : Table) (D : Diagram) : ℕ → ℕ → List PrefixEdge → List Square → ℤ → Bool
  | 0,_,_,todo,spent => decide (spent+T.tail todo≤target)
  | fuel+1,m,pre,todo,spent =>
    if spent+T.tail todo≤target then true else
      let u := T.next pre
      let rest := todo.erase u
      if u∈todo then if positive : 0<m then
        (nonloops m positive).all fun f =>
          let t := record u f
          if within spent (T.cost [singleName D.count t]) (target-T.tail rest) then true else
            match T.cost (pre++[t]) with
            | none => false
            | some z => T.check D fuel f.count (pre++[t]) rest z
      else false else false

theorem Table.search_sound {T : Table} {D : Diagram} (rows : T.Rows D)
    (singles : T.singles D=true) (pairs : T.pairs D=true) (tails : T.tails=true)
    {n : ℕ} (c : Fin D.count ↪ Fin n) (ed : Square → Fin n × Fin n)
    (different : ∀ u,(ed u).1≠(ed u).2) (fuel : ℕ) {m : ℕ} (e : Fin m ↪ Fin n)
    (pre : List PrefixEdge) (todo : List Square) (spent : ℤ) (loc : Located c e ed pre)
    (sub : todo.Sublist (List.finRange 8)) (prior : Pays D c ed (pre.map PrefixEdge.slot) spent)
    (ok : T.check D fuel m pre todo spent=true) : Pays D c ed (pre.map PrefixEdge.slot++todo) target := by
  induction fuel generalizing m pre todo spent with
  | zero =>
    exact (prior.append (T.tail_bound rows singles pairs tails c ed different sub)).mono (of_decide_eq_true ok)
  | succ fuel ih =>
    by_cases complete : spent+T.tail todo≤target
    · exact (prior.append (T.tail_bound rows singles pairs tails c ed different sub)).mono complete
    let u := T.next pre
    let rest := todo.erase u
    have pos : 0<m := by
      obtain ⟨i,_,_⟩ := loc.1 (⟨0,Nat.zero_lt_succ D.last⟩ : Fin D.count)
      exact Nat.zero_lt_of_lt i.isLt
    have sel : u∈todo := by
      by_contra absent
      simp only [Table.check,complete,if_false,show T.next pre=u from rfl,absent,Bool.false_eq_true] at ok
    simp only [Table.check,complete,if_false,show T.next pre=u from rfl,sel,if_true,dif_pos pos] at ok
    obtain ⟨f,hf,e',actual⟩ := place_next loc pos u (different u)
    let t := record u f
    have branch := List.all_eq_true.mp ok f hf
    change (if within spent (T.cost [singleName D.count t]) (target-T.tail rest) then true else
      match T.cost (pre++[t]) with
      | none => false
      | some z => T.check D fuel f.count (pre++[t]) rest z)=true at branch
    have sub' : rest.Sublist (List.finRange 8) := List.erase_sublist.trans sub
    have reorder : ((pre++[t]).map PrefixEdge.slot++rest).Perm (pre.map PrefixEdge.slot++todo) := by
      simpa only [List.map_append,List.map_cons,List.map_nil,List.append_assoc,List.singleton_append] using
        (List.perm_cons_erase sel).symm.append_left (pre.map PrefixEdge.slot)
    by_cases fast : within spent (T.cost [singleName D.count t]) (target-T.tail rest)=true
    · obtain ⟨h,hit,cheap⟩ := within_sound fast
      have used : t∈pre++[t] := List.mem_append_right pre (by simp)
      obtain ⟨k,z,names⟩ := single_located (Nat.zero_lt_succ D.last) actual used (different u)
      have one : Pays D c ed [u] h := T.offer rows names hit
      have tailPaid := T.tail_bound rows singles pairs tails c ed different sub'
      have all := ((prior.append one).append tailPaid).mono (show spent+h+T.tail rest≤target by omega)
      exact (show Pays D c ed ((pre++[t]).map PrefixEdge.slot++rest) target by
        simpa only [List.map_append,List.map_cons,List.map_nil] using all).perm reorder
    · rw [if_neg fast] at branch
      cases hit : T.cost (pre++[t]) with
      | none => simp only [hit,Bool.false_eq_true] at branch
      | some h =>
        simp only [hit] at branch
        exact (ih e' _ rest h actual sub' (T.offer rows actual hit) branch).perm reorder

structure Table.Verified (T : Table) (D : Diagram) : Prop where
  rows : T.Rows D
  singles : T.singles D=true
  pairs : T.pairs D=true
  tails : T.tails=true
  root : T.check D 8 D.count [] (List.finRange 8) 0=true

/-- Every nonloop assignment, including assignments with previously
unseen hats, obtains a price from an accepted ledger. -/
theorem Table.priced {T : Table} {D : Diagram} (V : T.Verified D) : D.Priced := by
  intro n c ed different
  have all := T.search_sound V.rows V.singles V.pairs V.tails c ed different 8 c []
    (List.finRange 8) 0 (start c ed) (List.Sublist.refl _) (pays_empty c ed) V.root
  exact all.partition

end Levine.BookPair.PriceSearch
