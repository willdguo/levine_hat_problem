import Levine.SevenProductCubeData
import Levine.SevenProductCache
import Levine.SevenProductTerms

/-! One price on a prescribed group of product edges. The checked integer
upper is measured in units of 1/(640 · 2048); the sign average is over
the named hats actually used by this group. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 32768
set_option maxHeartbeats 1600000

structure Ray where
  extra : Extra
  terms : List Term
  price : ℕ
  ceiling : ℤ
  deriving DecidableEq

def Ray.atHat (r : Ray) (i : ℕ) : Fin (hats r.extra) :=
  ⟨i % hats r.extra,Nat.mod_lt _ (by dsimp [hats];omega)⟩

def Ray.arrow (r : Ray) (t : Term) (w : Word (hats r.extra)) (s : State) : ℤ :=
  (indicator (w (r.atHat t.source))-indicator (w (r.atHat t.target)))*phase t.slot s

def coreHat (e : Extra) (j : Fin 7) : Fin (hats e) := ⟨j.val,by dsimp [hats];omega⟩

def Ray.eval (r : Ray) (k : Fin 30) (w : Word (hats r.extra)) (s : State) : ℤ :=
  128*(r.terms.map (fun t => r.arrow t w s)).sum +
    7*(r.price:ℤ)*(∑ i,cubeCoefficient k s i*indicator (w (coreHat r.extra i)))

private def Ray.expanded (r : Ray) (k : Fin 30) (s : State) : ℤ :=
  let c (j : ℕ) := (column (hats r.extra) (r.atHat j).val:ℤ)
  262144*(Packed.ones (words r.extra):ℤ)+
    128*(r.terms.map (fun t => (c t.source-c t.target)*phase t.slot s)).sum+
    7*(r.price:ℤ)*(∑ i,cubeCoefficient k s i*(column (hats r.extra) i.val:ℤ))

private theorem Ray.code_expanded (r : Ray) (k : Fin 30) (s : State) :
    Packed.vector (fun i : Fin (words r.extra) => (262144:ℤ)+r.eval k (binaryWord (hats r.extra) i) s) =
      r.expanded k s := by
  simp only [Ray.eval,Packed.vector_add,Packed.constant,Packed.vector_mul,Packed.vector_list,
    Packed.vector_sum,Ray.expanded]
  have col (j : Fin (hats r.extra)) :
      Packed.vector (fun i : Fin (words r.extra) => indicator (binaryWord (hats r.extra) i j)) =
      (column (hats r.extra) j.val:ℤ) := column_correct r.extra j
  have arrow (t : Term) : Packed.vector (fun i : Fin (words r.extra) => r.arrow t (binaryWord (hats r.extra) i) s) =
      ((column (hats r.extra) (r.atHat t.source).val:ℤ) - (column (hats r.extra) (r.atHat t.target).val:ℤ))*phase t.slot s := by
    unfold Ray.arrow
    simp only [mul_comm _ (phase t.slot s),Packed.vector_mul,Packed.vector_sub,col]
  simp only [arrow,col,coreHat,add_assoc]

def Ray.packed (r : Ray) (k : Fin 30) (s : State) : ℤ :=
  let c (j : ℕ) := (Cache.columnAt r.extra (r.atHat j):ℤ)
  262144*(Cache.unitVec r.extra:ℤ) +
    128*(r.terms.map (fun t => (c t.source-c t.target)*phase t.slot s)).sum +
    7*(r.price:ℤ)*(Cache.raw k s*(Cache.copies r.extra:ℤ))

theorem Ray.code (r : Ray) (k : Fin 30) (s : State) :
    Packed.vector (fun i : Fin (words r.extra) => (262144:ℤ)+r.eval k (binaryWord (hats r.extra) i) s) =
      r.packed k s := by
  rw [r.code_expanded]
  simp only [Ray.expanded,Ray.packed,Cache.unit_eq,Cache.variable_eq,Cache.raw_eq]

private theorem indicator_abs : ∀ b : Bool, |indicator b|≤1 := by decide
private theorem diff_abs : ∀ a b : Bool, |indicator a-indicator b|≤1 := by decide
private theorem phase_abs : ∀ u s, |phase u s|=1 := by decide

private theorem list_abs {I : Type*} (l : List I) (f : I → ℤ) (h : ∀ x, |f x|≤1) :
    |(l.map f).sum| ≤ l.length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_add,Nat.cast_one]
    exact (abs_add_le _ _).trans (by linarith only [ih,h x])

theorem Ray.eval_abs (r : Ray) (k : Fin 30) (w : Word (hats r.extra)) (s : State)
    (sz : r.terms.length ≤ 8) (price : r.price≤128) : |r.eval k w s| ≤ 174000 := by
  have small (t : Term) : |r.arrow t w s|≤1 := by
    rw [Ray.arrow,abs_mul,phase_abs,mul_one]
    exact diff_abs _ _
  have g := list_abs r.terms _ small
  have k0 : |∑ j,cubeCoefficient k s j*indicator (w (coreHat r.extra j))| ≤ 192 :=
    (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum (s:=univ) fun j _ => by
       rw [abs_mul]
       simpa only [mul_one] using mul_le_mul_of_nonneg_left (indicator_abs _) (abs_nonneg (cubeCoefficient k s j))).trans
      (cubeCoefficient_abs k s))
  have sz' : (r.terms.length:ℤ)≤8 := by exact_mod_cast sz
  have price' : (r.price:ℤ)≤128 := by exact_mod_cast price
  unfold Ray.eval
  apply (abs_add_le _ _).trans
  simp only [abs_mul,show |(128:ℤ)|=128 by decide,show |(7:ℤ)|=7 by decide,Int.abs_natCast]
  have pr := mul_le_mul_of_nonneg_left k0 (show (0:ℤ) ≤ 7*r.price by positivity)
  linarith

def Ray.Passes (r : Ray) (k : Fin 30) : Bool :=
  let m := words r.extra
  let p := Cache.guess r.extra (r.packed k)
  decide (r.terms.length≤8) && decide (2≤r.price ∧ r.price≤128) &&
    Cache.check r.extra p (r.packed k) &&
    decide (5*(2^(11-hats r.extra):ℤ)*((p:ℤ)%4294967295-262144*m) -
      1792*(r.price:ℤ)*2048 ≤ r.ceiling)

def Ray.upperSum (r : Ray) (k : Fin 30) : ℤ :=
  ∑ w : Word (hats r.extra),univ.sup' univ_nonempty (r.eval k w)

theorem Ray.sound (r : Ray) (k : Fin 30) (ok : r.Passes k=true) :
    2≤r.price ∧ 5*(2^(11-hats r.extra):ℤ)*r.upperSum k-1792*(r.price:ℤ)*2048≤r.ceiling := by
  let p := Cache.guess r.extra (r.packed k)
  simp only [Passes,Bool.and_eq_true,decide_eq_true_eq,and_assoc] at ok
  obtain ⟨sz,positive,price,check,upper⟩ := ok
  rw [Cache.check_eq] at check
  refine ⟨positive,?_⟩
  let F (w : Fin (words r.extra)) (s : State) := (262144:ℤ)+r.eval k (binaryWord (hats r.extra) w) s
  have bound (w : Fin (words r.extra)) (s : State) := r.eval_abs k (binaryWord _ w) s sz price
  have numerical := Packed.sum_upper (k:=524288) (proposed:=p) (r.packed k) F (r.code k)
    (fun w s => by dsimp only [F]; have h := (abs_le.mp (bound w s)).1;omega)
    (fun w s => by dsimp only [F]; have h := (abs_le.mp (bound w s)).2;omega)
    (by decide) ((by decide : ∀ e : Extra,words e*524288<4294967295) r.extra) check
  let G (w : Fin (words r.extra)) := univ.sup' univ_nonempty (r.eval k (binaryWord _ w))
  have each (w : Fin (words r.extra)) : 262144+G w ≤ univ.sup' univ_nonempty (F w) := by
    obtain ⟨i,hi,hv⟩ := exists_mem_eq_sup' univ_nonempty (r.eval k (binaryWord _ w))
    change 262144+univ.sup' _ _≤_
    rw [hv]
    exact le_sup' (F w) hi
  have sum := (Finset.sum_le_sum (s:=univ) fun w _ => each w).trans numerical
  simp only [Finset.sum_add_distrib,Finset.sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] at sum
  have index : (∑ w,G w)=r.upperSum k :=
    (uniformWords (hats r.extra)).sum_comp (fun w => univ.sup' univ_nonempty (r.eval k w))
  rw [index] at sum
  have h : r.upperSum k ≤ (p:ℤ)%4294967295-262144*words r.extra := by omega
  have pos : 0≤(5*(2^(11-hats r.extra)):ℤ) := by positivity
  exact (sub_le_sub_right (mul_le_mul_of_nonneg_left h pos) _).trans upper

end Levine.SevenProduct
