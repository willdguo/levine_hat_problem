import Levine.BitMaskSum
import Levine.LayoutDualBudget
import Levine.MixedDoubleCharts

/-! To pay for an endpoint layout, it suffices to sum a price's Walsh
coefficients at its surviving normals. Each table of coefficients is
verified against the original exterior inequalities once per chart. -/
namespace Levine.LayoutPriceLedger

open Anchor CutSpace FiniteGame QuotientBridge PhysicalCutMasks SpaceCensus
open GraphicMinor.Codes (vector)
open RankSeven.Ambient (packed)
open Finset
open private gain_total of_gain from Levine.HyperplaneExteriorPrices
open private total_members from Levine.PhysicalCutMaskBatch
open scoped BigOperators

def value (table b : ℕ) := 2*readBudget table b - readBudget table 0

def pays (r table m : ℕ) := decide (0 ≤ BitMaskSum.sum (value table) (r+4) 0 m)

private theorem sum_total (r m : ℕ) (f : ℕ → ℤ) :
    BitMaskSum.sum f (r+4) 0 m = total m (fun x : Cells r => f x.val) := by
  rw [BitMaskSum.spec]
  simp only [Nat.zero_add]
  rw [← Fin.sum_univ_eq_sum_range (fun a => if m.testBit a then f a else 0)]
  apply sum_congr rfl
  intro a _
  cases h : m.testBit a.val <;> simp [switch,h]

private theorem plain {r : ℕ} (normal : Cells r → ℕ) (b : Cells r) (g : Cells r → ℤ) :
    total (normal b &&& DoubleMarkedCharts.full r) g = total (normal b) g := by
  apply sum_congr rfl
  intro x _
  simp [switch,Nat.testBit_and,DoubleMarkedCharts.full,Nat.testBit_two_pow_sub_one,x.isLt]

theorem rejects {r k n : ℕ} {i j : Point → Fin n} (narrow : r+4 ≤ 11)
    (normal : Cells r → ℕ) (nr : NormalReads normal) (zero : normal 0 = DoubleMarkedCharts.full r)
    (matrix : Cells r → ℤ)
    (entries : ∀ x, matrix x = incidence (fun b => normal b &&& DoubleMarkedCharts.full r) x)
    (word : Cells r → ℕ) (read : ∀ x, GradientMask.signBits (word x) = packed r k (vector x))
    (fits : (2^(r+4) : ℕ) * (10000 : ℤ) < SevenProduct.Packed.marker)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (xs : List (Cells r)) (rep : Represents r k (PhysicalLayoutSpan.cutMask narrow xs) i j)
    (p : Exterior.Certificate × ℕ) (valid : MixedDoubleCharts.validPrice matrix word p=true)
    (paid : pays r p.2 (LayoutDualBudget.mask normal xs) = true)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  simp only [MixedDoubleCharts.validPrice,Bool.and_eq_true,beq_iff_eq] at valid
  obtain ⟨⟨base,lim⟩,table⟩ := valid
  let g := Exterior.margin (r:=r) p.1
  have atWord (b : Cells r) : readBudget p.2 b.val = total (normal b) g := by
    rw [table,←plain normal b g]
    exact budget_at _ matrix entries g 10000 (by decide)
      (fun x => of_decide_eq_true (List.all_eq_true.mp lim x (List.mem_finRange x))) fits b
  have atZero : readBudget p.2 0 = total (DoubleMarkedCharts.full r) g := zero ▸ atWord 0
  have ft (b : Cells r) : value p.2 b.val = LayoutDualBudget.coefficient normal g b := by
    rw [value,LayoutDualBudget.coefficient,atWord,atZero]
    rfl
  have pos := of_decide_eq_true paid
  rw [sum_total,total_members] at pos
  have pos' : 0 ≤ ∑ b : Members r (LayoutDualBudget.mask normal xs), LayoutDualBudget.coefficient normal g b.val := by
    simpa only [←ft] using pos
  have gain := LayoutDualBudget.nonnegative narrow normal nr xs g pos'
  exact p.1.rejects rep image rank word read (packedEdgeColumn matrix word)
    (packedEdgeColumn_read normal nr matrix entries word read)
    (of_gain base (by rw [gain_total]; exact gain)) f

end Levine.LayoutPriceLedger
