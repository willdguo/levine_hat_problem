import Levine.PhysicalCutMaskPrice
import Levine.PhysicalCutPackedSigns
import Levine.SevenProductColumns

/-! All membership masks in a batch use the same 128 cut costs in
rank three. Pack the incidence of each cut across the batch in one
integer. Its scalar product with the cut costs gives every mask budget
at once. A set high bit certifies the corresponding comparison. -/
namespace Levine.PhysicalCutMasks
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus RankSeven.Ambient SevenProduct Finset
open scoped BigOperators

abbrev Cells (r : ℕ) := GraphicMinor.Codes.Code (r+4)

def switch (m x : ℕ) : ℤ := if m.testBit x then 1 else 0

def total {r : ℕ} (m : ℕ) (f : Cells r → ℤ) := ∑ x,f x * switch m x.val

private theorem total_members {r : ℕ} (m : ℕ) (f : Cells r → ℤ) :
    total m f = ∑ x : Members r m,f x.val := by
  classical
  let set : Finset (Cells r) := univ.filter (fun x => m.testBit x.val=true)
  have h : (∑ x∈set, f x)=∑ x : Members r m,f x.val :=
    sum_subtype (p:=fun x : Cells r => m.testBit x.val=true)
      (F:=inferInstanceAs (Fintype (Members r m))) set (fun x => by simp [set]) f
  rw [←h]
  simp only [total,set,sum_filter,switch]
  apply sum_congr rfl
  intro x _
  cases h : m.testBit x.val <;> simp [h]

/-- One column of the transpose of the membership table. -/
def incidence {r b : ℕ} (ms : Fin b → ℕ) (x : Cells r) :=
  Packed.vector (fun j => switch (ms j) x.val)

def budget {r b : ℕ} (fields : Cells r → ℤ) (d : Cells r → ℤ) :=
  ((Packed.ones b:ℤ) * (Packed.marker:ℤ) + (List.ofFn (fun x => d x * fields x)).sum).toNat

private theorem total_bound {r : ℕ} (m : ℕ) (f : Cells r → ℤ) (B : ℤ) (pos : 0≤B) (h : ∀ x,|f x|≤B) :
    |total m f|≤(2^(r+4):ℕ)*B := by
  apply (abs_sum_le_sum_abs _ _).trans
  calc _ ≤ ∑ _ : Cells r,B := by
         apply sum_le_sum
         intro x _
         cases hx : m.testBit x.val <;> simp [switch,hx,h x,pos]
       _ = _ := by simp [Cells,GraphicMinor.Codes.Code]

theorem nonnegative {r b : ℕ} (ms : Fin b → ℕ) (fields : Cells r → ℤ)
    (matrix : ∀ x,fields x=incidence ms x) (d : Cells r → ℤ) (B : ℤ) (pos : 0≤B)
    (bounded : ∀ x,|d x|≤B) (fits : (2^(r+4):ℕ)*B<Packed.marker) (j : Fin b)
    (hit : (budget (b:=b) fields d).testBit (32*j.val+31)=true) : 0≤total (ms j) d := by
  have eq : Packed.vector (fun j => total (ms j) d)=(List.ofFn (fun x => d x*fields x)).sum := by
    simp only [total,Packed.vector_sum,Packed.vector_mul,List.sum_ofFn,matrix,incidence]
  have inRange (a : Fin b) : -(Packed.marker:ℤ)≤total (ms a) d ∧ total (ms a) d<Packed.marker := by
    obtain ⟨low,high⟩ := abs_le.mp (total_bound (ms a) d B pos bounded)
    omega
  apply sign_of_guard (fun j => total (ms j) d) inRange j
  rw [eq]
  simpa only [budget,add_comm,mul_comm] using hit

/-- If the batch pays this mask, a high selector cannot realize it. -/
theorem rejects {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (w : Point → ℕ) (positive : ∃ t,0<w t) (d : Cells r → ℤ)
    (price : ∀ x, d x ≤ 16*(∑ t,(w t:ℤ)) - 5*WeightedCuts.unsigned w (bits (packed r k (GraphicMinor.Codes.vector x))))
    (paid : 0≤total m d) (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  intro high
  have below := Finset.sum_le_sum (s:=univ) (fun x (_ : x∈univ) => price (x : Members r m).val)
  rw [total_members] at paid
  simp only [sum_sub_distrib,sum_const,Finset.card_univ,nsmul_eq_mul,←Finset.mul_sum] at below
  have above := required h image rank w positive f high
  linarith only [below,paid,above]

end Levine.PhysicalCutMasks
