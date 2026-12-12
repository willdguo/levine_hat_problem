import Levine.RankSevenLiftBatch.Join

/-! A successful parallel test covers every possible extension of the
given prefix. The test is used only at the bottom of the search tree. -/
namespace Levine.RankSeven.LiftBatch

open ChartWalsh
open Fifteen (bias meter members ones address)

private theorem stripe_succ (bank : PriceBank) (cs : List ℕ) (s : Fin 16) (n : ℕ) (path : List ℕ) :
    stripe bank cs s (n+1) (2^(4+path.length)) (prefixCode s path) =
    join (cs.length^n) (fun a =>
      stripe bank cs s n (2^(4+(a::path).length)) (prefixCode s (a::path))) cs := by
  rw [stripe]
  apply congrArg (fun f => join (cs.length^n) f cs)
  funext a
  simp only [List.length_cons, Nat.add_succ, pow_succ, prefixCode]
  split <;> simp

theorem total_succ (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ) :
    total bank p (n+1) path =
      join ((choices p).length^n) (fun a => total bank p n (a::path)) (choices p) := by
  simp only [total]
  rw [join_add, join_sum]
  simp only [repeatWord, stripe_succ]

private theorem total_zero (bank : PriceBank) (p : FourSubspaces.Index) (path : List ℕ) :
    total bank p 0 path = ((members p).map (lookup bank path)).sum +
      (meter-(members p).length*bias)*ones := by
  have read (s : Fin 16) :
      stripe bank (choices p) s 0 (2^(4+path.length)) (prefixCode s path) = lookup bank path s := by
    by_cases z : s = 0 <;> simp only [stripe, lookup, address, z, if_true, if_false]
  simp only [total, read, repeatWord]

private theorem words_le (bank : PriceBank) (path : List ℕ) (xs : List (Fin 16)) :
    (xs.map (lookup bank path)).sum ≤ 2^224 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have bound : lookup bank path x < 2^224 := bank.fits _
    rw [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

private theorem total_lt (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ) :
    total bank p n path < 2^(256*(choices p).length^n) := by
  induction n generalizing path with
  | zero =>
    rw [total_zero, pow_zero, Nat.mul_one]
    have len : (members p).length ≤ 16 := (List.length_filter_le ..).trans_eq List.length_finRange
    have first := (words_le bank path (members p)).trans (Nat.mul_le_mul_left _ len)
    have second := Nat.mul_le_mul_right ones (Nat.sub_le meter ((members p).length*bias))
    exact lt_of_le_of_lt (Nat.add_le_add first second) (by decide)
  | succ n ih =>
    rw [total_succ, pow_succ]
    exact join_lt _ _ _ (fun a _ => ih (a::path))

private theorem paid_of_good (bank : PriceBank) (p : FourSubspaces.Index) (path : List ℕ)
    (h : Good 1 (total bank p 0 path)) : paid bank p path = true := by
  obtain ⟨j, hit⟩ := h 0 (by decide)
  have marked : ∀ j : Fin 7, (meter*ones).testBit (256*0+31+32*j.val) = true := by decide +kernel
  rw [total_zero] at hit
  simp only [paid, List.length_map]
  apply bne_iff_ne.mpr
  intro no
  have eq := congrArg (fun x : ℕ => x.testBit (256*0+31+32*j.val)) no
  simp only [Nat.testBit_and, hit, marked j, Bool.and_self, Nat.zero_testBit] at eq
  contradiction

theorem visit_of_good (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ)
    (h : Good ((choices p).length^n) (total bank p n path)) :
    visit p (paid bank p) n path = true := by
  induction n generalizing path with
  | zero => exact paid_of_good bank p path h
  | succ n ih =>
    rw [total_succ, pow_succ] at h
    have each := good_join _ _ _ (fun a _ => total_lt bank p n (a::path)) h
    exact Bool.or_eq_true_iff.mpr (.inr (List.all_eq_true.mpr (fun a ha => ih _ (each a ha))))

theorem visit_of_check (bank : PriceBank) (p : FourSubspaces.Index) (n m : ℕ) (path : List ℕ)
    (h : check bank p n m path = true) : visit p (paid bank p) (n+m) path = true := by
  induction m generalizing path with
  | zero => exact visit_of_good bank p n path (good_of_test bank p n path h)
  | succ m ih =>
    rw [check, Bool.or_eq_true] at h
    rw [Nat.add_succ, visit, Bool.or_eq_true]
    exact h.imp_right (fun ok => List.all_eq_true.mpr fun a ha =>
      ih _ (List.all_eq_true.mp ok a ha))

end Levine.RankSeven.LiftBatch
