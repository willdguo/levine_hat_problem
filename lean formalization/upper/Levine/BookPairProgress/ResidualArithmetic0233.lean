import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0233Part000
import Levine.BookPriceWindows.Row0233Part001
import Levine.BookPriceWindows.Row0233Part002
import Levine.BookPriceWindows.Row0233Part003
import Levine.BookPairClassNumbers.Part031
import Levine.BookPairPriceData.Part031
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0233From0To84 :
    Projected.batch 9 0 ClassNumbers.base0233 PriceData.ledger0233 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch0233Part000 batch0233Part001 rfl rfl

private theorem residualBatch0233From84To164 :
    Projected.batch 9 0 ClassNumbers.base0233 PriceData.ledger0233 96 84 80 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 38) (total := 80)
    batch0233Part002 batch0233Part003 rfl rfl

theorem residualBatch0233 :
    Projected.batch 9 0 ClassNumbers.base0233 PriceData.ledger0233 96 0 164 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 80) (total := 164)
    residualBatch0233From0To84 residualBatch0233From84To164 rfl rfl

end Levine.BookPair.IntegerChecks
