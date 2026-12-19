import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0034Part000
import Levine.BookPriceWindows.Row0034Part001
import Levine.ResidualTransfers.Tree0034
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0034

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 4,668 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 10 0 base ledger 16 0 292 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 36) (total := 292)
    batch0034Part000 batch0034Part001 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0034
