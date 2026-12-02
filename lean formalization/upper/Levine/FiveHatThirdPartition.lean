import Levine.FiveHatThirdSeeds
import Levine.FiveHatMergedRouting

/-! Split one repeated frequency using the two common physical events.
Every other old frequency remains a whole bin. A local chart can
interchange the names of the two common cells. -/

namespace Levine.FiveHats.Third.Mixed

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint
open DistinctBins (Key physicalKey chartKey)
open Distinct (Label)
open scoped BigOperators Classical

abbrev Bin := Key ⊕ Unit

private theorem different : ∀ (k : Kind) (b : Bool), member k (!b) ≠ member k b := by decide +kernel

private theorem fiber : ∀ (k : Kind) (sw : Bool) (i j : Head),
    (refs k i=refs k j ∨ (refs k i).val ^^^ (refs k j).val=(normal k).val) ↔
      i=j ∨ (i=member k (true.xor sw) ∧ j=member k (false.xor sw)) ∨
      (i=member k (false.xor sw) ∧ j=member k (true.xor sw)) := by decide +kernel

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {k j : Kind}

theorem Seed.same_key (A : Seed hn g T y k) (sw : Bool) (i j : Head) :
    A.key i=A.key j ↔ i=j ∨ (i=member k (true.xor sw) ∧ j=member k (false.xor sw)) ∨
      (i=member k (false.xor sw) ∧ j=member k (true.xor sw)) := by
  rw [Seed.key,Seed.key,DistinctBins.key_eq,Triangle.old_coordinate_fiber,A.old,fiber k sw]

theorem Seed.pair_key (A : Seed hn g T y k) (b c : Bool) : A.key (member k b)=A.key (member k c) := by
  cases b <;> cases c
  · rfl
  · exact (A.same_key false _ _).mpr (Or.inr (Or.inr ⟨rfl,rfl⟩))
  · exact (A.same_key false _ _).mpr (Or.inr (Or.inl ⟨rfl,rfl⟩))
  · rfl

noncomputable def prefer (A : Seed hn g T y k) (l : Fin n) : Bool :=
  decide (A.mass l (member k false) ≤ A.mass l (member k true))

theorem prefer_larger (A : Seed hn g T y k) (l : Fin n) :
    A.mass l (member k (!(prefer A l))) ≤ A.mass l (member k (prefer A l)) := by
  by_cases h : A.mass l (member k false) ≤ A.mass l (member k true)
  · simpa [prefer,h] using h
  · simpa [prefer,h] using (le_of_not_ge h)

def Heavy (B : Seed hn g T z j) (side : Fin n→Bool) : Prop :=
  ∀ l, B.mass l (member j (!(side l))) ≤ B.mass l (member j (side l))

theorem transferred_heavy {A : Seed hn g T y k} {B : Seed hn g T z j} (eq : Agreement A B) :
    Heavy B (fun l=>(prefer A l).xor eq.swap) := by
  intro l
  have flip : (!(prefer A l)).xor eq.swap = !((prefer A l).xor eq.swap) := by cases prefer A l <;> cases eq.swap <;> rfl
  rw [←flip,←eq.mass l (!(prefer A l)),←eq.mass l (prefer A l)]
  exact prefer_larger A l

def assign (q w : Key) (side : Bool) : Bin :=
  if w=q ∧ side=false then .inr () else .inl w

noncomputable def partition (A : Seed hn g T y k) (l : Fin n) : Bin :=
  assign (A.key (member k true)) (physicalKey T l) (prefer A l)

noncomputable def name (B : Seed hn g T z j) (sw : Bool) (i : Head) : Bin :=
  if i=member j (false.xor sw) then .inr () else .inl (B.key i)

theorem name_injective (B : Seed hn g T z j) (sw : Bool) : Function.Injective (name B sw) := by
  intro a b h
  let v := member j (false.xor sw)
  change (if a=v then (.inr () : Bin) else .inl (B.key a)) =
    (if b=v then .inr () else .inl (B.key b)) at h
  by_cases ha : a=v <;> by_cases hb : b=v
  · exact ha.trans hb.symm
  · rw [if_pos ha,if_neg hb] at h
    cases h
  · rw [if_neg ha,if_pos hb] at h
    cases h
  · rw [if_neg ha,if_neg hb] at h
    rcases (B.same_key sw a b).mp (Sum.inl.inj h) with e|⟨_,e⟩|⟨e,_⟩
    · exact e
    · exact (hb e).elim
    · exact (ha e).elim

private theorem assignment (B : Seed hn g T z j) (sw : Bool) (w : Key) (side : Bool) (i : Head) :
    assign (B.key (member j (true.xor sw))) w side = name B sw i ↔
      w=B.key i ∧ i≠member j (!(side.xor sw)) := by
  let u := member j (true.xor sw)
  let v := member j (false.xor sw)
  have diff : u≠v := by cases sw <;> exact different j _
  have kv : B.key u=B.key v := B.pair_key _ _
  have low : member j (!(side.xor sw))=if side then v else u := by cases side <;> cases sw <;> rfl
  change assign (B.key u) w side = (if i=v then .inr () else .inl (B.key i)) ↔ _
  rw [low]
  by_cases hi : i=v
  · subst i
    cases side <;> simp [assign,kv,Ne.symm diff]
  · by_cases hu : i=u
    · subst i
      cases side <;> by_cases same : w=B.key u <;> simp [assign,hi,same]
    · have separate : B.key u≠B.key i := by
        intro h
        rcases (B.same_key sw u i).mp h with h|⟨_,h⟩|⟨_,h⟩
        · exact hu h.symm
        · exact hi h
        · exact hu h
      by_cases h : w=B.key u
      · subst w
        cases side <;> simp [assign,hi,hu,separate]
      · cases side <;> simp [assign,hi,hu,h]

theorem relabel {A : Seed hn g T y k} {B : Seed hn g T z j} (eq : Agreement A B) :
    ∃ f : Bin ≃ Head ⊕ Fin 4, ∀ (l : Fin n) (i : Head), f (partition A l)=.inl i ↔
      physicalKey T l=B.key i ∧ i≠member j (!((prefer A l).xor eq.swap)) := by
  let e : Head ↪ Bin := ⟨name B eq.swap,name_injective B eq.swap⟩
  have hc : outsideCount e=4 := by rw [DistinctBins.outside_count];decide
  let f := (DistinctBins.completeOfCount e 4 hc).symm
  have named (i : Head) : f (name B eq.swap i)=.inl i :=
    (DistinctBins.completeOfCount e 4 hc).symm_apply_eq.mpr (DistinctBins.completeOfCount_left e 4 hc i).symm
  refine ⟨f,fun l i=>?_⟩
  rw [←named,f.injective.eq_iff]
  unfold partition
  rw [eq.key,B.pair_key true (true.xor eq.swap)]
  exact assignment B eq.swap (physicalKey T l) (prefer A l) i

end Levine.FiveHats.Third.Mixed
