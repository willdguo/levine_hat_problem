import Levine.GraphSpanMachine
import Levine.PhysicalCutMaskCoordinates
import Levine.MarkedMaskBudget
import Levine.ArchivePhysicalBase

namespace Levine.GraphCutSpan

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks PhysicalStarPatterns
open GraphicMinor.Codes (Code vector)

theorem represented {r k n : ℕ} (small : r + 4 ≤ 11)
    {i j : Point → Fin n} {s : List ℕ} (p : LowStarChart.Pattern i j s)
    (rank : Module.finrank Bit (SpaceCensus.decode (SpaceCensus.Archive.basis r k)) = r)
    (tag : ℕ → Code (r+4))
    (read : ∀ t ∈ s, LowStarChart.star t = RankSeven.Ambient.packed r k (vector (tag t))) :
    Represents r k (mask tag s) i j := by
  intro x
  rw [cut_span p]
  exact span_read small _ (RankSeven.Ambient.packed_injective rank) tag s read x


private theorem tail_code {r : ℕ} (x : Cells r) :
    vector (GraphicMinor.Codes.fromNat r (x.val >>> 4)) = RankSeven.Ambient.tail (vector x) := by
  funext j
  simp only [GraphicMinor.Codes.vector, GraphicMinor.Codes.fromNat, Nat.testBit_mod_two_pow,
    decide_eq_true j.isLt, Bool.true_and, Nat.testBit_shiftRight, RankSeven.Ambient.tail,
    RankSeven.Ambient.highIndex, Nat.add_comm 4]

private theorem fiber_mem {r k n m : ℕ} {i j : Point → Fin n}
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (rep : Represents r k m i j) :
    fibers r m = true := by
  apply List.all_eq_true.mpr
  intro q hq
  let u : Code r := ⟨q, List.mem_range.mp hq⟩
  have inRange : RankSeven.Ambient.quotientMap r k (vector u) ∈ LinearMap.range (projected i j) := by
    rw [image, ←RankSeven.Ambient.quotient_range]
    exact LinearMap.mem_range_self _ _
  obtain ⟨a, ha⟩ := inRange
  have belongs : coordinates (cutMap i j a) ∈ decode (Archive.basis r k) := image ▸ LinearMap.mem_range_self (projected i j) a
  obtain ⟨v, hv⟩ := (RankSeven.Ambient.packed_range (cutMap i j a)).mpr belongs
  have ht : RankSeven.Ambient.tail v = vector u := RankSeven.Ambient.quotient_injective rank
    ((RankSeven.Ambient.coordinates_packed v).symm.trans ((congrArg coordinates hv).trans ha))
  let x := GraphicMinor.Codes.word v
  have xv : vector x = v := GraphicMinor.Codes.vector_word _
  have addr := congrArg Fin.val (GraphicMinor.Codes.vector_injective ((tail_code (r:=r) x).trans ((congrArg RankSeven.Ambient.tail xv).trans ht)))
  have low : x.val >>> 4 < 2^r := by
    have bound : x.val < 2^r * 2^4 := lt_of_lt_of_eq x.isLt (pow_add 2 r 4)
    rw [Nat.shiftRight_eq_div_pow]
    omega
  change (x.val >>> 4) % 2^r = q at addr
  rw [Nat.mod_eq_of_lt low, Nat.shiftRight_eq_div_pow] at addr
  have active : m.testBit x.val = true := (rep x).mpr (by rw [xv, hv]; exact LinearMap.mem_range_self _ _)
  apply bne_iff_ne.mpr
  intro no
  have flag := congrArg (fun z : ℕ => z.testBit (x.val%16)) no
  have range : (65535:ℕ).testBit (x.val%16) = true :=
    (Nat.testBit_two_pow_sub_one 16 _).trans (decide_eq_true (Nat.mod_lt _ (by decide)))
  have loc : x.val%16 + 16*q = x.val := by omega
  simp only [Nat.testBit_and, Nat.testBit_shiftRight, range, Bool.and_true, Nat.zero_testBit,
    Nat.add_comm (16*q) _, loc, active] at flag
  contradiction

private theorem bipartite_false {r k n m : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (odd : ArchivePhysical.IsOdd i j) (x : Cells r) (active : m.testBit x.val = true)
    (full : field k x = 32767) : False := by
  obtain ⟨a, ha⟩ := (rep x).mp active
  apply odd
  refine ⟨fun v => decide (a v ≠ 0), fun v => ?_⟩
  have bit := congrFun (ha.trans (field_read k x).symm) v
  rw [full] at bit
  change a (i v) + a (j v) = (if (2^15-1 : ℕ).testBit (numbered.symm v).val then 1 else 0) at bit
  rw [Nat.testBit_two_pow_sub_one, decide_eq_true (numbered.symm v).isLt, if_pos rfl] at bit
  exact (by decide : ∀ a b : Bit, a+b=1 → decide (a≠0)≠decide (b≠0)) _ _ bit

/-- All numerical fields are checked once against the chart and the marked
cut price. Reaching a leaf only requires its membership mask. -/
def Chart.valid {r : ℕ} (c : Chart r) (k : ℕ) :=
  let b := Archive.basis r k
  let words := LowStarChart.candidates b
  words.all (fun t => field k (c.tag t) == t) &&
    words.all (fun t => (List.range 15).all fun e =>
      !(t.testBit e && ((t &&& (2^e-1))==0)) || decide (t ∈ c.family e)) &&
    c.full.all (fun x => field k x == 32767) &&
    c.marks.all (fun a => (List.finRange (2^(r+4))).all fun x =>
      c.peaks.atCut x.val + bit a.2 x.val == MarkedCutPrice.upper a.1 (field (r:=r) k x))

private theorem chart_paid {r k m : ℕ} (c : Chart r) (a : Fin 16) (extra : ℕ)
    (cost : ∀ x : Cells r, c.peaks.atCut x.val + bit extra x.val = MarkedCutPrice.upper a (field k x))
    (yes : pays c.peaks (2^(r+1)) m extra (if a.val = 0 then 30 else 32) = true) :
    0 ≤ total m (fun x : Cells r => MarkedMaskBudget.digit a (field k x)) := by
  have count : 8*2^(r+1) = 2^(r+4) := by
    exact (Nat.mul_comm 8 _).trans (pow_add 2 (r+1) 3).symm
  have h := pays_sum yes
  rw [count] at h
  change 5*(∑ x : Cells r, bit m x.val * (c.peaks.atCut x.val + bit extra x.val)) ≤
      (if a.val=0 then 30 else 32)*(∑ x : Cells r, bit m x.val) at h
  simp only [cost] at h
  have ht : ((if a.val=0 then 30 else 32 : ℕ) : ℤ) = RankSeven.BitScores.threshold a := by
    unfold RankSeven.BitScores.threshold; split <;> rfl
  have hs (x : Cells r) : ((bit m x.val : ℕ) : ℤ) = switch m x.val := by
    cases hm : m.testBit x.val <;> simp [bit, switch, hm]
  have cast := Int.ofNat_le.mpr h
  rw [Nat.cast_mul, Nat.cast_mul, ht] at cast
  push_cast at cast
  simp only [hs] at cast
  simp only [total, MarkedMaskBudget.digit, sub_mul, Finset.sum_sub_distrib, ←Finset.mul_sum,
    mul_assoc, mul_comm (switch m _)] at *
  linarith only [cast]

theorem chart {r k : ℕ} (small : r+4 ≤ 11) (c : Chart r)
    (allWords : SpaceCensus.CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (valid : c.valid k = true)
    (terminal : ℕ → List ℕ → Bool) (run : c.run terminal = true)
    (ends : ∀ m s, terminal m s = true → ∀ {n : ℕ} {i j : Point → Fin n}, LinearMap.range (projected i j) = decode (Archive.basis r k) →
      Represents r k m i j → LowStarChart.Pattern i j s →
      ∀ f : FiniteGame.Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j) :
    ∀ {n : ℕ} (i j : Point → Fin n), (∀ v, i v ≠ j v) → ArchivePhysical.IsOdd i j →
      LinearMap.range (projected i j) = decode (Archive.basis r k) →
      ∀ f : FiniteGame.Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j := by
  intro n i j distinct odd image f high
  simp only [Chart.valid, Bool.and_eq_true] at valid
  obtain ⟨⟨⟨tags, bySlot⟩, allOnes⟩, costs⟩ := valid
  have cover (t : ℕ) (ht : t ∈ LowStarChart.candidates (Archive.basis r k)) (e : ℕ) (he : e < 15)
      (marked : t.testBit e = true) (least : t &&& (2^e-1) = 0) : t ∈ c.family e := by
    have ok := List.all_eq_true.mp (List.all_eq_true.mp bySlot t ht) e (List.mem_range.mpr he)
    simpa only [marked, least, beq_self_eq_true, Bool.and_self, Bool.not_true, Bool.false_or, decide_eq_true_eq] using ok
  obtain ⟨s, stopped, ⟨pattern⟩, inside⟩ := reached _ i j distinct image c.family cover c.tag _ run
  let m := mask c.tag s
  have rep : Represents r k m i j := represented small pattern rank c.tag (by
    intro t ht
    have eq := beq_iff_eq.mp (List.all_eq_true.mp tags t (inside t ht))
    change GradientMask.signBits t = _
    exact (congrArg GradientMask.signBits eq.symm).trans (field_read k _))
  have fibersOK := fiber_mem image rank rep
  have oddOK : c.bipartite m = false := by
    cases h : c.full with
    | none => simp [Chart.bipartite, h]
    | some x =>
      have full : field k x = 32767 := by simpa [h] using allOnes
      cases hit : m.testBit x.val
      · simp [Chart.bipartite, h, hit]
      · exact (bipartite_false rep odd x hit full).elim
  change c.stop terminal m s = true at stopped
  simp only [Chart.stop, fibersOK, Bool.not_true, oddOK, Bool.false_or, Bool.or_eq_true] at stopped
  rcases stopped with paid | leaf
  · obtain ⟨⟨a, extra⟩, member, yes⟩ := List.any_eq_true.mp paid
    have costsAt := List.all_eq_true.mp costs (a,extra) member
    have pos := chart_paid c a extra (fun x => beq_iff_eq.mp (List.all_eq_true.mp costsAt x (List.mem_finRange _))) yes
    exact (MarkedMaskBudget.rejects rep image rank allWords (field k) (field_read k) (field_small k) a pos f high).elim
  · exact ends m s leaf image rep pattern f high

end Levine.GraphCutSpan
