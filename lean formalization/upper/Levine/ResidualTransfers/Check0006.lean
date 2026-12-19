import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0006Part000
import Levine.BookPriceWindows.Row0006Part001
import Levine.BookPriceWindows.Row0006Part002
import Levine.BookPriceWindows.Row0006Part003
import Levine.ResidualTransfers.Tree0006
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0006

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 14,541 numerical tickets is checked in a bounded window.
private theorem from0To512 : Projected.batch 10 0 base ledger 16 0 512 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 256) (total := 512)
    batch0006Part000 batch0006Part001 rfl rfl

private theorem from512To909 : Projected.batch 10 0 base ledger 16 512 397 = true :=
  Projected.append_exact (start := 512) (middle := 768) (a := 256) (b := 141) (total := 397)
    batch0006Part002 batch0006Part003 rfl rfl

theorem arithmetic : Projected.batch 10 0 base ledger 16 0 909 = true :=
  Projected.append_exact (start := 0) (middle := 512) (a := 512) (b := 397) (total := 909)
    from0To512 from512To909 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0006
