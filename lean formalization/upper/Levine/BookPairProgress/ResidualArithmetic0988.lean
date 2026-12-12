import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0988Part000
import Levine.BookPriceWindows.Row0988Part001
import Levine.BookPriceWindows.Row0988Part002
import Levine.BookPriceWindows.Row0988Part003
import Levine.BookPairClassNumbers.Part042
import Levine.BookPairPriceData.Part042
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0988From0To84 :
    Projected.batch 9 0 ClassNumbers.base0988 PriceData.ledger0988 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch0988Part000 batch0988Part001 rfl rfl

private theorem residualBatch0988From84To131 :
    Projected.batch 9 0 ClassNumbers.base0988 PriceData.ledger0988 96 84 47 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 5) (total := 47)
    batch0988Part002 batch0988Part003 rfl rfl

theorem residualBatch0988 :
    Projected.batch 9 0 ClassNumbers.base0988 PriceData.ledger0988 96 0 131 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 47) (total := 131)
    residualBatch0988From0To84 residualBatch0988From84To131 rfl rfl

end Levine.BookPair.IntegerChecks
