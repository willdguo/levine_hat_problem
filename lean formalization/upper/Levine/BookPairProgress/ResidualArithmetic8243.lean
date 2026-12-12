import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8243Part000
import Levine.BookPriceWindows.Row8243Part001
import Levine.BookPriceWindows.Row8243Part002
import Levine.BookPairClassNumbers.Part080
import Levine.BookPairPriceData.Part080
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch8243From42To100 :
    Projected.batch 10 2 ClassNumbers.base8243 PriceData.ledger8243 96 42 58 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 16) (total := 58)
    batch8243Part001 batch8243Part002 rfl rfl

theorem residualBatch8243 :
    Projected.batch 10 2 ClassNumbers.base8243 PriceData.ledger8243 96 0 100 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 58) (total := 100)
    batch8243Part000 residualBatch8243From42To100 rfl rfl

end Levine.BookPair.IntegerChecks
