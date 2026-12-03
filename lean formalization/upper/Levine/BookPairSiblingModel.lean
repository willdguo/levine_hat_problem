import Levine.BookPairSiblingFields
import Levine.BookPairProjectedPhysical

/-! The two class bounds apply simultaneously to every choice of the
new arrow endpoints. The old hats retain their original joint law. -/
namespace Levine.BookPair.Sibling
open Anchor CutSpace FiniteGame SevenProduct Finset
open PriceSearch
open scoped BigOperators
open private oldWord extension list_bound from Levine.BookPairProjectedPhysical
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

theorem coreWidth (n : ℕ) (ts : List Projected.Edge) : n≤Projected.width n ts := by
  induction ts with
  | nil => exact le_rfl
  | cons t ts ih => exact ih.trans (le_max_right _ _)

def difference (w m a b : ℕ) : ℤ := indicator (w.testBit (a%m))-indicator (w.testBit (b%m))

theorem difference_abs (w m a b : ℕ) : |difference w m a b|≤1 :=
  (by decide : ∀ x y : Bool,|indicator x-indicator y|≤1) _ _

def score (D : Diagram) (ts : List Projected.Edge) (p x m : ℕ) (w : Fin (2^m)) (c : Fin 16) : ℤ :=
  96*(ts.map fun t => difference w.val m t.2.1 t.2.2*Projected.phase D.axis t.1 c).sum+
    (p:ℤ)*Projected.classCap D.count x (Fin.ofNat (2^D.count) w.val) c

theorem score_matrix (D : Diagram) (ts : List Projected.Edge) (p x m : ℕ)
    (h : D.count≤m) (model : Projected.Bounded D x) :
    Rectangular.matrix (fun w c => (262144:ℤ)+score D ts p x m w c)=
      before D.count D.axis (Projected.baseline D.count x) ts p m := by
  have hp : 0<m := D.last.zero_lt_succ.trans_le h
  have edge (t : Projected.Edge) :
      Rectangular.matrix (fun (w : Fin (2^m)) c => difference w.val m t.2.1 t.2.2*Projected.phase D.axis t.1 c)=
        Projected.column 16 (Projected.maskSign D.axis t.1) m (t.2.1%m)-
          Projected.column 16 (Projected.maskSign D.axis t.1) m (t.2.2%m) := by
    let i : Fin m := ⟨t.2.1%m,Nat.mod_lt _ hp⟩
    let j : Fin m := ⟨t.2.2%m,Nat.mod_lt _ hp⟩
    simpa only [Projected.packed_sign] using Rectangular.matrix_arrow i j (Projected.phase D.axis t.1)
  rw [Rectangular.add,Projected.constant _ 262144]
  unfold score
  simp only [Rectangular.add,Rectangular.mul,Rectangular.mapped,edge]
  have ext := extension h (Projected.classCap D.count x)
  rw [model.matrix_eq] at ext
  unfold before
  rw [←ext]
  rfl

theorem score_small (D : Diagram) (ts : List Projected.Edge) (p x m : ℕ)
    (hp : p≤128) (hc : ts.length≤7) (model : Projected.Bounded D x) (w : Fin (2^m)) (c : Fin 16) :
    |(262144:ℤ)+score D ts p x m w c|≤100000000 := by
  have arrows := list_bound ts (fun t => difference w.val m t.2.1 t.2.2*Projected.phase D.axis t.1 c) (fun t => by
    rw [abs_mul,Projected.phase,Block.sign_abs,mul_one]
    exact difference_abs _ _ _ _)
  have pbound : (p:ℤ)≤128 := by exact_mod_cast hp
  have nbound : (ts.length:ℤ)≤7 := by exact_mod_cast hc
  have core := mul_le_mul_of_nonneg_left (model.low (Fin.ofNat (2^D.count) w.val) c) (Int.natCast_nonneg p)
  unfold score
  calc
    _ ≤ |(262144:ℤ)|+(|(96:ℤ)*(ts.map _).sum|+|(p:ℤ)*_|) :=
      (abs_add_le _ _).trans (add_le_add_left (abs_add_le _ _) _)
    _ ≤ 100000000 := by
      rw [abs_mul,abs_mul,abs_of_nonneg (Int.natCast_nonneg p)]
      norm_num at core ⊢
      linarith [mul_le_mul_of_nonneg_left arrows (by decide : (0:ℤ)≤96),
        mul_le_mul_of_nonneg_right pbound (by decide : (0:ℤ)≤2048)]

structure Model (g : Group) (D : Diagram) (x : ℕ) : Prop where
  minPrice : 2≤g.price
  dimBound : g.dim≤16
  capsSmall : Small g.caps g.dim
  dominates : ∀ (w : Fin (2^g.dim)) (c : Fin 16),
    262144+score D g.terms g.price x g.dim w c≤cap g.caps w.val (signClass D.axis g.slot c)

theorem model_of_valid (g : Group) (D : Diagram) (x : ℕ) (model : Projected.Bounded D x)
    (h : g.valid D.count D.axis (Projected.baseline D.count x)=true) : Model g D x := by
  obtain ⟨basic,guard⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨numbers,masked⟩ := Bool.and_eq_true_iff.mp basic
  obtain ⟨minPrice,maxPrice,len,sz,dimBound⟩ := of_decide_eq_true numbers
  have small : Small g.caps g.dim := by
    have chk := beq_iff_eq.mp masked
    change g.caps &&& (1048575*(Projected.fill 1 (Projected.sparseUnit 2 g.dim)))=g.caps at chk
    rwa [two_flat] at chk
  refine ⟨minPrice,dimBound,small,?_⟩
  intro w c
  apply Rectangular.dominates (fun w c => cap g.caps w.val (signClass D.axis g.slot c))
    (fun w c => (262144:ℤ)+score D g.terms g.price x g.dim w c) _ _ w c
  · intro v s
    have ls := small_cap small v (signClass D.axis g.slot s)
    have z := abs_le.mp (score_small D g.terms g.price x g.dim maxPrice len model v s)
    change -(2147483648:ℤ)<cap g.caps v.val (signClass D.axis g.slot s)-(262144+score D g.terms g.price x g.dim v s) ∧
      cap g.caps v.val (signClass D.axis g.slot s)-(262144+score D g.terms g.price x g.dim v s)<2147483648
    omega
  · rw [expanded_matrix,score_matrix D _ _ _ _ ((coreWidth _ _).trans sz) model,Packed.accepted,
      Rectangular.guard_eq,←Projected.flat_eq]
    simpa only [Projected.dominates,Projected.hi,Packed.marker] using guard

end Levine.BookPair.Sibling
