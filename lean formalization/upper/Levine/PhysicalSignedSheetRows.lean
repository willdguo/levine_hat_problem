import Levine.PhysicalSignedSheets
import Levine.LowSignedMatrixRecord
import Levine.PhysicalWideMoves
import Levine.RankThreeTerminal
import Levine.PhysicalChartRanks

/-! A word and its bitwise complement cut the same edges. The complement
changes the affine sign witness by its constant bit. The packed word
lookup is checked against all physical endpoint coordinates. -/
namespace Levine.LowSigned.WordFields
open Anchor CutSpace FiniteGame GradientMask Terminal
open private mem_marked from Levine.LowSignedRecord

set_option maxRecDepth 65536
set_option maxHeartbeats 0

structure SignedRow where
  stars : List ℕ
  layout : Layout
  words : ℕ
  special : List (Fin 1024 × ℕ)
  terminal : List (Fin 1024)

def SignedRow.tag (r : SignedRow) (x : Fin (2^r.layout.count)) :=
  let top := 2^(r.layout.count-1)
  let reverse := x.val≥top
  let i := if reverse then 2^r.layout.count-1-x.val else x.val
  ((r.words >>> (21*i))%2^21) ^^^ (if reverse then 16 else 0)

def SignedRow.sheet (r : SignedRow) (bank : ℕ → Sheet) (x : Fin (2^r.layout.count)) := bank (r.tag x/32)

def SignedRow.phase (r : SignedRow) (x : Fin (2^r.layout.count)) : Fin 32 := ⟨r.tag x%32,Nat.mod_lt _ (by decide)⟩

def SignedRow.geometry (r : SignedRow) (bank : ℕ → Sheet) :=
  check r.layout (encode (List.ofFn fun x => (r.sheet bank x).cut))
    (encode (List.ofFn fun x => encodedNeg (r.sheet bank x) (r.phase x)))

def SignedRow.exceptions (r : SignedRow) := marked (r.special.map Prod.fst ++ r.terminal)

def matchesSignature (z : Fin 1024) (stars : List ℕ) (t : Signature) :=
  t.orientation==z.val && t.stars==stars

private theorem matches_sound {z : Fin 1024} {stars : List ℕ} {t : Signature}
    (h : matchesSignature z stars t=true) : t=Signature.mk z.val stars := by
  cases t with
  | mk n s =>
    simp only [matchesSignature,Bool.and_eq_true,beq_iff_eq] at h
    exact congrArg₂ Signature.mk h.1 h.2

def SignedRow.verified (r : SignedRow) (bank : ℕ → Sheet) (prices : ℕ → MatrixProfile) :=
  (((((decide (r.layout.count<11) && decide (r.layout.Reads r.stars)) &&
    LowUnsigned.shapeOK r.layout r.stars) && r.geometry bank) &&
    sheetTest r.layout (fun x => (r.sheet bank x).table) r.exceptions) &&
    r.special.all (fun t => (prices t.2).raw.fits r.layout t.1)) &&
    r.terminal.all (fun z => RankThreeTerminal.signatures.any (matchesSignature z r.stars))

/-- Every high occurrence of the raw list reaches an already published
terminal graph, including when the selector uses other ambient hats. -/
theorem SignedRow.listed (r : SignedRow) (bank : ℕ → Sheet) (prices : ℕ → MatrixProfile)
    (ok : r.verified bank prices=true) {s : List ℕ} (move : GraphRankOne.Transport s r.stars)
    {n : ℕ} {i j : Point → Fin n} (pattern : LowStarChart.Pattern i j s)
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j := by
  simp only [SignedRow.verified,Bool.and_eq_true,decide_eq_true_eq] at ok
  rcases ok with ⟨⟨⟨⟨⟨⟨limit,reads⟩,shape⟩,geometry⟩,standard⟩,special⟩,terminal⟩
  obtain ⟨z,c,real⟩ := LowUnsigned.normalize_of_transport move r.layout (LowUnsigned.facts_of_check shape) i j pattern.carries
  have positive := GraphRelabel.high_change c i j f high
  by_cases hit : r.exceptions.testBit z.val=true
  · have member := mem_marked (r.special.map Prod.fst ++ r.terminal) z hit
    rcases List.mem_append.mp member with charged|last
    · obtain ⟨⟨v,id⟩,hi,eq⟩ := List.mem_map.mp charged
      change v=z at eq
      subst v
      have bound := (prices id).raw.paid_sound (prices id).checked r.layout z (List.all_eq_true.mp special (z,id) hi)
      exact (r.layout.rejects_signature (field (prices id).raw.weights) z bound.1 bound.2 r.stars reads real (c.selector f) positive).elim
    · obtain ⟨a,mem,eq⟩ := List.any_eq_true.mp (List.all_eq_true.mp terminal z last)
      obtain ⟨t,found,⟨w⟩⟩ := RankThreeTerminal.published_of_mem (matches_sound eq ▸ mem)
      exact PhysicalChartRanks.undo i j c ⟨t,found,w.change,w.realizes _ _ real⟩
  · have paid := uniform r.layout limit (r.sheet bank) r.phase geometry r.exceptions standard z (Bool.eq_false_iff.mpr hit)
    exact (r.layout.rejects_signature (fun _ => 1) z ⟨0,by decide⟩ paid r.stars reads real (c.selector f) positive).elim

end Levine.LowSigned.WordFields
