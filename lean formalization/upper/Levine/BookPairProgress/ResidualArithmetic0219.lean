import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0219Part000
import Levine.BookPriceWindows.Row0219Part001
import Levine.BookPriceWindows.Row0219Part002
import Levine.BookPriceWindows.Row0219Part003
import Levine.BookPriceWindows.Row0219Part004
import Levine.BookPairClassNumbers.Part030
import Levine.BookPairPriceData.Part030
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0219From0To84 :
    Projected.batch 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch0219Part000 batch0219Part001 rfl rfl

private theorem residualBatch0219From126To198 :
    Projected.batch 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 126 72 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 30) (total := 72)
    batch0219Part003 batch0219Part004 rfl rfl

private theorem residualBatch0219From84To198 :
    Projected.batch 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 84 114 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 72) (total := 114)
    batch0219Part002 residualBatch0219From126To198 rfl rfl

theorem residualBatch0219 :
    Projected.batch 9 0 ClassNumbers.base0219 PriceData.ledger0219 96 0 198 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 114) (total := 198)
    residualBatch0219From0To84 residualBatch0219From84To198 rfl rfl

end Levine.BookPair.IntegerChecks
