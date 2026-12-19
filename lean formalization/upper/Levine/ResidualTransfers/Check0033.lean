import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0033Part000
import Levine.BookPriceWindows.Row0033Part001
import Levine.BookPriceWindows.Row0033Part002
import Levine.ResidualTransfers.Tree0033
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0033

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 9,200 numerical tickets is checked in a bounded window.
private theorem from256To575 : Projected.batch 11 0 base ledger 16 256 319 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 63) (total := 319)
    batch0033Part001 batch0033Part002 rfl rfl

theorem arithmetic : Projected.batch 11 0 base ledger 16 0 575 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 319) (total := 575)
    batch0033Part000 from256To575 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0033
