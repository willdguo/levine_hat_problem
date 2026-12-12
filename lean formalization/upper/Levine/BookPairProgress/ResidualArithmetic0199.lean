import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0199Part000
import Levine.BookPriceWindows.Row0199Part001
import Levine.BookPriceWindows.Row0199Part002
import Levine.BookPriceWindows.Row0199Part003
import Levine.BookPriceWindows.Row0199Part004
import Levine.BookPairClassNumbers.Part027
import Levine.BookPairPriceData.Part027
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0199From0To84 :
    Projected.batch 9 0 ClassNumbers.base0199 PriceData.ledger0199 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch0199Part000 batch0199Part001 rfl rfl

private theorem residualBatch0199From126To191 :
    Projected.batch 9 0 ClassNumbers.base0199 PriceData.ledger0199 96 126 65 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 23) (total := 65)
    batch0199Part003 batch0199Part004 rfl rfl

private theorem residualBatch0199From84To191 :
    Projected.batch 9 0 ClassNumbers.base0199 PriceData.ledger0199 96 84 107 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 65) (total := 107)
    batch0199Part002 residualBatch0199From126To191 rfl rfl

theorem residualBatch0199 :
    Projected.batch 9 0 ClassNumbers.base0199 PriceData.ledger0199 96 0 191 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 107) (total := 191)
    residualBatch0199From0To84 residualBatch0199From84To191 rfl rfl

end Levine.BookPair.IntegerChecks
