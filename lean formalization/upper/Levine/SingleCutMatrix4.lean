import Levine.SingleCutMatrix4Part000
import Levine.SingleCutMatrix4Part008
import Levine.SingleCutMatrix4Part016
import Levine.SingleCutMatrix4Part024
import Levine.SingleCutMatrix4Part032
import Levine.SingleCutMatrix4Part040
import Levine.SingleCutMatrix4Part048
import Levine.SingleCutMatrix4Part056
import Levine.SingleCutMatrix4Part064
import Levine.SingleCutMatrix4Part072
import Levine.SingleCutMatrix4Part080
import Levine.SingleCutMatrix4Part088
import Levine.SingleCutMatrix4Part096
import Levine.SingleCutMatrix4Part104
import Levine.SingleCutMatrix4Part112
import Levine.SingleCutMatrix4Part120
import Levine.SingleCutMatrix4Part128
import Levine.SingleCutMatrix4Part136
import Levine.SingleCutMatrix4Part144
import Levine.SingleCutMatrix4Part152
import Levine.SingleCutMatrix4Part160
import Levine.SingleCutMatrix4Part168
import Levine.SingleCutMatrix4Part176
import Levine.SingleCutMatrix4Part184
import Levine.SingleCutMatrix4Part192
import Levine.SingleCutMatrix4Part200
import Levine.SingleCutMatrix4Part208
import Levine.SingleCutMatrix4Part216
import Levine.SingleCutMatrix4Part224
import Levine.SingleCutMatrix4Part232
import Levine.SingleCutMatrix4Part240
import Levine.SingleCutMatrix4Part248

namespace Levine.SingleCutMatrix4
open Anchor CutSpace QuotientBridge PhysicalCutMasks SingleCutMasks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (join)
open scoped BigOperators
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem all_rows : SpaceCensus.CensusTable.Holds test 0 256 := (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part0 part8) (SpaceCensus.CensusTable.join part16 part24)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part32 part40) (SpaceCensus.CensusTable.join part48 part56))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part64 part72) (SpaceCensus.CensusTable.join part80 part88)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part96 part104) (SpaceCensus.CensusTable.join part112 part120)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part128 part136) (SpaceCensus.CensusTable.join part144 part152)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part160 part168) (SpaceCensus.CensusTable.join part176 part184))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part192 part200) (SpaceCensus.CensusTable.join part208 part216)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part224 part232) (SpaceCensus.CensusTable.join part240 part248)))))

theorem entries (x : Code 8) : matrix x=incidence (r:=4) pattern x := by
  have h := beq_iff_eq.mp (all_rows x.val (Nat.zero_le _) x.isLt)
  simpa only [GraphicMinor.Codes.fromNat,Nat.mod_eq_of_lt x.isLt,Fin.eta] using h

end Levine.SingleCutMatrix4
