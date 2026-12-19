import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8228Part000
import Levine.BookPriceWindows.Row8228Part001
import Levine.BookPriceWindows.Row8228Part002
import Levine.BookPriceWindows.Row8228Part003
import Levine.BookPriceWindows.Row8228Part004
import Levine.ResidualTransfers.Tree8228
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8228

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 20,116 numerical tickets is checked in a bounded window.
private theorem from0To512 : Projected.batch 9 2 base ledger 16 0 512 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 256) (total := 512)
    batch8228Part000 batch8228Part001 rfl rfl

private theorem from768To1258 : Projected.batch 9 2 base ledger 16 768 490 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 234) (total := 490)
    batch8228Part003 batch8228Part004 rfl rfl

private theorem from512To1258 : Projected.batch 9 2 base ledger 16 512 746 = true :=
  Projected.append_exact (start := 512) (middle := 768) (a := 256) (b := 490) (total := 746)
    batch8228Part002 from768To1258 rfl rfl

theorem arithmetic : Projected.batch 9 2 base ledger 16 0 1258 = true :=
  Projected.append_exact (start := 0) (middle := 512) (a := 512) (b := 746) (total := 1258)
    from0To512 from512To1258 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8228
