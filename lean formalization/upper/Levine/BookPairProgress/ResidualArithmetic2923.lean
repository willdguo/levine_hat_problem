import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row2923Part000
import Levine.BookPriceWindows.Row2923Part001
import Levine.BookPriceWindows.Row2923Part002
import Levine.BookPriceWindows.Row2923Part003
import Levine.BookPriceWindows.Row2923Part004
import Levine.BookPriceWindows.Row2923Part005
import Levine.BookPairClassNumbers.Part057
import Levine.BookPairPriceData.Part057
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch2923From42To126 :
    Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 84 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 42) (total := 84)
    batch2923Part001 batch2923Part002 rfl rfl

private theorem residualBatch2923From0To126 :
    Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 126 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 84) (total := 126)
    batch2923Part000 residualBatch2923From42To126 rfl rfl

private theorem residualBatch2923From168To251 :
    Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 83 = true :=
  Projected.append_exact (start := 168) (middle := 210) (a := 42) (b := 41) (total := 83)
    batch2923Part004 batch2923Part005 rfl rfl

private theorem residualBatch2923From126To251 :
    Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 125 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 83) (total := 125)
    batch2923Part003 residualBatch2923From168To251 rfl rfl

theorem residualBatch2923 :
    Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 251 = true :=
  Projected.append_exact (start := 0) (middle := 126) (a := 126) (b := 125) (total := 251)
    residualBatch2923From0To126 residualBatch2923From126To251 rfl rfl

end Levine.BookPair.IntegerChecks
