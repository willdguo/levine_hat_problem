import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0211Part000
import Levine.BookPriceWindows.Row0211Part001
import Levine.BookPriceWindows.Row0211Part002
import Levine.BookPriceWindows.Row0211Part003
import Levine.BookPriceWindows.Row0211Part004
import Levine.BookPairClassNumbers.Part028
import Levine.BookPairPriceData.Part028
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0211From0To84 :
    Projected.batch 9 0 ClassNumbers.base0211 PriceData.ledger0211 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch0211Part000 batch0211Part001 rfl rfl

private theorem residualBatch0211From126To189 :
    Projected.batch 9 0 ClassNumbers.base0211 PriceData.ledger0211 96 126 63 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 21) (total := 63)
    batch0211Part003 batch0211Part004 rfl rfl

private theorem residualBatch0211From84To189 :
    Projected.batch 9 0 ClassNumbers.base0211 PriceData.ledger0211 96 84 105 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 63) (total := 105)
    batch0211Part002 residualBatch0211From126To189 rfl rfl

theorem residualBatch0211 :
    Projected.batch 9 0 ClassNumbers.base0211 PriceData.ledger0211 96 0 189 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 105) (total := 189)
    residualBatch0211From0To84 residualBatch0211From84To189 rfl rfl

end Levine.BookPair.IntegerChecks
