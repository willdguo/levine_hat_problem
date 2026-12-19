import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8133Part000
import Levine.BookPriceWindows.Row8133Part001
import Levine.BookPriceWindows.Row8133Part002
import Levine.BookPriceWindows.Row8133Part003
import Levine.BookPriceWindows.Row8133Part004
import Levine.BookPriceWindows.Row8133Part005
import Levine.BookPriceWindows.Row8133Part006
import Levine.BookPriceWindows.Row8133Part007
import Levine.BookPriceWindows.Row8133Part008
import Levine.BookPriceWindows.Row8133Part009
import Levine.BookPriceWindows.Row8133Part010
import Levine.BookPriceWindows.Row8133Part011
import Levine.BookPriceWindows.Row8133Part012
import Levine.BookPriceWindows.Row8133Part013
import Levine.BookPriceWindows.Row8133Part014
import Levine.BookPriceWindows.Row8133Part015
import Levine.BookPriceWindows.Row8133Part016
import Levine.BookPriceWindows.Row8133Part017
import Levine.BookPriceWindows.Row8133Part018
import Levine.BookPriceWindows.Row8133Part019
import Levine.BookPriceWindows.Row8133Part020
import Levine.BookPriceWindows.Row8133Part021
import Levine.BookPriceWindows.Row8133Part022
import Levine.ResidualTransfers.Tree8133
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8133

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 94,097 numerical tickets is checked in a bounded window.
private theorem from0To512 : Projected.batch 10 1 base ledger 16 0 512 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 256) (total := 512)
    batch8133Part000 batch8133Part001 rfl rfl

private theorem from768To1280 : Projected.batch 10 1 base ledger 16 768 512 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 256) (total := 512)
    batch8133Part003 batch8133Part004 rfl rfl

private theorem from512To1280 : Projected.batch 10 1 base ledger 16 512 768 = true :=
  Projected.append_exact (start := 512) (middle := 768) (a := 256) (b := 512) (total := 768)
    batch8133Part002 from768To1280 rfl rfl

private theorem from0To1280 : Projected.batch 10 1 base ledger 16 0 1280 = true :=
  Projected.append_exact (start := 0) (middle := 512) (a := 512) (b := 768) (total := 1280)
    from0To512 from512To1280 rfl rfl

private theorem from1536To2048 : Projected.batch 10 1 base ledger 16 1536 512 = true :=
  Projected.append_exact (start := 1536) (middle := 1792) (a := 256) (b := 256) (total := 512)
    batch8133Part006 batch8133Part007 rfl rfl

private theorem from1280To2048 : Projected.batch 10 1 base ledger 16 1280 768 = true :=
  Projected.append_exact (start := 1280) (middle := 1536) (a := 256) (b := 512) (total := 768)
    batch8133Part005 from1536To2048 rfl rfl

private theorem from2304To2816 : Projected.batch 10 1 base ledger 16 2304 512 = true :=
  Projected.append_exact (start := 2304) (middle := 2560) (a := 256) (b := 256) (total := 512)
    batch8133Part009 batch8133Part010 rfl rfl

private theorem from2048To2816 : Projected.batch 10 1 base ledger 16 2048 768 = true :=
  Projected.append_exact (start := 2048) (middle := 2304) (a := 256) (b := 512) (total := 768)
    batch8133Part008 from2304To2816 rfl rfl

private theorem from1280To2816 : Projected.batch 10 1 base ledger 16 1280 1536 = true :=
  Projected.append_exact (start := 1280) (middle := 2048) (a := 768) (b := 768) (total := 1536)
    from1280To2048 from2048To2816 rfl rfl

private theorem from0To2816 : Projected.batch 10 1 base ledger 16 0 2816 = true :=
  Projected.append_exact (start := 0) (middle := 1280) (a := 1280) (b := 1536) (total := 2816)
    from0To1280 from1280To2816 rfl rfl

private theorem from3072To3584 : Projected.batch 10 1 base ledger 16 3072 512 = true :=
  Projected.append_exact (start := 3072) (middle := 3328) (a := 256) (b := 256) (total := 512)
    batch8133Part012 batch8133Part013 rfl rfl

private theorem from2816To3584 : Projected.batch 10 1 base ledger 16 2816 768 = true :=
  Projected.append_exact (start := 2816) (middle := 3072) (a := 256) (b := 512) (total := 768)
    batch8133Part011 from3072To3584 rfl rfl

private theorem from3840To4352 : Projected.batch 10 1 base ledger 16 3840 512 = true :=
  Projected.append_exact (start := 3840) (middle := 4096) (a := 256) (b := 256) (total := 512)
    batch8133Part015 batch8133Part016 rfl rfl

private theorem from3584To4352 : Projected.batch 10 1 base ledger 16 3584 768 = true :=
  Projected.append_exact (start := 3584) (middle := 3840) (a := 256) (b := 512) (total := 768)
    batch8133Part014 from3840To4352 rfl rfl

private theorem from2816To4352 : Projected.batch 10 1 base ledger 16 2816 1536 = true :=
  Projected.append_exact (start := 2816) (middle := 3584) (a := 768) (b := 768) (total := 1536)
    from2816To3584 from3584To4352 rfl rfl

private theorem from4608To5120 : Projected.batch 10 1 base ledger 16 4608 512 = true :=
  Projected.append_exact (start := 4608) (middle := 4864) (a := 256) (b := 256) (total := 512)
    batch8133Part018 batch8133Part019 rfl rfl

private theorem from4352To5120 : Projected.batch 10 1 base ledger 16 4352 768 = true :=
  Projected.append_exact (start := 4352) (middle := 4608) (a := 256) (b := 512) (total := 768)
    batch8133Part017 from4608To5120 rfl rfl

private theorem from5376To5882 : Projected.batch 10 1 base ledger 16 5376 506 = true :=
  Projected.append_exact (start := 5376) (middle := 5632) (a := 256) (b := 250) (total := 506)
    batch8133Part021 batch8133Part022 rfl rfl

private theorem from5120To5882 : Projected.batch 10 1 base ledger 16 5120 762 = true :=
  Projected.append_exact (start := 5120) (middle := 5376) (a := 256) (b := 506) (total := 762)
    batch8133Part020 from5376To5882 rfl rfl

private theorem from4352To5882 : Projected.batch 10 1 base ledger 16 4352 1530 = true :=
  Projected.append_exact (start := 4352) (middle := 5120) (a := 768) (b := 762) (total := 1530)
    from4352To5120 from5120To5882 rfl rfl

private theorem from2816To5882 : Projected.batch 10 1 base ledger 16 2816 3066 = true :=
  Projected.append_exact (start := 2816) (middle := 4352) (a := 1536) (b := 1530) (total := 3066)
    from2816To4352 from4352To5882 rfl rfl

theorem arithmetic : Projected.batch 10 1 base ledger 16 0 5882 = true :=
  Projected.append_exact (start := 0) (middle := 2816) (a := 2816) (b := 3066) (total := 5882)
    from0To2816 from2816To5882 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8133
