import Levine.DoubleCutMasks
import Levine.CutBudgetDigits
import Levine.TwoCutTotals
import Levine.MarkedMaskBudget

/-! After a chart has been reduced to at most two independent cut
equations, the intersection identity prices it using four entries from a
single table. The same table works for all choices of the two normals. -/
namespace Levine.DoubleMarkedCharts

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks PhysicalCutMasks
open GraphicMinor.Codes (Code xor vector)
open RankSeven.Ambient (packed)
open SpaceCensus.CensusTable (Holds)
open private bounded from Levine.MarkedMaskBudget

def full (r : ℕ) := 2^(2^(r+4)) - 1
def price {r : ℕ} (matrix : Cells r → ℤ) (field : Cells r → ℕ) (a : Fin 16) :=
  budget (b := 2^(r+4)) matrix (fun x => MarkedMaskBudget.digit a (field x))

def pays {r : ℕ} (table : ℕ) (p : Cells r × Cells r) : Bool := decide
  (readBudget table 0 ≤ readBudget table p.1.val + readBudget table p.2.val +
    readBudget table (xor p.1 p.2).val)

def allPaid (r : ℕ) (tables : List (Fin 16 × ℕ)) :=
  (List.finRange 67).all fun a => (DoubleCutMasks.pairs r (FourSubspaces.basis a)).all
    fun p => tables.any (fun t => pays t.2 p)

/-- The exact price of an intersection, including repeated or zero normals. -/
theorem twice_total {r : ℕ} (normal : Cells r → ℕ) (zero : normal 0 = full r)
    (third : ∀ a b x : Cells r, (normal (xor a b)).testBit x.val =
      ((normal a).testBit x.val == (normal b).testBit x.val))
    (p : Cells r × Cells r) (u : Cells r → ℤ) :
    2 * total (DoubleCutMasks.pairMask normal p) u =
      total (normal p.1 &&& full r) u + total (normal p.2 &&& full r) u +
      total (normal (xor p.1 p.2) &&& full r) u - total (normal 0 &&& full r) u := by
  let ms (b : Cells r) := normal b &&& full r
  have top (x : Cells r) : (full r).testBit x.val = true := by
    simp [full, Nat.testBit_two_pow_sub_one, x.isLt]
  have plain (b x : Cells r) : (ms b).testBit x.val = (normal b).testBit x.val := by
    simp only [ms, Nat.testBit_and, top, Bool.and_true]
  have twice := TwoCutTotals.intersection (ms p.1) (ms p.2) (ms (xor p.1 p.2)) (ms 0) u
    (fun x => by simpa only [plain] using third p.1 p.2 x)
    (fun x => by rw [plain, zero, top])
  have eq : DoubleCutMasks.pairMask normal p = ms p.1 &&& ms p.2 := by
    change normal p.1 &&& (normal p.2 &&& full r) =
      (normal p.1 &&& full r) &&& (normal p.2 &&& full r)
    apply Nat.eq_of_testBit_eq
    intro t
    simp only [Nat.testBit_and]
    cases (full r).testBit t <;> simp
  rw [eq]
  exact twice

theorem checked {r k : ℕ} (normal : Code (r+4) → ℕ)
    (columns : Columns r (fun s u => normal (SingleCutMasks.normalIndex s u)))
    (zero : normal 0 = full r)
    (third : ∀ a b x : Cells r, (normal (xor a b)).testBit x.val =
      ((normal a).testBit x.val == (normal b).testBit x.val))
    (matrix : Cells r → ℤ) (entries : ∀ x, matrix x = incidence (fun t => normal t &&& full r) x)
    (field : Cells r → ℕ) (read : ∀ x, GradientMask.signBits (field x) = packed r k (vector x))
    (small : ∀ x, field x < 32768) (all : Holds MarkedCutTable.verifiedTest 0 32768)
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (lower : ℕ)
    (enough : (lower : ℤ) ≤ mass (decode (Archive.basis r k)))
    (dimension : ∀ a : FourSubspaces.Index,
      PhysicalMaskRanks.allowed r lower (r+4-(FourSubspaces.basis a).length) = true →
      (FourSubspaces.basis a).length ≤ 2)
    (fits : (2^(r+4) : ℕ) * (128 : ℤ) < SevenProduct.Packed.marker)
    (tables : List (Fin 16 × ℕ)) (data : ∀ t ∈ tables, t.2 = price matrix field t.1)
    (pass : allPaid r tables = true) : Checked (Archive.basis r k) := by
  intro n i j d odd image f large
  obtain ⟨a, p, mem, rep⟩ := DoubleCutMasks.high i j d odd normal columns zero image rank lower enough dimension f large
  have found := List.all_eq_true.mp (List.all_eq_true.mp pass a (List.mem_finRange a)) p mem
  obtain ⟨t, used, paid⟩ := List.any_eq_true.mp found
  let ms (b : Cells r) := normal b &&& full r
  let u (x : Cells r) := MarkedMaskBudget.digit t.1 (field x)
  have atWord (b : Cells r) : readBudget t.2 b.val = total (ms b) u := by
    rw [data t used]
    exact budget_at ms matrix entries u 128 (by decide) (fun x => bounded t.1 (field x)) fits b
  change decide (_ ≤ _) = true at paid
  have ineq := of_decide_eq_true paid
  change readBudget t.2 (0 : Cells r).val ≤ _ at ineq
  rw [atWord, atWord, atWord, atWord] at ineq
  have twice := twice_total normal zero third p u
  change 2*total (DoubleCutMasks.pairMask normal p) u =
    total (ms p.1) u + total (ms p.2) u + total (ms (xor p.1 p.2)) u - total (ms 0) u at twice
  have nonneg : 0 ≤ total (DoubleCutMasks.pairMask normal p) u := by linarith only [ineq, twice]
  exact (MarkedMaskBudget.rejects rep image rank all field read small t.1 nonneg f large).elim

end Levine.DoubleMarkedCharts
