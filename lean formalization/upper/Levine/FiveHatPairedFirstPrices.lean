import Levine.FiveHatPairedRouting

/-! The first cyclic template uses the same five unit exterior prices
on all its merged normals. Their reference expectation is 65/4, and
the five exterior inequalities give an expectation of at least 16. -/

namespace Levine.FiveHats.Paired.First

open FiniteGame Finset Certificate
open Distinct (Label Mode Rule average)
open scoped BigOperators

/-- Re-encode a bin and its sign in the first distinct chart solely
to reuse its checked single-move axes and its physical score bound. -/
def code (bs : Mode) : Label :=
  if h : bs.1.val < 5 then
    let l := FirstCycle.labels ⟨bs.1.val,h⟩
    if bs.2 then l else
      ⟨l.val ^^^ 2, Nat.xor_lt_two_pow (show l.val < 2^4 from l.isLt) (by decide)⟩
  else 4

theorem code_correct : ∀ b, FirstCycle.decodeMode 0 (code b) b.2 = b := by decide +kernel

def cost (x : FlipPattern) (b : Mode) : ℤ :=
  if FirstCycle.active x (code b) then FirstCycle.denom (x,b) else 0

def cut (i : Head) : Exclusions.Slot := ![1,5,6,7,10] i

def raw (x : FlipPattern) (r : Label) : ℤ :=
  ∑ i : Head, Exclusions.exterior 0 (cut i) (FirstCycle.graphWord x) r

private def coeff (v : Exclusions.Slot) : ℤ :=
  (#[2,4,2,2,2,2,2,2,2,4,4,4,2,2,4] : Array ℤ)[v.val]!

private def edgeTerm (x : FlipPattern) (r : Label) (v : Exclusions.Slot) : ℤ :=
  let e := Exclusions.edge 0 v
  (Exclusions.bit (FirstCycle.graphWord x) e.1 - Exclusions.bit (FirstCycle.graphWord x) e.2) *
    Exclusions.phase r v

private theorem coeff_correct : ∀ v : Exclusions.Slot,
    (∑ i : Head, if SevenHat.oddDot ((cut i).val+1) (v.val+1) then (1 : ℤ) else 0) = coeff v := by
  decide +kernel

private theorem raw_edges (x : FlipPattern) (r : Label) : raw x r = ∑ v, coeff v * edgeTerm x r v := by
  have h := sum_exterior_weights (fun _ : Head => (1 : ℤ))
    (fun i : Head => fun v : Exclusions.Slot => SevenHat.oddDot ((cut i).val+1) (v.val+1))
    (edgeTerm x r)
  simpa only [coeff_correct, raw, Exclusions.exterior, edgeTerm, one_mul] using h

private def row (x : FlipPattern) : ℕ := (#[
  0x80808080808080808080808080808080, 0x707c887c807c8084807c808478849084,
  0x908880807c847c7c808070788484847c, 0x8084887c7c807c80807c707c7c889480,
  0x84807c7088848084807c90847c787c80, 0x747c846c8880808880789088747c8c84,
  0x94887c7084887c80807c807c807c807c, 0x8484846c84847c848078808078809080,
  0x7c7c809080787c848088847c84848070, 0x6c78888c80747c88808484807c889074,
  0x8c8480907c7c7880808874748888846c, 0x7c80888c7c78788480847478808c9470,
  0x807c7c80887c7c8880849480807c7c70, 0x7078847c88787c8c8080948478808c74,
  0x90847c8084807884808484788480806c, 0x8080847c847c78888080847c7c849070,
  0x80807c847c84887880807c84847c7090, 0x707c84807c80887c807c7c887c808094,
  0x90887c847888847480806c7c8880748c, 0x8084848078848478807c6c8080848490,
  0x848078748488887c807c8c8880746c90, 0x747c80708484888080788c8c78787c94,
  0x94887874808c8478807c7c808478708c, 0x848480708088847c80787c847c7c8090,
  0x7c7c7c947c7c847c8088808088807080, 0x6c7884907c7884808084808480848084,
  0x8c847c9478808078808870788c84747c, 0x7c808490787c807c8084707c84888480,
  0x807c7884848084808084908484786c80, 0x70788080847c8484808090887c7c7c84,
  0x908478848084807c8084807c887c707c, 0x80808080808080808080808080808080] : Array ℕ)[x.val]!

private def cached (x : FlipPattern) (r : Label) : ℤ :=
  ((((row x >>> (8*r.val)) &&& 255 : ℕ)) : ℤ) - 128

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem cache_check : ∀ x r, (∑ v, coeff v * edgeTerm x r v) = cached x r := by
  decide +kernel

private theorem raw_cached (x : FlipPattern) (r : Label) : raw x r = cached x r :=
  (raw_edges x r).trans (cache_check x r)

theorem reference_total : (∑ x, raw x (FirstCycle.referenceLabel x)) = 520 := by
  simp only [raw_cached]
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem point_check : ∀ (a : Fin 5) (first : Bool) (x : FlipPattern) (r : Label) (os : Bool),
    cost x (mode false a first r os) ≤
      4 * (cached x (FirstCycle.referenceLabel x) - cached x r) + transfer false a first r x := by
  intro a
  fin_cases a <;> decide +kernel

/-- Each move uses its own graph defect and a transfer between the
two input cells of one shared physical output hat. -/
theorem cost_le (a : Fin 5) (first : Bool) (x : FlipPattern) (r : Label) (os : Bool) :
    cost x (mode false a first r os) ≤
      4 * (raw x (FirstCycle.referenceLabel x) - raw x r) + transfer false a first r x := by
  simpa only [raw_cached] using point_check a first x r os

end Levine.FiveHats.Paired.First
