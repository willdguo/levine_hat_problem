import Levine.TrianglePriceErrors
import Levine.TriangleHigh
import Levine.TriangleClasses

/-! Identification of the dual certificate's errors with the masses
of the actual selector's old-class and fourth-sign mistakes. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

private theorem mass_filter {n : ℕ} (s : Finset (Word n)) :
    Price.mass (fun x => x∈s) = (s.card:ℝ)/wordCount n := by
  have count (p : Word n → Prop) : Price.mass p = ((univ.filter p).card:ℝ)/wordCount n := by
    simp only [Price.mass,Finset.sum_boole]
  rw [count]
  apply congrArg (fun u : Finset (Word n) => (u.card:ℝ)/wordCount n)
  ext x
  simp

theorem label_mismatch_mass {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (target y : Word n) :
    mismatchMass (labelMass ex g group) (mismatchBits target y) =
      Price.mass (fun x => x∈rightSet ex g group ∧ y (g x) ≠ target (g x)) := by
  have label (j : Fin n) : labelMass ex g group j =
      (∑ x : Word n, if x∈rightSet ex g group ∧ g x=j then (1:ℝ) else 0)/wordCount n := by
    have eq : (univ.filter fun x => x∈rightSet ex g group ∧ g x=j)=labelEvent ex g group j := by
      ext x
      simp [labelEvent]
    simp only [Finset.sum_boole,eq,labelMass]
  have atom (j : Fin n) : (if mismatchBits target y j then labelMass ex g group j else 0) =
      (∑ x : Word n, if j=g x ∧ x∈rightSet ex g group ∧ y (g x)≠target (g x) then (1:ℝ) else 0)/wordCount n := by
    rw [label]
    have bits : mismatchBits target y j = true ↔ y j≠target j := by
      cases h : target j <;> cases h' : y j <;> simp [mismatchBits,h,h']
    by_cases h : y j≠target j
    · rw [if_pos (bits.mpr h)]
      congr 1
      apply Finset.sum_congr rfl
      intro x _
      by_cases eq : g x=j
      · simp [eq,h]
      · simp [eq,Ne.symm eq]
    · rw [if_neg (mt bits.mp h)]
      have no (x : Word n) : ¬ (j=g x ∧ x∈rightSet ex g group ∧ y (g x)≠target (g x)) := by
        rintro ⟨rfl,_,hm⟩
        exact h hm
      simp [no]
  simp only [mismatchMass,atom,← Finset.sum_div,Price.mass]
  rw [Finset.sum_comm]
  congr 1
  apply Finset.sum_congr rfl
  intro x _
  by_cases h : x∈rightSet ex g group ∧ y (g x)≠target (g x) <;> simp [h]

/-- A full frequency is the right lift exactly when both its old
projection and its fourth sign are right. A second lift of the right
projection has xor difference a. The branch's q and η now agree
with the two errors in the local dual certificate. -/
theorem local_error_masses {n : ℕ} {K : Type*} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (target y : Word n)
    (h : Word n → Word 3) (r : Word n → Fin 16) (a : Fin 16)
    (proj : Fin 16 → K) (fourth : Fin 16 → Bool)
    (fiber : ∀ (u v : Fin 16), proj u=proj v ↔ u=v ∨ u.val ^^^ v.val=a.val)
    (separates : ∀ u v, proj u=proj v → (u=v ↔ fourth u=fourth v))
    (mixed : ∀ x, mono (h x) ↔ mono (headWord ex x))
    (old : ∀ x, ¬mono (h x) → (proj (r x)=proj (Local.target (h x)) ↔
      group (g x)=some (forward (headWord ex x))))
    (signs : ∀ x, ¬mono (h x) → group (g x)=some (forward (headWord ex x)) →
      (fourth (r x)=fourth (Local.target (h x)) ↔ y (g x)=target (g x))) :
    Price.bitErrors h r a = mismatchMass (labelMass ex g group) (mismatchBits target y) ∧
    Price.groupErrors h r a = ((wrongSet ex g group).card:ℝ)/wordCount n := by
  have bit (x : Word n) : (Price.wrong (h x) (r x) ∧ Price.difference (h x) (r x)=a.val) ↔
      x∈rightSet ex g group ∧ y (g x)≠target (g x) := by
    simp only [Price.wrong,Price.difference,rightSet,Finset.mem_filter,Finset.mem_univ,true_and]
    constructor
    · rintro ⟨⟨hm,ne⟩,diff⟩
      have p := (fiber _ _).mpr (Or.inr diff)
      have good := (old x hm).mp p
      exact ⟨⟨fun m => hm ((mixed x).mpr m),good⟩,fun hsign =>
        ne ((separates _ _ p).mpr ((signs x hm good).mpr hsign))⟩
    · rintro ⟨⟨hm,good⟩,bad⟩
      have m : ¬mono (h x) := fun hmono => hm ((mixed x).mp hmono)
      have p := (old x m).mpr good
      have ne : r x≠Local.target (h x) := fun eq => bad ((signs x m good).mp (congrArg fourth eq))
      exact ⟨⟨m,ne⟩,((fiber _ _).mp p).resolve_left ne⟩
  have grp (x : Word n) : (Price.wrong (h x) (r x) ∧ Price.difference (h x) (r x)≠a.val) ↔
      x∈wrongSet ex g group := by
    simp only [Price.wrong,Price.difference,wrongSet,Finset.mem_filter,Finset.mem_univ,true_and]
    constructor
    · rintro ⟨⟨hm,ne⟩,bad⟩
      exact ⟨fun m => hm ((mixed x).mpr m), fun good =>
        bad (((fiber _ _).mp ((old x hm).mpr good)).resolve_left ne)⟩
    · rintro ⟨hm,bad⟩
      have m : ¬mono (h x) := fun hmono => hm ((mixed x).mp hmono)
      have ne : proj (r x)≠proj (Local.target (h x)) := fun eq => bad ((old x m).mp eq)
      exact ⟨⟨m,fun eq => ne (congrArg proj eq)⟩,fun d => ne ((fiber _ _).mpr (Or.inr d))⟩
  rw [label_mismatch_mass,← mass_filter (wrongSet ex g group)]
  constructor
  · unfold Price.bitErrors
    congr 1
    funext x
    exact propext (bit x)
  · unfold Price.groupErrors
    congr 1
    funext x
    exact propext (grp x)

end Levine.Triangle
