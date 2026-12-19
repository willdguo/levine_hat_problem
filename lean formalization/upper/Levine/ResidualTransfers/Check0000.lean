import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0000Part000
import Levine.BookPriceWindows.Row0000Part001
import Levine.BookPriceWindows.Row0000Part002
import Levine.BookPriceWindows.Row0000Part003
import Levine.BookPriceWindows.Row0000Part004
import Levine.BookPriceWindows.Row0000Part005
import Levine.BookPriceWindows.Row0000Part006
import Levine.BookPriceWindows.Row0000Part007
import Levine.BookPriceWindows.Row0000Part008
import Levine.BookPriceWindows.Row0000Part009
import Levine.BookPriceWindows.Row0000Part010
import Levine.BookPriceWindows.Row0000Part011
import Levine.BookPriceWindows.Row0000Part012
import Levine.BookPriceWindows.Row0000Part013
import Levine.BookPriceWindows.Row0000Part014
import Levine.BookPriceWindows.Row0000Part015
import Levine.BookPriceWindows.Row0000Part016
import Levine.BookPriceWindows.Row0000Part017
import Levine.BookPriceWindows.Row0000Part018
import Levine.BookPriceWindows.Row0000Part019
import Levine.BookPriceWindows.Row0000Part020
import Levine.BookPriceWindows.Row0000Part021
import Levine.BookPriceWindows.Row0000Part022
import Levine.BookPriceWindows.Row0000Part023
import Levine.ResidualTransfers.Tree0000
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0000

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 94,871 numerical tickets is checked in a bounded window.
private theorem from256To768 : Projected.batch 9 0 base ledger 16 256 512 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 256) (total := 512)
    batch0000Part001 batch0000Part002 rfl rfl

private theorem from0To768 : Projected.batch 9 0 base ledger 16 0 768 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 512) (total := 768)
    batch0000Part000 from256To768 rfl rfl

private theorem from1024To1536 : Projected.batch 9 0 base ledger 16 1024 512 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 256) (total := 512)
    batch0000Part004 batch0000Part005 rfl rfl

private theorem from768To1536 : Projected.batch 9 0 base ledger 16 768 768 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 512) (total := 768)
    batch0000Part003 from1024To1536 rfl rfl

private theorem from0To1536 : Projected.batch 9 0 base ledger 16 0 1536 = true :=
  Projected.append_exact (start := 0) (middle := 768) (a := 768) (b := 768) (total := 1536)
    from0To768 from768To1536 rfl rfl

private theorem from1792To2304 : Projected.batch 9 0 base ledger 16 1792 512 = true :=
  Projected.append_exact (start := 1792) (middle := 2048) (a := 256) (b := 256) (total := 512)
    batch0000Part007 batch0000Part008 rfl rfl

private theorem from1536To2304 : Projected.batch 9 0 base ledger 16 1536 768 = true :=
  Projected.append_exact (start := 1536) (middle := 1792) (a := 256) (b := 512) (total := 768)
    batch0000Part006 from1792To2304 rfl rfl

private theorem from2560To3072 : Projected.batch 9 0 base ledger 16 2560 512 = true :=
  Projected.append_exact (start := 2560) (middle := 2816) (a := 256) (b := 256) (total := 512)
    batch0000Part010 batch0000Part011 rfl rfl

private theorem from2304To3072 : Projected.batch 9 0 base ledger 16 2304 768 = true :=
  Projected.append_exact (start := 2304) (middle := 2560) (a := 256) (b := 512) (total := 768)
    batch0000Part009 from2560To3072 rfl rfl

private theorem from1536To3072 : Projected.batch 9 0 base ledger 16 1536 1536 = true :=
  Projected.append_exact (start := 1536) (middle := 2304) (a := 768) (b := 768) (total := 1536)
    from1536To2304 from2304To3072 rfl rfl

private theorem from0To3072 : Projected.batch 9 0 base ledger 16 0 3072 = true :=
  Projected.append_exact (start := 0) (middle := 1536) (a := 1536) (b := 1536) (total := 3072)
    from0To1536 from1536To3072 rfl rfl

private theorem from3328To3840 : Projected.batch 9 0 base ledger 16 3328 512 = true :=
  Projected.append_exact (start := 3328) (middle := 3584) (a := 256) (b := 256) (total := 512)
    batch0000Part013 batch0000Part014 rfl rfl

private theorem from3072To3840 : Projected.batch 9 0 base ledger 16 3072 768 = true :=
  Projected.append_exact (start := 3072) (middle := 3328) (a := 256) (b := 512) (total := 768)
    batch0000Part012 from3328To3840 rfl rfl

private theorem from4096To4608 : Projected.batch 9 0 base ledger 16 4096 512 = true :=
  Projected.append_exact (start := 4096) (middle := 4352) (a := 256) (b := 256) (total := 512)
    batch0000Part016 batch0000Part017 rfl rfl

private theorem from3840To4608 : Projected.batch 9 0 base ledger 16 3840 768 = true :=
  Projected.append_exact (start := 3840) (middle := 4096) (a := 256) (b := 512) (total := 768)
    batch0000Part015 from4096To4608 rfl rfl

private theorem from3072To4608 : Projected.batch 9 0 base ledger 16 3072 1536 = true :=
  Projected.append_exact (start := 3072) (middle := 3840) (a := 768) (b := 768) (total := 1536)
    from3072To3840 from3840To4608 rfl rfl

private theorem from4864To5376 : Projected.batch 9 0 base ledger 16 4864 512 = true :=
  Projected.append_exact (start := 4864) (middle := 5120) (a := 256) (b := 256) (total := 512)
    batch0000Part019 batch0000Part020 rfl rfl

private theorem from4608To5376 : Projected.batch 9 0 base ledger 16 4608 768 = true :=
  Projected.append_exact (start := 4608) (middle := 4864) (a := 256) (b := 512) (total := 768)
    batch0000Part018 from4864To5376 rfl rfl

private theorem from5632To5930 : Projected.batch 9 0 base ledger 16 5632 298 = true :=
  Projected.append_exact (start := 5632) (middle := 5888) (a := 256) (b := 42) (total := 298)
    batch0000Part022 batch0000Part023 rfl rfl

private theorem from5376To5930 : Projected.batch 9 0 base ledger 16 5376 554 = true :=
  Projected.append_exact (start := 5376) (middle := 5632) (a := 256) (b := 298) (total := 554)
    batch0000Part021 from5632To5930 rfl rfl

private theorem from4608To5930 : Projected.batch 9 0 base ledger 16 4608 1322 = true :=
  Projected.append_exact (start := 4608) (middle := 5376) (a := 768) (b := 554) (total := 1322)
    from4608To5376 from5376To5930 rfl rfl

private theorem from3072To5930 : Projected.batch 9 0 base ledger 16 3072 2858 = true :=
  Projected.append_exact (start := 3072) (middle := 4608) (a := 1536) (b := 1322) (total := 2858)
    from3072To4608 from4608To5930 rfl rfl

theorem arithmetic : Projected.batch 9 0 base ledger 16 0 5930 = true :=
  Projected.append_exact (start := 0) (middle := 3072) (a := 3072) (b := 2858) (total := 5930)
    from0To3072 from3072To5930 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0000
