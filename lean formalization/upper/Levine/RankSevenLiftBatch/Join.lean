import Levine.RankSevenLiftBatch.Bank

/-! The integer operations for concatenating lift results preserve every
price flag. All bounds here are on ordinary natural numbers. -/
namespace Levine.RankSeven.LiftBatch
open Fifteen (meter)

theorem join_add (w : ℕ) (as : List ℕ) (f g : ℕ → ℕ) :
    join w (fun a => f a + g a) as = join w f as + join w g as := by
  induction as with
  | nil => simp [join]
  | cons a as ih => rw [join, ih, join, join, Nat.shiftLeft_eq, Nat.shiftLeft_eq, Nat.shiftLeft_eq]; ring

theorem join_sum {α : Type} (w : ℕ) (as : List ℕ) (xs : List α) (f : α → ℕ → ℕ) :
    join w (fun a => (xs.map (fun s => f s a)).sum) as =
      (xs.map (fun s => join w (f s) as)).sum := by
  induction xs with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    induction as with
    | nil => rfl
    | cons a as ih => simp [join, ih]
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact (join_add w as (f x) _).trans (congrArg (join w (f x) as + ·) ih)

private theorem join_cons (w a : ℕ) (as : List ℕ) (f : ℕ → ℕ) :
    join w f (a::as) = 2^(256*w) * join w f as + f a := by
  rw [join, Nat.shiftLeft_eq, Nat.mul_comm, Nat.add_comm]

theorem join_lt (w : ℕ) (as : List ℕ) (f : ℕ → ℕ)
    (h : ∀ a ∈ as, f a < 2^(256*w)) :
    join w f as < 2^(256*(w*as.length)) := by
  induction as with
  | nil => simp [join]
  | cons a as ih =>
    rw [join_cons, List.length_cons, Nat.mul_succ, Nat.mul_add, pow_add, Nat.mul_comm (2^(256*(w*as.length)))]
    have one := h a (by simp)
    have tail := ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
    calc
      _ < 2^(256*w) * (join w f as + 1) := by rw [Nat.mul_succ]; omega
      _ ≤ _ := Nat.mul_le_mul_left _ tail

def Good (n x : ℕ) : Prop :=
  ∀ i < n, ∃ j : Fin 7, x.testBit (256*i + 31 + 32*j.val) = true

theorem good_join (w : ℕ) (as : List ℕ) (f : ℕ → ℕ) (h : ∀ a ∈ as, f a < 2^(256*w))
    (good : Good (w*as.length) (join w f as)) : ∀ a ∈ as, Good w (f a) := by
  induction as with
  | nil => simp
  | cons a as ih =>
    rw [join_cons, List.length_cons, Nat.mul_succ] at good
    have one := h a (by simp)
    intro b hb
    rcases List.mem_cons.mp hb with rfl | mem
    · intro i hi
      obtain ⟨j, hj⟩ := good i (by omega)
      rw [Nat.testBit_two_pow_mul_add _ one, if_pos (by omega)] at hj
      exact ⟨j, hj⟩
    · refine ih (fun c hc => h c (List.mem_cons_of_mem _ hc)) ?_ b mem
      intro i hi
      obtain ⟨j, hj⟩ := good (i+w) (by omega)
      rw [Nat.testBit_two_pow_mul_add _ one, if_neg (by omega),
        show 256*(i+w)+31+32*j.val - 256*w = 256*i+31+32*j.val by omega] at hj
      exact ⟨j,hj⟩

private theorem join_mask (w : ℕ) (xs : List ℕ) (v : ℕ)
    (bound : v < 2^(256*w)) (hit : ∀ i < w, v.testBit (256*i+31) = true) :
    ∀ i < w*xs.length, (join w (fun _ => v) xs).testBit (256*i+31) = true := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    intro i hi
    rw [List.length_cons, Nat.mul_succ] at hi
    rw [join_cons, Nat.testBit_two_pow_mul_add _ bound]
    by_cases small : i < w
    · rw [if_pos (by omega)]
      exact hit i small
    · rw [if_neg (by omega), show 256*i+31-256*w = 256*(i-w)+31 by omega]
      exact ih _ (by omega)

private theorem repeated (cs : List ℕ) (n : ℕ) :
    repeatWord cs meter n < 2^(256*cs.length^n) ∧
    ∀ i < cs.length^n, (repeatWord cs meter n).testBit (256*i+31) = true := by
  induction n with
  | zero =>
    rw [repeatWord, pow_zero]
    refine ⟨by decide, fun i hi => ?_⟩
    rw [show i = 0 by omega]
    decide
  | succ n ih =>
    rw [repeatWord, pow_succ]
    exact ⟨join_lt _ _ _ (fun _ _ => ih.1), join_mask _ _ _ ih.1 ih.2⟩

private theorem flag_bit (x b : ℕ) (h : (flags x).testBit b = true) :
    ∃ j : Fin 7, x.testBit (b+32*j.val) = true := by
  simp only [flags, Nat.testBit_or, Nat.testBit_shiftRight, Bool.or_eq_true] at h
  rcases h with (((a|a)|(a|a))|(a|a))|a
  · exact ⟨0, by simpa using a⟩
  · exact ⟨1, by simpa [Nat.add_comm] using a⟩
  · exact ⟨2, by change x.testBit (b+64) = true; rwa [Nat.add_comm]⟩
  · exact ⟨3, by change x.testBit (b+96) = true; rwa [show b+96 = 32+(64+b) by omega]⟩
  · exact ⟨4, by change x.testBit (b+128) = true; rwa [Nat.add_comm]⟩
  · exact ⟨5, by change x.testBit (b+160) = true; rwa [show b+160 = 32+(128+b) by omega]⟩
  · exact ⟨6, by change x.testBit (b+192) = true; rwa [Nat.add_comm]⟩

theorem good_of_test (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ)
    (h : test bank p n path = true) : Good ((ChartWalsh.choices p).length^n) (total bank p n path) := by
  intro i hi
  apply flag_bit
  have eq := congrArg (fun x : ℕ => x.testBit (256*i+31)) (beq_iff_eq.mp h)
  dsimp only at eq
  simpa only [Nat.testBit_and, (repeated _ n).2 i hi, Bool.and_true] using eq

end Levine.RankSeven.LiftBatch
