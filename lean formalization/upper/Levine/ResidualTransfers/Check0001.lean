import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row0001Part000
import Levine.BookPriceWindows.Row0001Part001
import Levine.BookPriceWindows.Row0001Part002
import Levine.BookPriceWindows.Row0001Part003
import Levine.BookPriceWindows.Row0001Part004
import Levine.BookPriceWindows.Row0001Part005
import Levine.BookPriceWindows.Row0001Part006
import Levine.BookPriceWindows.Row0001Part007
import Levine.BookPriceWindows.Row0001Part008
import Levine.BookPriceWindows.Row0001Part009
import Levine.BookPriceWindows.Row0001Part010
import Levine.BookPriceWindows.Row0001Part011
import Levine.BookPriceWindows.Row0001Part012
import Levine.BookPriceWindows.Row0001Part013
import Levine.BookPriceWindows.Row0001Part014
import Levine.BookPriceWindows.Row0001Part015
import Levine.BookPriceWindows.Row0001Part016
import Levine.BookPriceWindows.Row0001Part017
import Levine.BookPriceWindows.Row0001Part018
import Levine.BookPriceWindows.Row0001Part019
import Levine.BookPriceWindows.Row0001Part020
import Levine.BookPriceWindows.Row0001Part021
import Levine.BookPriceWindows.Row0001Part022
import Levine.BookPriceWindows.Row0001Part023
import Levine.BookPriceWindows.Row0001Part024
import Levine.BookPriceWindows.Row0001Part025
import Levine.BookPriceWindows.Row0001Part026
import Levine.BookPriceWindows.Row0001Part027
import Levine.BookPriceWindows.Row0001Part028
import Levine.BookPriceWindows.Row0001Part029
import Levine.BookPriceWindows.Row0001Part030
import Levine.BookPriceWindows.Row0001Part031
import Levine.BookPriceWindows.Row0001Part032
import Levine.BookPriceWindows.Row0001Part033
import Levine.BookPriceWindows.Row0001Part034
import Levine.BookPriceWindows.Row0001Part035
import Levine.BookPriceWindows.Row0001Part036
import Levine.BookPriceWindows.Row0001Part037
import Levine.BookPriceWindows.Row0001Part038
import Levine.BookPriceWindows.Row0001Part039
import Levine.BookPriceWindows.Row0001Part040
import Levine.BookPriceWindows.Row0001Part041
import Levine.BookPriceWindows.Row0001Part042
import Levine.BookPriceWindows.Row0001Part043
import Levine.BookPriceWindows.Row0001Part044
import Levine.BookPriceWindows.Row0001Part045
import Levine.BookPriceWindows.Row0001Part046
import Levine.BookPriceWindows.Row0001Part047
import Levine.BookPriceWindows.Row0001Part048
import Levine.ResidualTransfers.Tree0001
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0001

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 200,597 numerical tickets is checked in a bounded window.
private theorem from256To768 : Projected.batch 10 0 base ledger 16 256 512 = true :=
  Projected.append_exact (start := 256) (middle := 512) (a := 256) (b := 256) (total := 512)
    batch0001Part001 batch0001Part002 rfl rfl

private theorem from0To768 : Projected.batch 10 0 base ledger 16 0 768 = true :=
  Projected.append_exact (start := 0) (middle := 256) (a := 256) (b := 512) (total := 768)
    batch0001Part000 from256To768 rfl rfl

private theorem from1024To1536 : Projected.batch 10 0 base ledger 16 1024 512 = true :=
  Projected.append_exact (start := 1024) (middle := 1280) (a := 256) (b := 256) (total := 512)
    batch0001Part004 batch0001Part005 rfl rfl

private theorem from768To1536 : Projected.batch 10 0 base ledger 16 768 768 = true :=
  Projected.append_exact (start := 768) (middle := 1024) (a := 256) (b := 512) (total := 768)
    batch0001Part003 from1024To1536 rfl rfl

private theorem from0To1536 : Projected.batch 10 0 base ledger 16 0 1536 = true :=
  Projected.append_exact (start := 0) (middle := 768) (a := 768) (b := 768) (total := 1536)
    from0To768 from768To1536 rfl rfl

private theorem from1792To2304 : Projected.batch 10 0 base ledger 16 1792 512 = true :=
  Projected.append_exact (start := 1792) (middle := 2048) (a := 256) (b := 256) (total := 512)
    batch0001Part007 batch0001Part008 rfl rfl

private theorem from1536To2304 : Projected.batch 10 0 base ledger 16 1536 768 = true :=
  Projected.append_exact (start := 1536) (middle := 1792) (a := 256) (b := 512) (total := 768)
    batch0001Part006 from1792To2304 rfl rfl

private theorem from2560To3072 : Projected.batch 10 0 base ledger 16 2560 512 = true :=
  Projected.append_exact (start := 2560) (middle := 2816) (a := 256) (b := 256) (total := 512)
    batch0001Part010 batch0001Part011 rfl rfl

private theorem from2304To3072 : Projected.batch 10 0 base ledger 16 2304 768 = true :=
  Projected.append_exact (start := 2304) (middle := 2560) (a := 256) (b := 512) (total := 768)
    batch0001Part009 from2560To3072 rfl rfl

private theorem from1536To3072 : Projected.batch 10 0 base ledger 16 1536 1536 = true :=
  Projected.append_exact (start := 1536) (middle := 2304) (a := 768) (b := 768) (total := 1536)
    from1536To2304 from2304To3072 rfl rfl

private theorem from0To3072 : Projected.batch 10 0 base ledger 16 0 3072 = true :=
  Projected.append_exact (start := 0) (middle := 1536) (a := 1536) (b := 1536) (total := 3072)
    from0To1536 from1536To3072 rfl rfl

private theorem from3328To3840 : Projected.batch 10 0 base ledger 16 3328 512 = true :=
  Projected.append_exact (start := 3328) (middle := 3584) (a := 256) (b := 256) (total := 512)
    batch0001Part013 batch0001Part014 rfl rfl

private theorem from3072To3840 : Projected.batch 10 0 base ledger 16 3072 768 = true :=
  Projected.append_exact (start := 3072) (middle := 3328) (a := 256) (b := 512) (total := 768)
    batch0001Part012 from3328To3840 rfl rfl

private theorem from4096To4608 : Projected.batch 10 0 base ledger 16 4096 512 = true :=
  Projected.append_exact (start := 4096) (middle := 4352) (a := 256) (b := 256) (total := 512)
    batch0001Part016 batch0001Part017 rfl rfl

private theorem from3840To4608 : Projected.batch 10 0 base ledger 16 3840 768 = true :=
  Projected.append_exact (start := 3840) (middle := 4096) (a := 256) (b := 512) (total := 768)
    batch0001Part015 from4096To4608 rfl rfl

private theorem from3072To4608 : Projected.batch 10 0 base ledger 16 3072 1536 = true :=
  Projected.append_exact (start := 3072) (middle := 3840) (a := 768) (b := 768) (total := 1536)
    from3072To3840 from3840To4608 rfl rfl

private theorem from4864To5376 : Projected.batch 10 0 base ledger 16 4864 512 = true :=
  Projected.append_exact (start := 4864) (middle := 5120) (a := 256) (b := 256) (total := 512)
    batch0001Part019 batch0001Part020 rfl rfl

private theorem from4608To5376 : Projected.batch 10 0 base ledger 16 4608 768 = true :=
  Projected.append_exact (start := 4608) (middle := 4864) (a := 256) (b := 512) (total := 768)
    batch0001Part018 from4864To5376 rfl rfl

private theorem from5632To6144 : Projected.batch 10 0 base ledger 16 5632 512 = true :=
  Projected.append_exact (start := 5632) (middle := 5888) (a := 256) (b := 256) (total := 512)
    batch0001Part022 batch0001Part023 rfl rfl

private theorem from5376To6144 : Projected.batch 10 0 base ledger 16 5376 768 = true :=
  Projected.append_exact (start := 5376) (middle := 5632) (a := 256) (b := 512) (total := 768)
    batch0001Part021 from5632To6144 rfl rfl

private theorem from4608To6144 : Projected.batch 10 0 base ledger 16 4608 1536 = true :=
  Projected.append_exact (start := 4608) (middle := 5376) (a := 768) (b := 768) (total := 1536)
    from4608To5376 from5376To6144 rfl rfl

private theorem from3072To6144 : Projected.batch 10 0 base ledger 16 3072 3072 = true :=
  Projected.append_exact (start := 3072) (middle := 4608) (a := 1536) (b := 1536) (total := 3072)
    from3072To4608 from4608To6144 rfl rfl

private theorem from0To6144 : Projected.batch 10 0 base ledger 16 0 6144 = true :=
  Projected.append_exact (start := 0) (middle := 3072) (a := 3072) (b := 3072) (total := 6144)
    from0To3072 from3072To6144 rfl rfl

private theorem from6400To6912 : Projected.batch 10 0 base ledger 16 6400 512 = true :=
  Projected.append_exact (start := 6400) (middle := 6656) (a := 256) (b := 256) (total := 512)
    batch0001Part025 batch0001Part026 rfl rfl

private theorem from6144To6912 : Projected.batch 10 0 base ledger 16 6144 768 = true :=
  Projected.append_exact (start := 6144) (middle := 6400) (a := 256) (b := 512) (total := 768)
    batch0001Part024 from6400To6912 rfl rfl

private theorem from7168To7680 : Projected.batch 10 0 base ledger 16 7168 512 = true :=
  Projected.append_exact (start := 7168) (middle := 7424) (a := 256) (b := 256) (total := 512)
    batch0001Part028 batch0001Part029 rfl rfl

private theorem from6912To7680 : Projected.batch 10 0 base ledger 16 6912 768 = true :=
  Projected.append_exact (start := 6912) (middle := 7168) (a := 256) (b := 512) (total := 768)
    batch0001Part027 from7168To7680 rfl rfl

private theorem from6144To7680 : Projected.batch 10 0 base ledger 16 6144 1536 = true :=
  Projected.append_exact (start := 6144) (middle := 6912) (a := 768) (b := 768) (total := 1536)
    from6144To6912 from6912To7680 rfl rfl

private theorem from7936To8448 : Projected.batch 10 0 base ledger 16 7936 512 = true :=
  Projected.append_exact (start := 7936) (middle := 8192) (a := 256) (b := 256) (total := 512)
    batch0001Part031 batch0001Part032 rfl rfl

private theorem from7680To8448 : Projected.batch 10 0 base ledger 16 7680 768 = true :=
  Projected.append_exact (start := 7680) (middle := 7936) (a := 256) (b := 512) (total := 768)
    batch0001Part030 from7936To8448 rfl rfl

private theorem from8704To9216 : Projected.batch 10 0 base ledger 16 8704 512 = true :=
  Projected.append_exact (start := 8704) (middle := 8960) (a := 256) (b := 256) (total := 512)
    batch0001Part034 batch0001Part035 rfl rfl

private theorem from8448To9216 : Projected.batch 10 0 base ledger 16 8448 768 = true :=
  Projected.append_exact (start := 8448) (middle := 8704) (a := 256) (b := 512) (total := 768)
    batch0001Part033 from8704To9216 rfl rfl

private theorem from7680To9216 : Projected.batch 10 0 base ledger 16 7680 1536 = true :=
  Projected.append_exact (start := 7680) (middle := 8448) (a := 768) (b := 768) (total := 1536)
    from7680To8448 from8448To9216 rfl rfl

private theorem from6144To9216 : Projected.batch 10 0 base ledger 16 6144 3072 = true :=
  Projected.append_exact (start := 6144) (middle := 7680) (a := 1536) (b := 1536) (total := 3072)
    from6144To7680 from7680To9216 rfl rfl

private theorem from9472To9984 : Projected.batch 10 0 base ledger 16 9472 512 = true :=
  Projected.append_exact (start := 9472) (middle := 9728) (a := 256) (b := 256) (total := 512)
    batch0001Part037 batch0001Part038 rfl rfl

private theorem from9216To9984 : Projected.batch 10 0 base ledger 16 9216 768 = true :=
  Projected.append_exact (start := 9216) (middle := 9472) (a := 256) (b := 512) (total := 768)
    batch0001Part036 from9472To9984 rfl rfl

private theorem from10240To10752 : Projected.batch 10 0 base ledger 16 10240 512 = true :=
  Projected.append_exact (start := 10240) (middle := 10496) (a := 256) (b := 256) (total := 512)
    batch0001Part040 batch0001Part041 rfl rfl

private theorem from9984To10752 : Projected.batch 10 0 base ledger 16 9984 768 = true :=
  Projected.append_exact (start := 9984) (middle := 10240) (a := 256) (b := 512) (total := 768)
    batch0001Part039 from10240To10752 rfl rfl

private theorem from9216To10752 : Projected.batch 10 0 base ledger 16 9216 1536 = true :=
  Projected.append_exact (start := 9216) (middle := 9984) (a := 768) (b := 768) (total := 1536)
    from9216To9984 from9984To10752 rfl rfl

private theorem from11008To11520 : Projected.batch 10 0 base ledger 16 11008 512 = true :=
  Projected.append_exact (start := 11008) (middle := 11264) (a := 256) (b := 256) (total := 512)
    batch0001Part043 batch0001Part044 rfl rfl

private theorem from10752To11520 : Projected.batch 10 0 base ledger 16 10752 768 = true :=
  Projected.append_exact (start := 10752) (middle := 11008) (a := 256) (b := 512) (total := 768)
    batch0001Part042 from11008To11520 rfl rfl

private theorem from11520To12032 : Projected.batch 10 0 base ledger 16 11520 512 = true :=
  Projected.append_exact (start := 11520) (middle := 11776) (a := 256) (b := 256) (total := 512)
    batch0001Part045 batch0001Part046 rfl rfl

private theorem from12032To12538 : Projected.batch 10 0 base ledger 16 12032 506 = true :=
  Projected.append_exact (start := 12032) (middle := 12288) (a := 256) (b := 250) (total := 506)
    batch0001Part047 batch0001Part048 rfl rfl

private theorem from11520To12538 : Projected.batch 10 0 base ledger 16 11520 1018 = true :=
  Projected.append_exact (start := 11520) (middle := 12032) (a := 512) (b := 506) (total := 1018)
    from11520To12032 from12032To12538 rfl rfl

private theorem from10752To12538 : Projected.batch 10 0 base ledger 16 10752 1786 = true :=
  Projected.append_exact (start := 10752) (middle := 11520) (a := 768) (b := 1018) (total := 1786)
    from10752To11520 from11520To12538 rfl rfl

private theorem from9216To12538 : Projected.batch 10 0 base ledger 16 9216 3322 = true :=
  Projected.append_exact (start := 9216) (middle := 10752) (a := 1536) (b := 1786) (total := 3322)
    from9216To10752 from10752To12538 rfl rfl

private theorem from6144To12538 : Projected.batch 10 0 base ledger 16 6144 6394 = true :=
  Projected.append_exact (start := 6144) (middle := 9216) (a := 3072) (b := 3322) (total := 6394)
    from6144To9216 from9216To12538 rfl rfl

theorem arithmetic : Projected.batch 10 0 base ledger 16 0 12538 = true :=
  Projected.append_exact (start := 0) (middle := 6144) (a := 6144) (b := 6394) (total := 12538)
    from0To6144 from6144To12538 rfl rfl

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0001
