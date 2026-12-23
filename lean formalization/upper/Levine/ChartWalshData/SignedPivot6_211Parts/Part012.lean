import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_211Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot6_211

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

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_bf90f40a728b6c9b

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_a98ce0a38c0c6511

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_e1d421cc799579d2

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

def addr19 : ℕ → ℕ := fun j => match j with
      | 2379 => 2
      | _ => 0

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

def addr22 : ℕ → ℕ := fun j => match j with
      | 2044 => 4
      | 2530 => 6
      | 2957 => 8
      | 3414 => 9
      | _ => 0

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

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

def addr31 : ℕ → ℕ := fun j => readGuide #[0xc00000010000000000000000e00000012000000000000000a] (j % 7)

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

def addr36 : ℕ → ℕ := fun j => match j with
      | 501 => 20
      | _ => 0

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

def addr38 : ℕ → ℕ := fun j => match j with
      | 437 => 22
      | _ => 0

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_0c8f2a079f15c793

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_93ffeb8745fb4376

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_709d807bfb60e5b9

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_feff5560ef495726

def addr45 : ℕ → ℕ := fun j => readGuide #[0x20000000000000000000000000000000000000001d0000000000000018000000000000001c00000000000000190000001e0000001a] (j % 15)

abbrev scheme46 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_520c750c4cb46653

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_1243c8aca172f038

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_7dc9624c9ff6f5d6

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_51023a6fc0b0b072

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_339f0a22cb50d96e

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_fb4e5112f8f9d0cd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [2], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [2], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [2], addr3⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [2], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [2], addr8⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [2], addr9⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [2], addr10⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [2], addr11⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [2], addr14⟩⟩
  | 15 => ⟨6, some ⟨scheme15, [2], addr15⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [2], addr16⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1, 12, 2, 13, 10], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1, 2, 3, 13, 12, 14, 15], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [2], addr20⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [1, 2, 13, 5, 12], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [2], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [2], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [2], addr25⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [2], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [2], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [2], addr28⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [1, 2, 13, 12, 4, 16, 6, 17, 18, 3, 19, 20, 21, 22], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [2], addr32⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [1, 2, 12, 3], addr36⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [1, 2, 13, 10], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [2], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [2], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [2], addr41⟩⟩
  | 44 => ⟨12, some ⟨scheme44, [2], addr44⟩⟩
  | 45 => ⟨12, some ⟨scheme45, [1, 2, 12, 13, 6, 11, 22, 9, 23, 24], addr45⟩⟩
  | 46 => ⟨12, some ⟨scheme46, [2], addr46⟩⟩
  | 47 => ⟨12, some ⟨scheme47, [2], addr47⟩⟩
  | 50 => ⟨12, some ⟨scheme50, [2], addr50⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 12, 2, 3, 4, 13], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [2, 12], addr52⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [4, 12, 2, 3, 1, 5, 6, 7], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [5, 12, 2, 3, 14, 15, 4], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [2, 12], addr56⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [5, 12, 3, 2, 14], addr58⟩⟩
  | 59 => ⟨18, some ⟨scheme59, [5, 12, 2, 3, 13, 1, 6, 7, 8], addr59⟩⟩
  | 60 => ⟨18, some ⟨scheme60, [2, 12], addr60⟩⟩
  | 62 => ⟨18, some ⟨scheme62, [4, 1, 12, 13, 3, 5, 14, 9], addr62⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [0, 1, 12, 5, 2, 3, 14, 6, 16, 7], addr63⟩⟩
  | 64 => ⟨18, some ⟨scheme64, [2, 12], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1], [(8, 7), (7, 8), (8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_211
