import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0016Part000
import Levine.BookPriceWindows.Row0016Part001
import Levine.BookPriceWindows.Row0016Part002
import Levine.ResidualTransfers.Tree0016
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0016

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 9,418 numerical tickets is checked in a bounded window.
private theorem from256To589 : Projected.batch 10 0 base ledger 16 256 333 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 77) (total := 333)
    batch0016Part001 batch0016Part002 rfl rfl

theorem arithmetic : Projected.batch 10 0 base ledger 16 0 589 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 333) (total := 589)
    batch0016Part000 from256To589 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0016
