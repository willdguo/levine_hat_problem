import Levine.BookPairDiagram

/-! A normalized support bound survives the placement in the physical
hat word, including a fixed complement of all input bits. -/

namespace Levine.BookPair
open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators Classical
set_option maxRecDepth 8192
set_option maxHeartbeats 1200000

def Diagram.top (D : Diagram) (w : Word D.count) : ℤ :=
  univ.sup' univ_nonempty (D.raw w)

def Diagram.Low (D : Diagram) : Prop :=
  5*(∑ w,D.top w) ≤ 1344*(inputCount D.count:ℤ)

/-- Uniform sums over any subset of independent physical hats. -/
theorem sum_visible {k m : ℕ} (e : Fin k ↪ Fin m) (b : Bool) (f : Word k → ℤ) :
    (∑ w : Word m,f (fun j => flipped b (w (e j))))*(inputCount k:ℤ) =
      (∑ z : Word k,f z)*(inputCount m:ℤ) := by
  let g (x : Word k) : ℝ := f (fun j => flipped b (x j))
  have mean := mean_visible e g
  have change : (∑ x : Word k,g x) = ∑ x : Word k,(f x:ℝ) := by
    cases b
    · rfl
    · exact (flipEquiv k).sum_comp (fun x => (f x:ℝ))
  rw [Product.mean_apply,Product.mean_apply,card_words,card_words,change] at mean
  have hz (n : ℕ) : (inputCount n:ℝ)≠0 := by unfold inputCount; positivity
  have h := (div_eq_div_iff (hz m) (hz k)).mp (by simpa only [div_eq_inv_mul] using mean)
  dsimp only [g,SevenProduct.restrict] at h
  exact_mod_cast h

theorem Realizes.incompatible {D : Diagram} {m d : ℕ} {p q : Word m → Code → ℤ}
    (R : Realizes D d p q) (low : D.Low) : Incompatible d p q := by
  let h (w : Word m) : ℤ := D.top (fun j => flipped R.complement (w (R.hats j)))
  have point (w : Word m) : 42*jointTop p q w ≤ d*h w := by
    obtain ⟨s,_,eq⟩ := Finset.exists_mem_eq_sup' univ_nonempty (fun i : State => p w (first i)+q w (second i))
    change 42*(univ.sup' univ_nonempty (fun i : State => p w (first i)+q w (second i))) ≤ _
    rw [eq,R.score_eq]
    exact mul_le_mul_of_nonneg_left (Finset.le_sup' (f:=D.raw _) (mem_univ _)) (Int.natCast_nonneg d)
  have total := Finset.sum_le_sum (s:=univ) (fun w _ => point w)
  simp only [←Finset.mul_sum] at total
  have integrate := sum_visible R.hats R.complement D.top
  change (∑ w,h w)*(inputCount D.count:ℤ)=(∑ w,D.top w)*(inputCount m:ℤ) at integrate
  have npos : (0:ℤ) < inputCount D.count := by unfold inputCount;positivity
  have mpos : (0:ℤ) ≤ inputCount m := by positivity
  have one := mul_le_mul_of_nonneg_right total npos.le
  have two := mul_le_mul_of_nonneg_right low mpos
  rw [mul_assoc (d:ℤ),integrate] at one
  change 5*∑ w,jointTop p q w≤32*(d:ℤ)*inputCount m
  apply (le_of_mul_le_mul_right ?_ npos)
  have three := mul_le_mul_of_nonneg_left two (Int.natCast_nonneg d)
  linarith only [show 5*((42*∑ w,jointTop p q w)*(inputCount D.count:ℤ)) ≤
    5*((d:ℤ)*((∑ w,D.top w)*(inputCount m:ℤ))) by linarith only [one],three]

end Levine.BookPair
