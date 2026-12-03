import Levine.RankSevenData.WeightedCoreScore
import Levine.RankSevenData.GlueParity

/-! The color at one endpoint is enough to determine the signed contribution
of an active edge. Its other endpoint has the opposite color. A three-edge
path permits the same observation on its middle edge by reading one extra
cut coordinate. -/

namespace Levine.RankSeven.AnchorScore

open Anchor CutSpace FiniteGame QuotientBridge Quotient RankEight.Fourier SpaceCensus GraphicMinor
open WeightedCuts GradientMask Finset
open scoped BigOperators Classical

theorem signed {n : ℕ} (d : Levine.Catalogue.Diagram n) (w : Point → ℕ)
    (x : Word n) (a b t : Four) (flip_ : Bool) (cut selected sign : ℕ)
    (activeWord : cutBits cut=active d.first d.second x)
    (hat : Point → Fin n) (second : Point → Bool)
    (endpoint : ∀ v,cutBits selected v=true →
      hat v = if second v then d.second v else d.first v)
    (reads : ∀ v,cutBits cut v=true → cutBits selected v=true →
      (x (hat v) ^^ second v) = (cutBits sign v ^^ member t v ^^ flip_)) :
    hitsAt w d.first d.second x a-hitsAt w d.first d.second x b ≤
      WeightedCore.term w cut selected sign (Ambient.fourCode (a+b)) (Ambient.fourCode (CoreScore.switched b t (a+b) flip_)) := by
  apply WeightedCore.bound d w x a b t flip_ cut selected sign activeWord
  intro v onCut onMark
  have color:=reads v onCut onMark
  rw [endpoint v onMark] at color
  have diff : (x (d.first v) != x (d.second v))=true := by
    simpa only [activeWord,active] using onCut
  cases hr:second v <;> simp only [hr,Bool.false_eq_true,if_false,if_true] at color
  · simpa only [Bool.xor_false] using color
  · have sw : x (d.first v) = (x (d.second v) ^^ true) :=
      (by decide : ∀ f s : Bool,(f != s)=true → f=(s ^^ true)) _ _ diff
    exact sw.trans color

/-- Crossing a known edge determines the endpoint color from the color at
the other end. This also applies to an inactive edge. -/
theorem next_color (a b : Bool) : (a ^^ (a != b))=b := by cases a <;> cases b <;> decide

def incidenceBit {α : Type*} [DecidableEq α] (a b : α) : Anchor.Bit := if a=b then 1 else 0

theorem middle_ends {α : Type*} [DecidableEq α] (a b r s : α) (distinct : r≠s)
    (even : ∀ x,x=r ∨ x=s → incidenceBit x a+incidenceBit x b+incidenceBit x r+incidenceBit x s=0) :
    (r=a ∧ s=b) ∨ (r=b ∧ s=a) := by
  have rr : r=a ∨ r=b := by
    by_contra! no
    have test:=even r (Or.inl rfl)
    simp [incidenceBit,no.1,no.2,distinct] at test
  have ss : s=a ∨ s=b := by
    by_contra! no
    have test:=even s (Or.inr rfl)
    simp [incidenceBit,no.1,no.2,distinct.symm] at test
  rcases rr with h|h <;> rcases ss with q|q
  · exact (distinct (h.trans q.symm)).elim
  · exact Or.inl ⟨h,q⟩
  · exact Or.inr ⟨h,q⟩
  · exact (distinct (h.trans q.symm)).elim

theorem three_even {n t : ℕ} (left right : Fin t → Fin n) (old : Finset (Fin n))
    (i j k : Fin t) (cycle : coordinate i+coordinate j+coordinate k ∈ GlueParity.projected left right old)
    (v : Fin n) (outside : v∉old) :
    GlueParity.star left right v i+GlueParity.star left right v j+GlueParity.star left right v k=0 := by
  have test:=cycle v outside
  simpa only [map_add,pairing_coordinate] using test

end Levine.RankSeven.AnchorScore
