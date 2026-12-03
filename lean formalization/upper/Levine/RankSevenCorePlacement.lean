import Levine.RankSevenCores
import Levine.RankSevenCoreStars

/-! A canonical vertex-star list gives unordered endpoints. The two
ordered endpoints of every physical edge then determine a Boolean
orientation of the tabulated graph. -/

namespace Levine.RankSeven.Cores

open Anchor CutSpace QuotientBridge SpaceCensus

def directed {E : Finset Point} {r : ℕ} (sw : E→Bool) (A B : E→Fin r) (v : E) :=
  if sw v then B v else A v

theorem placement_of_marks {n : ℕ} {E : Finset Point} (i j : Point→Fin n)
    (hats : List (Fin n)) (nd : hats.Nodup) (tag : Fin n→ℕ) (key : E→Fin 15)
    (A B : E→Fin hats.length) (different : ∀ v,A v≠B v)
    (marks : ∀ v : E,(tag (hats.get (A v))).testBit (key v).val=true ∧
      (tag (hats.get (B v))).testBit (key v).val=true)
    (law : ∀ k (v : E),(tag k).testBit (key v).val=
      (decide (k=i v.val) != decide (k=j v.val))) :
    ∃ sw : E→Bool, Nonempty (Placement E i j (directed sw A B) (directed sw B A)) := by
  let names : Fin hats.length ↪ Fin n := ⟨hats.get,fun _ _ eq=>nd.get_inj_iff.mp eq⟩
  have incident (v : E) (q : Fin hats.length) (hv : (tag (hats.get q)).testBit (key v).val=true) :
      names q=i v.val ∨ names q=j v.val := by
    rw [law] at hv
    by_contra! neg
    change hats.get q≠i v.val ∧ hats.get q≠j v.val at neg
    simp only [decide_eq_false neg.1,decide_eq_false neg.2] at hv
    contradiction
  have ends (v : E) :
      (names (A v)=i v.val ∧ names (B v)=j v.val) ∨ (names (B v)=i v.val ∧ names (A v)=j v.val) := by
    have ne := names.injective.ne (different v)
    rcases incident v (A v) (marks v).1 with ha|ha <;>
      rcases incident v (B v) (marks v).2 with hb|hb
    · exact (ne (ha.trans hb.symm)).elim
    · exact Or.inl ⟨ha,hb⟩
    · exact Or.inr ⟨hb,ha⟩
    · exact (ne (ha.trans hb.symm)).elim
  let sw (v : E) := decide (names (A v)≠i v.val)
  refine ⟨sw,⟨⟨names,fun v=>?_,fun v=>?_⟩⟩⟩
  · rcases ends v with h|h
    · simp [directed,sw,h.1]
    · have ne : names (A v)≠i v.val := (names.injective.ne (different v)).trans_eq h.1
      simp [directed,sw,ne,h.1]
  · rcases ends v with h|h
    · simp [directed,sw,h.1,h.2]
    · have ne : names (A v)≠i v.val := (names.injective.ne (different v)).trans_eq h.1
      simp only [directed,sw,decide_eq_true ne,if_true]
      exact h.2.symm

end Levine.RankSeven.Cores
