import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0009Part000
import Levine.BookPriceWindows.Row0009Part001
import Levine.BookPriceWindows.Row0009Part002
import Levine.ResidualTransfers.Tree0009
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0009

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 4,226 numerical tickets is checked in a bounded window.
private theorem from256To529 : Projected.batch 13 0 base ledger 8 256 273 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 17) (total := 273)
    batch0009Part001 batch0009Part002 rfl rfl

theorem arithmetic : Projected.batch 13 0 base ledger 8 0 529 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 273) (total := 529)
    batch0009Part000 from256To529 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0009
