import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0066Part000
import Levine.BookPriceWindows.Row0066Part001
import Levine.BookPriceWindows.Row0066Part002
import Levine.BookPriceWindows.Row0066Part003
import Levine.BookPriceWindows.Row0066Part004
import Levine.BookPriceWindows.Row0066Part005
import Levine.BookPairClassNumbers.Part017
import Levine.BookPairPriceData.Part017
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch0066From42To126 :
    Projected.batch 9 0 ClassNumbers.base0066 PriceData.ledger0066 96 42 84 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 42) (total := 84)
    batch0066Part001 batch0066Part002 rfl rfl

private theorem residualBatch0066From0To126 :
    Projected.batch 9 0 ClassNumbers.base0066 PriceData.ledger0066 96 0 126 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 84) (total := 126)
    batch0066Part000 residualBatch0066From42To126 rfl rfl

private theorem residualBatch0066From168To221 :
    Projected.batch 9 0 ClassNumbers.base0066 PriceData.ledger0066 96 168 53 = true :=
  Projected.append_exact (start := 168) (middle := 210) (a := 42) (b := 11) (total := 53)
    batch0066Part004 batch0066Part005 rfl rfl

private theorem residualBatch0066From126To221 :
    Projected.batch 9 0 ClassNumbers.base0066 PriceData.ledger0066 96 126 95 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 53) (total := 95)
    batch0066Part003 residualBatch0066From168To221 rfl rfl

theorem residualBatch0066 :
    Projected.batch 9 0 ClassNumbers.base0066 PriceData.ledger0066 96 0 221 = true :=
  Projected.append_exact (start := 0) (middle := 126) (a := 126) (b := 95) (total := 221)
    residualBatch0066From0To126 residualBatch0066From126To221 rfl rfl

end Levine.BookPair.IntegerChecks
