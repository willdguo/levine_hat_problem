import Levine.Dec27HistoricalRankFiveAssembly
import Levine.RecoveredPhysicalVerifiedParts.Rank5AfterD20261226_0700
import Levine.Dec26PriorFive112
import Levine.Dec26PriorFive455
import Levine.Dec26PriorFive463
import Levine.Dec26PriorFive769
import Levine.Dec26PriorFive1204
import Levine.Dec26PriorFive1255
import Levine.Dec26PriorFive2070
import Levine.Dec26PriorFive2109
import Levine.Dec26PriorFive2293
import Levine.Dec26PriorFive2370
import Levine.Dec26PriorFive2438
import Levine.Dec26PriorFive2464
import Levine.Dec26PriorFive2508
import Levine.Dec26PriorFive2925
import Levine.Dec26PriorFive2995
import Levine.Dec26PriorFive3126

namespace Levine.Dec27HistoricalRankFiveComplete
open SpaceCensus PhysicalChartRanks MiddleRankIndex
open Levine.Dec27HistoricalMaskArithmetic Levine.Dec27HistoricalDeltaD5 Levine.Dec27HistoricalRankFiveAssembly
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192

def extras : Verified 5 := Verified.ofList [
  Levine.Dec26PriorFive112.index,
  Levine.Dec26PriorFive455.index,
  Levine.Dec26PriorFive463.index,
  Levine.Dec26PriorFive769.index,
  Levine.Dec26PriorFive1204.index,
  Levine.Dec26PriorFive1255.index,
  Levine.Dec26PriorFive2070.index,
  Levine.Dec26PriorFive2109.index,
  Levine.Dec26PriorFive2293.index,
  Levine.Dec26PriorFive2370.index,
  Levine.Dec26PriorFive2438.index,
  Levine.Dec26PriorFive2464.index,
  Levine.Dec26PriorFive2508.index,
  Levine.Dec26PriorFive2925.index,
  Levine.Dec26PriorFive2995.index,
  Levine.Dec26PriorFive3126.index]

theorem extrasBits : extras.bits = extraMask := by
  change (Levine.Dec26PriorFive112.index.bits ||| (Levine.Dec26PriorFive455.index.bits ||| (Levine.Dec26PriorFive463.index.bits ||| (Levine.Dec26PriorFive769.index.bits ||| (Levine.Dec26PriorFive1204.index.bits ||| (Levine.Dec26PriorFive1255.index.bits ||| (Levine.Dec26PriorFive2070.index.bits ||| (Levine.Dec26PriorFive2109.index.bits ||| (Levine.Dec26PriorFive2293.index.bits ||| (Levine.Dec26PriorFive2370.index.bits ||| (Levine.Dec26PriorFive2438.index.bits ||| (Levine.Dec26PriorFive2464.index.bits ||| (Levine.Dec26PriorFive2508.index.bits ||| (Levine.Dec26PriorFive2925.index.bits ||| (Levine.Dec26PriorFive2995.index.bits ||| (Levine.Dec26PriorFive3126.index.bits ||| 0)))))))))))))))) = extraMask
  rw [Levine.Dec26PriorFive112.bits_eq, Levine.Dec26PriorFive455.bits_eq, Levine.Dec26PriorFive463.bits_eq, Levine.Dec26PriorFive769.bits_eq, Levine.Dec26PriorFive1204.bits_eq, Levine.Dec26PriorFive1255.bits_eq, Levine.Dec26PriorFive2070.bits_eq, Levine.Dec26PriorFive2109.bits_eq, Levine.Dec26PriorFive2293.bits_eq, Levine.Dec26PriorFive2370.bits_eq, Levine.Dec26PriorFive2438.bits_eq, Levine.Dec26PriorFive2464.bits_eq, Levine.Dec26PriorFive2508.bits_eq, Levine.Dec26PriorFive2925.bits_eq, Levine.Dec26PriorFive2995.bits_eq, Levine.Dec26PriorFive3126.bits_eq]
  decide +kernel

theorem recoveredBits : Levine.RecoveredPhysicalVerified.Rank5AfterD20261226_0700.rank5.bits = recovered5 := rfl

theorem checked (k : Fin (Archive.count 5)) (h : d5Earlier5.testBit k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  intro m
  exact fromIndices Levine.RecoveredPhysicalVerified.Rank5AfterD20261226_0700.rank5 extras recoveredBits extrasBits k h

end Levine.Dec27HistoricalRankFiveComplete
