import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8227Part000
import Levine.BookPriceWindows.Row8227Part001
import Levine.BookPriceWindows.Row8227Part002
import Levine.BookPriceWindows.Row8227Part003
import Levine.BookPriceWindows.Row8227Part004
import Levine.BookPriceWindows.Row8227Part005
import Levine.BookPriceWindows.Row8227Part006
import Levine.BookPriceWindows.Row8227Part007
import Levine.BookPriceWindows.Row8227Part008
import Levine.BookPriceWindows.Row8227Part009
import Levine.BookPriceWindows.Row8227Part010
import Levine.BookPriceWindows.Row8227Part011
import Levine.BookPriceWindows.Row8227Part012
import Levine.BookPriceWindows.Row8227Part013
import Levine.BookPriceWindows.Row8227Part014
import Levine.BookPriceWindows.Row8227Part015
import Levine.BookPriceWindows.Row8227Part016
import Levine.BookPriceWindows.Row8227Part017
import Levine.BookPriceWindows.Row8227Part018
import Levine.BookPriceWindows.Row8227Part019
import Levine.BookPriceWindows.Row8227Part020
import Levine.BookPriceWindows.Row8227Part021
import Levine.BookPriceWindows.Row8227Part022
import Levine.BookPriceWindows.Row8227Part023
import Levine.BookPriceWindows.Row8227Part024
import Levine.ResidualTransfers.Tree8227
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8227

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 100,916 numerical tickets is checked in a bounded window.
private theorem from256To768 : Projected.batch 10 2 base ledger 16 256 512 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 256) (total := 512)
    batch8227Part001 batch8227Part002 rfl rfl

private theorem from0To768 : Projected.batch 10 2 base ledger 16 0 768 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 512) (total := 768)
    batch8227Part000 from256To768 rfl rfl

private theorem from1024To1536 : Projected.batch 10 2 base ledger 16 1024 512 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 256) (total := 512)
    batch8227Part004 batch8227Part005 rfl rfl

private theorem from768To1536 : Projected.batch 10 2 base ledger 16 768 768 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 512) (total := 768)
    batch8227Part003 from1024To1536 rfl rfl

private theorem from0To1536 : Projected.batch 10 2 base ledger 16 0 1536 = true :=
  Projected.append_exact (start := 0) (middle := 768) (a := 768) (b := 768) (total := 1536)
    from0To768 from768To1536 rfl rfl

private theorem from1792To2304 : Projected.batch 10 2 base ledger 16 1792 512 = true :=
  Projected.append_exact (start := 1792) (middle := 2048) (a := 256) (b := 256) (total := 512)
    batch8227Part007 batch8227Part008 rfl rfl

private theorem from1536To2304 : Projected.batch 10 2 base ledger 16 1536 768 = true :=
  Projected.append_exact (start := 1536) (middle := 1792) (a := 256) (b := 512) (total := 768)
    batch8227Part006 from1792To2304 rfl rfl

private theorem from2560To3072 : Projected.batch 10 2 base ledger 16 2560 512 = true :=
  Projected.append_exact (start := 2560) (middle := 2816) (a := 256) (b := 256) (total := 512)
    batch8227Part010 batch8227Part011 rfl rfl

private theorem from2304To3072 : Projected.batch 10 2 base ledger 16 2304 768 = true :=
  Projected.append_exact (start := 2304) (middle := 2560) (a := 256) (b := 512) (total := 768)
    batch8227Part009 from2560To3072 rfl rfl

private theorem from1536To3072 : Projected.batch 10 2 base ledger 16 1536 1536 = true :=
  Projected.append_exact (start := 1536) (middle := 2304) (a := 768) (b := 768) (total := 1536)
    from1536To2304 from2304To3072 rfl rfl

private theorem from0To3072 : Projected.batch 10 2 base ledger 16 0 3072 = true :=
  Projected.append_exact (start := 0) (middle := 1536) (a := 1536) (b := 1536) (total := 3072)
    from0To1536 from1536To3072 rfl rfl

private theorem from3328To3840 : Projected.batch 10 2 base ledger 16 3328 512 = true :=
  Projected.append_exact (start := 3328) (middle := 3584) (a := 256) (b := 256) (total := 512)
    batch8227Part013 batch8227Part014 rfl rfl

private theorem from3072To3840 : Projected.batch 10 2 base ledger 16 3072 768 = true :=
  Projected.append_exact (start := 3072) (middle := 3328) (a := 256) (b := 512) (total := 768)
    batch8227Part012 from3328To3840 rfl rfl

private theorem from4096To4608 : Projected.batch 10 2 base ledger 16 4096 512 = true :=
  Projected.append_exact (start := 4096) (middle := 4352) (a := 256) (b := 256) (total := 512)
    batch8227Part016 batch8227Part017 rfl rfl

private theorem from3840To4608 : Projected.batch 10 2 base ledger 16 3840 768 = true :=
  Projected.append_exact (start := 3840) (middle := 4096) (a := 256) (b := 512) (total := 768)
    batch8227Part015 from4096To4608 rfl rfl

private theorem from3072To4608 : Projected.batch 10 2 base ledger 16 3072 1536 = true :=
  Projected.append_exact (start := 3072) (middle := 3840) (a := 768) (b := 768) (total := 1536)
    from3072To3840 from3840To4608 rfl rfl

private theorem from4864To5376 : Projected.batch 10 2 base ledger 16 4864 512 = true :=
  Projected.append_exact (start := 4864) (middle := 5120) (a := 256) (b := 256) (total := 512)
    batch8227Part019 batch8227Part020 rfl rfl

private theorem from4608To5376 : Projected.batch 10 2 base ledger 16 4608 768 = true :=
  Projected.append_exact (start := 4608) (middle := 4864) (a := 256) (b := 512) (total := 768)
    batch8227Part018 from4864To5376 rfl rfl

private theorem from5376To5888 : Projected.batch 10 2 base ledger 16 5376 512 = true :=
  Projected.append_exact (start := 5376) (middle := 5632) (a := 256) (b := 256) (total := 512)
    batch8227Part021 batch8227Part022 rfl rfl

private theorem from5888To6308 : Projected.batch 10 2 base ledger 16 5888 420 = true :=
  Projected.append_exact (start := 5888) (middle := 6144) (a := 256) (b := 164) (total := 420)
    batch8227Part023 batch8227Part024 rfl rfl

private theorem from5376To6308 : Projected.batch 10 2 base ledger 16 5376 932 = true :=
  Projected.append_exact (start := 5376) (middle := 5888) (a := 512) (b := 420) (total := 932)
    from5376To5888 from5888To6308 rfl rfl

private theorem from4608To6308 : Projected.batch 10 2 base ledger 16 4608 1700 = true :=
  Projected.append_exact (start := 4608) (middle := 5376) (a := 768) (b := 932) (total := 1700)
    from4608To5376 from5376To6308 rfl rfl

private theorem from3072To6308 : Projected.batch 10 2 base ledger 16 3072 3236 = true :=
  Projected.append_exact (start := 3072) (middle := 4608) (a := 1536) (b := 1700) (total := 3236)
    from3072To4608 from4608To6308 rfl rfl

theorem arithmetic : Projected.batch 10 2 base ledger 16 0 6308 = true :=
  Projected.append_exact (start := 0) (middle := 3072) (a := 3072) (b := 3236) (total := 6308)
    from0To3072 from3072To6308 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8227
