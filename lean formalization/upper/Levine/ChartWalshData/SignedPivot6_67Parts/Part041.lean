import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_67Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot6_67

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

abbrev scheme4 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_acb43fe6b3eeb8c5

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8251af93c27cb012

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f8627b76ebaed6c3

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_ae8e75c30b8c9b69

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_bf90f40a728b6c9b

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_a98ce0a38c0c6511

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_589bac0bd4a0783e

def addr12 : ℕ → ℕ := fun j => match j with
      | 59 => 12290
      | _ => 0

abbrev scheme13 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_547d1dee183e8cfb

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_e1d421cc799579d2

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3c11b64cb9f4a589

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_5d1a1f20096b26f1

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_793cf3fcf9749efd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_8a315e0bab7f2203

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3893178e4d8d96bf

def addr29 : ℕ → ℕ := fun j => readGuide #[0x2400000000000000000000001800000000000000000000001c00000000000000000000000000000000000010020000000000000000000000000000000000000000000000000000000800000000000000000000002800000000000000000000000c000000000000000400000000000000000000000000000030000000000000000000000000000000000000101200000000000000000000001400000000000000000000000000000020000000000000000000000010000000000000002c00000000] (j % 51)

abbrev scheme30 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32a94e5b60bea2f0

def addr30 : ℕ → ℕ := fun j => readGuide #[0x540000000000000000000000940000000000000000000000000000202e00000080000000000000000000000000000000000000007c00000000000000000000000000000000000000000000000000000000000000000000000000002006000000000000000000000000000000000000000000000000000020020000000000000000000000000000000000000000000000000000000000000034000000000000000000000078000000000000000000000000000000740000000000000000000020320000000000000000000000380000006c000000000000000000000000000000000000000000000000000000500000000000000040000000000000000000000000000000000000000000000068000000880000000000000000000000000000005c0000000000000070000000000000004400000000000000000000000000000058000000000000201e00000064000000000000000000000000000000900000003c000000000000000000000000000000000000000000000048000000000000000000000000000000000000000000000000000000980000000000000084000000000000000000000000000000000000000000000000000000000000000000000000000000000000008c000000000000100600000000000000000000000000000000000000000000004c00000000000000000000000000000000000000000000000000000000000000600000000000000000] (j % 133)

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

def addr31 : ℕ → ℕ := fun j => readGuide #[0xd000000000000000c400000000000000e40000000000000000000000d800000000000000000000000000000000000000a0000000b8000000000000000000000000000000c0000000000000009c000000cc00000000000000000000000000000000000000000000000000000000000000e0000000c80000000000000000000000a40000000000000000000000000000000000000000000000000000000000000000000000d4000000000000000000000000000000000000000000000000000000000000000000000000000000bc000000a80000000000000000000000000000000000000000000000e800000000000000b000000000000000000000200a000000b4000000dc000000ac] (j % 67)

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

def addr32 : ℕ → ℕ := fun j => readGuide #[0x16c00000130000000000000000000000000000000000000000000000000000001040000000000000000000001480000000000000000000000000000000000000000000000000000011c00000000000000000000000000000000000000f4000000fc000000000000000000000114000000000000202200000000000000000000000000000110000000000000000000000000000000000000000000000000000000ec000000000000010c00000000000000000000000000000144000000000000000000000000000000f00000000000000000000000000000201200000000000001540000000000000000000000000000015000000000000000000000000000000000000001680000000000000000000000000000000000000164000001380000000000000000000000000000000000000000000001600000015c00000000000000000000011800000000000000000000012c0000010000000134000000000000012400000000000000f800000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100e00000000000000000000013c00000000000000000000200e00000158000000000000000000000000000000000000012800000000000000000000202600000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000108000000000000000000000000000000000000000000002016000000000000000000000000000000000000000000000000000000000000014c] (j % 148)

abbrev scheme33 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_de8d179a944a7f7d

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5eaea70aa3476ec

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9a7bd2f40b8b4bf8

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c1d3d2235859bc2e

def addr37 : ℕ → ℕ := fun j => readGuide #[0x1a00000000000000000000001d00000000000000000000000000000000000000000000000000000019c00000000000001980000000000000000000000000000000000000174000000000000000000000000000000000000017000000000000000000000000000000000000000000000000000000194000000000000100a0000000000000000000000000000000000000000000001cc000000000000000000000000000001c80000000000000000000001c4000000000000000000000000000001c000000000000001a8000001bc000001b800000000000001a4000001d4000001900000000000000000000000000000000000000000000001b400000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000001ac0000018c0000018800000000000000000000000000000000000001840000000000000000000001800000000000000000000001780000017c000000000000201a00000000] (j % 99)

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_0c8f2a079f15c793

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_93ffeb8745fb4376

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3ce8454a6dbfbcd5

def addr42 : ℕ → ℕ := fun j => match j with
      | 691 => 472
      | 697 => 476
      | 1963 => 480
      | _ => 0

abbrev scheme43 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32df1a1fc81ee662

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_709d807bfb60e5b9

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_feff5560ef495726

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_520c750c4cb46653

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_1243c8aca172f038

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_67f295c6df6000a9

def addr48 : ℕ → ℕ := fun j => readGuide #[0x224000020360000022000000000000000000000000000000218000002140000000000000000000002000000000000000000000001e800000210000001fc0000202a000001f800000000000001e4000000000000020c000000000000000000000000000001f400000000000000000000000000000000000001f00000000000000000000002080000000000000000000000000000000000000000000002040000000000000000000001ec00000000000000000000021c000000000000022800000000000000000000000000000000000000000000000000000000] (j % 57)

abbrev scheme49 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_cd88204cef2a2bfb

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9f81a3131bf34d9e

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_be21c50ab7491dc1

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_71577aecc9d339d0

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_8bce41bba02deb1b

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_23de92493b697418

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_7dc9624c9ff6f5d6

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_51023a6fc0b0b072

def addr60 : ℕ → ℕ := fun j => match j with
      | 158489 => 2
      | _ => 0

abbrev scheme61 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_86b11c1d9b7f7535

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_339f0a22cb50d96e

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_fb4e5112f8f9d0cd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_0900035163e1c441

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [0], addr3⟩⟩
  | 4 => ⟨6, some ⟨scheme4, [0], addr4⟩⟩
  | 5 => ⟨6, some ⟨scheme5, [0], addr5⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [0], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [0], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [0], addr8⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [0], addr9⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [0], addr10⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [0], addr11⟩⟩
  | 12 => ⟨6, some ⟨scheme12, [2, 0], addr12⟩⟩
  | 13 => ⟨6, some ⟨scheme13, [0], addr13⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [0], addr14⟩⟩
  | 15 => ⟨6, some ⟨scheme15, [0], addr15⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [0, 19, 20], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [0, 19, 11], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [0, 19], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [0, 21, 22], addr20⟩⟩
  | 21 => ⟨12, some ⟨scheme21, [0, 19], addr21⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [0, 21], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [0, 19, 2], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [0, 19, 22], addr25⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [0, 19], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [0, 19], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [0, 19], addr28⟩⟩
  | 29 => ⟨12, some ⟨scheme29, [0, 5, 12, 19, 9, 2, 13, 23, 1, 24, 25, 26], addr29⟩⟩
  | 30 => ⟨12, some ⟨scheme30, [0, 1, 23, 13, 27, 2, 28, 21, 3, 5, 25, 14], addr30⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [0, 1, 23, 13, 10, 21, 2, 15, 29, 5, 25, 16, 30, 31, 32, 33, 34], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [2, 0, 25, 1, 21, 23, 28, 24, 17, 35, 15, 5, 36, 37, 38], addr32⟩⟩
  | 33 => ⟨12, some ⟨scheme33, [0, 19], addr33⟩⟩
  | 34 => ⟨12, some ⟨scheme34, [0, 22, 19], addr34⟩⟩
  | 35 => ⟨12, some ⟨scheme35, [0, 21], addr35⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [0, 19], addr36⟩⟩
  | 37 => ⟨12, some ⟨scheme37, [0, 1, 2, 39, 23, 25, 28, 15, 12, 40, 3, 5, 13, 21, 41], addr37⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [0], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [0], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [0, 19], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [0, 19], addr41⟩⟩
  | 42 => ⟨12, some ⟨scheme42, [0, 2, 19, 1, 23, 13, 26, 42, 25, 24, 18], addr42⟩⟩
  | 43 => ⟨12, some ⟨scheme43, [0, 19], addr43⟩⟩
  | 44 => ⟨12, some ⟨scheme44, [0, 20], addr44⟩⟩
  | 45 => ⟨12, some ⟨scheme45, [0, 33], addr45⟩⟩
  | 46 => ⟨12, some ⟨scheme46, [0, 19], addr46⟩⟩
  | 47 => ⟨12, some ⟨scheme47, [0, 19, 22], addr47⟩⟩
  | 48 => ⟨12, some ⟨scheme48, [2, 0, 3, 1, 28, 23, 13, 25, 21, 43, 39, 44], addr48⟩⟩
  | 49 => ⟨12, some ⟨scheme49, [0, 19], addr49⟩⟩
  | 50 => ⟨12, some ⟨scheme50, [0, 2], addr50⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [19, 0], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0, 19], addr52⟩⟩
  | 53 => ⟨18, some ⟨scheme53, [0, 1, 19, 2, 3, 20, 21, 4, 5, 22, 23], addr53⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [1, 19, 0, 20, 2, 21, 3, 4, 6], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [1, 19, 0, 3, 21, 2, 5, 24, 20, 25], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [1, 19, 0, 2, 21, 3, 20, 26, 6, 7], addr56⟩⟩
  | 57 => ⟨18, some ⟨scheme57, [19, 0], addr57⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [19, 0], addr58⟩⟩
  | 59 => ⟨18, some ⟨scheme59, [1, 19, 0, 21, 20, 2, 27, 28, 5, 8], addr59⟩⟩
  | 60 => ⟨18, some ⟨scheme60, [1, 19, 0, 21, 2, 3, 5, 29, 30, 27, 9], addr60⟩⟩
  | 61 => ⟨18, some ⟨scheme61, [19, 0], addr61⟩⟩
  | 62 => ⟨18, some ⟨scheme62, [19, 0], addr62⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [19, 0], addr63⟩⟩
  | 64 => ⟨18, some ⟨scheme64, [19, 0], addr64⟩⟩
  | 65 => ⟨18, some ⟨scheme65, [1, 19, 0, 3, 20, 30, 4, 21, 10], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

end Levine.ChartWalshPrice.SignedPivot6_67
