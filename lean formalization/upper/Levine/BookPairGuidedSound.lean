import Levine.BookPairGuidedMachine
import Levine.BookPairSymmetryPerm

/-! Every expensive extension appears in the guided scan. A proposed ticket
pays for that extension only after the complete ordered prefix has matched
the ticket's terms. The packet addresses never enter the conclusion. -/

namespace Levine.BookPair.PriceSearch.Guided
open SevenProduct Books.EdgeSearch Symmetry
open private stepOf from Levine.BookPairPriceProgramSound
open private Symmetry.expensive from Levine.BookPairSymmetryNotebook
open private force_eq from Levine.BookPairProjectedCache

set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

variable {L : PriceLedger} {D : Diagram} {data : Array ℕ}
  {m : ℕ} {pre : List PrefixEdge} {todo : List Square} {spent : ℤ}

def Scores (D : Diagram) (L : PriceLedger) : Prop :=
  ∀ i, Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling

private theorem pays (scores : Scores D L) {j : ℕ} (bound : j < L.ticketCount)
    (matchTerms : L.rawTermsAgree j (pre.map encodeEdge) = true) :
    Financed D pre (L.numericTicket j).ceiling := by
  refine Or.inr ⟨(L.numericTicket j).price, ?_⟩
  have pay : Supported D ((L.numericTicket j).terms.map numericEdge)
      (L.numericTicket j).price (L.numericTicket j).ceiling := scores ⟨j,bound⟩
  rw [L.rawTermsAgree_sound j _ matchTerms, List.map_map,
    show numericEdge ∘ encodeEdge = id by rfl, List.map_id] at pay
  exact pay

private theorem work_scan (test : Program.Step → Bool) (n m : ℕ) (limit : ℤ)
    (rows : List Program.Rank) :
    (work n m limit rows).all test = Program.scan limit
      (fun r => (Program.expansions n m r.term).all test) rows := by
  induction rows with
  | nil => rfl
  | cons a xs ih =>
    by_cases small : a.fee ≤ limit
    · simp only [work, Program.scan, if_pos small, List.all_nil]
    · simp only [work, Program.scan, if_neg small, List.all_append, ih]

private theorem needed (h : Ready D L data) (u : Square) (limit : ℤ)
    {f : Extension m} (fd : f.pair.1 ≠ f.pair.2)
    (high : within spent (L.table.cost [singleName D.count (record u f)]) limit ≠ true) :
    stepOf f ∈ work L.count m (limit - spent) (L.rawOrder data u) := by
  classical
  let xs := work L.count m (limit - spent) (L.rawOrder data u)
  apply of_decide_eq_true
  apply Symmetry.expensive h u (fun x => decide (x ∈ xs)) limit _ fd high
  rw [←work_scan]
  exact List.all_eq_true.mpr fun _ mem => decide_eq_true mem

theorem solve (h : Ready D L data) (scores : Scores D L) (paid : Financed D pre spent)
    (sub : todo.Sublist (List.finRange 8))
    (slots : (pre.map PrefixEdge.slot ++ todo).Perm (List.finRange 8))
    {saved : SearchPosition → Bool} (known : Allows D saved)
    (book : PacketTree) (fuel pos : ℕ)
    (ok : check L data book saved fuel pos m (pre.map encodeEdge) todo spent = true) :
    Solved D m pre := by
  induction fuel generalizing m pre todo spent pos with
  | zero => exact close h.header paid sub slots (of_decide_eq_true ok)
  | succ fuel ih =>
    by_cases cheap : spent + L.rawTail todo ≤ Program.target
    · exact close h.header paid sub slots cheap
    simp only [check, if_neg cheap, force_eq] at ok
    split at ok
    · rename_i success
      have done := known _ success
      simpa only [List.map_map, show numericEdge ∘ encodeEdge = id by rfl, List.map_id] using done
    · let u := Fin.ofNat 8 (book.get pos % 8)
      by_cases valid : u ∈ todo ∧ 0 < m
      · rw [if_pos valid] at ok
        refine step h.header paid sub slots u valid.1 valid.2 ?_
        intro f hf high
        have fd := of_decide_eq_true (List.mem_filter.mp hf).2
        obtain ⟨code,first⟩ := visited ok (needed h u _ fd high)
        let t := record u f
        have names : (pre++[t]).map encodeEdge = pre.map encodeEdge++[(stepOf f).edge u] := by
          simp [t]
          rfl
        dsimp only [u] at names
        rw [←names] at first
        simp only [Bool.and_eq_true, decide_eq_true_eq] at first
        obtain ⟨⟨bound,agree⟩,next⟩ := first
        apply ih (m := f.count) (pays scores bound agree) (List.erase_sublist.trans sub) _ _ next
        simp only [List.map_append,List.map_cons,List.map_nil,List.append_assoc,List.singleton_append]
        exact ((List.perm_cons_erase valid.1).symm.append_left _).trans slots
      · rw [if_neg valid] at ok
        contradiction

def Receipt (D : Diagram) (L : PriceLedger) (data : Array ℕ)
    (m : ℕ) (xs : List Program.Edge) : Prop :=
  Scores D L → Symmetry.Receipt D L data m xs

structure Notebook (D : Diagram) (L : PriceLedger) (data : Array ℕ) where
  test : SearchPosition → Bool
  sound : Scores D L → Ready D L data → Allows D test

variable {xs ys : List Program.Edge}

theorem Receipt.movePerm (a : {a : Action D // a.check = true}) (h : D.count ≤ m)
    (perm : ((xs.map numericEdge).map (image a.val a.val.hats)).Perm (ys.map numericEdge))
    (paid : Receipt D L data m ys) : Receipt D L data m xs :=
  fun scores => Symmetry.Receipt.movePerm a h perm (paid scores)

namespace Notebook

def empty (D : Diagram) (L : PriceLedger) (data : Array ℕ) : Notebook D L data :=
  ⟨fun _ => false, by intro _ _ s; simp⟩

def add (other : Notebook D L data) (paid : Receipt D L data m xs) : Notebook D L data where
  test s := decide (s.count = m ∧ s.edges = xs) || other.test s
  sound scores ready s good := by
    rcases Bool.or_eq_true_iff.mp good with hit|later
    · obtain ⟨count,edges⟩ := of_decide_eq_true hit
      rw [count,edges]
      exact paid scores ready
    · exact other.sound scores ready s later

def split (pivot : ℕ) (left right : Notebook D L data) : Notebook D L data where
  test s := if Program.tag s.edges < pivot then left.test s else right.test s
  sound scores ready s ok := by
    change (if Program.tag s.edges < pivot then left.test s else right.test s) = true at ok
    split at ok
    · exact left.sound scores ready s ok
    · exact right.sound scores ready s ok

theorem check (known : Notebook D L data) (s : SearchPosition) (book : PacketTree) (pos : ℕ)
    (ok : Symmetry.Notebook.fits L s = true)
    (done : Guided.check L data book known.test s.fuel pos s.count s.edges s.remaining s.spent = true) :
    Receipt D L data s.count s.edges := by
  intro scores h
  obtain ⟨sub,slots,valid⟩ := of_decide_eq_true ok
  have paid : Financed D (s.edges.map numericEdge) s.spent := by
    rcases valid with ⟨empty,zero⟩|cost
    · exact Or.inl ⟨by simp [empty],zero⟩
    · apply Or.inr
      apply h.header.rows
      simpa only [PriceLedger.table,List.map_map,show encodeEdge ∘ numericEdge = id by rfl,
        List.map_id] using cost
  apply solve h scores paid sub slots (known.sound scores h) book s.fuel pos
  simpa only [List.map_map,show encodeEdge ∘ numericEdge = id by rfl, List.map_id] using done

end Notebook
end Levine.BookPair.PriceSearch.Guided
