import Levine.RankEightScores

/-! Write the Fourier sum by syndrome, with a zero term at each missing
syndrome. Three syndromes can exceed 11. If two do, their exterior
characters are 510 and 511 in some order. Their sum has exterior
character 1, whose coefficient is at most -65. -/

namespace Levine.RankEight.Doubled

open Finset

private def cap (s : Fin 8) (b : ℕ) : ℤ :=
  if b=0 then 0 else upper .doubled s.val b

private theorem ordinary (s : Fin 8) (hs : s ∈ ([2,3,4,5] : List (Fin 8))) (b : ℕ) :
    cap s b ≤ 9 := by
  fin_cases s <;> simp_all [cap,upper] <;> split <;> decide

private theorem cap_small (s : Fin 8) (hs : s ∈ ([1,6,7] : List (Fin 8))) (b : ℕ) :
    cap s b ≤ 25 ∧ (11<cap s b → b=510 ∨ b=511) ∧ (b=1 → cap s b ≤ -65) := by
  fin_cases s <;> simp_all [cap,upper]
  all_goals split_ifs <;> omega

/-- On the annihilator the exterior and syndrome maps are injective,
and the character with the sum of two present syndromes is present.
These are the only relations the numerical estimate uses. -/
theorem sum_upper (a : Fin 8 → ℤ) (b : Fin 8 → ℕ)
    (constant : a 0=12201)
    (le : ∀ s : Fin 8, s≠0 → a s ≤ (if b s=0 then 0 else upper .doubled s.val (b s)))
    (inject : ∀ i j : Fin 8, b i≠0 → b j≠0 → i≠j → b i≠b j)
    (add : ∀ i j : Fin 8, b i≠0 → b j≠0 →
      b (Fin.ofNat 8 (i.val ^^^ j.val)) = b i ^^^ b j) :
    (∑ s, a s) ≤ 12201+83 := by
  have regular (s : Fin 8) (h : s∈([2,3,4,5] : List (Fin 8))) : a s ≤ 9 := by
    have nz : s≠0 := by intro eq; subst s; simp at h
    exact (le s nz).trans (ordinary s h (b s))
  have special (s : Fin 8) (h : s∈([1,6,7] : List (Fin 8))) :
      a s ≤ 25 ∧ (11<a s → b s=510 ∨ b s=511) ∧ (b s=1 → a s≤ -65) := by
    have nz : s≠0 := by intro eq; subst s; simp at h
    have bounds := cap_small s h (b s)
    have H : a s≤cap s (b s) := le s nz
    exact ⟨H.trans bounds.1,fun v => bounds.2.1 (v.trans_le H),fun v => H.trans (bounds.2.2 v)⟩
  have two (i j k : Fin 8) (ne : i≠j) (equal : Fin.ofNat 8 (i.val ^^^ j.val)=k)
      (hi : i∈([1,6,7] : List (Fin 8))) (hj : j∈([1,6,7] : List (Fin 8)))
      (hk : k∈([1,6,7] : List (Fin 8))) (ai : 11<a i) (aj : 11<a j) :
      a i+a j+a k≤47 := by
    obtain ⟨mi,ci,_⟩ := special i hi
    obtain ⟨mj,cj,_⟩ := special j hj
    have bi := ci ai
    have bj := cj aj
    have inz : b i≠0 := by omega
    have jnz : b j≠0 := by omega
    have diff := inject i j inz jnz ne
    have sum := add i j inz jnz
    rw [equal] at sum
    have bk : b k=1 := by
      rcases bi with h|h <;> rcases bj with g|g
      all_goals first | exact (diff (h.trans g.symm)).elim | rw [sum,h,g]; decide
    have mk := (special k hk).2.2 bk
    omega
  have s1 := (special 1 (by decide)).1
  have s6 := (special 6 (by decide)).1
  have s7 := (special 7 (by decide)).1
  have bound : a 1+a 6+a 7≤47 := by
    by_cases h1 : 11<a 1 <;> by_cases h6 : 11<a 6 <;> by_cases h7 : 11<a 7
    all_goals first
      | exact two 1 6 7 (by decide) (by decide) (by decide) (by decide) (by decide) h1 h6
      | have t := two 1 7 6 (by decide) (by decide) (by decide) (by decide) (by decide) h1 h7; omega
      | have t := two 6 7 1 (by decide) (by decide) (by decide) (by decide) (by decide) h6 h7; omega
      | omega
  have a2 := regular 2 (by decide)
  have a3 := regular 3 (by decide)
  have a4 := regular 4 (by decide)
  have a5 := regular 5 (by decide)
  rw [Fin.sum_univ_eight]
  omega

end Levine.RankEight.Doubled
