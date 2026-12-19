import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0032Part000
import Levine.BookPriceWindows.Row0032Part001
import Levine.BookPriceWindows.Row0032Part002
import Levine.BookPriceWindows.Row0032Part003
import Levine.BookPriceWindows.Row0032Part004
import Levine.BookPriceWindows.Row0032Part005
import Levine.BookPriceWindows.Row0032Part006
import Levine.BookPriceWindows.Row0032Part007
import Levine.BookPriceWindows.Row0032Part008
import Levine.BookPriceWindows.Row0032Part009
import Levine.BookPriceWindows.Row0032Part010
import Levine.BookPriceWindows.Row0032Part011
import Levine.ResidualTransfers.Tree0032
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0032

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 46,371 numerical tickets is checked in a bounded window.
private theorem from256To768 : Projected.batch 10 0 base ledger 16 256 512 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 256) (total := 512)
    batch0032Part001 batch0032Part002 rfl rfl

private theorem from0To768 : Projected.batch 10 0 base ledger 16 0 768 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 512) (total := 768)
    batch0032Part000 from256To768 rfl rfl

private theorem from1024To1536 : Projected.batch 10 0 base ledger 16 1024 512 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 256) (total := 512)
    batch0032Part004 batch0032Part005 rfl rfl

private theorem from768To1536 : Projected.batch 10 0 base ledger 16 768 768 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 512) (total := 768)
    batch0032Part003 from1024To1536 rfl rfl

private theorem from0To1536 : Projected.batch 10 0 base ledger 16 0 1536 = true :=
  Projected.append_exact (start := 0) (middle := 768) (a := 768) (b := 768) (total := 1536)
    from0To768 from768To1536 rfl rfl

private theorem from1792To2304 : Projected.batch 10 0 base ledger 16 1792 512 = true :=
  Projected.append_exact (start := 1792) (middle := 2048) (a := 256) (b := 256) (total := 512)
    batch0032Part007 batch0032Part008 rfl rfl

private theorem from1536To2304 : Projected.batch 10 0 base ledger 16 1536 768 = true :=
  Projected.append_exact (start := 1536) (middle := 1792) (a := 256) (b := 512) (total := 768)
    batch0032Part006 from1792To2304 rfl rfl

private theorem from2560To2899 : Projected.batch 10 0 base ledger 16 2560 339 = true :=
  Projected.append_exact (start := 2560) (middle := 2816) (a := 256) (b := 83) (total := 339)
    batch0032Part010 batch0032Part011 rfl rfl

private theorem from2304To2899 : Projected.batch 10 0 base ledger 16 2304 595 = true :=
  Projected.append_exact (start := 2304) (middle := 2560) (a := 256) (b := 339) (total := 595)
    batch0032Part009 from2560To2899 rfl rfl

private theorem from1536To2899 : Projected.batch 10 0 base ledger 16 1536 1363 = true :=
  Projected.append_exact (start := 1536) (middle := 2304) (a := 768) (b := 595) (total := 1363)
    from1536To2304 from2304To2899 rfl rfl

theorem arithmetic : Projected.batch 10 0 base ledger 16 0 2899 = true :=
  Projected.append_exact (start := 0) (middle := 1536) (a := 1536) (b := 1363) (total := 2899)
    from0To1536 from1536To2899 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0032
