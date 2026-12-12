import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0027Part000
import Levine.BookPriceWindows.Row0027Part001
import Levine.BookPriceWindows.Row0027Part002
import Levine.BookPairClassNumbers.Part011
import Levine.BookPairPriceData.Part011
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0027From42To112 :
    Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 42 70 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 28) (total := 70)
    batch0027Part001 batch0027Part002 rfl rfl

theorem residualBatch0027 :
    Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 0 112 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 70) (total := 112)
    batch0027Part000 residualBatch0027From42To112 rfl rfl

end Levine.BookPair.IntegerChecks
