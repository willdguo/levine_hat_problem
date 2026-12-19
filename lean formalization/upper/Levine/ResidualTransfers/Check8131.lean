import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8131Part000
import Levine.BookPriceWindows.Row8131Part001
import Levine.BookPriceWindows.Row8131Part002
import Levine.BookPriceWindows.Row8131Part003
import Levine.BookPriceWindows.Row8131Part004
import Levine.BookPriceWindows.Row8131Part005
import Levine.BookPriceWindows.Row8131Part006
import Levine.BookPriceWindows.Row8131Part007
import Levine.BookPriceWindows.Row8131Part008
import Levine.BookPriceWindows.Row8131Part009
import Levine.BookPriceWindows.Row8131Part010
import Levine.BookPriceWindows.Row8131Part011
import Levine.BookPriceWindows.Row8131Part012
import Levine.BookPriceWindows.Row8131Part013
import Levine.BookPriceWindows.Row8131Part014
import Levine.BookPriceWindows.Row8131Part015
import Levine.BookPriceWindows.Row8131Part016
import Levine.BookPriceWindows.Row8131Part017
import Levine.BookPriceWindows.Row8131Part018
import Levine.BookPriceWindows.Row8131Part019
import Levine.BookPriceWindows.Row8131Part020
import Levine.BookPriceWindows.Row8131Part021
import Levine.BookPriceWindows.Row8131Part022
import Levine.BookPriceWindows.Row8131Part023
import Levine.ResidualTransfers.Tree8131
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8131

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 94,642 numerical tickets is checked in a bounded window.
private theorem from256To768 : Projected.batch 9 1 base ledger 16 256 512 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 256) (total := 512)
    batch8131Part001 batch8131Part002 rfl rfl

private theorem from0To768 : Projected.batch 9 1 base ledger 16 0 768 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 512) (total := 768)
    batch8131Part000 from256To768 rfl rfl

private theorem from1024To1536 : Projected.batch 9 1 base ledger 16 1024 512 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 256) (total := 512)
    batch8131Part004 batch8131Part005 rfl rfl

private theorem from768To1536 : Projected.batch 9 1 base ledger 16 768 768 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 512) (total := 768)
    batch8131Part003 from1024To1536 rfl rfl

private theorem from0To1536 : Projected.batch 9 1 base ledger 16 0 1536 = true :=
  Projected.append_exact (start := 0) (middle := 768) (a := 768) (b := 768) (total := 1536)
    from0To768 from768To1536 rfl rfl

private theorem from1792To2304 : Projected.batch 9 1 base ledger 16 1792 512 = true :=
  Projected.append_exact (start := 1792) (middle := 2048) (a := 256) (b := 256) (total := 512)
    batch8131Part007 batch8131Part008 rfl rfl

private theorem from1536To2304 : Projected.batch 9 1 base ledger 16 1536 768 = true :=
  Projected.append_exact (start := 1536) (middle := 1792) (a := 256) (b := 512) (total := 768)
    batch8131Part006 from1792To2304 rfl rfl

private theorem from2560To3072 : Projected.batch 9 1 base ledger 16 2560 512 = true :=
  Projected.append_exact (start := 2560) (middle := 2816) (a := 256) (b := 256) (total := 512)
    batch8131Part010 batch8131Part011 rfl rfl

private theorem from2304To3072 : Projected.batch 9 1 base ledger 16 2304 768 = true :=
  Projected.append_exact (start := 2304) (middle := 2560) (a := 256) (b := 512) (total := 768)
    batch8131Part009 from2560To3072 rfl rfl

private theorem from1536To3072 : Projected.batch 9 1 base ledger 16 1536 1536 = true :=
  Projected.append_exact (start := 1536) (middle := 2304) (a := 768) (b := 768) (total := 1536)
    from1536To2304 from2304To3072 rfl rfl

private theorem from0To3072 : Projected.batch 9 1 base ledger 16 0 3072 = true :=
  Projected.append_exact (start := 0) (middle := 1536) (a := 1536) (b := 1536) (total := 3072)
    from0To1536 from1536To3072 rfl rfl

private theorem from3328To3840 : Projected.batch 9 1 base ledger 16 3328 512 = true :=
  Projected.append_exact (start := 3328) (middle := 3584) (a := 256) (b := 256) (total := 512)
    batch8131Part013 batch8131Part014 rfl rfl

private theorem from3072To3840 : Projected.batch 9 1 base ledger 16 3072 768 = true :=
  Projected.append_exact (start := 3072) (middle := 3328) (a := 256) (b := 512) (total := 768)
    batch8131Part012 from3328To3840 rfl rfl

private theorem from4096To4608 : Projected.batch 9 1 base ledger 16 4096 512 = true :=
  Projected.append_exact (start := 4096) (middle := 4352) (a := 256) (b := 256) (total := 512)
    batch8131Part016 batch8131Part017 rfl rfl

private theorem from3840To4608 : Projected.batch 9 1 base ledger 16 3840 768 = true :=
  Projected.append_exact (start := 3840) (middle := 4096) (a := 256) (b := 512) (total := 768)
    batch8131Part015 from4096To4608 rfl rfl

private theorem from3072To4608 : Projected.batch 9 1 base ledger 16 3072 1536 = true :=
  Projected.append_exact (start := 3072) (middle := 3840) (a := 768) (b := 768) (total := 1536)
    from3072To3840 from3840To4608 rfl rfl

private theorem from4864To5376 : Projected.batch 9 1 base ledger 16 4864 512 = true :=
  Projected.append_exact (start := 4864) (middle := 5120) (a := 256) (b := 256) (total := 512)
    batch8131Part019 batch8131Part020 rfl rfl

private theorem from4608To5376 : Projected.batch 9 1 base ledger 16 4608 768 = true :=
  Projected.append_exact (start := 4608) (middle := 4864) (a := 256) (b := 512) (total := 768)
    batch8131Part018 from4864To5376 rfl rfl

private theorem from5632To5916 : Projected.batch 9 1 base ledger 16 5632 284 = true :=
  Projected.append_exact (start := 5632) (middle := 5888) (a := 256) (b := 28) (total := 284)
    batch8131Part022 batch8131Part023 rfl rfl

private theorem from5376To5916 : Projected.batch 9 1 base ledger 16 5376 540 = true :=
  Projected.append_exact (start := 5376) (middle := 5632) (a := 256) (b := 284) (total := 540)
    batch8131Part021 from5632To5916 rfl rfl

private theorem from4608To5916 : Projected.batch 9 1 base ledger 16 4608 1308 = true :=
  Projected.append_exact (start := 4608) (middle := 5376) (a := 768) (b := 540) (total := 1308)
    from4608To5376 from5376To5916 rfl rfl

private theorem from3072To5916 : Projected.batch 9 1 base ledger 16 3072 2844 = true :=
  Projected.append_exact (start := 3072) (middle := 4608) (a := 1536) (b := 1308) (total := 2844)
    from3072To4608 from4608To5916 rfl rfl

theorem arithmetic : Projected.batch 9 1 base ledger 16 0 5916 = true :=
  Projected.append_exact (start := 0) (middle := 3072) (a := 3072) (b := 2844) (total := 5916)
    from0To3072 from3072To5916 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8131
