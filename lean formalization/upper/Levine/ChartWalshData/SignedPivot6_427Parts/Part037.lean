import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_427Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot6_427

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

def addr6 : ℕ → ℕ := fun j => match j with
      | 3 => 90134
      | _ => 0

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

def addr18 : ℕ → ℕ := fun j => readGuide #[0x1700000136000000000000001a000000000000000000000000000001380000001600000000000000dc00000134000000000000000000000000000000000000000000000000000000b00000000000000000000000000000010b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b1000000000000000000000000000000000000b0170000000000000000000000dd000000000000000000000108000000000000b016000000000000001b00000000000001370000000000000000] (j % 55)

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

def addr19 : ℕ → ℕ := fun j => readGuide #[0x193000000720000000000000000000001610000016700000000000001b800000000000000000000000000000000000001bc00000000000000000000000000000000000000000000009a0000018c0000000000000000000001920000006e000001600000009e00000000000001660000018d] (j % 29)

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

def addr22 : ℕ → ℕ := fun j => readGuide #[0x1e7000001e400000000000000000000000000000000000000000000011f000001e5000001ec0000011e000002150000023e00000240000002140000000000000000000000000000000000000000000001a5000001a200000000000000000000000000000000000000000000000000000000000000000000000000000000000000f5000000f20000000000000000000001a4000001a600000000000002110000023f0000023c00000210] (j % 44)

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

def addr36 : ℕ → ℕ := fun j => readGuide #[0x2980000026f000000000000026d00000000000002710000029400000000000000000000000000000000000000000000000000000000000000000000b046000000000000026c00000000000000000000029600000000000000000000027200000268000000000000026e0000000000000000000002970000000000000000000000000000000000000000000000000000b0420000000000000269] (j % 43)

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

def addr38 : ℕ → ℕ := fun j => readGuide #[0x2ec0000000000000000000000460000014e0000000000000000000000000000000000000000000000c60000014d00000000000000000000000000000000000000420000014c0000000000000000000003470000000000000000000000000000014a00000000000000000000031b00000000000000000000000000000176000002f00000034400000000000000000000000000000000000000ca000002c00000031800000000000000000000017a000002c400000000] (j % 51)

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_71577aecc9d339d0

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

def addr58 : ℕ → ℕ := fun j => match j with
      | 181437 => 44
      | 181878 => 88
      | 183705 => 45
      | 184146 => 89
      | _ => 0

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

def addr63 : ℕ → ℕ := fun j => match j with
      | 183257 => 132
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [0, 2, 7], addr6⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [0], addr8⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [0], addr11⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [0, 2, 7, 8, 9, 10], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [0, 2, 8, 7, 9, 4, 5], addr19⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [0, 2, 8, 7, 9], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [0], addr24⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [0], addr27⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [0, 1, 2, 9, 7, 6], addr36⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [0, 6, 2, 9, 7], addr38⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 2, 7, 8, 9, 10], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [0, 2, 7, 8, 9, 11], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [2, 0, 7, 11, 12], addr55⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [2, 0, 7, 11, 12, 13, 14], addr58⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [0, 2, 7, 11, 12, 15, 16, 17, 3], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_427
