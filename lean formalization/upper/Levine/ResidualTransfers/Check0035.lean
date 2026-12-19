import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0035Part000
import Levine.BookPriceWindows.Row0035Part001
import Levine.BookPriceWindows.Row0035Part002
import Levine.ResidualTransfers.Tree0035
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0035

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 10,601 numerical tickets is checked in a bounded window.
private theorem from256To663 : Projected.batch 11 0 base ledger 16 256 407 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 151) (total := 407)
    batch0035Part001 batch0035Part002 rfl rfl

theorem arithmetic : Projected.batch 11 0 base ledger 16 0 663 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 407) (total := 663)
    batch0035Part000 from256To663 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0035
