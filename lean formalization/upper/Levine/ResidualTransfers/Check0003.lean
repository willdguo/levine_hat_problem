import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0003Part000
import Levine.BookPriceWindows.Row0003Part001
import Levine.BookPriceWindows.Row0003Part002
import Levine.BookPriceWindows.Row0003Part003
import Levine.BookPriceWindows.Row0003Part004
import Levine.ResidualTransfers.Tree0003
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0003

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 16,813 numerical tickets is checked in a bounded window.
private theorem from0To512 : Projected.batch 10 0 base ledger 16 0 512 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 256) (total := 512)
    batch0003Part000 batch0003Part001 rfl rfl

private theorem from768To1051 : Projected.batch 10 0 base ledger 16 768 283 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 27) (total := 283)
    batch0003Part003 batch0003Part004 rfl rfl

private theorem from512To1051 : Projected.batch 10 0 base ledger 16 512 539 = true :=
  Projected.append_exact (start := 512) (middle := 768) (a := 256) (b := 283) (total := 539)
    batch0003Part002 from768To1051 rfl rfl

theorem arithmetic : Projected.batch 10 0 base ledger 16 0 1051 = true :=
  Projected.append_exact (start := 0) (middle := 512) (a := 512) (b := 539) (total := 1051)
    from0To512 from512To1051 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0003
