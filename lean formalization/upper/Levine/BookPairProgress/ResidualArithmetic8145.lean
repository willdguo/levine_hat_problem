import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8145Part000
import Levine.BookPriceWindows.Row8145Part001
import Levine.BookPriceWindows.Row8145Part002
import Levine.BookPairClassNumbers.Part069
import Levine.BookPairPriceData.Part069
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch8145From42To97 :
    Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 42 55 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 13) (total := 55)
    batch8145Part001 batch8145Part002 rfl rfl

theorem residualBatch8145 :
    Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 0 97 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 55) (total := 97)
    batch8145Part000 residualBatch8145From42To97 rfl rfl

end Levine.BookPair.IntegerChecks
