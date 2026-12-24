import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_412Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot6_412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50a949e052c4201b

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_c99f6e3d59b99a3c

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f55e7c12bae5dbbb

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f8627b76ebaed6c3

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_ae8e75c30b8c9b69

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 216
      | _ => 0

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

def addr23 : ℕ → ℕ := fun j => readGuide #[0x37000000000000000000000000000000000000000000000028000000000000000000000000000000480000003300000044000000000000000000000027000000240000000000000000000000230000002000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c000000000000000000000038000000000000003400000000000000000000000000000000000000300000004c000000000000001c0000000000000018000000000000000000000000000000000000002c000000170000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000130000001000000000000000000000000000000043000000000000000000000000000000000000000000000000000000000000003f00000000000000000000003b0000000000000000] (j % 90)

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

def addr24 : ℕ → ℕ := fun j => readGuide #[0x6c000000000000000000000000000000740000000000000000000000000000000000000058000000540000007000000000000000000000007a00000000000000640000000000000068000000000000000000000000000000500000000000000000000000600000000000000000000000780000000000000000000000000000000000000000000000000000005c00000000] (j % 37)

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

def addr26 : ℕ → ℕ := fun j => readGuide #[0x880000008400000000000000c5000000800000007c000000000000000000000000000000c4000000000000000000000000000000c00000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000000000000b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bd000000c900000000000000c800000000000000000000000000000000000000000000000000000000000000a5000000000000000000000000000000b00000000000000000000000910000008d000000ad000000000000009d00000099000000bc00000000000000a100000000000000ac000000a80000000000000085000000000000000000000000000000a40000000000000000000000b8000000000000000000000000000000000000007d000000000000000000000000000000000000000000000095000000a00000000000000000000000000000009c000000980000000000000094000000900000008c00000000] (j % 102)

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_8a315e0bab7f2203

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

def addr38 : ℕ → ℕ := fun j => match j with
      | 251 => 208
      | 2936 => 212
      | 3448 => 213
      | 3512 => 215
      | _ => 0

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_0c8f2a079f15c793

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_93ffeb8745fb4376

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9f81a3131bf34d9e

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_71577aecc9d339d0

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_8bce41bba02deb1b

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

def addr58 : ℕ → ℕ := fun j => readGuide #[0x6000000000000000c00000000000000050000000000000004000000000000000700000008] (j % 10)

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_fb4e5112f8f9d0cd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [1], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [1], addr3⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [1], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [1, 2], addr8⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [1], addr11⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [1], addr14⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1], addr16⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1, 17], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [1, 18], addr20⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [1, 18], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [1, 9, 4, 3, 19, 18, 20, 2, 21, 5, 22, 23, 13, 24], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [1, 2, 21, 5, 18, 9, 24, 25, 14, 26, 27, 4, 3, 28, 29], addr24⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [1, 2, 5, 20, 18, 21, 9, 4, 3, 30, 31, 32], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [1], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [1], addr28⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [1], addr36⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [1, 2, 18, 11, 9, 25, 4, 3, 15, 33, 5, 16, 34], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [1, 18], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [1], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [1], addr41⟩⟩
  | 50 => ⟨12, some ⟨scheme50, [1, 18], addr50⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 17, 18], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0, 1, 2, 19, 3, 20, 21, 4, 22, 23, 5, 6, 18, 24, 7, 25, 8, 26, 27, 9, 28, 29, 30, 31, 32, 33], addr52⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [3, 1, 20, 18], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [2, 1, 21, 18, 3, 4, 24, 23, 22, 9, 34, 35, 36], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [3, 1, 20, 18], addr56⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [2, 1, 21, 9, 3, 4, 34, 22, 24, 37, 38, 19, 18, 32, 10, 23, 39, 40], addr58⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [3, 1, 2, 21, 17, 4, 24, 22, 34, 23, 38, 25, 39, 41, 11, 12, 42, 5, 20, 28, 37], addr63⟩⟩
  | 64 => ⟨18, some ⟨scheme64, [1, 18], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1], [(8, 7), (7, 8), (8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_412
