import Levine.ResidualTransfers.ExactAppend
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
private theorem from0To512 : Projected.batch 9 0 base ledger 16 0 512 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 256) (total := 512)
    batch0024Part000 batch0024Part001 rfl rfl

private theorem from768To1280 : Projected.batch 9 0 base ledger 16 768 512 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 256) (total := 512)
    batch0024Part003 batch0024Part004 rfl rfl

private theorem from512To1280 : Projected.batch 9 0 base ledger 16 512 768 = true :=
  Projected.append_exact (start := 512) (middle := 768) (a := 256) (b := 512) (total := 768)
    batch0024Part002 from768To1280 rfl rfl

private theorem from0To1280 : Projected.batch 9 0 base ledger 16 0 1280 = true :=
  Projected.append_exact (start := 0) (middle := 512) (a := 512) (b := 768) (total := 1280)
    from0To512 from512To1280 rfl rfl

private theorem from1280To1792 : Projected.batch 9 0 base ledger 16 1280 512 = true :=
  Projected.append_exact (start := 1280) (middle := 1536) (a := 256) (b := 256) (total := 512)
    batch0024Part005 batch0024Part006 rfl rfl

private theorem from2048To2480 : Projected.batch 9 0 base ledger 16 2048 432 = true :=
  Projected.append_exact (start := 2048) (middle := 2304) (a := 256) (b := 176) (total := 432)
    batch0024Part008 batch0024Part009 rfl rfl

private theorem from1792To2480 : Projected.batch 9 0 base ledger 16 1792 688 = true :=
  Projected.append_exact (start := 1792) (middle := 2048) (a := 256) (b := 432) (total := 688)
    batch0024Part007 from2048To2480 rfl rfl

private theorem from1280To2480 : Projected.batch 9 0 base ledger 16 1280 1200 = true :=
  Projected.append_exact (start := 1280) (middle := 1792) (a := 512) (b := 688) (total := 1200)
    from1280To1792 from1792To2480 rfl rfl

theorem arithmetic : Projected.batch 9 0 base ledger 16 0 2480 = true :=
  Projected.append_exact (start := 0) (middle := 1280) (a := 1280) (b := 1200) (total := 2480)
    from0To1280 from1280To2480 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0024
