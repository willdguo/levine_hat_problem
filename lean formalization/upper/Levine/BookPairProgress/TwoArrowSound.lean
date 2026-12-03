import Levine.BookPairProgress.TwoArrowMachine
import Levine.BookPairSiblingKeys

/-! An envelope for four Walsh sign classes gives an ordinary two-class
envelope after fixing the first directed arrow. Thus every endpoint
assignment receives the same physical interpretation as a one-arrow ticket. -/
namespace Levine.BookPair.TwoArrow
open Anchor CutSpace FiniteGame SevenProduct Finset PriceSearch
open scoped BigOperators
open private mask_formula from Levine.BookPairSiblingFields
open private with_edge from Levine.BookPairSiblingSound
open private member from Levine.BookPairSiblingRanges
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

private def selected (a : Fin 3) (u : Fin 8) (b : Bool) (s : Fin 16) : ℤ :=
  if (Sibling.signClass a u s=0)=(b=true) then 1 else 0

private theorem selection (m : ℕ) (a : Fin 3) (u : Fin 8) (b : Bool) :
    Rectangular.matrix (fun (_ : Fin (2^m)) c => 100000000*selected a u b c)=
      Projected.spread 16 (100000000*(Sibling.mask a u b:ℤ)) m := by
  have ex : Packed.vector (selected a u b)=(Sibling.mask a u b:ℤ) := mask_formula a u b
  simp only [Rectangular.matrix,Packed.vector_mul,ex,Rectangular.spread_eq,
    Rectangular.units,Rectangular.sparse,Block.lanes,one_mul,Nat.cast_sum,Nat.cast_pow,Finset.mul_sum]

private theorem small_of_check {v m} (h : small m v=true) : Sibling.Small v m := by
  have bound := beq_iff_eq.mp h
  change v &&& (1048575*Projected.fill 1 (Projected.sparseUnit 2 m))=v at bound
  rwa [Sibling.two_flat] at bound

private def envelope (g : Group) (b : Bool) (w : ℕ) (s : Fin 2) : ℤ :=
  Sibling.cap (if b then g.positive else g.negative) w s

structure Model (g : Group) (D : Diagram) (x : ℕ) : Prop where
  minPrice : 2≤g.price
  dimBound : g.dim≤16
  posSmall : Sibling.Small g.positive g.dim
  negSmall : Sibling.Small g.negative g.dim
  dominates : ∀ (w : Fin (2^g.dim)) (c : Fin 16),
    262144+Sibling.score D g.terms g.price x g.dim w c≤
    envelope g (decide (Sibling.signClass D.axis g.first c=0)) w.val (Sibling.signClass D.axis g.second c)

theorem model_of_valid (g : Group) (D : Diagram) (x : ℕ) (model : Projected.Bounded D x)
    (ch : g.valid D.count D.axis (Projected.baseline D.count x)=true) : Model g D x := by
  obtain ⟨basic,guards⟩ := Bool.and_eq_true_iff.mp ch
  obtain ⟨amount,bounds⟩ := Bool.and_eq_true_iff.mp basic
  obtain ⟨minPrice,maxPrice,length,sz,dim⟩ := of_decide_eq_true amount
  obtain ⟨p0,n0⟩ := Bool.and_eq_true_iff.mp bounds
  have psmall := small_of_check p0
  have nsmall := small_of_check n0
  obtain ⟨pos,neg⟩ := Bool.and_eq_true_iff.mp guards
  refine ⟨minPrice,dim,psmall,nsmall,?_⟩
  have part (b : Bool) (v : ℕ) (small : Sibling.Small v g.dim)
      (guard : Projected.dominates g.dim (slab D.axis g.first g.second g.dim v b-
        Sibling.before D.count D.axis (Projected.baseline D.count x) g.terms g.price g.dim)=true)
      (w : Fin (2^g.dim)) (c : Fin 16) :
      262144+Sibling.score D g.terms g.price x g.dim w c≤
        Sibling.cap v w.val (Sibling.signClass D.axis g.second c)+100000000*selected D.axis g.first (!b) c := by
    apply Rectangular.dominates
      (fun w c => Sibling.cap v w.val (Sibling.signClass D.axis g.second c)+100000000*selected D.axis g.first (!b) c)
      (fun w c => (262144:ℤ)+Sibling.score D g.terms g.price x g.dim w c) _ _ w c
    · intro t s
      have smallCap := Sibling.small_cap small t (Sibling.signClass D.axis g.second s)
      have bounded := abs_le.mp (Sibling.score_small D g.terms g.price x g.dim maxPrice (by omega) model t s)
      change -(2147483648:ℤ)<_ ∧ _<2147483648
      unfold selected
      split <;> omega
    · rw [Rectangular.add,Sibling.expanded_matrix,selection,Sibling.score_matrix D _ _ _ _
        ((Sibling.coreWidth _ _).trans sz) model,Packed.accepted,Rectangular.guard_eq,←Projected.flat_eq]
      simpa only [slab,Projected.dominates,Projected.hi,Packed.marker] using guard
  intro w c
  by_cases h : Sibling.signClass D.axis g.first c=0
  · simpa [h,selected,envelope] using part true _ psmall pos w c
  · simpa [h,selected,envelope] using part false _ nsmall neg w c

private theorem displacement_matrix (m h k : ℕ) (hp : h<m) (kp : k<m) :
    Rectangular.matrix (fun (w : Fin (2^m)) (_ : Fin 2) => Sibling.difference w.val m h k*96)=
      displacement m h k := by
  have pack : Packed.vector (fun _ : Fin 2 => (96:ℤ))=96*(1+4294967296) := by decide
  have eq := Rectangular.matrix_arrow (⟨h,hp⟩ : Fin m) (⟨k,kp⟩ : Fin m) (fun _ : Fin 2 => (96:ℤ))
  rw [pack] at eq
  simpa only [Sibling.difference,Nat.mod_eq_of_lt hp,Nat.mod_eq_of_lt kp,binaryWord,displacement] using eq

private theorem compare {m v q : ℕ} (sv : Sibling.Small v m) (sq : Sibling.Small q m)
    (h k : ℕ) (hp : h<m) (kp : k<m) (pos : Bool)
    (check : guarded m ((v:ℤ)-((q:ℤ)+(if pos then 1 else -1)*displacement m h k))=true)
    (w : Fin (2^m)) (s : Fin 2) :
    Sibling.cap q w.val s+(if pos then 1 else -1)*(Sibling.difference w.val m h k*96)≤Sibling.cap v w.val s := by
  apply Rectangular.dominates (fun w s => Sibling.cap v w.val s)
    (fun w s => Sibling.cap q w.val s+(if pos then 1 else -1)*(Sibling.difference w.val m h k*96)) _ _ w s
  · intro t u
    have capv := Sibling.small_cap sv t u
    have capq := Sibling.small_cap sq t u
    have d := abs_le.mp (Sibling.difference_abs t.val m h k)
    change -(2147483648:ℤ)<_ ∧ _<2147483648
    cases pos <;> simp only [Bool.true_eq_false,reduceCtorEq,if_true,if_false,one_mul,neg_one_mul] <;> omega
  · rw [Sibling.cap_matrix sv,Rectangular.add,Sibling.cap_matrix sq,Rectangular.mul,displacement_matrix _ _ _ hp kp,
      Packed.accepted,Rectangular.guard_eq,←Sibling.two_flat]
    simpa only [guarded,Packed.marker] using check

theorem following_model (g : Group) (D : Diagram) (x : ℕ) (M : Model g D x)
    (h k caps : ℕ) (yes : approves g h k caps=true) : Sibling.Model (following g h k caps) D x := by
  obtain ⟨checks,guards⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨ends,small⟩ := Bool.and_eq_true_iff.mp checks
  obtain ⟨ha,ka⟩ := of_decide_eq_true ends
  obtain ⟨pm,mm⟩ := Bool.and_eq_true_iff.mp guards
  have cap := small_of_check small
  refine ⟨M.minPrice,M.dimBound,cap,?_⟩
  intro w s
  change 262144+Sibling.score D (g.terms++[(g.first,h,k)]) g.price x g.dim w s≤
    Sibling.cap caps w.val (Sibling.signClass D.axis g.second s)
  rw [with_edge]
  have before := M.dominates w s
  have sign := Sibling.signClass_value D.axis g.first s
  by_cases choose : Sibling.signClass D.axis g.first s=0
  · have after := compare cap M.posSmall h k ha ka true (by simpa using pm) w (Sibling.signClass D.axis g.second s)
    simp [envelope,choose] at before
    simp [choose] at sign
    simp only [if_true,one_mul] at after
    simp only [←sign,mul_one]
    linarith
  · have after := compare cap M.negSmall h k ha ka false (by simpa [sub_eq_add_neg] using mm) w (Sibling.signClass D.axis g.second s)
    simp [envelope,choose] at before
    simp [choose] at sign
    simp only [Bool.false_eq_true,reduceCtorEq,if_false,neg_one_mul] at after
    simp only [←sign,mul_neg_one]
    linarith

end Levine.BookPair.TwoArrow
