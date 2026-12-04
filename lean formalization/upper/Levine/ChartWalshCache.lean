import Levine.ChartWalshTree

/-! Replay a table of prefix lower bounds once. A branch of the lift
search can then read one verified integer for each simplex restriction. -/
namespace Levine.ChartWalsh
open Quotient

def checkBounds (get : ℕ → ℤ) : (d : ℕ) → Table d → ℕ → ℕ → Bool
  | 0, value, off, step => decide (get (step+off) ≤ value)
  | d+1, t, off, step =>
    let parent := get (step+off)
    decide (parent ≤ get (2*step+off)) &&
    decide (parent ≤ get (2*step+(off+step))) &&
    checkBounds get d t.1 off (2*step) && checkBounds get d t.2 (off+step) (2*step)

private theorem root_le {get : ℕ → ℤ} (d : ℕ) (t : Table d) (off step : ℕ)
    (h : checkBounds get d t off step = true) : get (step+off) ≤ minimum d t := by
  induction d generalizing off step with
  | zero => exact of_decide_eq_true h
  | succ d ih =>
    simp only [checkBounds, Bool.and_eq_true, decide_eq_true_eq] at h
    exact le_min (h.1.1.1.trans (ih _ _ _ h.1.2)) (h.1.1.2.trans (ih _ _ _ h.2))

private theorem address_le {get : ℕ → ℤ} (d : ℕ) (t : Table d) (off step len w : ℕ)
    (hl : len ≤ d) (h : checkBounds get d t off step = true) :
    get (step*2^len + off + step*(w%2^len)) ≤ bucket d t len w := by
  induction d generalizing off step len w with
  | zero =>
    have z : len = 0 := Nat.eq_zero_of_le_zero hl
    subst len
    simpa only [pow_zero, Nat.mul_one, Nat.mod_one, Nat.mul_zero, Nat.add_zero, bucket]
      using of_decide_eq_true h
  | succ d ih =>
    cases len with
    | zero => simpa only [pow_zero, Nat.mul_one, Nat.mod_one, Nat.mul_zero, Nat.add_zero, bucket]
               using root_le _ _ _ _ h
    | succ len =>
      simp only [checkBounds, Bool.and_eq_true] at h
      have size := Nat.le_of_succ_le_succ hl
      rw [bucket, pow_succ', Nat.mod_mul]
      split
      next even =>
        have e : step * (2*2^len) + off + step * (w%2 + 2*(w/2%2^len)) =
            (2*step)*2^len + off + (2*step)*(w/2%2^len) := by rw [even]; ring
        rw [e]
        exact ih _ _ _ _ _ size h.1.2
      next odd =>
        have one : w%2 = 1 := by omega
        have e : step * (2*2^len) + off + step * (w%2 + 2*(w/2%2^len)) =
            (2*step)*2^len + (off+step) + (2*step)*(w/2%2^len) := by rw [one]; ring
        rw [e]
        exact ih _ _ _ _ _ size h.2

def cacheOK (r : ℕ) (g get : ℕ → ℤ) := checkBounds get (r+4) (spectrum r g) 0 1

def cachedFloor (r : ℕ) (get : ℕ → ℤ) (path : List ℕ) (s : Fin 16) :=
  if s = 0 then get (2^(r+4)) else
    let w := 2^(4+path.length)
    get (w + prefixCode s path % w)

private theorem bucket_full (d : ℕ) (t : Table d) (w : ℕ) : bucket d t d w = entry d t w := by
  induction d generalizing w with
  | zero => rfl
  | succ d ih => exact ih _ _

theorem cached_le {r : ℕ} {g get : ℕ → ℤ} (ok : cacheOK r g get = true)
    (path : List ℕ) (len : path.length ≤ r) (s : Fin 16) :
    cachedFloor r get path s ≤ floorAt r (spectrum r g) path s := by
  by_cases z : s=0
  · subst s
    have h := address_le (r+4) _ 0 1 (r+4) 0 (le_refl _) ok
    simpa [cachedFloor, floorAt, bucket_full] using h
  · have h := address_le (r+4) _ 0 1 (4+path.length) (prefixCode s path) (by omega) ok
    simpa [cachedFloor, floorAt, z] using h

end Levine.ChartWalsh
