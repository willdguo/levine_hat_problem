import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_437Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot6_437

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

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

def addr14 : ℕ → ℕ := fun j => match j with
      | 48 => 322
      | _ => 0

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

def addr19 : ℕ → ℕ := fun j => match j with
      | 2565 => 7
      | 2821 => 14
      | _ => 0

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

def addr26 : ℕ → ℕ := fun j => readGuide #[0x230000002a0000000000000000000000380000001500000000000000310000001c] (j % 11)

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

def addr36 : ℕ → ℕ := fun j => match j with
      | 1790 => 63
      | 2446 => 70
      | 3257 => 77
      | 3613 => 71
      | _ => 0

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

def addr38 : ℕ → ℕ := fun j => match j with
      | 243 => 84
      | 3005 => 91
      | _ => 0

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

def addr39 : ℕ → ℕ := fun j => readGuide #[0x9a000000730000007000000000000000a4000000a1000000810000007e000000000000000000000000000000000000000000000000000000000000000000000000000000000000008f0000008c0000006500000062000000000000009600000093000000000000000000000000000000000000000000000078000000770000000000000000000000000000000000000000000000860000006a00000000000000000000009c000000710000007200000000000000a2000000a30000007f000000800000008500000069000000000000009d] (j % 53)

abbrev scheme40 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_0c8f2a079f15c793

def addr40 : ℕ → ℕ := fun j => readGuide #[0xaf000000ad000000ab00000000000000ac000000a8000000b4000000b600000000000000b30000000000000000000000b200000000] (j % 15)

abbrev scheme41 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_93ffeb8745fb4376

def addr41 : ℕ → ℕ := fun j => readGuide #[0x10a0000011f00000000000000000000000000000000000000c4000001030000013b000000f40000000000000000000000000000000000000000000000d20000000000000000000000e70000012600000000000000000000000000000134000000000000011800000000000000f500000000000000cb0000012d00000000000000e000000000000000bd000000ca0000000000000000000000d90000011100000000000000ee0000000000000000000000000000000000000000000000ed000000d100000000000000fc] (j % 51)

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

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [9], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [9], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [9], addr3⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [1], addr6⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [1], addr8⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [1], addr11⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [1], addr14⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1], addr16⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1, 13, 14, 15], addr19⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [1], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [1, 6, 16], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [1, 6], addr24⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [1, 2, 16, 6, 15, 13, 14], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [1, 13], addr27⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [1, 14, 16, 15, 17], addr36⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [1, 9, 16, 3, 14, 6, 7], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [1, 18, 19, 20, 21, 10, 11], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [1, 9, 16, 5, 22, 23], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [1, 20, 13, 14, 24, 2, 7, 15, 18, 12], addr41⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 13, 14, 15, 16, 2, 17, 18], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0, 1, 14, 3, 19, 20, 4, 21, 22, 2, 5, 23, 24], addr52⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [3, 1, 14, 21, 25, 2, 17], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [3, 1, 14, 2, 22, 19, 6, 20, 15, 7, 26, 27], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [3, 1, 22, 14, 27, 21, 25, 28, 29], addr56⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [3, 1, 14, 19, 26, 22, 25, 21, 30, 31, 8], addr58⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [3, 1, 31, 22, 18, 25, 15, 6, 19], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x9]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1], [(8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_437
