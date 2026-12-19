import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0008Part000
import Levine.BookPriceWindows.Row0008Part001
import Levine.BookPriceWindows.Row0008Part002
import Levine.BookPriceWindows.Row0008Part003
import Levine.BookPriceWindows.Row0008Part004
import Levine.BookPriceWindows.Row0008Part005
import Levine.ResidualTransfers.Tree0008
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0008

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 10,647 numerical tickets is checked in a bounded window.
private theorem from256To768 : Projected.batch 12 0 base ledger 8 256 512 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 256) (total := 512)
    batch0008Part001 batch0008Part002 rfl rfl

private theorem from0To768 : Projected.batch 12 0 base ledger 8 0 768 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 512) (total := 768)
    batch0008Part000 from256To768 rfl rfl

private theorem from1024To1331 : Projected.batch 12 0 base ledger 8 1024 307 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 51) (total := 307)
    batch0008Part004 batch0008Part005 rfl rfl

private theorem from768To1331 : Projected.batch 12 0 base ledger 8 768 563 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 307) (total := 563)
    batch0008Part003 from1024To1331 rfl rfl

theorem arithmetic : Projected.batch 12 0 base ledger 8 0 1331 = true :=
  Projected.append_exact (start := 0) (middle := 768) (a := 768) (b := 563) (total := 1331)
    from0To768 from768To1331 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0008
