import Levine.FourSeedMachine

namespace Levine.FourSeed

set_option maxRecDepth 65536 in
set_option maxHeartbeats 64000000 in
private theorem exhibits : (witnesses.map summary=outcomes) ∧
    witnesses.all (fun k => k<40320 && valid k)=true := by decide +kernel

theorem outcome_achievable {s : Nat} (hs : s∈outcomes) :
    ∃ k, k<40320 ∧ valid k=true ∧ summary k=s := by
  rw [←exhibits.1] at hs
  obtain ⟨k,mem,eq⟩ := List.mem_map.mp hs
  have h := Bool.and_eq_true_iff.mp (List.all_eq_true.mp exhibits.2 k mem)
  exact ⟨k,of_decide_eq_true h.1,h.2,eq⟩

set_option maxRecDepth 65536 in
private theorem nontrivial_table : outcomes.all (fun s =>
    cycles s==1 || !(circuits (cycles s)).isEmpty)=true := by decide +kernel

private theorem mem_loop (k : Nat) (xs ys : List Nat) :
    k∈List.eraseDupsBy.loop (· == ·) xs ys ↔ k∈xs ∨ k∈ys := by
  induction xs generalizing ys with
  | nil => simp [List.eraseDupsBy.loop]
  | cons a xs ih =>
    rw [List.eraseDupsBy.loop]
    split
    next h =>
      have ha : a∈ys := by
        obtain ⟨b,hb,e⟩ := List.any_eq_true.mp h
        exact (beq_iff_eq.mp e).symm ▸ hb
      rw [ih,List.mem_cons]
      constructor
      · rintro (h|h)
        · exact Or.inl (Or.inr h)
        · exact Or.inr h
      · rintro ((rfl|h)|h)
        · exact Or.inr ha
        · exact Or.inl h
        · exact Or.inr h
    next =>
      rw [ih,List.mem_cons,List.mem_cons]
      grind only

theorem candidate_iff {k J : Nat} : k∈candidates J ↔ ∃ s∈outcomes,compatible J s=true ∧ cycles s=k := by
  change k∈List.eraseDupsBy.loop (· == ·) _ [] ↔ _
  rw [mem_loop]
  simp only [List.not_mem_nil,or_false,List.mem_map,List.mem_filter]
  constructor
  · rintro ⟨s,⟨hs,hj⟩,eq⟩
    exact ⟨s,hs,hj,eq⟩
  · rintro ⟨s,hs,hj,eq⟩
    exact ⟨s,⟨hs,hj⟩,eq⟩

theorem nontrivial_candidates {J K : Nat} (member : K∈candidates J) (nonzero : K≠1) :
    (circuits K).isEmpty=false := by
  obtain ⟨s,hs,_,rfl⟩ := candidate_iff.mp member
  have h := List.all_eq_true.mp nontrivial_table s hs
  simpa [nonzero] using h

end Levine.FourSeed
