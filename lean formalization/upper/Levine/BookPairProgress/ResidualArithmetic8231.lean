import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8231Part000
import Levine.BookPriceWindows.Row8231Part001
import Levine.BookPriceWindows.Row8231Part002
import Levine.BookPriceWindows.Row8231Part003
import Levine.BookPriceWindows.Row8231Part004
import Levine.BookPriceWindows.Row8231Part005
import Levine.BookPriceWindows.Row8231Part006
import Levine.BookPairClassNumbers.Part078
import Levine.BookPairPriceData.Part078
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch8231From42To126 :
    Projected.batch 9 2 ClassNumbers.base8231 PriceData.ledger8231 96 42 84 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 42) (total := 84)
    batch8231Part001 batch8231Part002 rfl rfl

private theorem residualBatch8231From0To126 :
    Projected.batch 9 2 ClassNumbers.base8231 PriceData.ledger8231 96 0 126 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 84) (total := 126)
    batch8231Part000 residualBatch8231From42To126 rfl rfl

private theorem residualBatch8231From126To210 :
    Projected.batch 9 2 ClassNumbers.base8231 PriceData.ledger8231 96 126 84 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 42) (total := 84)
    batch8231Part003 batch8231Part004 rfl rfl

private theorem residualBatch8231From210To262 :
    Projected.batch 9 2 ClassNumbers.base8231 PriceData.ledger8231 96 210 52 = true :=
  Projected.append_exact (start := 210) (middle := 252) (a := 42) (b := 10) (total := 52)
    batch8231Part005 batch8231Part006 rfl rfl

private theorem residualBatch8231From126To262 :
    Projected.batch 9 2 ClassNumbers.base8231 PriceData.ledger8231 96 126 136 = true :=
  Projected.append_exact (start := 126) (middle := 210) (a := 84) (b := 52) (total := 136)
    residualBatch8231From126To210 residualBatch8231From210To262 rfl rfl

theorem residualBatch8231 :
    Projected.batch 9 2 ClassNumbers.base8231 PriceData.ledger8231 96 0 262 = true :=
  Projected.append_exact (start := 0) (middle := 126) (a := 126) (b := 136) (total := 262)
    residualBatch8231From0To126 residualBatch8231From126To262 rfl rfl

end Levine.BookPair.IntegerChecks
