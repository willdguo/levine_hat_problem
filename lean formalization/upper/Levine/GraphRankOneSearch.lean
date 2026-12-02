import Mathlib.Data.List.Perm.Basic
import Mathlib.Algebra.BigOperators.Group.List.Lemmas
import Mathlib.Tactic

/-! Soundness of the vertex-star double-cover search. The next slot is
any physical edge with fewer than two known endpoints. Every possible
next star containing that slot is tried. A physical realization therefore
gives a branch, even when two hats have identical incidence vectors. -/

namespace Levine.StarSearch

def bit (m v : ℕ) : ℕ := if m.testBit v then 1 else 0
def count (ms : List ℕ) (v : ℕ) : ℕ := (ms.map (fun m ↦ bit m v)).sum
def used (once closed v : ℕ) : ℕ := bit once v + 2 * bit closed v
def next (closed : ℕ) : Option ℕ := (List.range 15).find? (fun v ↦ !closed.testBit v)

def check (family : List ℕ) (accept : List ℕ → Bool) :
    ℕ → ℕ → ℕ → List ℕ → Bool
  | 0, _, closed, chosen => if (next closed).isNone then accept chosen else true
  | n+1, once, closed, chosen =>
    match next closed with
    | none => accept chosen
    | some v => family.all fun m ↦
      if m.testBit v && decide (m &&& closed = 0) then
        check family accept n (once ^^^ m) (closed ||| (once &&& m)) (m::chosen)
      else true

private theorem erase_count {m : ℕ} {ms : List ℕ} (hm : m ∈ ms) (v : ℕ) :
    count ms v = bit m v + count (ms.erase m) v := by
  simpa only [count,List.map_cons,List.sum_cons] using
    ((List.perm_cons_erase hm).map (fun k ↦ bit k v)).sum_eq

private theorem hit_of_count {ms : List ℕ} {v : ℕ} (h : 0 < count ms v) :
    ∃ m ∈ ms, m.testBit v = true := by
  by_contra! hh
  have hz := List.sum_eq_zero (l := ms.map (fun m ↦ bit m v))
  have he : count ms v = 0 := by
    apply hz
    intro y hy
    obtain ⟨m,hm,rfl⟩ := List.mem_map.mp hy
    simp [bit, hh m hm]
  omega

private theorem update_used (once closed m v : ℕ) (hm : m &&& closed = 0) :
    used (once ^^^ m) (closed ||| (once &&& m)) v = used once closed v + bit m v := by
  have hh := congrArg (fun w ↦ Nat.testBit w v) hm
  simp only [Nat.testBit_and, Nat.zero_testBit] at hh
  simp only [used, bit, Nat.testBit_xor, Nat.testBit_or, Nat.testBit_and]
  cases ho : once.testBit v <;> cases hc : closed.testBit v <;> cases hx : m.testBit v <;>
    simp_all

private theorem disjoint {once closed m : ℕ} {xs : List ℕ} (hm : m ∈ xs)
    (hm' : m < 2^15) (hcounts : ∀ v < 15, count xs v + used once closed v = 2) :
    m &&& closed = 0 := by
  apply Nat.eq_of_testBit_eq
  intro v
  rw [Nat.testBit_and, Nat.zero_testBit]
  by_cases hv : v < 15
  · have h := hcounts v hv
    rw [erase_count hm] at h
    cases hc : closed.testBit v <;> cases hx : m.testBit v <;> simp_all [used,bit]
    omega
  · have h := Nat.testBit_lt_two_pow (hm'.trans_le (Nat.pow_le_pow_right (by decide) (by omega : 15 ≤ v)))
    simp [h]

private theorem exhausted {once closed : ℕ} {xs : List ℕ}
    (nonzero : ∀ m ∈ xs, ∃ v < 15, m.testBit v = true)
    (counts : ∀ v < 15, count xs v + used once closed v = 2)
    (h : next closed = none) : xs = [] := by
  cases xs with
  | nil => rfl
  | cons m xs =>
    obtain ⟨v,hv,hb⟩ := nonzero m (List.mem_cons_self ..)
    have hc := List.find?_eq_none.mp h v (List.mem_range.mpr hv)
    have eq := counts v hv
    simp [count, used, bit, hb, show closed.testBit v = true by simpa using hc] at eq
    omega

private theorem missing {once closed v : ℕ} {xs : List ℕ}
    (counts : ∀ k < 15, count xs k + used once closed k = 2)
    (h : next closed = some v) : ∃ m ∈ xs, m.testBit v = true := by
  have hv := List.mem_range.mp (List.mem_of_find?_eq_some h)
  have hc : closed.testBit v = false := by simpa using List.find?_some h
  have eq := counts v hv
  apply hit_of_count
  cases hh : once.testBit v <;> simp_all [used,bit]

theorem sound (family : List ℕ) (accept : List ℕ → Bool) (fuel : ℕ)
    (once closed : ℕ) (chosen xs : List ℕ) (len : xs.length ≤ fuel)
    (tags : ∀ m ∈ xs, m ∈ family)
    (small : ∀ m ∈ xs, m < 2^15)
    (nonzero : ∀ m ∈ xs, ∃ v < 15, m.testBit v = true)
    (counts : ∀ v < 15, count xs v + used once closed v = 2)
    (hc : check family accept fuel once closed chosen = true) :
    ∃ ys, accept ys = true ∧ ys.Perm (xs ++ chosen) := by
  induction fuel generalizing once closed chosen xs with
  | zero =>
    have hxs : xs = [] := by cases xs <;> simp_all
    subst xs
    have hn : next closed = none := by
      cases h : next closed with
      | none => rfl
      | some v => simpa using missing counts h
    exact ⟨chosen, by simpa [check,hn] using hc, by simp⟩
  | succ k ih =>
    cases hn : next closed with
    | none =>
      have hxs := exhausted nonzero counts hn
      exact ⟨chosen, by simpa only [check,hn] using hc, by simp [hxs]⟩
    | some v =>
      obtain ⟨m,hm,hv⟩ := missing counts hn
      have hdis := disjoint hm (small m hm) counts
      simp only [check,hn] at hc
      have hb := List.all_eq_true.mp hc m (tags m hm)
      simp only [hv,hdis,decide_true,Bool.and_self,if_true] at hb
      have hlen := List.length_erase_add_one hm
      have sub {a : ℕ} (h : a ∈ xs.erase m) : a ∈ xs := List.mem_of_mem_erase h
      have hcounts (w : ℕ) (hw : w < 15) :
          count (xs.erase m) w + used (once ^^^ m) (closed ||| (once &&& m)) w = 2 := by
        rw [update_used _ _ _ _ hdis]
        have h := counts w hw
        rw [erase_count hm] at h
        omega
      obtain ⟨ys,hy,hp⟩ := ih _ _ _ (xs.erase m) (by omega)
        (fun a h ↦ tags a (sub h)) (fun a h ↦ small a (sub h))
        (fun a h ↦ nonzero a (sub h)) hcounts hb
      exact ⟨ys,hy,hp.trans (List.perm_middle.trans ((List.perm_cons_erase hm).symm.append_right chosen))⟩

end Levine.StarSearch
