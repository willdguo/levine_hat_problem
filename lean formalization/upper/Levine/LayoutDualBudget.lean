import Levine.PhysicalLayoutSpan
import Levine.HyperplaneExteriorPrices
import Levine.CutBudgetDigits

/-! Inserting one vertex star intersects the annihilator of the cut space
with one binary hyperplane. At the end of the search a price can be checked
by summing its Walsh coefficients over these surviving normals. -/
namespace Levine.LayoutDualBudget

open Anchor Quotient QuotientBridge PhysicalCutMasks Finset
open GraphicMinor.Codes (Code vector word)
open RankEight.Fourier (pairing orthogonal)
open private generated from Levine.PhysicalLayoutSpan
open private total_members from Levine.PhysicalCutMaskBatch
open scoped BigOperators

def mask {r : ℕ} (normal : Cells r → ℕ) : List (Cells r) → ℕ
  | [] => 2^(2^(r+4))-1
  | x::xs => normal x &&& mask normal xs

private def coordinates (d : ℕ) : Code d ≃ Cube d :=
  ⟨vector,word,GraphicMinor.Codes.word_vector,GraphicMinor.Codes.vector_word⟩

private theorem orthogonal_read {r : ℕ} (normal : Cells r → ℕ) (reads : NormalReads normal)
    (xs : List (Cells r)) (b : Cells r) :
    (mask normal xs).testBit b.val=true ↔ vector b ∈ orthogonal (generated xs) := by
  have read : (mask normal xs).testBit b.val=true ↔ ∀ x∈xs, pairing (vector b) (vector x)=0 := by
    induction xs with
    | nil => simp [mask,Nat.testBit_two_pow_sub_one,b.isLt]
    | cons x l ih =>
      have sym : pairing (vector x) (vector b) = pairing (vector b) (vector x) := by
        simp [RankEight.Fourier.pairing,dot,mul_comm]
      simp only [mask,Nat.testBit_and,Bool.and_eq_true,reads x b,sym,decide_eq_true_eq,ih,
        List.forall_mem_cons]
  rw [read,RankEight.Fourier.mem_orthogonal]
  constructor
  · intro h x hx
    have sub : generated xs ≤ LinearMap.ker (pairing (vector b)) := by
      apply Submodule.span_le.mpr
      rintro _ ⟨y,hy,rfl⟩
      exact h y hy
    exact sub hx
  · intro h x hx
    exact h _ (Submodule.subset_span ⟨x,hx,rfl⟩)

def coefficient {r : ℕ} (normal : Cells r → ℕ) (g : Cells r → ℤ) (b : Cells r) :=
  2*total (normal b) g - total (2^(2^(r+4))-1) g

private theorem coefficient_read {r : ℕ} (normal : Cells r → ℕ) (reads : NormalReads normal)
    (g : Cells r → ℤ) (b : Cells r) :
    CutSpectrum.coefficient (g ∘ word) (pairing (vector b)) = coefficient normal g b := by
  rw [CutSpectrum.coefficient,←Equiv.sum_comp (coordinates (r+4))]
  simp only [coordinates,Equiv.coe_fn_mk,Function.comp_apply,GraphicMinor.Codes.word_vector,
    coefficient,total,mul_sum,←sum_sub_distrib]
  apply sum_congr rfl
  intro x _
  have top : (2^(2^(r+4))-1).testBit x.val=true := by
    simp [Nat.testBit_two_pow_sub_one,x.isLt]
  simp only [switch,top,if_true,mul_one,reads b x,decide_eq_true_eq]
  by_cases zero : pairing (vector b) (vector x)=0 <;> simp [zero,character] <;> ring

private noncomputable def members {d : ℕ} {m : ℕ} (S : Submodule Bit (Cube d))
    (read : ∀ x : Code d, m.testBit x.val=true ↔ vector x∈S) :
    {x : Code d // m.testBit x.val=true} ≃ S where
  toFun x := ⟨vector x.val,(read x.val).mp x.property⟩
  invFun x := ⟨word x.val,(read _).mpr (by rw [GraphicMinor.Codes.vector_word]; exact x.property)⟩
  left_inv x := Subtype.ext (GraphicMinor.Codes.word_vector x.val)
  right_inv x := Subtype.ext (GraphicMinor.Codes.vector_word x.val)

theorem nonnegative {r : ℕ} (narrow : r+4 ≤ 11) (normal : Cells r → ℕ)
    (reads : NormalReads normal) (xs : List (Cells r)) (g : Cells r → ℤ)
    (paid : 0 ≤ ∑ b : Members r (mask normal xs), coefficient normal g b.val) :
    0 ≤ total (PhysicalLayoutSpan.cutMask narrow xs) g := by
  classical
  let S := generated xs
  let a := members (orthogonal S) (orthogonal_read normal reads xs)
  let p := members S (PhysicalLayoutSpan.cutMask_read narrow xs)
  let F := RankEight.Fourier.dual (d:=r+4)
  let e : orthogonal S ≃ S.dualAnnihilator := F.toEquiv.subtypeEquiv (fun _ => Iff.rfl)
  letI := CutSpectrum.dualFintype (V:=Cube (r+4))
  have dual := Equiv.sum_comp (a.trans e) (fun z : S.dualAnnihilator =>
    CutSpectrum.coefficient (g ∘ word) z.val)
  have entry (b : Members r (mask normal xs)) :
      CutSpectrum.coefficient (g ∘ word) ((a.trans e) b).val = coefficient normal g b.val :=
    coefficient_read normal reads g b.val
  simp only [entry] at dual
  rw [dual,CutSpectrum.sum_annihilator] at paid
  have pos : (0 : ℤ)<Fintype.card S.dualAnnihilator := by exact_mod_cast Fintype.card_pos
  have ge : 0 ≤ ∑ x : S, (g ∘ word) x.val := by
    by_contra! neg
    exact (not_lt_of_ge paid) (mul_neg_of_pos_of_neg pos neg)
  have primal := Equiv.sum_comp p (fun x : S => (g ∘ word) x.val)
  have atCell (x : Members r (PhysicalLayoutSpan.cutMask narrow xs)) :
      (g ∘ word) (p x).val = g x.val := congrArg g (GraphicMinor.Codes.word_vector x.val)
  simp only [atCell] at primal
  simpa only [total_members,primal] using ge

end Levine.LayoutDualBudget
