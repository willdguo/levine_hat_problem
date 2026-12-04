import Levine.BookPriceWindows.Row0024Part000
import Levine.BookPriceWindows.Row0024Part001
import Levine.BookPriceWindows.Row0024Part002
import Levine.BookPriceWindows.Row0024Part003
import Levine.BookPriceWindows.Row0024Part004
import Levine.BookPriceWindows.Row0024Part005
import Levine.BookPriceWindows.Row0024Part006
import Levine.BookPriceWindows.Row0024Part007
import Levine.BookPriceWindows.Row0024Part008
import Levine.BookPriceWindows.Row0024Part009
import Levine.ResidualTransfers.Tree0024
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0024

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 39,680 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 9 0 base ledger 16 0 2480 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0024Part000 batch0024Part001) (Projected.append_batch batch0024Part002 (Projected.append_batch batch0024Part003 batch0024Part004))) (Projected.append_batch (Projected.append_batch batch0024Part005 batch0024Part006) (Projected.append_batch batch0024Part007 (Projected.append_batch batch0024Part008 batch0024Part009))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0024
