import Levine.RankSevenData.GlueBoxes
import Levine.RankSevenData.GlueEncoding

/-! The exterior cut space determines which slots have two old endpoints.
The parity vector then identifies the slots with one old endpoint. The
boundary of the actual diagram follows a path through the finite search. -/

namespace Levine.RankSeven.GlueAssignments

open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier SpaceCensus

/-- The boundary contributions from slots that have yet to be read. -/
def tailBoundary {t : ℕ} (labels : Fin t → ℕ) (l : List (Fin t)) (u : ℕ) :=
  (l.map (fun j => if u.testBit j.val then labels j else 0)).foldr (· ^^^ ·) 0

def steps {t : ℕ} (counts : Fin t → ℕ) : List (Fin t) → List GlueBoxes.Step
  | [] => []
  | j::l =>
    match counts j with
    | 0 => steps counts l
    | 1 => ⟨j.val, false⟩ :: steps counts l
    | _ + 2 => ⟨j.val, true⟩ :: steps counts l

def choices (c : ℕ) (pair : Bool) :=
  if pair then GlueLabels.pairs c else GlueLabels.singles c

theorem follows {t c : ℕ} (labels counts : Fin t → ℕ)
    (legal : ∀ j, labels j ∈ GlueLabels.options c (counts j))
    (l : List (Fin t)) (b : GlueBoxes.Boundary) :
    GlueBoxes.Completes (choices c) (steps counts l) b
      (fun u => b u ^^^ tailBoundary labels l u) := by
  induction l generalizing b with
  | nil =>
    simpa only [tailBoundary, List.map_nil, List.foldr_nil, Nat.xor_zero, steps] using
      (GlueBoxes.Completes.nil (opts := choices c) b)
  | cons j l ih =>
    have offered := legal j
    cases h : counts j with
    | zero =>
      have eq : labels j = 0 := by simpa [h, GlueLabels.options] using offered
      simpa only [steps,h,tailBoundary,List.map_cons,List.foldr_cons,eq,ite_self,Nat.zero_xor] using ih b
    | succ n =>
      cases n with
      | zero =>
        let s : GlueBoxes.Step := ⟨j.val, false⟩
        have mem : labels j ∈ choices c s.pair := by simpa [h, s, choices, GlueLabels.options] using offered
        have go := GlueBoxes.Completes.cons (s := s) mem (ih (GlueBoxes.update b s (labels j)))
        simp only [steps,h]
        convert go using 1
        funext u
        cases a : u.testBit j.val <;>
          simp [s, GlueBoxes.update, tailBoundary, a, Nat.xor_assoc]
      | succ n =>
        let s : GlueBoxes.Step := ⟨j.val, true⟩
        have mem : labels j ∈ choices c s.pair := by simpa [h, s, choices, GlueLabels.options] using offered
        have go := GlueBoxes.Completes.cons (s := s) mem (ih (GlueBoxes.update b s (labels j)))
        simp only [steps,h]
        convert go using 1
        funext u
        cases a : u.testBit j.val <;>
          simp [s, GlueBoxes.update, tailBoundary, a, Nat.xor_assoc]

def capacity {t : ℕ} (L : List ℕ) (single : ℕ) (j : Fin t) :=
  if 2^j.val ∈ L then 2 else if single.testBit j.val then 1 else 0

private theorem encoded_unit {t : ℕ} (j : Fin t) :
    encode (coordinate j) = 2^j.val := by
  simpa only [←word_val] using congrArg Fin.val (Codes.word_coordinate j)

theorem capacity_eq {n t : ℕ} (p q : Fin t → Fin n) (O : Finset (Fin n))
    (different : ∀ j, p j ≠ q j) (L : List ℕ)
    (rep : ∀ u, u ∈ L ↔ ∃ x ∈ GlueParity.projected p q O, encode x = u) (j : Fin t) :
    capacity L (encode (GlueParity.singles p q O)) j = GlueParity.oldCount p q O j := by
  have unit : 2^j.val ∈ L ↔ coordinate j ∈ GlueParity.projected p q O := by
    rw [rep]
    constructor
    · rintro ⟨x, hx, eq⟩
      rwa [←GlueProjected.encode_injective t (eq.trans (encoded_unit j).symm)]
    · exact fun h => ⟨_, h, encoded_unit j⟩
  rw [GlueParity.capacity p q O different j]
  by_cases hit : 2^j.val ∈ L
  · simp [capacity, hit, unit.mp hit]
  · have absent := mt unit.mpr hit
    rcases bit_cases (GlueParity.singles p q O j) with h|h <;>
      simp [capacity, hit, absent, encode_testBit, h]

/-- Each physical boundary is attained by one of the assignments in the search. -/
theorem physical {n t c : ℕ} (hat : Fin c ↪ Fin n) (root : Fin n)
    (root_ne : ∀ j, hat j ≠ root) (p q : Fin t → Fin n) (different : ∀ j, p j ≠ q j)
    (L : List ℕ) (rep : ∀ u, u ∈ L ↔ ∃ x ∈ GlueParity.projected p q (GluePhysical.oldSet hat root), encode x = u) :
    let O := GluePhysical.oldSet hat root
    let s := encode (GlueParity.singles p q O)
    let masks := fun j => GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j)
    GlueBoxes.Completes (choices c) (steps (capacity L s) (List.finRange t))
      (fun _ => 0) (GlueEncoding.applyBits masks) := by
  dsimp only
  let O := GluePhysical.oldSet hat root
  let masks := fun j => GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j)
  have legal (j : Fin t) : masks j ∈ GlueLabels.options c (capacity L (encode (GlueParity.singles p q O)) j) := by
    rw [capacity_eq p q O different L rep]
    exact GlueLabels.legal hat root root_ne p q different j
  change GlueBoxes.Completes (choices c) _ _ (fun u => GlueEncoding.applyBits masks u)
  simpa only [tailBoundary, GlueEncoding.applyBits, List.ofFn_eq_map, Nat.zero_xor] using
    follows masks (capacity L (encode (GlueParity.singles p q O))) legal (List.finRange t) (fun _ => 0)

end Levine.RankSeven.GlueAssignments
