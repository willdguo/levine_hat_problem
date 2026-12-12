import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8136Part000
import Levine.BookPriceWindows.Row8136Part001
import Levine.BookPriceWindows.Row8136Part002
import Levine.BookPriceWindows.Row8136Part003
import Levine.BookPriceWindows.Row8136Part004
import Levine.BookPriceWindows.Row8136Part005
import Levine.BookPriceWindows.Row8136Part006
import Levine.BookPairClassNumbers.Part068
import Levine.BookPairPriceData.Part068
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch8136From42To126 :
    Projected.batch 9 1 ClassNumbers.base8136 PriceData.ledger8136 96 42 84 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 42) (total := 84)
    batch8136Part001 batch8136Part002 rfl rfl

private theorem residualBatch8136From0To126 :
    Projected.batch 9 1 ClassNumbers.base8136 PriceData.ledger8136 96 0 126 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 84) (total := 126)
    batch8136Part000 residualBatch8136From42To126 rfl rfl

private theorem residualBatch8136From126To210 :
    Projected.batch 9 1 ClassNumbers.base8136 PriceData.ledger8136 96 126 84 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 42) (total := 84)
    batch8136Part003 batch8136Part004 rfl rfl

private theorem residualBatch8136From210To253 :
    Projected.batch 9 1 ClassNumbers.base8136 PriceData.ledger8136 96 210 43 = true :=
  Projected.append_exact (start := 210) (middle := 252) (a := 42) (b := 1) (total := 43)
    batch8136Part005 batch8136Part006 rfl rfl

private theorem residualBatch8136From126To253 :
    Projected.batch 9 1 ClassNumbers.base8136 PriceData.ledger8136 96 126 127 = true :=
  Projected.append_exact (start := 126) (middle := 210) (a := 84) (b := 43) (total := 127)
    residualBatch8136From126To210 residualBatch8136From210To253 rfl rfl

theorem residualBatch8136 :
    Projected.batch 9 1 ClassNumbers.base8136 PriceData.ledger8136 96 0 253 = true :=
  Projected.append_exact (start := 0) (middle := 126) (a := 126) (b := 127) (total := 253)
    residualBatch8136From0To126 residualBatch8136From126To253 rfl rfl

end Levine.BookPair.IntegerChecks
