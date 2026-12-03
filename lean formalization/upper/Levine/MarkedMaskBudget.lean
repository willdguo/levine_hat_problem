import Levine.PhysicalCutMaskBatch
import Levine.MarkedCutPrice

/-! One packed integer holds the sum of a marked-edge price over each
candidate cut space. A nonnegative digit supplies a price for the
corresponding physical graph in every orientation. -/
namespace Levine.MarkedMaskBudget

open Anchor CutSpace FiniteGame QuotientBridge GradientMask RankSeven.BitScores
open SpaceCensus SpaceCensus.CensusTable PhysicalCutMasks SevenProduct Finset
open scoped BigOperators

def digit (a : Fin 16) (c : ℕ) : ℤ := threshold a - 5*(MarkedCutPrice.upper a c:ℤ)

private theorem bounded (a : Fin 16) (c : ℕ) : |digit a c| ≤ 128 := by
  have l : MarkedCutTable.record c < 524288 := Nat.mod_lt _ (by decide)
  have peak : MarkedCutTable.peak c < 16 := by
    change (MarkedCutTable.record c >>> 15)<16
    rw [Nat.shiftRight_eq_div_pow]; omega
  have ex : MarkedCutPrice.extra a (MarkedCutTable.winners c) ≤ 1 := by
    unfold MarkedCutPrice.extra;split;decide;split <;> decide
  have lo : 30≤threshold a := by unfold threshold;split <;> decide
  have hi : threshold a≤32 := by unfold threshold;split <;> decide
  rw [abs_le];unfold digit MarkedCutPrice.upper;push_cast;omega

private theorem field_bits (c : ℕ) : bits (signBits c)=cutBits c := by
  funext v
  cases e : cutBits c v <;> simp [bits,signBits,e]

theorem rejects {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (all : Holds MarkedCutTable.verifiedTest 0 32768) (field : Cells r → ℕ)
    (read : ∀ x,signBits (field x)=RankSeven.Ambient.packed r k (GraphicMinor.Codes.vector x))
    (small : ∀ x,field x<32768) (a : Fin 16) (paid : 0 ≤ total m (fun x => digit a (field x)))
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  let u (x : Cells r) := scale a*digit a (field x)
  have price (x : Cells r) : u x ≤ 16*(∑ t,(normals a t:ℤ)) -
      5*WeightedCuts.unsigned (normals a) (bits (RankSeven.Ambient.packed r k (GraphicMinor.Codes.vector x))) := by
    rw [←read,field_bits,threshold_eq]
    have cap := MarkedCutPrice.unsigned_le all a (field x) (small x)
    dsimp only [u,digit]
    linarith only [cap]
  have sum : total m u=scale a*total m (fun x => digit a (field x)) := by
    simp only [total,u,mul_assoc,mul_sum]
  have positive : ∃ t, 0<normals a t := by
    by_contra! hnone
    have allZero (t) : normals a t=0 := Nat.eq_zero_of_le_zero (hnone t)
    have strict := normals_pos a
    simp [allZero] at strict
  exact PhysicalCutMasks.rejects h image rank (normals a) positive u price
    (sum ▸ mul_nonneg (scale_pos a).le paid) f

def budgets {r b : ℕ} (matrix : Cells r → ℤ) (field : Cells r → ℕ) (as : List (Fin 16)) :=
  (as.map fun a => budget (b:=b) matrix (fun x => digit a (field x))).foldr (· ||| ·) 0

private theorem bit_exists (as : List (Fin 16)) (f : Fin 16 → ℕ) (t : ℕ)
    (pass : ((as.map f).foldr (· ||| ·) 0).testBit t=true) : ∃ a∈as,(f a).testBit t=true := by
  induction as with
  | nil => simp at pass
  | cons a as ih =>
    simp only [List.map_cons,List.foldr_cons,Nat.testBit_or,Bool.or_eq_true] at pass
    rcases pass with p|p
    · exact ⟨a,List.mem_cons_self,p⟩
    · obtain ⟨z,hz,ok⟩ := ih p
      exact ⟨z,List.mem_cons_of_mem a hz,ok⟩

theorem covered {r b : ℕ} (ms : Fin b → ℕ) (matrix : Cells r → ℤ)
    (entries : ∀ x,matrix x=incidence ms x) (field : Cells r → ℕ) (as : List (Fin 16))
    (fits : (2^(r+4):ℕ)*(128:ℤ)<SevenProduct.Packed.marker) (j : Fin b)
    (pass : (budgets (b:=b) matrix field as).testBit (32*j.val+31)=true) :
    ∃ a∈as, 0≤total (ms j) (fun x => digit a (field x)) := by
  obtain ⟨a,ha,h⟩ := bit_exists as _ _ pass
  exact ⟨a,ha,nonnegative ms matrix entries _ 128 (by decide) (fun x => bounded a (field x)) fits j h⟩

end Levine.MarkedMaskBudget
