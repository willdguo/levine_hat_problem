import Levine.ChartWalshOffers

/-! As the tail of a dual word is revealed, each simplex restriction
picks one more bit of its Walsh coefficient index. -/
namespace Levine.ChartWalsh
open Quotient

/-- Bit s is the binary dot product of the four-bit words s and a. -/
def direction (a : Fin 16) : ℕ :=
  (if a.val.testBit 0 then 0xaaaa else 0) ^^^ (if a.val.testBit 1 then 0xcccc else 0) ^^^
  (if a.val.testBit 2 then 0xf0f0 else 0) ^^^ (if a.val.testBit 3 then 0xff00 else 0)

def choices (p : FourSubspaces.Index) : List ℕ :=
  ((List.finRange 16).map (fun a => direction a &&& (FourSubspaces.masks[p.val]?.getD 0))).dedup

theorem choice_mem (p : FourSubspaces.Index) (a : Fin 16) :
    direction a &&& (FourSubspaces.masks[p.val]?.getD 0) ∈ choices p := by
  exact List.mem_dedup.mpr (List.mem_map.mpr ⟨a, List.mem_finRange a, rfl⟩)

/-- Entries are stored newest first. The first appended tail bit has position 4. -/
def prefixCode (s : Fin 16) : List ℕ → ℕ
  | [] => s.val
  | t::ts => prefixCode s ts + if t.testBit s.val then 2^(4+ts.length) else 0

def bucket : (d : ℕ) → Table d → ℕ → ℕ → ℤ
  | 0, t, _, _ => t
  | d+1, t, 0, _ => minimum (d+1) t
  | d+1, t, n+1, w => bucket d (if w % 2 = 0 then t.1 else t.2) n (w/2)

theorem bucket_le (d : ℕ) (t : Table d) (n w k : ℕ) (h : w % 2^n = k) :
    bucket d t n k ≤ entry d t w := by
  induction d generalizing n w k with
  | zero => cases n <;> exact le_rfl
  | succ d ih =>
    cases n with
    | zero => exact minimum_le _ _ _
    | succ n =>
      subst k
      have even : (w % 2^(n+1)) % 2 = w % 2 := Nat.mod_mod_of_dvd _ (dvd_pow_self _ (by omega))
      have tail : w / 2 % 2^n = w % 2^(n+1) / 2 := by rw [pow_succ, Nat.mod_mul_left_div_self]
      simp only [bucket, entry, even]
      exact ih _ _ _ _ tail

def floorAt (r : ℕ) (t : Table (r+4)) (path : List ℕ) (s : Fin 16) : ℤ :=
  if s = 0 then entry (r+4) t 0 else bucket (r+4) t (4+path.length) (prefixCode s path)

theorem floorAt_le (r : ℕ) (g : ℕ → ℤ) (s : Fin 16) (hs : s ≠ 0) (q : Cube (r+4))
    (path : List ℕ) (h : encode q % 2^(4+path.length) = prefixCode s path) :
    floorAt r (spectrum r g) path s ≤ coefficient (fun x => g (encode x)) q := by
  rw [floorAt, if_neg hs, ← spectrum_entry]
  exact bucket_le _ _ _ _ _ h

/-- Stop at a paid prefix or check every distinct restriction of the next bit. -/
def visit (p : FourSubspaces.Index) (paid : List ℕ → Bool) : ℕ → List ℕ → Bool
  | 0, path => paid path
  | n+1, path => paid path || (choices p).all (fun a => visit p paid n (a::path))

theorem visit_sound (r : ℕ) (p : FourSubspaces.Index) (paid : List ℕ → Bool)
    (fits : List ℕ → Prop) (start : fits [])
    (extend : ∀ path, fits path → path.length < r → ∃ a ∈ choices p, fits (a::path))
    (tested : visit p paid r [] = true) : ∃ path, fits path ∧ paid path = true := by
  have go (fuel : ℕ) (path : List ℕ) (size : path.length + fuel = r)
      (matchPath : fits path) (ok : visit p paid fuel path = true) :
      ∃ path, fits path ∧ paid path = true := by
    induction fuel generalizing path with
    | zero => exact ⟨path, matchPath, ok⟩
    | succ n ih =>
      rcases Bool.or_eq_true_iff.mp ok with yes | all
      · exact ⟨path, matchPath, yes⟩
      · obtain ⟨a, member, next⟩ := extend path matchPath (by omega)
        exact ih (a::path) (by simp; omega) next (List.all_eq_true.mp all a member)
  exact go r [] (by simp) start tested

end Levine.ChartWalsh
