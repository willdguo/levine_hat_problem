import Levine.TriangleAgreement
import Levine.TriangleClasses
import Levine.TriangleSelection
import Levine.TriangleResidual

/-! Merging the chosen labels into one representative per old class. -/

namespace Levine.Triangle

open FiniteGame Anchor Finset
open scoped BigOperators Classical

structure Representatives {n : ℕ} (group : Fin n → Option (Fin 3)) (S : Finset (Fin n)) where
  heads : Fin 3 ↪ Fin n
  group_at : ∀ i, group (heads i)=some i
  selected : ∀ i, heads i∈S
  assigned : ∀ j∈S, ∃ i, group j=some i

noncomputable def chooseRepresentatives {n : ℕ} (group : Fin n → Option (Fin 3)) (S : Finset (Fin n))
    (assigned : ∀ j∈S, ∃ i, group j=some i) (hit : ∀ i : Fin 3, ∃ j∈S, group j=some i) :
    Representatives group S where
  heads := ⟨fun i => (hit i).choose, fun i k h => Option.some.inj
    (((hit i).choose_spec.2).symm.trans ((congrArg group h).trans (hit k).choose_spec.2))⟩
  group_at i := (hit i).choose_spec.2
  selected i := (hit i).choose_spec.1
  assigned := assigned

variable {n : ℕ} {group : Fin n → Option (Fin 3)} {S : Finset (Fin n)}

noncomputable def Representatives.merge (P : Representatives group S) (j : Fin n) :=
  if j∈S then match group j with | none => j | some i => P.heads i else j

@[simp] theorem Representatives.merge_head (P : Representatives group S) (i : Fin 3) :
    P.merge (P.heads i)= P.heads i := by simp [merge,P.selected,P.group_at]

theorem Representatives.selected_merge (P : Representatives group S) {j : Fin n} (h : j∈S) :
    ∃ i, group j=some i ∧ P.merge j=P.heads i := by
  obtain ⟨i,hi⟩ := P.assigned j h
  exact ⟨i,hi,by simp [merge,h,hi]⟩

theorem Representatives.idem (P : Representatives group S) (j : Fin n) :
    P.merge (P.merge j)=P.merge j := by
  by_cases h : j∈S
  · obtain ⟨i,_,hi⟩ := P.selected_merge h
    rw [hi,P.merge_head]
  · simp [merge,h]

theorem Representatives.preserve (P : Representatives group S) (j : Fin n) :
    group (P.merge j)=group j := by
  by_cases h : j∈S
  · obtain ⟨i,hi,hj⟩ := P.selected_merge h
    rw [hj,hi,P.group_at]
  · simp [merge,h]

theorem Representatives.merged_right (P : Representatives group S) (ex : Fin 3 ↪ Fin n) (g : Strategy n) :
    rightSet ex (P.merge ∘ g) group=rightSet ex g group := by
  ext x; simp [rightSet, P.preserve]

theorem Representatives.merged_wrong (P : Representatives group S) (ex : Fin 3 ↪ Fin n) (g : Strategy n) :
    wrongSet ex (P.merge ∘ g) group=wrongSet ex g group := by
  ext x; simp [wrongSet, P.preserve]

/-- Each unselected label keeps exactly its old correct-word mass;
all selected labels are absorbed into the corresponding head. -/
theorem Representatives.merged_residual (P : Representatives group S) (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (j : Fin n) : residualWeight ex P.heads (P.merge ∘ g) group j =
      if j∈S then 0 else labelMass ex g group j := by
  by_cases hr : j∈Set.range P.heads
  · obtain ⟨i,rfl⟩ := hr
    simp [residualWeight,P.selected]
  · by_cases hs : j∈S
    · have no (x : Word n) : P.merge (g x) ≠ j := by
        by_cases hh : g x∈S
        · obtain ⟨i,_,he⟩ := P.selected_merge hh
          exact fun h => hr ⟨i,he.symm.trans h⟩
        · simpa [Representatives.merge,hh] using (show g x≠j from fun h => hh (h ▸ hs))
      have emp : labelEvent ex (P.merge ∘ g) group j=∅ := by
        ext x; simp [labelEvent,no]
      simp [residualWeight,hr,hs,labelMass,emp]
    · have eq (x : Word n) : P.merge (g x)=j ↔ g x=j := by
        by_cases hh : g x∈S
        · obtain ⟨i,_,he⟩ := P.selected_merge hh
          have hne : g x≠j := fun h => hs (h ▸ hh)
          exact ⟨fun h => False.elim (hr ⟨i,he.symm.trans h⟩), fun h => False.elim (hne h)⟩
        · simp [Representatives.merge,hh]
      have ev : labelEvent ex (P.merge ∘ g) group j=labelEvent ex g group j := by
        ext x; simp [labelEvent,P.merged_right,eq]
      simp [residualWeight,hr,hs,labelMass,ev]

/-- Exactly three choices survive among all selected coordinates. -/
theorem Representatives.fixed_count (P : Representatives group S) :
    Fintype.card {j : Fin n // P.merge j=j}=Sᶜ.card+3 := by
  let I : Finset (Fin n) := univ.map P.heads
  have hf : (univ.filter fun j : Fin n => P.merge j=j)=Sᶜ∪I := by
    ext j
    by_cases h : j∈S
    · obtain ⟨i,_,eq⟩ := P.selected_merge h
      constructor
      · intro H
        have hj := (Finset.mem_filter.mp H).2
        exact Finset.mem_union_right _ (Finset.mem_map.mpr ⟨i,mem_univ _,eq.symm.trans hj⟩)
      · intro H
        rcases Finset.mem_union.mp H with contra | hI
        · exact False.elim ((Finset.mem_compl.mp contra) h)
        · obtain ⟨k,_,hk⟩ := Finset.mem_map.mp hI
          rw [← hk]
          simp
    · simp [Representatives.merge,h]
  have dis : Disjoint Sᶜ I := by
    refine Finset.disjoint_left.mpr fun j hj hi => ?_
    obtain ⟨i,_,rfl⟩ := Finset.mem_map.mp hi
    exact (Finset.mem_compl.mp hj) (P.selected i)
  rw [Fintype.card_subtype, hf, Finset.card_union_of_disjoint dis]
  simp [I]

theorem Representatives.agreement_probability (P : Representatives group S) :
    (Fintype.card (agreementGroup P.merge):ℝ)/(wordCount n:ℝ) = 8/(2:ℝ)^S.card := by
  rw [agreement_card _ P.idem,P.fixed_count]
  have total : Sᶜ.card+S.card=n := by simp
  have laws : wordCount n = 2^(Sᶜ.card+S.card) := by simp [wordCount,Word,total]
  rw [laws]
  push_cast
  rw [pow_add,pow_add]
  field_simp
  norm_num

theorem Representatives.anchor_agrees (P : Representatives group S) (T : Three →ₗ[Bit] Observations n)
    (classes : ∀ (t : Three) (i : Fin 3) (j k : Fin n), group j=some i → group k=some i → T t j=T t k)
    (t : Three) : T t∈agreementGroup P.merge := by
  intro j
  by_cases h : j∈S
  · obtain ⟨i,hi,eq⟩ := P.selected_merge h
    rw [eq]
    exact classes t i j (P.heads i) hi (P.group_at i)
  · simp [Representatives.merge,h]

end Levine.Triangle
