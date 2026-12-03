import Levine.BookPairLocal

/-! A positive loss on a list of different words already lowers the
mean joint score. Both possible right labels are checked on every
listed word, while the individual chart caps bound all other words. -/

namespace Levine.BookPair
open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators Classical
set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

def Diagram.checkTop (D : Diagram) (w : Word D.count) (h : ℤ) : Bool :=
  let l := D.left.packed w 0
  below (l+D.right.packed w 0) h && below (l+D.right.packed w ⟨D.axis.val+1,by omega⟩) h

private theorem shift_axis : ∀ (a : Fin 3) (r : Code),
    shifted ⟨a.val+1,by have := a.isLt; omega⟩ r=xor r (normal a) := by decide +kernel

theorem Diagram.top_of_check (D : Diagram) (w : Word D.count) (h : ℤ) (small : |h|≤100000000)
    (good : D.checkTop w h=true) : D.top w≤h := by
  have tests := Bool.and_eq_true_iff.mp good
  have each (z : Fin 4) (check : below (D.left.packed w 0+D.right.packed w z) h=true) (r : Code) :
      D.left.score w r+D.right.score w (shifted z r)≤h := by
    have eq := D.left.packed_eq w 0
    have zero : ∀ t : Code,shifted 0 t=t := by decide +kernel
    simp only [zero] at eq
    rw [←eq,←D.right.packed_eq,←Packed.vector_add] at check
    exact below_sound _ h small (fun t => (abs_add_le _ _).trans
      ((add_le_add (D.left.score_abs w t) (D.right.score_abs w (shifted z t))).trans (by decide))) check r
  apply Finset.sup'_le
  intro i _
  unfold Diagram.raw rightLabel
  split
  · have z : ∀ t : Code,shifted 0 t=t := by decide +kernel
    simpa only [z] using each 0 tests.1 (leftLabel i)
  · simpa only [shift_axis] using each ⟨D.axis.val+1,by omega⟩ tests.2 (leftLabel i)

/-- Sixteen sparse word/loss records share each packet. The low sixteen
bits name the word and the next twelve bits give its guaranteed loss. -/
structure Losses where
  last : ℕ
  packets : Array ℕ

def Losses.cell (s : Losses) (j : ℕ) : ℕ := (s.packets[j/16]!) >>> (28*(j%16))
def Losses.index (s : Losses) (j : ℕ) := s.cell j%65536
def Losses.drop (s : Losses) (j : ℕ) : ℤ := (((s.cell j) >>> 16)%4096:ℕ)

def Losses.ordered (s : Losses) : Bool := (List.finRange s.last).all fun i =>
  decide (s.index i.val<s.index (i.val+1))

def allowance (last : ℕ) (L : Local) (mapping : ℕ) (w : Word (last+1)) : ℤ :=
  L.cap (fun j => w (placed mapping last j))

def verifyLosses (D : Diagram) (L R : Local) (a b : ℕ) (s : Losses) : Bool :=
  decide (CheckedView D.left D.last L a ∧ CheckedView D.right D.last R b) &&
  s.ordered && (List.finRange (s.last+1)).all (fun i =>
    let j := s.index i.val
    let w : Word D.count := fun t => j.testBit t.val
    decide (j<2^D.count) && D.checkTop w (allowance D.last L a w+allowance D.last R b w-s.drop i.val)) &&
  decide (5*(L.total*inputCount R.count+R.total*inputCount L.count)*inputCount D.count ≤
    1344*(inputCount D.count:ℤ)*inputCount L.count*inputCount R.count+
      5*(inputCount L.count:ℤ)*inputCount R.count*(∑ i : Fin (s.last+1),s.drop i.val))

theorem low_of_losses (D : Diagram) (L R : Local) (a b : ℕ) (s : Losses)
    (left : L.valid=true) (right : R.valid=true) (tested : verifyLosses D L R a b s=true) : D.Low := by
  simp only [verifyLosses,Bool.and_eq_true,decide_eq_true_eq] at tested
  obtain ⟨⟨⟨⟨lv,rv⟩,sorted⟩,words⟩,budget⟩ := tested
  let X := allowance D.last L a
  let Y := allowance D.last R b
  let gap (w : Word D.count) := X w+Y w-D.top w
  have pos w : 0≤gap w := by
    apply sub_nonneg.mpr
    apply Finset.sup'_le
    intro i _
    unfold Diagram.raw
    rw [lv.score,rv.score]
    exact add_le_add (L.score_le left _ _) (R.score_le right _ _)
  let w (i : Fin (s.last+1)) : Word D.count := fun t => (s.index i.val).testBit t.val
  have chosen i := List.all_eq_true.mp words i (List.mem_finRange i)
  have point (i : Fin (s.last+1)) : s.drop i.val≤gap (w i) := by
    have cc := (Bool.and_eq_true_iff.mp (chosen i)).2
    have l := L.value_bounds (GraphPrice.visible L.count (fun t => w i (placed a D.last t))).val
    have r := R.value_bounds (GraphPrice.visible R.count (fun t => w i (placed b D.last t))).val
    have dn := Nat.mod_lt ((s.cell i.val) >>> 16) (by decide : 0<4096)
    have bound : |X (w i)+Y (w i)-s.drop i.val|≤100000000 := by
      dsimp only [X,Y,allowance,Local.cap,Losses.drop]
      rw [abs_le]
      omega
    have hh := D.top_of_check (w i) _ bound cc
    dsimp only [gap]
    omega
  have inject : Function.Injective w := by
    have mono : StrictMono (fun i : Fin (s.last+1) => s.index i.val) := Fin.strictMono_iff_lt_succ.mpr
      (fun i => of_decide_eq_true (List.all_eq_true.mp sorted i (List.mem_finRange i)))
    let idx (i : Fin (s.last+1)) : Fin (2^D.count) :=
      ⟨_,of_decide_eq_true (Bool.and_eq_true_iff.mp (chosen i)).1⟩
    intro i j h
    exact mono.injective (congrArg Fin.val ((uniformWords D.count).injective (a₁:=idx i) (a₂:=idx j) h))
  have totalDrop : (∑ i : Fin (s.last+1),s.drop i.val) ≤ ∑ x,gap x := by
    refine (Finset.sum_le_sum (s:=univ) (fun i _ => point i)).trans ?_
    rw [← Finset.sum_image (s:=univ) (g:=w) (f:=gap) (fun _ _ _ _ eq => inject eq)]
    exact Finset.sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun x _ _ => pos x)
  simp only [gap,Finset.sum_sub_distrib,Finset.sum_add_distrib] at totalDrop
  have xl := sum_visible lv.embedding false L.cap
  have yr := sum_visible rv.embedding false R.cap
  change (∑ w,X w)*(inputCount L.count:ℤ) = (∑ w,L.cap w)*inputCount D.count at xl
  change (∑ w,Y w)*(inputCount R.count:ℤ) = (∑ w,R.cap w)*inputCount D.count at yr
  rw [L.sum_cap left] at xl
  rw [R.sum_cap right] at yr
  have npos : (0:ℤ) < (inputCount L.count:ℤ)*inputCount R.count := by unfold inputCount; positivity
  apply (le_of_mul_le_mul_right ?_ npos)
  have scaled := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left totalDrop (by decide : (0:ℤ)≤5)) npos.le
  simp only [Diagram.count] at scaled xl yr budget ⊢
  linear_combination scaled+budget+5*(inputCount R.count:ℤ)*xl+5*(inputCount L.count:ℤ)*yr

end Levine.BookPair
