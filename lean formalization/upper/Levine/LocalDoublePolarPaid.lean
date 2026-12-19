import Levine.LocalDoublePolarLinear
import Levine.LocalDoublePolarWeighted

/-! A single packed weighted exterior bounds the score for every cut.
On selected conflict groups the endpoint equations force additional
losses, checked against the actual edge prices. -/
namespace Levine.LocalDoubleCut.Polar.Price

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open SpaceCensus PhysicalCutMasks PhysicalCutMasks.Exterior ChartWalshPrice.Adaptive
open SevenProduct
open private contribution testRelation linear_odd from Levine.LocalDoublePolarLinear
open private distinct_sum from Levine.LocalDoublePolarSum
open private price_eq from Levine.LocalDoublePolarWeighted
open private edges limits from Levine.PhysicalExteriorCertificates
open private term_read from Levine.PhysicalExteriorBounds
open private total_members from Levine.PhysicalCutMaskBatch
open scoped BigOperators

variable {n r k m : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private theorem cap (patterns : Patterns r) (p : Certificate)
    (ok : ChartWalshPrice.shape r (fastColumn r k) p = true) :
    0 < p.mass ∧ ∀ (x : Cells r) (a : Fin 16),
      price p (cachedField k x &&& Quotient.simplexMask a.val) ≤ p.top x := by
  simp only [ChartWalshPrice.shape,fastColumn_eq patterns,Bool.and_eq_true,
    decide_eq_true_eq,beq_iff_eq,and_assoc] at ok
  obtain ⟨positive,small,size,guarded,verified⟩ := ok
  refine ⟨positive,fun x a => ?_⟩
  have mass : (p.mass:ℤ) = ∑ e,(p.weight e:ℤ) := by
    simp only [Certificate.mass,List.sum_ofFn,Nat.cast_sum]
  have fits (y : Cells r) : -(Packed.marker:ℤ) < p.top y - Exterior.score p.weight a (field k y) ∧
      p.top y - Exterior.score p.weight a (field k y) < Packed.marker := by
    have e := limits p.weight (field k y) a
    rw [←mass] at e
    have lower : 0 ≤ p.top y := Int.natCast_nonneg _
    have upper : p.top y < (Packed.marker : ℤ) := by
      change (Packed.digit p.upper y.val : ℤ) < (Packed.marker:ℤ)
      exact_mod_cast Packed.digit_small _ p.upper guarded y
    have short : (15:ℤ)*p.mass < Packed.marker := by exact_mod_cast small
    omega
  rw [price_eq,cachedField_eq]
  have coded : (p.upper:ℤ) = Packed.vector (p.top (r:=r)) :=
    (Packed.decode_vector _ _ size).symm
  have h := List.all_eq_true.mp verified a (List.mem_finRange _)
  apply Packed.vector_dominates p.top (fun y => Exterior.score p.weight a (field k y)) fits _ x
  simpa only [coded,term_read p.weight (field k) (ChartPackedColumns.columns r k)
    (ChartPackedColumns.columns_read r k) p.edge (edges p)] using h

def valid (k m : ℕ) (p : Certificate) (w : LinearGroup r) :=
  let g := w.data
  let cuts := cachedField k ∘ g.address
  (w.relations.all (testRelation cuts) &&
    conflict cuts (dual r k m) (fun a => g.target a ^^^ contribution w.relations a)
      g.equations) &&
  (List.finRange g.size).all fun z =>
    let x := g.address z
    m.testBit x.val && ((g.target z == 0) ||
      (g.support.testBit x.val && Price.forces p (p.top x) (cachedField k x) (g.target z) g.loss))

def paid (k m : ℕ) (p : Certificate) (gs : List (LinearGroup r)) :=
  ChartWalshPrice.shape r (fastColumn r k) p && gs.all (valid k m p) && distinct (gs.map LinearGroup.data) 0 &&
  decide (0 ≤ p.gain (r:=r) m + 5*(((gs.map LinearGroup.data).map Group.loss).sum : ℤ))

private theorem read_gain (r m : ℕ) (p : Certificate) :
    p.gain (r:=r) m = 16*(Fintype.card (Members r m) : ℤ)*p.mass -
      5*∑ x : Members r m,p.top x.val := by
  have h := total_members m (fun x : Cells r => 16*(p.mass:ℤ)-5*p.top x)
  rw [sum_sub_distrib,sum_const,card_univ,nsmul_eq_mul,←Finset.mul_sum] at h
  rw [show 16*(Fintype.card (Members r m):ℤ)*p.mass =
    (Fintype.card (Members r m):ℤ)*(16*(p.mass:ℤ)) by ring,←h,Certificate.gain,List.sum_ofFn,total]
  apply sum_congr rfl
  intro x _
  cases e : m.testBit x.val <;> simp [switch,e]

set_option maxHeartbeats 1300000 in
theorem rejects (patterns : Patterns r)
    (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (p : Certificate) (ws : List (LinearGroup r)) (ok : paid k m p ws = true)
    (high : GraphRelabel.High i j f) : False := by
  simp only [paid,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨pos,bound⟩ := cap patterns p ok.1.1.1
  obtain ⟨B,cuts,large⟩ := weighted_pairs p pos rep chart rank high
  let T (x : Cells r) := B (signBits (cachedField k x))
  let gs := ws.map LinearGroup.data
  let slack (x : Members r m) := 2*p.top x.val - pair p i j f (T x.val)
  have nonneg (x : Members r m) : 0 ≤ slack x := by
    apply sub_nonneg.mpr
    have h := signed_loss (f:=f) p (D:=0) (L:=0) (bound x.val) _ (cuts x.val x.property) (.inl rfl)
    simpa only [Nat.cast_zero,mul_zero,add_zero] using h
  have each (g : Group r) (hg : g ∈ gs) :
      ∃ x : Members r m, g.support.testBit x.val.val = true ∧ 2*(g.loss : ℤ) ≤ slack x := by
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hg
    have test := List.all_eq_true.mp ok.1.1.2 w hw
    simp only [valid,Bool.and_eq_true] at test
    let g := w.data
    have row (z : Fin g.size) := Bool.and_eq_true_iff.mp
      (List.all_eq_true.mp test.2 z (List.mem_finRange z))
    obtain ⟨z,bad⟩ := linear_odd i j B (cachedField k ∘ g.address)
      (cycle_of_dual patterns rep chart rank)
      (fun z => cuts _ (row z).1) test.1.1 test.1.2
    have critical := (row z).2
    simp only [Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at critical
    rcases critical with zero | full
    · exact (bad (by rw [zero,pairing_zero])).elim
    refine ⟨⟨g.address z,(row z).1⟩,full.1,?_⟩
    apply le_sub_iff_add_le.mpr
    rw [add_comm]
    exact signed_loss p (bound _) _ (cuts _ (row z).1) (.inr ⟨full.2,bad⟩)
  have cost := distinct_sum slack nonneg gs each 0 ok.1.2
  simp only [Nat.zero_testBit,Bool.false_eq_true,if_false,slack,
    sum_sub_distrib,←Finset.mul_sum] at cost
  have excessPaid := ok.2
  rw [read_gain] at excessPaid
  dsimp only [T,gs] at cost
  linarith only [cost,excessPaid,large]

end Levine.LocalDoubleCut.Polar.Price
