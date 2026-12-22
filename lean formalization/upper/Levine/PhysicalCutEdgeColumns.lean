import Levine.PhysicalCutMaskBatch
import Levine.SingleCutMasks
import Levine.GradientMask
import Levine.SevenProductPackedSupport

/-! Each edge is a linear coordinate on the chart cube. Its column is
the complement of the corresponding hyperplane. The transpose used for
single-hyperplane budgets gives the same column in separate integer slots. -/
namespace Levine.PhysicalCutMasks
open Anchor CutSpace QuotientBridge GradientMask RankSeven.Ambient SevenProduct
open RankEight.Fourier GraphicMinor
open GraphicMinor.Codes (Code vector unit word)
open private stripe_read from Levine.SingleCutMasks
open scoped BigOperators

def NormalReads {r : ℕ} (normal : Cells r → ℕ) := ∀ a x,
  (normal a).testBit x.val=decide (pairing (vector a) (vector x)=0)

theorem stripe_normals {r : ℕ} (row : Fin (r+4) → ℕ) (axes : SingleCutMasks.StripeRows row) :
    NormalReads (r:=r) (SingleCutMasks.mask row) := by
  intro a x
  rw [SingleCutMasks.mask,Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt,stripe_read row axes]
  by_cases h : pairing (vector a) (vector x)=0 <;> simp [h]

def edgeKey {r : ℕ} (field : Cells r → ℕ) (e : Fin 15) : Cells r :=
  word (fun j => if (field (unit j)).testBit e.val then 1 else 0)

private theorem edge_pair {r k : ℕ} (field : Cells r → ℕ)
    (read : ∀ x,signBits (field x)=packed r k (vector x)) (e : Fin 15) (x : Cells r) :
    pairing (vector (edgeKey field e)) (vector x)=packed r k (vector x) (numbered e) := by
  let f := (LinearMap.proj (numbered e) : (Point → Bit) →ₗ[Bit] Bit).comp (packed r k)
  have basis : vector (edgeKey field e) = fun j => f (coordinate j) := by
    funext j
    have bit := congrFun (read (unit j)) (numbered e)
    simpa only [edgeKey,Codes.vector_word,signBits,cutBits,numbered.symm_apply_apply,Codes.vector_unit] using bit
  rw [basis]
  exact dual_ext f (vector x)

def edgeColumn {r : ℕ} (normal : Cells r → ℕ) (field : Cells r → ℕ) (e : Fin 15) :=
  (2^(2^(r+4))-1) ^^^ normal (edgeKey field e)

theorem edgeColumn_read {r k : ℕ} (normal : Cells r → ℕ) (good : NormalReads normal)
    (field : Cells r → ℕ) (read : ∀ x,signBits (field x)=packed r k (vector x)) (e : Fin 15) (x : Cells r) :
    (edgeColumn normal field e).testBit x.val=decide (packed r k (vector x) (numbered e)≠0) := by
  rw [edgeColumn,Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt,good,edge_pair field read]
  by_cases h : packed r k (vector x) (numbered e)=0 <;> simp [h]

def packedEdgeColumn {r : ℕ} (matrix : Cells r → ℤ) (field : Cells r → ℕ) (e : Fin 15) :=
  (Packed.ones (2^(r+4)):ℤ)-matrix (edgeKey field e)

theorem packedEdgeColumn_read {r k : ℕ} (normal : Cells r → ℕ) (good : NormalReads normal)
    (matrix : Cells r → ℤ) (entries : ∀ x,matrix x=incidence (fun b => normal b &&& (2^(2^(r+4))-1)) x)
    (field : Cells r → ℕ) (read : ∀ x,signBits (field x)=packed r k (vector x)) (e : Fin 15) :
    packedEdgeColumn matrix field e=Packed.vector (fun x => indicator ((field x).testBit e.val)) := by
  have units : Packed.vector (fun _ : Cells r => (1:ℤ))=(Packed.ones (2^(r+4)):ℤ) := by simp [Packed.constant]
  rw [packedEdgeColumn,entries,←units,incidence,←Packed.vector_sub]
  congr 1
  funext x
  let a := edgeKey field e
  have comm : pairing (vector x) (vector a)=pairing (vector a) (vector x) := by
    change (∑ j,vector x j*vector a j)=∑ j,vector a j*vector x j
    apply Finset.sum_congr rfl
    intro j _
    exact mul_comm _ _
  have binary := congrFun (read x) (numbered e)
  simp only [signBits,cutBits,numbered.symm_apply_apply] at binary
  change 1-switch (normal x &&& (2^(2^(r+4))-1)) a.val=indicator ((field x).testBit e.val)
  unfold switch
  rw [Nat.testBit_and,good,Nat.testBit_two_pow_sub_one,decide_eq_true a.isLt,Bool.and_true,comm,edge_pair field read,←binary]
  cases h : (field x).testBit e.val <;> decide

end Levine.PhysicalCutMasks
