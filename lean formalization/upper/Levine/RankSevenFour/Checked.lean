import Levine.RankSevenFour.Charges
import Levine.RankSevenFour.Reversals
import Levine.RankSevenFour.Digits
import Levine.RankSevenFour.Full
import Levine.RankSevenFour.Proper
import Levine.RankSevenFour.Cache0
import Levine.RankSevenFour.Cache1
import Levine.RankSevenFour.Cache2
import Levine.RankSevenFour.Cache3
import Levine.RankSevenFour.Cache4
import Levine.PhysicalChartPredicate
import Levine.Quotient.Archive.Dims7

/-! The price selected using the graph and orientation is valid on the
whole cut space. Each of the five prices was tested on every possible
lift of the annihilator, so this choice does not depend on a coloring. -/
namespace Levine.RankSeven.Fourth

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus
open LiftBatch.EveryPrice
open private image_exists from Levine.PhysicalFourierBounds
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 3200000
set_option Elab.async false

private theorem cache : ∀ j, ChartWalsh.cacheOK 7 (gain j) (lower (lane j)) = true := by
  intro j
  fin_cases j
  · exact Cache0.verified
  · exact Cache1.verified
  · exact Cache2.verified
  · exact Cache3.verified
  · exact Cache4.verified
  · exact Cache0.verified
  · exact Cache1.verified

private theorem verified : ∀ p, covered bank p = true := by
  intro p
  fin_cases p
  · exact proper0
  · exact proper1
  · exact proper2
  · exact proper3
  · exact proper4
  · exact proper5
  · exact proper6
  · exact proper7
  · exact proper8
  · exact proper9
  · exact proper10
  · exact proper11
  · exact proper12
  · exact proper13
  · exact proper14
  · exact proper15
  · exact proper16
  · exact proper17
  · exact proper18
  · exact proper19
  · exact proper20
  · exact proper21
  · exact proper22
  · exact proper23
  · exact proper24
  · exact proper25
  · exact proper26
  · exact proper27
  · exact proper28
  · exact proper29
  · exact proper30
  · exact proper31
  · exact proper32
  · exact proper33
  · exact proper34
  · exact proper35
  · exact proper36
  · exact proper37
  · exact proper38
  · exact proper39
  · exact proper40
  · exact proper41
  · exact proper42
  · exact proper43
  · exact proper44
  · exact proper45
  · exact proper46
  · exact proper47
  · exact proper48
  · exact proper49
  · exact proper50
  · exact proper51
  · exact proper52
  · exact proper53
  · exact proper54
  · exact proper55
  · exact proper56
  · exact proper57
  · exact proper58
  · exact proper59
  · exact proper60
  · exact proper61
  · exact proper62
  · exact proper63
  · exact proper64
  · exact proper65
  · exact full

theorem checked : PhysicalChartRanks.Checked (Archive.basis 7 4) := by
  intro n i j distinct _ image f high
  have rank : Module.finrank Bit (decode (Archive.basis 7 4)) = 7 :=
    Archive.dim_of_rank (Archive.dims7 4 (Nat.zero_le _) (by decide))
  obtain ⟨u,loss⟩ := one_price i j distinct image reversals
  let T := Ambient.physicalSpace (r:=7) (k:=4) (LinearMap.range (cutMap i j))
  obtain ⟨p,hp⟩ := image_exists T
  have total := gain_on bank gain (fun a => lower (lane a)) reads cache T
    (Ambient.covers i j image rank) p hp (verified p) u
  exact (rejects image rank u (bounds u) loss total f high).elim

end Levine.RankSeven.Fourth
