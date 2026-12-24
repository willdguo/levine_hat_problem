import Levine.ChartWalshData.Adaptive6_20Parts.Data

namespace Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open private lookupCost from Levine.RankFiveMass

def priceHead (c : Certificate) : Bool :=
  decide (0 < c.mass) && decide (15*c.mass < Packed.marker) &&
    decide (c.upper < Packed.wordBase^(2^(6+4))) &&
    ((c.upper &&& Packed.guard (2^(6+4))) == 0)

def priceBit (c : Certificate) (a : ℕ) : Bool :=
  if h : a < 16 then
    Packed.accepted ((c.upper : ℤ) - term (r:=6) c.edge (fastColumn 6 20) ⟨a,h⟩) (2^(6+4))
  else false

theorem shape_of_parts (c : Certificate) (head : priceHead c = true)
    (bits : Holds (priceBit c) 0 16) : shape 6 (fastColumn 6 20) c = true := by
  have all : PhysicalCutMasks.Exterior.check (r:=6) c.edge (fastColumn 6 20) c.upper = true := by
    unfold PhysicalCutMasks.Exterior.check
    apply List.all_eq_true.mpr
    intro a ha
    simpa [priceBit, a.isLt] using bits a.val (Nat.zero_le _) a.isLt
  exact Bool.and_eq_true_iff.mpr ⟨head, all⟩

def coverageBit (i : ℕ) : Bool :=
  if h : i < 67 then test 6 plan ⟨i,h⟩ else false

theorem complete_of_parts (rows : Holds coverageBit 0 67) : complete 6 plan = true := by
  unfold complete
  apply List.all_eq_true.mpr
  intro p hp
  simpa [coverageBit, p.isLt] using rows p.val (Nat.zero_le _) p.isLt

theorem valid_of_shapes (lo : decide (216 ≤ lookupCost (Archive.basis 6 20) 0) = true)
    (h0 : shape 6 (fastColumn 6 20) price0 = true)
    (h1 : shape 6 (fastColumn 6 20) price1 = true)
    (h2 : shape 6 (fastColumn 6 20) price2 = true) : valid 6 20 plan = true := by
  apply valid_of_fast patterns6
  simp only [fastValid, plan, List.all_cons, List.all_nil, lo, h0, h1, h2, Bool.true_and]

end Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
