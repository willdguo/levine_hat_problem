import Levine.ChartWalshData.Pivot6_230Parts.Row55.Price0
import Levine.ChartWalshData.Pivot6_230Parts.Row55.Price1

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open ChartWalsh.Lanes
open Pivot.Parallel
open SevenProduct.Packed
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem row55_covers {r d : ℕ}
    (rot : List (Move (r+4))) (sc : Scheme d) (p : FourSubspaces.Index)
    (c0 c1 : Certificate) (rest : List Certificate) (holes m : ℕ)
    (hm : m = tile 5 marker d) (hv : sc.valid r p = true)
    (h0 : (result rot sc c0 ||| holes) &&& m = m)
    (h1 : result rot sc c1 &&& holes = holes) :
    covers rot sc (c0 :: c1 :: rest) p = true := by
  unfold covers
  refine Bool.and_eq_true_iff.mpr ⟨hv, ?_⟩
  apply beq_iff_eq.mpr
  rw [← hm, union, union]
  exact cover_extend _ _ _ _ _ h0 h1

private theorem row55_test_of_bank {r d : ℕ}
    (rot : List (Move (r+4))) (w : Plan) (a : Alternative r) (g : Guide)
    (bank' : FourSubspaces.Index → Option (Scheme d × List ℕ))
    (p : FourSubspaces.Index) (sc : Scheme d) (ids : List ℕ)
    (cs : List Certificate)
    (hb : bank' p = some (sc, ids))
    (hp : ids.filterMap (fun i => w.prices[i]?) = cs)
    (hc : covers rot sc cs p = true) :
    Pivot.Parallel.Bundle.test rot w a g bank' p = true := by
  simp only [Pivot.Parallel.Bundle.test, hb, Prod.fst, Prod.snd, hp, hc]

theorem part55 : Segment testImage 55 56 := by
  intro j lo hi
  have e : j = 55 := by omega
  subst j
  have hb : bank row55Index = some (scheme55, [0,1,2,3,4]) := rfl
  have hp : ([0,1,2,3,4] : List ℕ).filterMap (fun i => plan.prices[i]?) =
      [price0,price1,price2,price3,price4] := rfl
  have hm : row55Mask = tile 5 marker 18 := rfl
  have hc := row55_covers rotation6 scheme55 row55Index price0 price1
    [price2,price3,price4] row55Holes row55Mask hm row55Scheme row55Part0 row55Part1
  have ht := row55_test_of_bank rotation6 plan .none hints bank row55Index
    scheme55 [0,1,2,3,4] [price0,price1,price2,price3,price4] hb hp hc
  simpa only [testImage, atIndex, dif_pos (by decide : 55 < 67)] using ht

end Levine.ChartWalshPrice.Pivot6_230.Parts
