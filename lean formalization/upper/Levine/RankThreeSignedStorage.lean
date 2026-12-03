import Levine.PhysicalSignedSheetRows

/-! The numerical layout checks read just three fields of a signed sheet.
Keeping these fields in a packed arithmetic table allows the soundness proof
for a distance profile to be shared by every graph which uses it. -/
namespace Levine.RankThreeSignedStorage

open Anchor CutSpace FiniteGame GradientMask GradientPacked GradientPackedTable GradientMixture
open GradientOrientation SpaceCensus SpaceCensus.Packed LowSigned LowSigned.WordFields

structure ProfileData where
  cut : ℕ
  table : Planes
  deriving DecidableEq, BEq

def ProfileData.matches (s : ProfileData) (p : Profile) := (s.cut == p.cut) && (s.table == p.table)

structure SheetData where
  source : ℕ
  cut : ℕ
  key : Fin 1024
  origin : ℕ
  table : Planes

def SheetData.valid (s : SheetData) (p : ProfileData) :=
  ((decide (s.cut < 32768) && (s.cut == p.cut)) && (s.origin == orientation s.key.val)) &&
    (s.table == p.table.map (shift (code s.key)))

private theorem SheetData.estimates (s : SheetData) (q : ProfileData) (p : Profile)
    (same : q.matches p = true) (good : s.valid q = true) :
    s.cut < 32768 ∧ signBits s.origin = CensusOrientation.bitRepresentative s.key ∧
      ∀ z : Fin 1024, distanceRange s.cut (pack (CensusOrientation.bitRepresentative (xorIndex z s.key))) ≤
        (value s.table (code z) : ℤ) := by
  obtain ⟨cut, stored⟩ := Bool.and_eq_true_iff.mp same
  simp only [SheetData.valid, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at good
  obtain ⟨⟨⟨small, eq⟩, base⟩, tab⟩ := good
  have phys : s.cut = p.cut := eq.trans (beq_iff_eq.mp cut)
  have cache : s.table = p.table.map (shift (code s.key)) := by
    rw [← beq_iff_eq.mp stored]
    exact tab
  let t := Sheet.ofProfile p (phys ▸ small) s.key s.origin base s.table cache
  exact ⟨small, t.origin_read, fun z => by rw [phys]; exact t.sound z⟩

def SheetData.realize (s : SheetData) (q : ProfileData) (p : Profile)
    (same : q.matches p = true) (good : s.valid q = true) : Sheet where
  cut := s.cut
  key := s.key
  origin := s.origin
  table := s.table
  small := (s.estimates q p same good).1
  origin_read := (s.estimates q p same good).2.1
  sound := (s.estimates q p same good).2.2

/-- The row calculation uses the cut, the orientation at the origin, and the
translated width table at each sampled hat word. -/
def rowTest (r : SignedRow) (bank : ℕ → SheetData) (prices : ℕ → MatrixProfile) :=
  let s := fun x => bank (r.tag x/32)
  (((((decide (r.layout.count<11) && decide (r.layout.Reads r.stars)) &&
    LowUnsigned.shapeOK r.layout r.stars) &&
    check r.layout (encode (List.ofFn fun x => (s x).cut))
      (encode (List.ofFn fun x => (s x).origin ^^^ pattern (r.phase x)))) &&
    sheetTest r.layout (fun x => (s x).table) r.exceptions) &&
    r.special.all (fun t => (prices t.2).raw.fits r.layout t.1)) &&
    r.terminal.all (fun z => RankThreeTerminal.signatures.any (matchesSignature z r.stars))

theorem rowTest_read (r : SignedRow) (bank : ℕ → SheetData) (actual : ℕ → Sheet)
    (cuts : ∀ i, (actual i).cut = (bank i).cut) (origins : ∀ i, (actual i).origin = (bank i).origin)
    (tables : ∀ i, (actual i).table = (bank i).table) (prices : ℕ → MatrixProfile) :
    r.verified actual prices = rowTest r bank prices := by
  simp only [SignedRow.verified, SignedRow.geometry, SignedRow.sheet, encodedNeg, rowTest, cuts, origins, tables]

end Levine.RankThreeSignedStorage
