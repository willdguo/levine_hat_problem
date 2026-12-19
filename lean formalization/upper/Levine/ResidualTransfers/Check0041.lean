import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0041Part000
import Levine.BookPriceWindows.Row0041Part001
import Levine.BookPriceWindows.Row0041Part002
import Levine.ResidualTransfers.Tree0041
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0041

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 10,631 numerical tickets is checked in a bounded window.
private theorem from256To665 : Projected.batch 11 0 base ledger 16 256 409 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 153) (total := 409)
    batch0041Part001 batch0041Part002 rfl rfl

theorem arithmetic : Projected.batch 11 0 base ledger 16 0 665 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 409) (total := 665)
    batch0041Part000 from256To665 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0041
