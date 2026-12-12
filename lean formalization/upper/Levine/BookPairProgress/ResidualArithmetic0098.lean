import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0098Part000
import Levine.BookPriceWindows.Row0098Part001
import Levine.BookPriceWindows.Row0098Part002
import Levine.BookPriceWindows.Row0098Part003
import Levine.BookPriceWindows.Row0098Part004
import Levine.BookPairClassNumbers.Part020
import Levine.BookPairPriceData.Part020
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0098From0To84 :
    Projected.batch 9 0 ClassNumbers.base0098 PriceData.ledger0098 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch0098Part000 batch0098Part001 rfl rfl

private theorem residualBatch0098From126To184 :
    Projected.batch 9 0 ClassNumbers.base0098 PriceData.ledger0098 96 126 58 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 16) (total := 58)
    batch0098Part003 batch0098Part004 rfl rfl

private theorem residualBatch0098From84To184 :
    Projected.batch 9 0 ClassNumbers.base0098 PriceData.ledger0098 96 84 100 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 58) (total := 100)
    batch0098Part002 residualBatch0098From126To184 rfl rfl

theorem residualBatch0098 :
    Projected.batch 9 0 ClassNumbers.base0098 PriceData.ledger0098 96 0 184 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 100) (total := 184)
    residualBatch0098From0To84 residualBatch0098From84To184 rfl rfl

end Levine.BookPair.IntegerChecks
