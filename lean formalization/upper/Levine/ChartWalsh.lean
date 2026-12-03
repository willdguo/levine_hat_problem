import Levine.Quotient.Transform

/-! Lower bounds on all Walsh coefficients with a common low-bit prefix.
In a quotient chart the low four bits specify the simplex restriction. -/
namespace Levine.ChartWalsh
open Anchor Quotient

def entry : (d : ℕ) → Table d → ℕ → ℤ
  | 0, t, _ => t
  | d+1, t, w => entry d (if w % 2 = 0 then t.1 else t.2) (w/2)

theorem entry_encode (d : ℕ) (t : Table d) (q : Cube d) :
    entry d t (encode q) = lookup d t q := by
  induction d with
  | zero => rfl
  | succ d ih =>
    obtain ⟨⟨b,u⟩, h⟩ := (Fin.consEquiv (fun _ : Fin (d+1) => Bit)).surjective q
    change Fin.cons b u = q at h
    subst q
    rcases bit_cases b with rfl | rfl <;>
      simp [entry, lookup, Fin.tail_cons, encode_cons, ih, Nat.add_mul_div_left]

def minimum : (d : ℕ) → Table d → ℤ
  | 0, t => t
  | d+1, t => min (minimum d t.1) (minimum d t.2)

private theorem minimum_le (d : ℕ) (t : Table d) (w : ℕ) :
    minimum d t ≤ entry d t w := by
  induction d generalizing w with
  | zero => exact le_rfl
  | succ d ih =>
    simp only [entry, minimum]
    split
    · exact (min_le_left ..).trans (ih _ _)
    · exact (min_le_right ..).trans (ih _ _)

def slice (r : ℕ) : (p : ℕ) → Table (r+p) → ℕ → Table r
  | 0, t, _ => t
  | p+1, t, s => slice r p (if s % 2 = 0 then t.1 else t.2) (s/2)

theorem slice_le (r p : ℕ) (t : Table (r+p)) (w s : ℕ) (hs : w % 2^p = s) :
    minimum r (slice r p t s) ≤ entry (r+p) t w := by
  induction p generalizing w s with
  | zero => exact minimum_le _ _ _
  | succ p ih =>
    subst s
    have even : (w % 2^(p+1)) % 2 = w % 2 :=
      Nat.mod_mod_of_dvd _ (dvd_pow_self _ (by omega))
    have tail : w / 2 % 2^p = w % 2^(p+1) / 2 := by
      rw [pow_succ, Nat.mod_mul_left_div_self]
    simp only [slice, entry, even]
    exact ih _ _ _ tail

def spectrum (r : ℕ) (g : ℕ → ℤ) := transform (r+4) (tabulate (r+4) g)

def floor (r : ℕ) (t : Table (r+4)) (s : Fin 16) : ℤ :=
  if s = 0 then entry (r+4) t 0 else minimum r (slice r 4 t s.val)

theorem spectrum_entry (r : ℕ) (g : ℕ → ℤ) (q : Cube (r+4)) :
    entry (r+4) (spectrum r g) (encode q) = coefficient (fun x => g (encode x)) q := by
  rw [entry_encode, spectrum, transform_spec]
  exact congrArg (fun f => coefficient f q) (funext (lookup_tabulate _ _))

theorem floor_zero (r : ℕ) (g : ℕ → ℤ) :
    floor r (spectrum r g) 0 ≤ coefficient (fun x : Cube (r+4) => g (encode x)) 0 := by
  rw [← spectrum_entry]
  simp [floor, encode]

theorem floor_le (r : ℕ) (g : ℕ → ℤ) (s : Fin 16) (hs : s ≠ 0) (q : Cube (r+4))
    (hq : encode q % 16 = s.val) :
    floor r (spectrum r g) s ≤ coefficient (fun x => g (encode x)) q := by
  rw [floor, if_neg hs, ← spectrum_entry]
  exact slice_le _ _ _ _ _ hq

end Levine.ChartWalsh
