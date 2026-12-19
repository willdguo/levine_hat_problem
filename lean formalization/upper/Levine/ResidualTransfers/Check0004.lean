import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0004Part000
import Levine.BookPriceWindows.Row0004Part001
import Levine.BookPriceWindows.Row0004Part002
import Levine.BookPriceWindows.Row0004Part003
import Levine.BookPriceWindows.Row0004Part004
import Levine.BookPriceWindows.Row0004Part005
import Levine.BookPriceWindows.Row0004Part006
import Levine.BookPriceWindows.Row0004Part007
import Levine.BookPriceWindows.Row0004Part008
import Levine.BookPriceWindows.Row0004Part009
import Levine.BookPriceWindows.Row0004Part010
import Levine.BookPriceWindows.Row0004Part011
import Levine.BookPriceWindows.Row0004Part012
import Levine.BookPriceWindows.Row0004Part013
import Levine.BookPriceWindows.Row0004Part014
import Levine.BookPriceWindows.Row0004Part015
import Levine.BookPriceWindows.Row0004Part016
import Levine.ResidualTransfers.Tree0004
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0004

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 66,947 numerical tickets is checked in a bounded window.
private theorem from0To512 : Projected.batch 11 0 base ledger 16 0 512 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 256) (total := 512)
    batch0004Part000 batch0004Part001 rfl rfl

private theorem from512To1024 : Projected.batch 11 0 base ledger 16 512 512 = true :=
  Projected.append_exact (start := 512) (middle := 768) (a := 256) (b := 256) (total := 512)
    batch0004Part002 batch0004Part003 rfl rfl

private theorem from0To1024 : Projected.batch 11 0 base ledger 16 0 1024 = true :=
  Projected.append_exact (start := 0) (middle := 512) (a := 512) (b := 512) (total := 1024)
    from0To512 from512To1024 rfl rfl

private theorem from1024To1536 : Projected.batch 11 0 base ledger 16 1024 512 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 256) (total := 512)
    batch0004Part004 batch0004Part005 rfl rfl

private theorem from1536To2048 : Projected.batch 11 0 base ledger 16 1536 512 = true :=
  Projected.append_exact (start := 1536) (middle := 1792) (a := 256) (b := 256) (total := 512)
    batch0004Part006 batch0004Part007 rfl rfl

private theorem from1024To2048 : Projected.batch 11 0 base ledger 16 1024 1024 = true :=
  Projected.append_exact (start := 1024) (middle := 1536) (a := 512) (b := 512) (total := 1024)
    from1024To1536 from1536To2048 rfl rfl

private theorem from0To2048 : Projected.batch 11 0 base ledger 16 0 2048 = true :=
  Projected.append_exact (start := 0) (middle := 1024) (a := 1024) (b := 1024) (total := 2048)
    from0To1024 from1024To2048 rfl rfl

private theorem from2048To2560 : Projected.batch 11 0 base ledger 16 2048 512 = true :=
  Projected.append_exact (start := 2048) (middle := 2304) (a := 256) (b := 256) (total := 512)
    batch0004Part008 batch0004Part009 rfl rfl

private theorem from2560To3072 : Projected.batch 11 0 base ledger 16 2560 512 = true :=
  Projected.append_exact (start := 2560) (middle := 2816) (a := 256) (b := 256) (total := 512)
    batch0004Part010 batch0004Part011 rfl rfl

private theorem from2048To3072 : Projected.batch 11 0 base ledger 16 2048 1024 = true :=
  Projected.append_exact (start := 2048) (middle := 2560) (a := 512) (b := 512) (total := 1024)
    from2048To2560 from2560To3072 rfl rfl

private theorem from3072To3584 : Projected.batch 11 0 base ledger 16 3072 512 = true :=
  Projected.append_exact (start := 3072) (middle := 3328) (a := 256) (b := 256) (total := 512)
    batch0004Part012 batch0004Part013 rfl rfl

private theorem from3840To4185 : Projected.batch 11 0 base ledger 16 3840 345 = true :=
  Projected.append_exact (start := 3840) (middle := 4096) (a := 256) (b := 89) (total := 345)
    batch0004Part015 batch0004Part016 rfl rfl

private theorem from3584To4185 : Projected.batch 11 0 base ledger 16 3584 601 = true :=
  Projected.append_exact (start := 3584) (middle := 3840) (a := 256) (b := 345) (total := 601)
    batch0004Part014 from3840To4185 rfl rfl

private theorem from3072To4185 : Projected.batch 11 0 base ledger 16 3072 1113 = true :=
  Projected.append_exact (start := 3072) (middle := 3584) (a := 512) (b := 601) (total := 1113)
    from3072To3584 from3584To4185 rfl rfl

private theorem from2048To4185 : Projected.batch 11 0 base ledger 16 2048 2137 = true :=
  Projected.append_exact (start := 2048) (middle := 3072) (a := 1024) (b := 1113) (total := 2137)
    from2048To3072 from3072To4185 rfl rfl

theorem arithmetic : Projected.batch 11 0 base ledger 16 0 4185 = true :=
  Projected.append_exact (start := 0) (middle := 2048) (a := 2048) (b := 2137) (total := 4185)
    from0To2048 from2048To4185 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0004
