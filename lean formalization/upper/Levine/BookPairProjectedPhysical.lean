import Levine.BookPairMachineSound
import Levine.BookPairProjectedBudget
import Levine.BookPairVerifiedRange

/-! The original finite score of a price group lies below the projected
score for the same old Walsh signs and the same visible observation. -/
namespace Levine.BookPair.Projected
open Anchor CutSpace FiniteGame SevenProduct Finset
open PriceSearch
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000

private theorem width_eq (D : Diagram) (ts : List Edge) :
    width D.count ts=PriceSearch.width D (ts.map numericEdge) := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp only [width,PriceSearch.width,List.map_cons,numericEdge,ih]

private def oldWord (n : ℕ) {m : ℕ} (w : Fin (2^m)) : Fin (2^n) := Fin.ofNat (2^n) w.val

private theorem old_bits (D : Diagram) (ts : List Edge)
    (w : Fin (2^(PriceSearch.width D (ts.map numericEdge)))) :
    SevenProduct.restrict (core D (ts.map numericEdge)) (binaryWord _ w)=binaryWord _ (oldWord D.count w) := by
  funext j
  change w.val.testBit j.val=(w.val%2^D.count).testBit j.val
  rw [Nat.testBit_mod_two_pow]
  simp [j.isLt]

private def oriented (D : Diagram) (ts : List Edge)
    (w : Fin (2^(PriceSearch.width D (ts.map numericEdge)))) (c : Fin 16) (t : Edge) : ℤ :=
  (indicator (binaryWord _ w (position D (ts.map numericEdge) t.2.1))-
   indicator (binaryWord _ w (position D (ts.map numericEdge) t.2.2)))*phase D.axis t.1 c

def score (D : Diagram) (ts : List Edge) (p x : ℕ)
    (w : Fin (2^(PriceSearch.width D (ts.map numericEdge)))) (c : Fin 16) : ℤ :=
  96*(ts.map (oriented D ts w c)).sum+(p:ℤ)*classCap D.count x (oldWord D.count w) c

private theorem extension {n m : ℕ} (h : n≤m) (f : Fin (2^n) → Fin 16 → ℤ) :
    Rectangular.matrix (fun w : Fin (2^m) => f (oldWord n w))=extend 16 n (Rectangular.matrix f) (m-n) := by
  obtain ⟨e,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [Nat.add_sub_cancel_left]
  exact (Rectangular.extend_matrix f e).symm

private theorem packed_score (D : Diagram) (ts : List Edge) (p x : ℕ) (b : Bounded D x) :
    Rectangular.matrix (fun w c => (262144:ℤ)+score D ts p x w c)=data D.count D.axis (baseline D.count x) ts p := by
  rw [Rectangular.add,constant  _ 262144]
  unfold score oriented
  simp only [Rectangular.add,Rectangular.mul,Rectangular.mapped,Rectangular.matrix_arrow,
    packed_sign,extension (core_le D (ts.map numericEdge)),b.matrix_eq,data,width_eq]
  rfl

private theorem list_bound {I : Type*} (ts : List I) (f : I → ℤ) (small : ∀ t,|f t|≤1) :
    |(ts.map f).sum|≤(ts.length:ℤ) := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_add,Nat.cast_one]
    exact (abs_add_le _ _).trans (by linarith [small t])

private theorem score_bound (D : Diagram) (ts : List Edge) (p x : ℕ) (hp : p≤128) (hc : ts.length≤8)
    (b : Bounded D x) (w : Fin (2^(PriceSearch.width D (ts.map numericEdge)))) (c : Fin 16) :
    |(262144:ℤ)+score D ts p x w c|≤100000000 := by
  have arrows := list_bound ts (oriented D ts w c) (fun t => by
    rw [oriented,abs_mul,phase,Block.sign_abs,mul_one]
    exact (by decide : ∀ a b : Bool,|indicator a-indicator b|≤1) _ _)
  have pbound : (p:ℤ)≤128 := by exact_mod_cast hp
  have nbound : (ts.length:ℤ)≤8 := by exact_mod_cast hc
  have d := mul_le_mul_of_nonneg_left (b.low (oldWord D.count w) c) (Int.natCast_nonneg p)
  unfold score
  apply (abs_add_le _ _).trans
  apply (add_le_add_left (abs_add_le _ _) _).trans
  rw [abs_mul,abs_mul,abs_of_nonneg (Int.natCast_nonneg p)]
  norm_num
  linarith

private theorem score_class (D : Diagram) (ts : List Edge) (p x : ℕ) (b : Bounded D x)
    (w : Fin (2^(PriceSearch.width D (ts.map numericEdge)))) (i : State) :
    ∃ c,localScore D (ts.map numericEdge) p (binaryWord _ w) i ≤ score D ts p x w c := by
  obtain ⟨c,d,rfl⟩ := covers D.axis i
  refine ⟨c,?_⟩
  unfold localScore score
  rw [old_bits]
  simp only [List.map_map,signs_equal]
  exact add_le_add_left (mul_le_mul_of_nonneg_left (b.dominates (oldWord D.count w) c d) (Int.natCast_nonneg p)) _

theorem supported (D : Diagram) (t : NumericTicket) (x : ℕ) (b : Bounded D x)
    (yes : ticket D.count D.axis (baseline D.count x) t=true) :
    Supported D (t.terms.map numericEdge) t.price t.ceiling := by
  obtain ⟨numbers,receipt⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨pos,price,n,dim⟩ := of_decide_eq_true numbers
  rw [width_eq] at dim receipt
  let m := PriceSearch.width D (t.terms.map numericEdge)
  have h := result dim t.price t.ceiling _ (fun w => localScore D (t.terms.map numericEdge) t.price (binaryWord m w))
    (score D t.terms t.price x) (packed_score D t.terms t.price x b) (score_bound D t.terms t.price x price n b)
    (score_class D t.terms t.price x b) receipt
  have eq : (∑ w : Fin (2^m),localSupport D (t.terms.map numericEdge) t.price (binaryWord m w))=
      ∑ w,localSupport D (t.terms.map numericEdge) t.price w := (uniformWords m).sum_comp _
  refine ⟨pos,?_⟩
  change (1048576:ℤ)*(5*(∑ w : Fin (2^m),localSupport D (t.terms.map numericEdge) t.price (binaryWord m w))-
    1344*(t.price:ℤ)*((2^m:ℕ):ℤ))≤t.ceiling*((2^m:ℕ):ℤ) at h
  rw [eq] at h
  exact h

end Levine.BookPair.Projected
