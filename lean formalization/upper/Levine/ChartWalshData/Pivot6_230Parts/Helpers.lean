import Levine.ChartWalshData.Pivot6_230Parts.Data

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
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
    Packed.accepted ((c.upper : ℤ) - term (r:=6) c.edge (fastColumn 6 230) ⟨a,h⟩) (2^(6+4))
  else false

theorem shape_of_parts (c : Certificate) (head : priceHead c = true)
    (bits : Holds (priceBit c) 0 16) : shape 6 (fastColumn 6 230) c = true := by
  have all : PhysicalCutMasks.Exterior.check (r:=6) c.edge (fastColumn 6 230) c.upper = true := by
    unfold PhysicalCutMasks.Exterior.check
    apply List.all_eq_true.mpr
    intro a ha
    simpa [priceBit, a.isLt] using bits a.val (Nat.zero_le _) a.isLt
  exact Bool.and_eq_true_iff.mpr ⟨head, all⟩

theorem valid_of_shapes (lo : decide (216 ≤ lookupCost (Archive.basis 6 230) 0) = true)
    (h0 : shape 6 (fastColumn 6 230) price0 = true)
    (h1 : shape 6 (fastColumn 6 230) price1 = true)
    (h2 : shape 6 (fastColumn 6 230) price2 = true)
    (h3 : shape 6 (fastColumn 6 230) price3 = true)
    (h4 : shape 6 (fastColumn 6 230) price4 = true)
    (h5 : shape 6 (fastColumn 6 230) price5 = true)
    : fastValid 6 230 plan = true := by
  simp only [fastValid, plan, List.all_cons, List.all_nil, lo, h0, h1, h2, h3, h4, h5, Bool.true_and]

end Levine.ChartWalshPrice.Pivot6_230.Parts
