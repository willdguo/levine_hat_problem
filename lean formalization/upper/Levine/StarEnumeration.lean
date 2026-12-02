import Levine.GraphRankOneSearch

namespace Levine.StarSearch

/-- Emit the complete star lists reached by the double-cover search.
At an open slot, add any allowed star that contains this slot and has
no incidence with a slot whose two endpoints have already appeared. -/
def enumerate (family : List ℕ) : ℕ → ℕ → ℕ → List ℕ → List (List ℕ)
  | 0, _, closed, chosen => if (next closed).isNone then [chosen] else []
  | n+1, once, closed, chosen =>
    match next closed with
    | none => [chosen]
    | some v => family.flatMap fun m =>
      if m.testBit v && decide (m &&& closed=0) then
        enumerate family n (once ^^^ m) (closed ||| (once &&& m)) (m::chosen)
      else []

theorem visits (family : List ℕ) (accept : List ℕ → Bool) (fuel once closed : ℕ) (chosen : List ℕ)
    (all : ∀ xs ∈ enumerate family fuel once closed chosen, accept xs=true) :
    check family accept fuel once closed chosen=true := by
  induction fuel generalizing once closed chosen with
  | zero =>
    cases h : (next closed).isNone
    · simp [check,h]
    · simpa [check,h] using all chosen (by simp [enumerate,h])
  | succ n ih =>
    cases h : next closed with
    | none => simpa [check,h] using all chosen (by simp [enumerate,h])
    | some v =>
      simp only [check,h,List.all_eq_true]
      intro m hm
      cases pass : m.testBit v && decide (m &&& closed=0)
      · simp
      · simp only [if_true]
        apply ih
        intro xs hxs
        apply all
        simp only [enumerate,h,List.mem_flatMap]
        exact ⟨m,hm,by simpa only [pass,if_true] using hxs⟩

theorem complete (family : List ℕ) (xs : List ℕ) (len : xs.length≤30)
    (tags : ∀ m ∈ xs, m∈family) (small : ∀ m ∈ xs, m < 2^15)
    (nonzero : ∀ m ∈ xs, ∃ v < 15, m.testBit v=true) (counts : ∀ v < 15, count xs v=2) :
    ∃ ys ∈ enumerate family 30 0 0 [], ys.Perm xs := by
  let result := enumerate family 30 0 0 []
  let accepts (ys : List ℕ) := decide (ys∈result)
  have h := visits family accepts 30 0 0 [] (fun ys h => decide_eq_true h)
  obtain ⟨ys,hy,hp⟩ := sound family accepts 30 0 0 [] xs len tags small nonzero
    (fun v hv => by simpa [used,bit] using counts v hv) h
  exact ⟨ys,of_decide_eq_true hy,by simpa using hp⟩

end Levine.StarSearch
