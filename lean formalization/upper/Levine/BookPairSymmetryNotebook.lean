import Levine.BookPairSymmetrySearch
import Levine.ResidualTransfers.CachedTree
import Levine.BookPairTicketSymmetry

/-! A verified solved prefix may stop the endpoint search at any later
occurrence of that prefix. The future order of slots and the choice of
prices at the old and new positions need not agree. -/

namespace Levine.BookPair.PriceSearch.Symmetry
open SevenProduct Books.EdgeSearch
open private stepOf expands order_read scan_read ranks_read from Levine.BookPairPriceProgramSound
open private Priority.classify scan_hit from Levine.BookPairPricePriority
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

variable {L : PriceLedger} {D : Diagram} {data : Array ℕ}
  {m : ℕ} {pre : List PrefixEdge} {todo : List Square} {spent : ℤ}

structure Ready (D : Diagram) (L : PriceLedger) (data : Array ℕ) : Prop where
  header : Header D L.table
  same : D.count = L.count
  order : (L.priority data).Valid L.table D

theorem Ready.make (same : D.last = L.last) (ok : L.searchHeader data = true)
    (scores : ∀ i, Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling) :
    Ready D L data := by
  refine ⟨header_of_search L D same data ok scores, congrArg Nat.succ same, ?_⟩
  obtain ⟨first,_⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨checks,_⟩ := Bool.and_eq_true_iff.mp first
  obtain ⟨ranks,_⟩ := L.slotChecks_sound data checks
  obtain ⟨last,axis,left,right⟩ := D
  change last = L.last at same
  subst last
  have v := L.priority_valid data (ranks_read L data ranks)
  exact ⟨v.sorted,v.covers⟩

private theorem expensive (h : Ready D L data)
    (u : Square) (test : Program.Step → Bool) (limit : ℤ)
    (ok : Program.scan (limit - spent) (fun r =>
      (Program.expansions L.count m r.term).all test) (L.rawOrder data u) = true)
    {f : Extension m} (fd : f.pair.1 ≠ f.pair.2)
    (high : within spent (L.table.cost [singleName D.count (record u f)]) limit ≠ true) :
    test (stepOf f) = true := by
  have seen : scan (limit-spent)
      (fun r => (expansions D.count m r.term).all fun g => test (stepOf g))
      ((L.priority data).order u) = true := by
    rw [order_read]
    refine scan_read _ _ _ ?_ _ ok
    intro a ha
    apply List.all_eq_true.mpr
    intro g hg
    change g ∈ expansions D.count m (numericEdge a.term) at hg
    have member := expands hg
    rw [encode_numeric,h.same] at member
    exact List.all_eq_true.mp ha (stepOf g) member
  obtain ⟨r,mem,eq,hit⟩ := Priority.classify h.order u f fd
  rw [←eq,hit] at high
  have big : limit-spent < r.fee := by
    simp only [within, ne_eq, decide_eq_true_eq] at high
    omega
  have pass := scan_hit (h.order.sorted _) seen mem big
  have ex := mem_expansions D.count u f fd
  rw [←eq] at ex
  exact List.all_eq_true.mp pass f ex

def Allows (D : Diagram) (saved : SearchPosition → Bool) : Prop :=
  ∀ s, saved s = true → Solved D s.count (s.edges.map numericEdge)

theorem solve_saved (h : Ready D L data) (paid : Financed D pre spent)
    (sub : todo.Sublist (List.finRange 8))
    (slots : (pre.map PrefixEdge.slot ++ todo).Perm (List.finRange 8))
    {saved : SearchPosition → Bool} (known : Allows D saved)
    (fuel : ℕ) (ok : L.checkWith data saved fuel m (pre.map encodeEdge) todo spent = true) :
    Solved D m pre := by
  induction fuel generalizing m pre todo spent with
  | zero => exact close h.header paid sub slots (of_decide_eq_true ok)
  | succ fuel ih =>
    by_cases cheap : spent + L.rawTail todo ≤ Program.target
    · exact close h.header paid sub slots cheap
    simp only [PriceLedger.checkWith, if_neg cheap] at ok
    split at ok
    · rename_i success
      have done := known _ success
      simpa only [List.map_map, show numericEdge ∘ encodeEdge = id by rfl, List.map_id] using done
    · let u := L.rawNext (pre.map encodeEdge)
      by_cases valid : u ∈ todo ∧ 0 < m
      · rw [if_pos valid] at ok
        refine step h.header paid sub slots u valid.1 valid.2 ?_
        intro f hf high
        have fd := of_decide_eq_true (List.mem_filter.mp hf).2
        have first := expensive h u _ _ ok fd high
        let t := record u f
        have names : (pre++[t]).map encodeEdge = pre.map encodeEdge++[(stepOf f).edge u] := by
          simp [t]
          rfl
        change (match L.rawCost (pre.map encodeEdge++[(stepOf f).edge u]) with
          | none => false
          | some z => L.checkWith data saved fuel f.count (pre.map encodeEdge++[(stepOf f).edge u])
              (todo.erase u) z) = true at first
        rw [←names] at first
        cases cost : L.rawCost ((pre++[t]).map encodeEdge) with
        | none => simp only [cost,Bool.false_eq_true] at first
        | some z =>
          have next : Financed D (pre++[t]) z := Or.inr (h.header.rows _ z cost)
          apply ih next (List.erase_sublist.trans sub) _ (by simpa only [cost] using first)
          simp only [List.map_append,List.map_cons,List.map_nil,List.append_assoc,List.singleton_append]
          exact ((List.perm_cons_erase valid.1).symm.append_left _).trans slots
      · rw [if_neg valid] at ok
        contradiction

end Levine.BookPair.PriceSearch.Symmetry


/-! Cut an endpoint proof into saved subtrees. An occurrence is identified
by its ordered edges and current number of named hats. Each witness either
replays a subtree or transports an independently solved occurrence. -/

namespace Levine.BookPair.PriceSearch.Symmetry
open SevenProduct Books.EdgeSearch
set_option maxHeartbeats 1200000

def Receipt (D : Diagram) (L : PriceLedger) (data : Array ℕ)
    (m : ℕ) (xs : List Program.Edge) : Prop :=
  Ready D L data → Solved D m (xs.map numericEdge)

structure Notebook (D : Diagram) (L : PriceLedger) (data : Array ℕ) where
  test : SearchPosition → Bool
  sound : Ready D L data → Allows D test

variable {L : PriceLedger} {D : Diagram} {data : Array ℕ} {m : ℕ}
    {xs ys : List Program.Edge}

theorem Receipt.move (a : {a : Action D // a.check = true}) (h : D.count ≤ m)
    (eq : (xs.map numericEdge).map (image a.val a.val.hats) = ys.map numericEdge)
    (paid : Receipt D L data m ys) : Receipt D L data m xs := by
  let e : Equiv.Perm (Fin m) := enlarge a.val.hats h rfl
  have extend : Extends a.val e := by
    intro i j same
    change name a.val.hats j.val = _
    simp only [same,name,dif_pos i.isLt,Fin.eta]
  have names : name e = name a.val.hats := by
    funext i
    by_cases hm : i < m
    · rw [name, dif_pos hm]
      rfl
    · have old : ¬ i < D.count := fun hi => hm (hi.trans_le h)
      simp only [name, dif_neg hm, dif_neg old]
  have image_eq : image a.val e = image a.val a.val.hats := by
    funext t
    simp only [image,names]
  intro ready
  apply transport a.property e extend
  rw [image_eq,eq]
  exact paid ready

theorem Receipt.root (paid : Receipt D L data D.count []) (ready : Ready D L data) :
    D.Priced := priced (paid ready)

namespace Notebook

def empty (D : Diagram) (L : PriceLedger) (data : Array ℕ) : Notebook D L data :=
  ⟨fun _ => false, by intro _ s; simp⟩

def add (other : Notebook D L data) (paid : Receipt D L data m xs) : Notebook D L data where
  test s := decide (s.count = m ∧ s.edges = xs) || other.test s
  sound ready s good := by
    rcases Bool.or_eq_true_iff.mp good with hit|later
    · obtain ⟨count,edges⟩ := of_decide_eq_true hit
      rw [count,edges]
      exact paid ready
    · exact other.sound ready s later

def fits (L : PriceLedger) (s : SearchPosition) : Bool :=
  decide (s.remaining.Sublist (List.finRange 8) ∧
    ((s.edges.map numericEdge).map PrefixEdge.slot ++ s.remaining).Perm (List.finRange 8) ∧
    ((s.edges = [] ∧ s.spent = 0) ∨ L.rawCost s.edges = some s.spent))

theorem check (known : Notebook D L data) (s : SearchPosition) (ok : fits L s = true)
    (done : L.cachedCheck data known.test s.fuel s.count s.edges s.remaining s.spent = true) :
    Receipt D L data s.count s.edges := by
  intro h
  obtain ⟨sub,slots,valid⟩ := of_decide_eq_true ok
  have paid : Financed D (s.edges.map numericEdge) s.spent := by
    rcases valid with ⟨empty,zero⟩|cost
    · exact Or.inl ⟨by simp [empty],zero⟩
    · apply Or.inr
      apply h.header.rows
      simpa only [PriceLedger.table,List.map_map,show encodeEdge ∘ numericEdge = id by rfl,
        List.map_id] using cost
  apply solve_saved h paid sub slots (known.sound h) s.fuel
  simpa only [PriceLedger.cachedCheck_eq,List.map_map,show encodeEdge ∘ numericEdge = id by rfl,
    List.map_id] using done

end Notebook
end Levine.BookPair.PriceSearch.Symmetry
