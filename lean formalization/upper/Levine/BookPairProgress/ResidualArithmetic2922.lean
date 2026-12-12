import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row2922Part000
import Levine.BookPriceWindows.Row2922Part001
import Levine.BookPriceWindows.Row2922Part002
import Levine.BookPriceWindows.Row2922Part003
import Levine.BookPriceWindows.Row2922Part004
import Levine.BookPriceWindows.Row2922Part005
import Levine.BookPriceWindows.Row2922Part006
import Levine.BookPriceWindows.Row2922Part007
import Levine.BookPriceWindows.Row2922Part008
import Levine.BookPriceWindows.Row2922Part009
import Levine.BookPriceWindows.Row2922Part010
import Levine.BookPairClassNumbers.Part056
import Levine.BookPairPriceData.Part056
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch2922From0To84 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 0 84 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 42) (total := 84)
    batch2922Part000 batch2922Part001 rfl rfl

private theorem residualBatch2922From126To210 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 126 84 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 42) (total := 84)
    batch2922Part003 batch2922Part004 rfl rfl

private theorem residualBatch2922From84To210 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 126 = true :=
  Projected.append_exact (start := 84) (middle := 126) (a := 42) (b := 84) (total := 126)
    batch2922Part002 residualBatch2922From126To210 rfl rfl

private theorem residualBatch2922From0To210 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 0 210 = true :=
  Projected.append_exact (start := 0) (middle := 84) (a := 84) (b := 126) (total := 210)
    residualBatch2922From0To84 residualBatch2922From84To210 rfl rfl

private theorem residualBatch2922From252To336 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 84 = true :=
  Projected.append_exact (start := 252) (middle := 294) (a := 42) (b := 42) (total := 84)
    batch2922Part006 batch2922Part007 rfl rfl

private theorem residualBatch2922From210To336 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 126 = true :=
  Projected.append_exact (start := 210) (middle := 252) (a := 42) (b := 84) (total := 126)
    batch2922Part005 residualBatch2922From252To336 rfl rfl

private theorem residualBatch2922From378To437 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 59 = true :=
  Projected.append_exact (start := 378) (middle := 420) (a := 42) (b := 17) (total := 59)
    batch2922Part009 batch2922Part010 rfl rfl

private theorem residualBatch2922From336To437 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 336 101 = true :=
  Projected.append_exact (start := 336) (middle := 378) (a := 42) (b := 59) (total := 101)
    batch2922Part008 residualBatch2922From378To437 rfl rfl

private theorem residualBatch2922From210To437 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 227 = true :=
  Projected.append_exact (start := 210) (middle := 336) (a := 126) (b := 101) (total := 227)
    residualBatch2922From210To336 residualBatch2922From336To437 rfl rfl

theorem residualBatch2922 :
    Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 0 437 = true :=
  Projected.append_exact (start := 0) (middle := 210) (a := 210) (b := 227) (total := 437)
    residualBatch2922From0To210 residualBatch2922From210To437 rfl rfl

end Levine.BookPair.IntegerChecks
