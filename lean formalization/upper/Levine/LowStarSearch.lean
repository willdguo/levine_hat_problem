import Levine.StarPhysical

/-! At a slot with an endpoint still to place, take the least remaining
star of the actual graph that contains that slot. If the same slot is
visited again, its second star is at least its first. Equal stars can
belong to distinct hats and are allowed by the search. -/

namespace Levine.LowStarSearch

open StarSearch
open private erase_count hit_of_count update_used disjoint exhausted from Levine.GraphRankOneSearch

def pivot (closed : ℕ) : ℕ := ((closed+1) &&& (32767 ^^^ closed)).log2

def visit (family : ℕ → List ℕ) (accept : List ℕ → Bool) :
    ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool
  | 0, _, _, _, _, chosen => accept chosen
  | n+1, once, closed, last, lower, chosen =>
    if closed=32767 then accept chosen else
      let v := pivot closed
      decide (v<15) && !closed.testBit v && decide ((closed &&& (2^v-1))=2^v-1) && (family v).all fun m =>
        if (m &&& closed)==0 && (v != last || decide (lower≤m)) then
          visit family accept n (once ^^^ m) (closed ||| (once &&& m)) v m (m::chosen)
        else true

private theorem least_hit {xs : List ℕ} {v : ℕ} (h : 0<count xs v) :
    ∃ m∈xs, m.testBit v=true ∧ ∀ a∈xs, a.testBit v=true → m≤a := by
  classical
  have ex := hit_of_count h
  exact ⟨Nat.find ex,(Nat.find_spec ex).1,(Nat.find_spec ex).2,
    fun a ha hb => Nat.find_min' ex ⟨ha,hb⟩⟩

theorem sound (family : ℕ → List ℕ) (accept : List ℕ → Bool) (fuel once closed last lower : ℕ)
    (chosen xs : List ℕ) (len : xs.length≤fuel)
    (tags : ∀ m∈xs, ∀ v<15, m.testBit v=true → m &&& (2^v-1)=0 → m∈family v)
    (small : ∀ m∈xs, m<2^15) (nonzero : ∀ m∈xs, ∃ v<15, m.testBit v=true)
    (counts : ∀ v<15, count xs v+used once closed v=2)
    (floor : ∀ m∈xs,m.testBit last=true → lower≤m)
    (tested : visit family accept fuel once closed last lower chosen=true) :
    ∃ ys, accept ys=true ∧ ys.Perm (xs++chosen) := by
  induction fuel generalizing once closed last lower chosen xs with
  | zero =>
    have empty : xs=[] := List.length_eq_zero_iff.mp (Nat.le_zero.mp len)
    exact ⟨chosen,tested,by simp [empty]⟩
  | succ n ih =>
    by_cases full : closed=32767
    · have e : next closed=none := full ▸ (by decide : next 32767=none)
      exact ⟨chosen,by simpa only [visit,full,if_true] using tested,
        by simp [exhausted nonzero counts e]⟩
    · let v := pivot closed
      simp only [visit,if_neg full,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at tested
      have range : v<15 := tested.1.1.1
      have openSlot : closed.testBit v=false := tested.1.1.2
      have prefixBits : closed &&& (2^v-1)=2^v-1 := tested.1.2
      have pos : 0<count xs v := by
        have h := counts v range
        cases hbit : once.testBit v <;> simp_all [used,bit]
      obtain ⟨m,hm,hit,minimal⟩ := least_hit pos
      have fits := disjoint hm (small m hm) counts
      have early : m &&& (2^v-1)=0 := by
        calc
          m &&& (2^v-1) = m &&& (closed &&& (2^v-1)) := congrArg (fun z => m &&& z) prefixBits.symm
          _ = (m &&& closed) &&& (2^v-1) := (Nat.and_assoc ..).symm
          _ = 0 := by simp [fits]
      have ord : (v != last || decide (lower≤m))=true := by
        by_cases same : v=last
        · simp [same,floor m hm (same ▸ hit)]
        · simp [bne_iff_ne,same]
      have checked := List.all_eq_true.mp tested.2 m (tags m hm v range hit early)
      have branch : ((m &&& closed)==0)=true ∧ (v != last || decide (lower≤m))=true :=
        ⟨by simp [fits],ord⟩
      rw [if_pos branch] at checked
      have sub {a : ℕ} (h : a∈xs.erase m) : a∈xs := List.mem_of_mem_erase h
      have cnt (w : ℕ) (hw : w<15) :
          count (xs.erase m) w+used (once ^^^ m) (closed ||| (once &&& m)) w=2 := by
        rw [update_used _ _ _ _ fits]
        have h := counts w hw
        rw [erase_count hm] at h
        omega
      have length := List.length_erase_add_one hm
      obtain ⟨ys,hy,perm⟩ := ih _ _ _ _ _ (xs.erase m) (by omega)
        (fun a h => tags a (sub h)) (fun a h => small a (sub h))
        (fun a h => nonzero a (sub h)) cnt (fun a h => minimal a (sub h)) checked
      exact ⟨ys,hy,perm.trans (List.perm_middle.trans ((List.perm_cons_erase hm).symm.append_right chosen))⟩

theorem complete (family : ℕ → List ℕ) (accept : List ℕ → Bool)
    (tested : visit family accept 30 0 0 15 0 []=true) (xs : List ℕ) (len : xs.length≤30)
    (tags : ∀ m∈xs, ∀ v<15, m.testBit v=true → m &&& (2^v-1)=0 → m∈family v)
    (small : ∀ m∈xs, m<2^15) (nonzero : ∀ m∈xs, ∃ v<15, m.testBit v=true)
    (counts : ∀ v<15, count xs v=2) : ∃ ys, accept ys=true ∧ ys.Perm xs := by
  simpa using sound family accept 30 0 0 15 0 [] xs len tags small nonzero
    (fun v hv => by simpa [used,bit] using counts v hv) (by simp) tested

end Levine.LowStarSearch
