import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0018Part000
import Levine.BookPriceWindows.Row0018Part001
import Levine.BookPriceWindows.Row0018Part002
import Levine.ResidualTransfers.Tree0018
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0018

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 9,481 numerical tickets is checked in a bounded window.
private theorem from256To593 : Projected.batch 10 0 base ledger 16 256 337 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 81) (total := 337)
    batch0018Part001 batch0018Part002 rfl rfl

theorem arithmetic : Projected.batch 10 0 base ledger 16 0 593 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 337) (total := 593)
    batch0018Part000 from256To593 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0018
