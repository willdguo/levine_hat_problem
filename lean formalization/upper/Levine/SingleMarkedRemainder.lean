import Levine.SingleMarkedCharts

/-! A collection of marked prices can settle any subset of the allowed
normal vectors. The remaining normals retain their physical range
equations for a separate check of all possible graph realizations. -/
namespace Levine.SingleMarkedRemainder
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks PhysicalCutMasks
open RankSeven.Ambient (packed)
open GraphicMinor.Codes (Code vector)
open SpaceCensus.CensusTable

theorem checked {r k : ℕ} (normal : Code (r+4) → ℕ)
    (good : Columns r (fun s u => normal (SingleCutMasks.normalIndex s u))) (zero : normal 0=SingleMarkedCharts.full r)
    (matrix : Cells r → ℤ) (entries : ∀ x,matrix x=incidence (fun b : Code (r+4) => normal b &&& SingleMarkedCharts.full r) x)
    (field : Cells r → ℕ) (read : ∀ x,GradientMask.signBits (field x)=packed r k (vector x))
    (small : ∀ x,field x<32768) (all : Holds MarkedCutTable.verifiedTest 0 32768)
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (lower : ℕ)
    (enough : (lower:ℤ) ≤ mass (decode (Archive.basis r k)))
    (dimension : ∀ a : FourSubspaces.Index,PhysicalMaskRanks.allowed r lower (r+4-(FourSubspaces.basis a).length)=true →
      (FourSubspaces.basis a).length ≤ 1) (fits : (2^(r+4):ℕ)*(128:ℤ)<SevenProduct.Packed.marker)
    (marks : List (Fin 16)) (wanted : ℕ) (ok : SingleMarkedCharts.passes wanted matrix field marks=true)
    (remaining : ∀ {n : ℕ} (i j : Point → Fin n), (∀ v,i v≠j v) →
      LinearMap.range (projected i j)=decode (Archive.basis r k) → ∀ b : Code (r+4),
      (b=0 ∨ ∃ s≠0, ∃ u : Code r,b=SingleCutMasks.normalIndex s u) →
      wanted.testBit (32*b.val+31)=false → Represents r k (normal b &&& SingleMarkedCharts.full r) i j →
      ∀ (f : Word n → Four →ₗ[Bit] Bit),GraphRelabel.High i j f → VisibleCensus.Listed i j) :
    Checked (Archive.basis r k) := by
  intro n i j distinct odd image f high
  obtain ⟨b,valid,rep⟩ := SingleCutMasks.high i j distinct odd normal good zero image rank lower enough dimension f high
  cases h : wanted.testBit (32*b.val+31) with
  | false => exact remaining i j distinct image b valid h rep f high
  | true =>
    have flag := congrArg (fun z : ℕ => z.testBit (32*b.val+31)) (beq_iff_eq.mp ok)
    change ((MarkedMaskBudget.budgets (b:=2^(r+4)) matrix field marks &&& wanted).testBit (32*b.val+31))=_ at flag
    rw [Nat.testBit_and,h] at flag
    simp only [Bool.and_true,h] at flag
    obtain ⟨a,_,paid⟩ := MarkedMaskBudget.covered (fun t : Code (r+4) => normal t &&& SingleMarkedCharts.full r)
      matrix entries field marks fits b flag
    exact (MarkedMaskBudget.rejects rep image rank all field read small a paid f high).elim

end Levine.SingleMarkedRemainder
