import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0015Part000
import Levine.BookPriceWindows.Row0015Part001
import Levine.BookPriceWindows.Row0015Part002
import Levine.BookPriceWindows.Row0015Part003
import Levine.BookPriceWindows.Row0015Part004
import Levine.BookPriceWindows.Row0015Part005
import Levine.BookPriceWindows.Row0015Part006
import Levine.BookPriceWindows.Row0015Part007
import Levine.BookPriceWindows.Row0015Part008
import Levine.BookPriceWindows.Row0015Part009
import Levine.BookPriceWindows.Row0015Part010
import Levine.BookPriceWindows.Row0015Part011
import Levine.BookPriceWindows.Row0015Part012
import Levine.ResidualTransfers.Tree0015
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0015

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 49,746 numerical tickets is checked in a bounded window.
private theorem from256To768 : Projected.batch 9 0 base ledger 16 256 512 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 256) (total := 512)
    batch0015Part001 batch0015Part002 rfl rfl

private theorem from0To768 : Projected.batch 9 0 base ledger 16 0 768 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 512) (total := 768)
    batch0015Part000 from256To768 rfl rfl

private theorem from1024To1536 : Projected.batch 9 0 base ledger 16 1024 512 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 256) (total := 512)
    batch0015Part004 batch0015Part005 rfl rfl

private theorem from768To1536 : Projected.batch 9 0 base ledger 16 768 768 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 512) (total := 768)
    batch0015Part003 from1024To1536 rfl rfl

private theorem from0To1536 : Projected.batch 9 0 base ledger 16 0 1536 = true :=
  Projected.append_exact (start := 0) (middle := 768) (a := 768) (b := 768) (total := 1536)
    from0To768 from768To1536 rfl rfl

private theorem from1792To2304 : Projected.batch 9 0 base ledger 16 1792 512 = true :=
  Projected.append_exact (start := 1792) (middle := 2048) (a := 256) (b := 256) (total := 512)
    batch0015Part007 batch0015Part008 rfl rfl

private theorem from1536To2304 : Projected.batch 9 0 base ledger 16 1536 768 = true :=
  Projected.append_exact (start := 1536) (middle := 1792) (a := 256) (b := 512) (total := 768)
    batch0015Part006 from1792To2304 rfl rfl

private theorem from2304To2816 : Projected.batch 9 0 base ledger 16 2304 512 = true :=
  Projected.append_exact (start := 2304) (middle := 2560) (a := 256) (b := 256) (total := 512)
    batch0015Part009 batch0015Part010 rfl rfl

private theorem from2816To3110 : Projected.batch 9 0 base ledger 16 2816 294 = true :=
  Projected.append_exact (start := 2816) (middle := 3072) (a := 256) (b := 38) (total := 294)
    batch0015Part011 batch0015Part012 rfl rfl

private theorem from2304To3110 : Projected.batch 9 0 base ledger 16 2304 806 = true :=
  Projected.append_exact (start := 2304) (middle := 2816) (a := 512) (b := 294) (total := 806)
    from2304To2816 from2816To3110 rfl rfl

private theorem from1536To3110 : Projected.batch 9 0 base ledger 16 1536 1574 = true :=
  Projected.append_exact (start := 1536) (middle := 2304) (a := 768) (b := 806) (total := 1574)
    from1536To2304 from2304To3110 rfl rfl

theorem arithmetic : Projected.batch 9 0 base ledger 16 0 3110 = true :=
  Projected.append_exact (start := 0) (middle := 1536) (a := 1536) (b := 1574) (total := 3110)
    from0To1536 from1536To3110 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0015
