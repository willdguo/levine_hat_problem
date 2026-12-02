import Levine.SevenProductHalfData

/-! The two stored class bounds dominate each physical chart row
with the corresponding product sign. -/
namespace Levine.SevenProduct.Half
open CutSpace FiniteGame Finset
open scoped BigOperators Classical

def value (k : Fin 30) (u : Square) (b : Bool) (i : Fin 128) : ℤ := (Packed.digit (code k u b) i.val:ℤ)-256

private theorem bounds (k : Fin 30) (u : Square) (b : Bool) :
    code k u b<Packed.wordBase^128 ∧ (code k u b &&& Packed.guard 128)=0 ∧
    Packed.accepted (512*(Packed.ones 128:ℤ)-code k u b) 128=true := by
  have h := data_checked k u b
  simp only [data,EnvelopeProof.data,Cache.shift_eq,Cache.high_eq] at h
  simp only [Cache.unit_eq,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  exact ⟨h.1.1,h.1.2,by simp only [Packed.accepted,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq];exact ⟨sub_nonneg.mpr h.2.1,h.2.2⟩⟩

theorem code_value (k : Fin 30) (u : Square) (b : Bool) :
    Packed.vector (value k u b)=(code k u b:ℤ)-256*(Packed.ones 128:ℤ) := by
  unfold value
  rw [Packed.vector_sub,Packed.constant,Packed.decode_vector _ _ (bounds k u b).1]

theorem value_abs (k : Fin 30) (u : Square) (b : Bool) (i : Fin 128) : |value k u b i|≤256 := by
  let v (j : Fin 128) : ℤ := Packed.digit (code k u b) j.val
  obtain ⟨size,guarded,comp⟩ := bounds k u b
  have high (j : Fin 128) : v j<Packed.marker := by
    change (Packed.digit (code k u b) j.val:ℤ)<(Packed.marker:ℤ)
    exact_mod_cast Packed.digit_small 128 _ guarded j
  have nonneg (j : Fin 128) : 0≤v j := Int.natCast_nonneg _
  have least := Packed.vector_dominates (fun _ : Fin 128 => (512:ℤ)) v (fun j => by
    change -(Packed.marker:ℤ)<512-v j ∧ 512-v j<Packed.marker
    have a := high j;have b := nonneg j
    norm_num [Packed.marker] at a ⊢;omega) (by
      rw [Packed.constant,Packed.decode_vector _ _ size];exact comp) i
  change |v i-256|≤256
  rw [abs_le]
  have h0 := nonneg i
  constructor <;> omega

def row (k : Fin 30) (s : State) (w : Word 7) : ℤ := ∑ h,cubeCoefficient k s h*indicator (w h)

theorem row_abs (k : Fin 30) (s : State) (w : Word 7) : |row k s w|≤192 := by
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply le_trans _ (cubeCoefficient_abs k s)
  apply Finset.sum_le_sum
  intro i _
  rw [abs_mul]
  have v : |indicator (w i)|≤1 := (by decide : ∀ b : Bool,|indicator b|≤1) _
  simpa only [mul_one] using mul_le_mul_of_nonneg_left v (abs_nonneg _)

theorem code_row (k : Fin 30) (s : State) :
    Packed.vector (fun i : Fin 128 => row k s (binaryWord 7 i))=Cache.raw k s := by
  have c (j : Fin 7) : Packed.vector (fun i : Fin 128 => indicator (binaryWord 7 i j))=(column 7 j.val:ℤ) :=
    column_correct (0:Extra) j
  simp only [row,Packed.vector_sum,Packed.vector_mul,c]
  have h := Cache.raw_eq (0:Extra) k s
  change Cache.raw k s*(Cache.copies 0:ℤ)=∑ j,cubeCoefficient k s j*(column 7 j.val:ℤ) at h
  rw [show Cache.copies 0=1 by decide,Nat.cast_one,mul_one] at h
  exact h.symm

theorem majorizes (k : Fin 30) (u : Square) (s : State) (i : Fin 128) :
    row k s (binaryWord 7 i)≤value k u (negative u s) i := by
  let b := negative u s
  have hc := upper_checked k u s
  simp only [upper,EnvelopeProof.upper,Cache.high_eq] at hc
  simp only [Cache.unit_eq] at hc
  apply Packed.vector_dominates (value k u b) (fun z : Fin 128 => row k s (binaryWord 7 z)) _ _ i
  · intro j
    have h := abs_le.mp (value_abs k u b j)
    have g := abs_le.mp (row_abs k s (binaryWord 7 j))
    change -(Packed.marker:ℤ)<value k u b j-row k s (binaryWord 7 j) ∧ _<_
    norm_num [Packed.marker]
    omega
  · rw [code_value,code_row]
    rw [sub_sub]
    exact hc

end Levine.SevenProduct.Half
