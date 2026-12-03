import Levine.MarkedMaskBudget
import Levine.SingleCutMasks

/-! A high graph on these rows must have full cut rank or lie in one
hyperplane. The nonzero restriction of the normal to the four simplex
coordinates leaves one distinguished cell for the full space and one
cell for each allowed hyperplane. Different cells may use different prices. -/
namespace Levine.SingleMarkedCharts

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalChartRanks PhysicalCutMasks
open RankSeven.Ambient (packed)
open GraphicMinor.Codes (Code vector)
open SpaceCensus.CensusTable

abbrev full (r : ℕ) := 2^(2^(r+4))-1

def passes {r : ℕ} (needed : ℕ) (matrix : Cells r → ℤ) (field : Cells r → ℕ) (marks : List (Fin 16)) : Bool :=
  ((MarkedMaskBudget.budgets (b:=2^(r+4)) matrix field marks) &&& needed) == needed

theorem checked {r k : ℕ} (normal : Code (r+4) → ℕ)
    (good : Columns r (fun s u => normal (SingleCutMasks.normalIndex s u))) (zero : normal 0=full r)
    (needed : ℕ) (guard : ∀ b : Code (r+4), (b=0 ∨ ∃ s≠0, ∃ u : Code r, b=SingleCutMasks.normalIndex s u) →
      needed.testBit (32*b.val+31)=true)
    (matrix : Cells r → ℤ) (entries : ∀ x,matrix x=incidence (fun b : Code (r+4) => normal b &&& full r) x)
    (field : Cells r → ℕ) (read : ∀ x,GradientMask.signBits (field x)=packed r k (vector x))
    (small : ∀ x,field x<32768) (all : Holds MarkedCutTable.verifiedTest 0 32768)
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (lower : ℕ)
    (enough : (lower:ℤ) ≤ mass (decode (Archive.basis r k)))
    (dimension : ∀ a : FourSubspaces.Index,PhysicalMaskRanks.allowed r lower (r+4-(FourSubspaces.basis a).length)=true →
      (FourSubspaces.basis a).length ≤ 1) (fits : (2^(r+4):ℕ)*(128:ℤ)<SevenProduct.Packed.marker)
    (marks : List (Fin 16)) (ok : passes needed matrix field marks=true) : Checked (Archive.basis r k) := by
  intro n i j distinct odd image f high
  exfalso
  obtain ⟨b,valid,rep⟩ := SingleCutMasks.high i j distinct odd normal good zero image rank lower enough dimension f high
  have h := congrArg (fun z : ℕ => z.testBit (32*b.val+31)) (beq_iff_eq.mp ok)
  change ((MarkedMaskBudget.budgets (b:=2^(r+4)) matrix field marks &&& needed).testBit (32*b.val+31))=_ at h
  rw [Nat.testBit_and,guard b valid] at h
  simp only [Bool.and_true, guard b valid] at h
  obtain ⟨a,_,paid⟩ := MarkedMaskBudget.covered (fun t : Code (r+4) => normal t &&& full r) matrix entries field marks fits b h
  exact MarkedMaskBudget.rejects rep image rank all field read small a paid f high

end Levine.SingleMarkedCharts
