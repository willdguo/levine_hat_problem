import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0238Part000
import Levine.BookPriceWindows.Row0238Part001
import Levine.BookPriceWindows.Row0238Part002
import Levine.BookPriceWindows.Row0238Part003
import Levine.BookPairClassNumbers.Part032
import Levine.BookPairPriceData.Part032
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0238From0To84 :
    Projected.batch 8 0 ClassNumbers.base0238 PriceData.ledger0238 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch0238Part000 batch0238Part001 rfl rfl

private theorem residualBatch0238From84To137 :
    Projected.batch 8 0 ClassNumbers.base0238 PriceData.ledger0238 96 84 53 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 11) (total := 53)
    batch0238Part002 batch0238Part003 rfl rfl

theorem residualBatch0238 :
    Projected.batch 8 0 ClassNumbers.base0238 PriceData.ledger0238 96 0 137 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 53) (total := 137)
    residualBatch0238From0To84 residualBatch0238From84To137 rfl rfl

end Levine.BookPair.IntegerChecks
