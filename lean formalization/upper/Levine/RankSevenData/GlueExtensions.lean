import Levine.RankSevenData.MappedProfile
import Levine.RankSevenData.GlueEndpoints

/-! When an exterior edge is marked, either orientation of its physical
endpoints may occur. The same simplex translation and reversal normalize
every old edge. They determine an extended orientation on the added edges. -/

namespace Levine.RankSeven.GlueExtensions

open Anchor CutSpace Quotient QuotientBridge GraphicMinor GradientMask SpaceCensus LowSigned CoreProfile

theorem original {n m : ℕ} (d : Levine.Catalogue.Diagram n) (L : Layout) (loc : Fin 15 → Point)
    (e : Fin L.count ↪ Fin n) (o : Fin 15 → Bool) (match_ : Cores.Matches L loc d.first d.second e o)
    (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15) (at_ : ∀ i, loc (r i) = numbered (p i)) :
    MappedProfile.Placed d L e p r (o ∘ r) := by
  intro i
  simpa only [at_, Function.comp_apply] using match_ (r i)

theorem extend {n m h : ℕ} (d : Levine.Catalogue.Diagram n)
    (L : Layout) (e : Fin L.count → Fin n) (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15)
    (o : Fin m → Bool) (placed : MappedProfile.Placed d L e p r o)
    (ref : WordCode m) (shift : Fin 16) (rev : Bool) (switch : Switch p (word o) ref shift rev)
    (X : Layout) (f : Fin X.count → Fin n) (v : Fin h ↪ Fin 15) (w : Fin h → Fin 15)
    (back : Fin h → Option (Fin m))
    (old : ∀ i j, back i = some j → v i = p j ∧
      f (X.hat X.first (w i)) = e (L.hat L.first (r j)) ∧
      f (X.hat X.second (w i)) = e (L.hat L.second (r j)))
    (added : ∀ i, back i = none →
      GlueThreeEdges.Ends (d.first (numbered (v i))) (d.second (numbered (v i)))
        (f (X.hat X.first (w i))) (f (X.hat X.second (w i)))) :
    ∃ (obs : Fin h → Bool) (target : WordCode h), MappedProfile.Placed d X f v w obs ∧
      Switch v (word obs) target shift rev ∧ ∀ i j, back i = some j →
        target.val.testBit i.val = ref.val.testBit j.val := by
  classical
  let arrive (i : Fin h) (b : Bool) :=
    let a := f (X.hat X.first (w i))
    let c := f (X.hat X.second (w i))
    (d.first (numbered (v i)),d.second (numbered (v i))) = if b then (c,a) else (a,c)
  have obsExist (i : Fin h) : ∃ b : Bool, arrive i b ∧ ∀ j, back i = some j → b = o j := by
    cases h : back i with
    | none =>
      rcases added i h with eq|eq
      · exact ⟨false,eq,by simp [h]⟩
      · exact ⟨true,eq,by simp [h]⟩
    | some j =>
      obtain ⟨pos, first, second⟩ := old i j h
      exact ⟨o j, by simpa only [arrive, pos, first, second] using placed j, by simp [h]⟩
  let obs (i : Fin h) := (obsExist i).choose
  let corrected (i : Fin h) := obs i ^^ (simplexMask shift.val).testBit (v i).val ^^ rev
  refine ⟨obs, word corrected, fun i => (obsExist i).choose_spec.1, ?_, ?_⟩
  · intro i
    rw [bit_word, bit_word]
    exact (by decide : ∀ a b c : Bool, a = ((a ^^ b ^^ c) ^^ b ^^ c)) _ _ _
  · intro i j hi
    rw [bit_word]
    have eq := switch j
    rw [bit_word] at eq
    have oi : obs i = o j := (obsExist i).choose_spec.2 j hi
    change (obs i ^^ _ ^^ rev) = _
    rw [oi, (old i j hi).1, eq]
    exact (by decide : ∀ a b c : Bool, ((a ^^ b ^^ c) ^^ b ^^ c) = a) _ _ _

end Levine.RankSeven.GlueExtensions
