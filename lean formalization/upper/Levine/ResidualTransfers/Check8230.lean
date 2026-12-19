import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8230Part000
import Levine.BookPriceWindows.Row8230Part001
import Levine.BookPriceWindows.Row8230Part002
import Levine.BookPriceWindows.Row8230Part003
import Levine.BookPriceWindows.Row8230Part004
import Levine.BookPriceWindows.Row8230Part005
import Levine.ResidualTransfers.Tree8230
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8230

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 20,784 numerical tickets is checked in a bounded window.
private theorem from256To768 : Projected.batch 9 2 base ledger 16 256 512 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 256) (total := 512)
    batch8230Part001 batch8230Part002 rfl rfl

private theorem from0To768 : Projected.batch 9 2 base ledger 16 0 768 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 512) (total := 768)
    batch8230Part000 from256To768 rfl rfl

private theorem from1024To1299 : Projected.batch 9 2 base ledger 16 1024 275 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 19) (total := 275)
    batch8230Part004 batch8230Part005 rfl rfl

private theorem from768To1299 : Projected.batch 9 2 base ledger 16 768 531 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 275) (total := 531)
    batch8230Part003 from1024To1299 rfl rfl

theorem arithmetic : Projected.batch 9 2 base ledger 16 0 1299 = true :=
  Projected.append_exact (start := 0) (middle := 768) (a := 768) (b := 531) (total := 1299)
    from0To768 from768To1299 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8230
