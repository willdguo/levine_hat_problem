import Levine.SingleCutMatrix5Part000
import Levine.SingleCutMatrix5Part008
import Levine.SingleCutMatrix5Part016
import Levine.SingleCutMatrix5Part024
import Levine.SingleCutMatrix5Part032
import Levine.SingleCutMatrix5Part040
import Levine.SingleCutMatrix5Part048
import Levine.SingleCutMatrix5Part056
import Levine.SingleCutMatrix5Part064
import Levine.SingleCutMatrix5Part072
import Levine.SingleCutMatrix5Part080
import Levine.SingleCutMatrix5Part088
import Levine.SingleCutMatrix5Part096
import Levine.SingleCutMatrix5Part104
import Levine.SingleCutMatrix5Part112
import Levine.SingleCutMatrix5Part120
import Levine.SingleCutMatrix5Part128
import Levine.SingleCutMatrix5Part136
import Levine.SingleCutMatrix5Part144
import Levine.SingleCutMatrix5Part152
import Levine.SingleCutMatrix5Part160
import Levine.SingleCutMatrix5Part168
import Levine.SingleCutMatrix5Part176
import Levine.SingleCutMatrix5Part184
import Levine.SingleCutMatrix5Part192
import Levine.SingleCutMatrix5Part200
import Levine.SingleCutMatrix5Part208
import Levine.SingleCutMatrix5Part216
import Levine.SingleCutMatrix5Part224
import Levine.SingleCutMatrix5Part232
import Levine.SingleCutMatrix5Part240
import Levine.SingleCutMatrix5Part248
import Levine.SingleCutMatrix5Part256
import Levine.SingleCutMatrix5Part264
import Levine.SingleCutMatrix5Part272
import Levine.SingleCutMatrix5Part280
import Levine.SingleCutMatrix5Part288
import Levine.SingleCutMatrix5Part296
import Levine.SingleCutMatrix5Part304
import Levine.SingleCutMatrix5Part312
import Levine.SingleCutMatrix5Part320
import Levine.SingleCutMatrix5Part328
import Levine.SingleCutMatrix5Part336
import Levine.SingleCutMatrix5Part344
import Levine.SingleCutMatrix5Part352
import Levine.SingleCutMatrix5Part360
import Levine.SingleCutMatrix5Part368
import Levine.SingleCutMatrix5Part376
import Levine.SingleCutMatrix5Part384
import Levine.SingleCutMatrix5Part392
import Levine.SingleCutMatrix5Part400
import Levine.SingleCutMatrix5Part408
import Levine.SingleCutMatrix5Part416
import Levine.SingleCutMatrix5Part424
import Levine.SingleCutMatrix5Part432
import Levine.SingleCutMatrix5Part440
import Levine.SingleCutMatrix5Part448
import Levine.SingleCutMatrix5Part456
import Levine.SingleCutMatrix5Part464
import Levine.SingleCutMatrix5Part472
import Levine.SingleCutMatrix5Part480
import Levine.SingleCutMatrix5Part488
import Levine.SingleCutMatrix5Part496
import Levine.SingleCutMatrix5Part504

namespace Levine.SingleCutMatrix5
open Anchor CutSpace QuotientBridge PhysicalCutMasks SingleCutMasks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (join)
open scoped BigOperators
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem all_rows : SpaceCensus.CensusTable.Holds test 0 512 := (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part0 part8) (SpaceCensus.CensusTable.join part16 part24)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part32 part40) (SpaceCensus.CensusTable.join part48 part56))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part64 part72) (SpaceCensus.CensusTable.join part80 part88)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part96 part104) (SpaceCensus.CensusTable.join part112 part120)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part128 part136) (SpaceCensus.CensusTable.join part144 part152)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part160 part168) (SpaceCensus.CensusTable.join part176 part184))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part192 part200) (SpaceCensus.CensusTable.join part208 part216)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part224 part232) (SpaceCensus.CensusTable.join part240 part248))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part256 part264) (SpaceCensus.CensusTable.join part272 part280)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part288 part296) (SpaceCensus.CensusTable.join part304 part312))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part320 part328) (SpaceCensus.CensusTable.join part336 part344)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part352 part360) (SpaceCensus.CensusTable.join part368 part376)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part384 part392) (SpaceCensus.CensusTable.join part400 part408)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part416 part424) (SpaceCensus.CensusTable.join part432 part440))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part448 part456) (SpaceCensus.CensusTable.join part464 part472)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join part480 part488) (SpaceCensus.CensusTable.join part496 part504))))))

theorem entries (x : Code 9) : matrix x=incidence (r:=5) pattern x := by
  have h := beq_iff_eq.mp (all_rows x.val (Nat.zero_le _) x.isLt)
  simpa only [GraphicMinor.Codes.fromNat,Nat.mod_eq_of_lt x.isLt,Fin.eta] using h

end Levine.SingleCutMatrix5
