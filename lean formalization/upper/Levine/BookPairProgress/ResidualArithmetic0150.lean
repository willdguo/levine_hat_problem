import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0150Part000
import Levine.BookPriceWindows.Row0150Part001
import Levine.BookPriceWindows.Row0150Part002
import Levine.BookPriceWindows.Row0150Part003
import Levine.BookPriceWindows.Row0150Part004
import Levine.BookPairClassNumbers.Part024
import Levine.BookPairPriceData.Part024
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0150From0To84 :
    Projected.batch 9 0 ClassNumbers.base0150 PriceData.ledger0150 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch0150Part000 batch0150Part001 rfl rfl

private theorem residualBatch0150From126To181 :
    Projected.batch 9 0 ClassNumbers.base0150 PriceData.ledger0150 96 126 55 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 13) (total := 55)
    batch0150Part003 batch0150Part004 rfl rfl

private theorem residualBatch0150From84To181 :
    Projected.batch 9 0 ClassNumbers.base0150 PriceData.ledger0150 96 84 97 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 55) (total := 97)
    batch0150Part002 residualBatch0150From126To181 rfl rfl

theorem residualBatch0150 :
    Projected.batch 9 0 ClassNumbers.base0150 PriceData.ledger0150 96 0 181 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 97) (total := 181)
    residualBatch0150From0To84 residualBatch0150From84To181 rfl rfl

end Levine.BookPair.IntegerChecks
