import Levine.PhysicalStarParity
import Levine.PhysicalPrefixSearch

/-! A cycle in the already closed edges has even incidence at every chosen
hat. Every future hat misses those edges. If every representative of one
required quotient word is odd on that cycle, the entire branch is impossible. -/
namespace Levine.GraphPrefixParity

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalStarPatterns
open PhysicalLeafWitness (odd form read)

structure Witness where
  edges : List (Fin 15)
  word : SpaceCensus.Code

/-- Check the quotient word once, independently of the search branch. -/
def Witness.separates (w : Witness) (b : Basis) : Bool :=
  (LowStarChart.words b).contains w.word && (List.finRange 16).all
    (fun a => odd w.edges (CensusStars.liftMask w.word a))

def Witness.closedAt (w : Witness) (closed : ℕ) (chosen : List ℕ) : Bool :=
  w.edges.all (fun e => closed.testBit e.val) && chosen.all (fun t => !odd w.edges t)

private theorem lift (c : Point → Bit) (q : SpaceCensus.Code) (eq : coordinates c = vector q) :
    ∃ a : Fin 16, LowStarChart.star (CensusStars.liftMask q a) = c := by
  obtain ⟨a, ha⟩ := (by decide : ∀ t : Four, ∃ a : Fin 16, pointOfNat a.val = t) (axisValues c)
  refine ⟨a, ?_⟩
  funext v
  let s := numbered.symm v
  have idx : numbered s = v := numbered.apply_symm_apply v
  have coord :=  section_bit (vector q) s
  have enc : Quotient.encode (vector q) = q.val := congrArg Fin.val (encoded_vector q)
  rw [enc, idx, ←eq] at coord
  simp only [bits, zeroSection_coordinates] at coord
  have phase := simplex_bit a s
  rw [idx, ha] at phase
  change (if (CensusStars.liftMask q a).testBit s.val then (1 : Bit) else 0) = c v
  simp only [CensusStars.liftMask, Nat.testBit_mod_two_pow, decide_eq_true s.isLt, Bool.true_and,
    Nat.testBit_xor, coord, phase, member]
  exact (by decide : ∀ x y : Bit, (if decide (x+y≠0) ^^ decide (y≠0) then (1:Bit) else 0) = x) _ _

private theorem zero_span (edges : List (Fin 15)) (stars : List ℕ)
    (even : ∀ t ∈ stars, odd edges t = false) : spanOf stars ≤ LinearMap.ker (form edges) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨t, ht, rfl⟩
  change form edges (LowStarChart.star t) = 0
  rw [read, even t ht]
  rfl

private theorem misses (edges : List (Fin 15)) (t : ℕ)
    (outside : ∀ e ∈ edges, t.testBit e.val = false) : odd edges t = false := by
  induction edges with
  | nil => rfl
  | cons e es ih =>
    change (t.testBit e.val ^^ odd es t) = false
    rw [outside e List.mem_cons_self, ih (fun u hu => outside u (List.mem_cons_of_mem _ hu))]
    rfl

/-- The quotient check applies even if the cut rank and all future vertex stars are unknown. -/
theorem Witness.excludes (w : Witness) {b : Basis} (sep : w.separates b = true)
    {n : ℕ} (i j : Point → Fin n) (image : LinearMap.range (projected i j) = decode b)
    (closed : ℕ) (chosen words : List ℕ) (stopped : w.closedAt closed chosen = true)
    (upper : LinearMap.range (cutMap i j) ≤ spanOf chosen ⊔ spanOf (PhysicalPrefixSearch.permitted words closed)) : False := by
  obtain ⟨member, oddLifts⟩ := Bool.and_eq_true_iff.mp sep
  have inChart := (decode_mem b w.word).mpr ((LowStarChart.mem_words b w.word).mp (List.contains_iff_mem.mp member))
  rw [←image] at inChart
  obtain ⟨x, hx⟩ := inChart
  obtain ⟨a, ha⟩ := lift (cutMap i j x) w.word hx
  obtain ⟨support, checked⟩ := Bool.and_eq_true_iff.mp stopped
  have chosenZero := zero_span w.edges chosen (fun t ht => by simpa using List.all_eq_true.mp checked t ht)
  have permittedZero := zero_span w.edges (PhysicalPrefixSearch.permitted words closed) (by
    intro t ht
    have disjoint : t &&& closed = 0 := beq_iff_eq.mp (List.mem_filter.mp ht).2
    apply misses
    intro e he
    have bit := congrArg (fun v : ℕ => v.testBit e.val) disjoint
    simpa only [Nat.testBit_and, List.all_eq_true.mp support e he, Bool.and_true, Nat.zero_testBit] using bit)
  have contradiction := (upper.trans (sup_le chosenZero permittedZero)) (LinearMap.mem_range_self (cutMap i j) x)
  change form w.edges (cutMap i j x) = 0 at contradiction
  rw [←ha, read, List.all_eq_true.mp oddLifts a (List.mem_finRange a), if_pos rfl] at contradiction
  exact one_ne_zero contradiction

end Levine.GraphPrefixParity
