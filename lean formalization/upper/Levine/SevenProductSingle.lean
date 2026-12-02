import Levine.SevenProductHalf
import Levine.SevenProductPriceKernel
import Mathlib.Logic.Equiv.Fin.Basic

/-! A single-edge group has exactly two product signs. Conditioning on
the exterior hats leaves the same 128 core words in each summand. -/

namespace Levine.SevenProduct.Single
open CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 16384
set_option maxHeartbeats 2000000

def visible (e : Extra) (i : Fin 128) (z : Outside e) : Word (hats e) :=
  Fin.append (binaryWord 7 i) (binaryWord e.val z)

theorem core_visible (e : Extra) (i : Fin 128) (z : Outside e) (j : Fin 7) :
    visible e i z (coreHat e j)=binaryWord 7 i j :=
  Fin.append_left _ _ j

theorem fixed_eq (e : Extra) (z : Outside e) (j : Fin (hats e)) :
    Packed.vector (fun i : Fin 128 => indicator (visible e i z j))=fixed e z j := by
  refine Fin.addCases (m:=7) (n:=e.val) ?_ ?_ j
  · intro a
    have eq : (Fin.castAdd e.val a).val<7 := a.isLt
    simp only [visible,Fin.append_left,fixed,dif_pos eq,Cache.variable_eq]
    exact column_correct (0:Extra) a
  · intro a
    have hi : ¬(Fin.natAdd 7 a).val<7 := by simp
    have pos : (Fin.natAdd 7 a).val-7=a.val := by simp
    simp only [visible,Fin.append_right,fixed,dif_neg hi,pos,binaryWord,Packed.constant,Cache.unit_eq]
    cases z.val.testBit a.val <;> simp [indicator,show words (0:Extra)=128 by decide]

def candidate (r : Ray) (k : Fin 30) (t : Term) (z : Outside r.extra) (i : Fin 128) (b : Fin 2) : ℤ :=
  262144 + 128*((indicator (visible r.extra i z (r.atHat t.source))-
    indicator (visible r.extra i z (r.atHat t.target)))*tone b) +
    7*(r.price:ℤ)*Half.value k t.slot (flag b) i

private theorem envelope_eq (k : Fin 30) (u : Square) (b : Bool) : Envelope.code k u b=Half.code k u b := rfl

theorem packed_eq (r : Ray) (k : Fin 30) (t : Term) (z : Outside r.extra) (b : Fin 2) :
    Packed.vector (fun i : Fin 128 => candidate r k t z i b)=packed r k t z b := by
  unfold candidate packed
  rw [envelope_eq]
  simp only [mul_comm _ (tone b),Packed.vector_add,Packed.vector_mul,Packed.vector_sub,Packed.constant,
    fixed_eq,Half.code_value,Cache.unit_eq,show words (0:Extra)=128 by decide]

private theorem cand_bound (r : Ray) (k : Fin 30) (t : Term) (z : Outside r.extra) (i : Fin 128) (b : Fin 2)
    (price : r.price≤128) : 0≤candidate r k t z i b ∧ candidate r k t z i b≤524288 := by
  have small : |(indicator (visible r.extra i z (r.atHat t.source))-
    indicator (visible r.extra i z (r.atHat t.target)))*tone b|≤1 :=
    (by decide : ∀ (a b : Bool) (j : Fin 2),|(indicator a-indicator b)*tone j|≤1) _ _ _
  obtain ⟨l,h⟩ := abs_le.mp (Half.value_abs k t.slot (flag b) i)
  have pr : (r.price:ℤ)≤128 := by exact_mod_cast price
  have p0 : (0:ℤ)≤7*r.price := by positivity
  have top := mul_le_mul_of_nonneg_left h p0
  have bot := mul_le_mul_of_nonneg_left l p0
  obtain ⟨a,b⟩ := abs_le.mp small
  unfold candidate
  constructor <;> linarith

private theorem divided (e : Extra) (f : Word (hats e) → ℤ) :
    (∑ w,f w)=∑ z : Outside e,∑ i : Fin 128, f (visible e i z) := by
  let b := ((uniformWords e.val).prodCongr (uniformWords 7)).trans
    ((Equiv.prodComm (Word e.val) (Word 7)).trans (Fin.appendEquiv 7 e.val))
  have h := b.sum_comp f
  rw [Fintype.sum_prod_type] at h
  exact h.symm

private theorem single_segment (r : Ray) (k : Fin 30) (t : Term) (terms : r.terms=[t]) (price : r.price≤128)
    (z : Outside r.extra) (ok : Cache.check 0 (proposed r k t z) (packed r k t z)=true) :
    (∑ i : Fin 128,univ.sup' univ_nonempty (r.eval k (visible r.extra i z))) ≤ ceiling r k t z := by
  rw [Cache.check_eq] at ok
  have sup := Packed.sum_upper (n:=128) (k:=524288) (proposed:=proposed r k t z) (packed r k t z)
    (candidate r k t z) (packed_eq r k t z) (fun i b => (cand_bound r k t z i b price).1)
    (fun i b => (cand_bound r k t z i b price).2) (by decide) (by decide) ok
  have point (i : Fin 128) :
      262144+univ.sup' univ_nonempty (r.eval k (visible r.extra i z))≤
        univ.sup' univ_nonempty (candidate r k t z i) := by
    obtain ⟨s,hs,hv⟩ := exists_mem_eq_sup' univ_nonempty (r.eval k (visible r.extra i z))
    rw [hv]
    let b : Fin 2 := if Half.negative t.slot s then 1 else 0
    have bits : flag b=Half.negative t.slot s := by cases q : Half.negative t.slot s <;> simp [flag,b,q]
    have sg : tone b=phase t.slot s := by
      unfold tone
      rw [bits]
      exact (by decide : ∀ u s,(if Half.negative u s then (-1:ℤ) else 1)=phase u s) _ _
    apply le_trans _ (Finset.le_sup' (candidate r k t z i) (mem_univ b))
    have raw := Half.majorizes k t.slot s i
    have plus := mul_le_mul_of_nonneg_left raw (show (0:ℤ)≤7*r.price by positivity)
    simp only [Ray.eval,terms,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero,Ray.arrow,
      candidate,core_visible,bits,sg,Half.row] at plus ⊢
    linarith
  have upper := (Finset.sum_le_sum (s:=univ) fun i _ => point i).trans sup
  simp only [Finset.sum_add_distrib,Finset.sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] at upper
  unfold ceiling
  norm_num at upper ⊢
  linarith

theorem sound (r : Ray) (k : Fin 30) (t : Term) (terms : r.terms=[t]) (ok : passes r k t=true) :
    2≤r.price ∧ 5*(2^(11-hats r.extra):ℤ)*r.upperSum k-1792*(r.price:ℤ)*2048≤r.ceiling := by
  simp only [passes,Bool.and_eq_true,decide_eq_true_eq,and_assoc] at ok
  obtain ⟨low,pr,all,limit⟩ := ok
  apply And.intro low
  have cap : r.upperSum k ≤ ∑ z,ceiling r k t z := by
    unfold Ray.upperSum
    rw [divided]
    exact Finset.sum_le_sum (fun z _ => single_segment r k t terms pr z
      (List.all_eq_true.mp all z (List.mem_finRange z)))
  exact (sub_le_sub_right (mul_le_mul_of_nonneg_left cap (by positivity)) _).trans limit

end Levine.SevenProduct.Single
