import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8229Part000
import Levine.BookPriceWindows.Row8229Part001
import Levine.BookPriceWindows.Row8229Part002
import Levine.BookPriceWindows.Row8229Part003
import Levine.BookPriceWindows.Row8229Part004
import Levine.BookPriceWindows.Row8229Part005
import Levine.BookPairClassNumbers.Part076
import Levine.BookPairPriceData.Part076
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch8229From42To126 :
    Projected.batch 9 2 ClassNumbers.base8229 PriceData.ledger8229 96 42 84 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 42) (total := 84)
    batch8229Part001 batch8229Part002 rfl rfl

private theorem residualBatch8229From0To126 :
    Projected.batch 9 2 ClassNumbers.base8229 PriceData.ledger8229 96 0 126 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 84) (total := 126)
    batch8229Part000 residualBatch8229From42To126 rfl rfl

private theorem residualBatch8229From168To242 :
    Projected.batch 9 2 ClassNumbers.base8229 PriceData.ledger8229 96 168 74 = true :=
  Projected.append_exact (start := 168) (middle := 210) (a := 42) (b := 32) (total := 74)
    batch8229Part004 batch8229Part005 rfl rfl

private theorem residualBatch8229From126To242 :
    Projected.batch 9 2 ClassNumbers.base8229 PriceData.ledger8229 96 126 116 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 74) (total := 116)
    batch8229Part003 residualBatch8229From168To242 rfl rfl

theorem residualBatch8229 :
    Projected.batch 9 2 ClassNumbers.base8229 PriceData.ledger8229 96 0 242 = true :=
  Projected.append_exact (start := 0) (middle := 126) (a := 126) (b := 116) (total := 242)
    residualBatch8229From0To126 residualBatch8229From126To242 rfl rfl

end Levine.BookPair.IntegerChecks
