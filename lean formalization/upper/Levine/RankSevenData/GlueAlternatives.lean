import Levine.RankSevenData.GlueSearch

/-! The leading price can discard most exterior placements with an upper
table. Each remaining placement is tested with additional prices on its
exact annihilator. Different placements may use different weight vectors. -/

namespace Levine.RankSeven.GlueAlternatives

open Anchor CutSpace Quotient QuotientBridge GraphicMinor RankEight.Fourier SpaceCensus
open LowSigned CoreProfile SpaceCensus.Packed

structure Card where
  spectrum : List ℕ
  offset : ℕ
  amount : ℕ

def passes (c : Card) (xs : List Code) :=
  decide (5*(xs.map (fun u=>(value c.spectrum u:ℤ)-c.offset)).sum ≤ 16*(c.amount:ℤ)*2048)

def accepted {t c : ℕ} (ex : Fin t → ℕ) (old : Fin c → ℕ) (cards : List Card)
    (L : List ℕ) (boundary : GlueBoxes.Boundary) :=
  let words := L.map (fun u=>GlueEncoding.key ex old u (boundary u))
  cards.any (fun option=>passes option words)

def covers (t : ℕ) (oneCase : List ℕ → ℕ → Bool) :=
  (GlueCatalogue.roster t).all fun L => decide (16 < L.length) || (List.range (2^t)).all
    (fun single=> !(L.all (GlueRoster.even t single)) || oneCase L single)

theorem covered {t : ℕ} {oneCase : List ℕ → ℕ → Bool} (all : covers t oneCase = true)
    (L : List ℕ) (inside : L ∈ GlueCatalogue.roster t) (few : L.length ≤ 16)
    (s : ℕ) (small : s < 2^t) (even : L.all (GlueRoster.even t s) = true) : oneCase L s = true := by
  have row := List.all_eq_true.mp all L inside
  simp only [show ¬16<L.length from Nat.not_lt.mpr few,decide_false,Bool.false_or] at row
  have here := List.all_eq_true.mp row s (List.mem_range.mpr small)
  simpa only [even,Bool.not_true,Bool.false_or] using here

theorem pays {t c m : ℕ} (k : Fin 37) (L : Layout) (loc : Fin 15 → Point)
    (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15) (ref : WordCode m)
    (stencil : GluePhysical.Stencil k t c L loc)
    (ex : Fin t → ℕ) (E : ∀ j, encode (GlueChart.slot k (stencil.outside j)) = ex j)
    (old : Fin c → ℕ) (A : ∀ j, encode (vector (stencil.paths j).frequency) = old j)
    (first : Card) (rest : List Card) (B : GlueBoxes.Table)
    (start : LocalPrice.ByFrequency k L loc p r ref first.spectrum first.offset first.amount)
    (others : ∀ option∈rest, LocalPrice.ByFrequency k L loc p r ref option.spectrum option.offset option.amount)
    (base : ∀ u z,value (GlueCost.positivePlanes first.spectrum) (GlueEncoding.key ex old u z) ≤ B u 0 0 z)
    (one : ∀ u a b z,∀ v∈GlueAssignments.choices c false, B u a b (z ^^^ v) ≤ B u (a+1) b z)
    (two : ∀ u a b z,∀ v∈GlueAssignments.choices c true, B u a b (z ^^^ v) ≤ B u a (b+1) z)
    (tested : covers t (fun xs s=>GlueBoxes.check B (GlueCost.limit first.offset first.amount xs.length) xs
      (GlueAssignments.choices c) (accepted ex old rest xs)
      (GlueAssignments.steps (GlueAssignments.capacity xs s) (List.finRange t)) (fun _=>0)) = true) :
    Pays k L loc p r ref := by
  intro n d im e o placed shift rev observed
  obtain ⟨xs,member,few,small,even,_,walk,nd,exact_⟩ := GlueRoster.enumeration d k im L loc e o placed stencil
  simp only [E,A] at nd exact_
  let masks (j : Fin t) := GlueLabels.label (stencil.positions.trans e) (d.first (numbered (stencil.outside j))) ^^^
    GlueLabels.label (stencil.positions.trans e) (d.second (numbered (stencil.outside j)))
  let words := xs.map (fun u=>GlueEncoding.key ex old u (GlueEncoding.applyBits masks u))
  change words.Nodup at nd
  change LocalPrice.Exact d k words at exact_
  have testedHere := covered tested xs member few _ small even
  rcases GlueSearch.budget_or_terminal d k im xs _ ex old masks walk first.spectrum first.offset first.amount
    B (accepted ex old rest xs) base one two testedHere exact_ with enough|other
  · exact start d im e o placed shift rev observed words nd exact_ enough
  · obtain ⟨option,membership,paid⟩ := List.any_eq_true.mp other
    exact others option membership d im e o placed shift rev observed words nd exact_ (of_decide_eq_true paid)

end Levine.RankSeven.GlueAlternatives
