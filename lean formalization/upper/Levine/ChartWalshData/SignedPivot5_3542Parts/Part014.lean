import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3542Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3542 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 21 => 16404
      | 28 => 224
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0x402400000000000000e8000000f800006004000000f0] (j % 6)

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 256
      | 7 => 264
      | 18 => 32788
      | 30 => 265
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x118000001100000801c0000401c0000401d00000000] (j % 6)

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 10 => 32772
      | 23 => 32773
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => readGuide #[0x400c000000000000400d00000000000001200000a005000000000000000000000128000000000000a00400000000] (j % 13)

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 7 => 304
      | 9 => 16428
      | 11 => 312
      | 24 => 320
      | _ => 0

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => match j with
      | 13 => 24588
      | 17 => 24596
      | 19 => 328
      | 24 => 336
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 15 => 32780
      | 17 => 344
      | 18 => 32781
      | 31 => 352
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => readGuide #[0x17100000178000040340000000000000170000040350000000000000168000000000000400500000000000000000000400400000000] (j % 14)

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => match j with
      | 607 => 92
      | _ => 0

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 488 => 8
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 235 => 36
      | 236 => 76
      | 978 => 77
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

def addr23 : ℕ → ℕ := fun j => match j with
      | 91 => 16
      | 723 => 24
      | 754 => 32
      | _ => 0

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

def addr24 : ℕ → ℕ := fun j => match j with
      | 75 => 84
      | _ => 0

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

def addr25 : ℕ → ℕ := fun j => match j with
      | 177 => 40
      | 397 => 12
      | 721 => 48
      | _ => 0

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

def addr26 : ℕ → ℕ := fun j => match j with
      | 42 => 52
      | 83 => 124
      | 874 => 100
      | _ => 0

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

def addr27 : ℕ → ℕ := fun j => match j with
      | 162 => 56
      | 190 => 64
      | _ => 0

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

def addr29 : ℕ → ℕ := fun j => match j with
      | 289 => 72
      | 303 => 68
      | 434 => 69
      | 449 => 8196
      | _ => 0

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => readGuide #[0x580000001c00000000000000000000001d00000000000000700000000000000069000000000000005000000068000000600000201c000000000000008000000078] (j % 17)

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

def addr31 : ℕ → ℕ := fun j => readGuide #[0x2034000000900000003c00000088000000980000201400002024] (j % 9)

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

def addr32 : ℕ → ℕ := fun j => readGuide #[0xb00000200c00000000000000a80000002c000000a0000000000000007400000000000000b800000000] (j % 12)

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

def addr34 : ℕ → ℕ := fun j => readGuide #[0xc000000004000000050000202d00000000000000d00000202c00000014000000000000001500000000000000c800000000] (j % 13)

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => match j with
      | 201 => 108
      | 606 => 216
      | 1005 => 109
      | _ => 0

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 1, 17, 18, 19, 20], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 18, 1, 17, 21], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 18, 17], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [1, 18, 0, 10, 19, 22], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [1, 18, 17, 0], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [2, 18, 1, 17], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 18, 4, 20, 23], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [18, 8, 1, 17], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 18, 1, 23], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [18, 10, 8, 4, 24, 25, 26], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 18, 8, 1, 27], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 17, 18, 9, 19, 1, 20, 21], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 17, 1, 3, 22, 2, 23, 24, 25, 6, 12, 26, 27], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [8, 17, 1, 4, 19, 28, 29, 22, 30], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 17, 20, 9, 8, 22, 24, 31, 32, 1, 18, 33], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 17, 1, 20, 2, 18, 9, 34, 35, 24, 22, 36, 3, 23], addr20⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [1, 17, 2, 0, 25, 22, 4, 37, 38, 20, 19, 18, 39, 40, 41], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 17, 8, 34, 4, 0, 19], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 18, 1, 17, 9, 32, 42, 8, 34, 24, 25, 43, 28, 39, 22, 40, 36, 44], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 17, 2, 9, 34, 20, 45, 24, 3, 46], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [1, 17, 22, 18, 0, 29, 34, 43, 12, 32, 47, 48], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [8, 17, 0, 4, 32, 2, 44], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [1, 4, 17, 3, 46, 10, 31, 49, 50], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [1, 17, 4, 22, 24, 18, 10, 0, 29, 37, 34, 13, 14, 51, 52, 53, 26, 20, 54, 39, 25, 15, 55, 56, 57, 58, 59], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [8, 17, 4, 18, 12, 31, 24, 34, 60, 61, 1, 0, 9, 19, 47, 62], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [1, 17, 2, 61, 14, 19, 24, 0, 8, 31, 47, 34, 63, 4, 51, 32, 16, 64, 65], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 2, 22, 24, 18, 23, 12, 66, 51, 67, 68, 3, 25, 69], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [1, 17, 4, 66, 3, 47, 22, 35, 70, 10, 25, 8, 19, 71, 50, 34, 72, 73, 74], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [2, 17, 1, 34, 0, 31, 8, 22, 75], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [8, 17, 2, 20, 10, 19, 43], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 4, 17, 46, 1, 55, 66, 24, 26], addr37⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [8, 17, 0, 34, 2, 36, 18], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [17, 8, 43, 32, 1, 22, 76, 0, 75, 69, 77], addr41⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [8, 17, 0, 1], addr47⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 17, 1, 2, 18, 19, 20], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [2, 17, 18, 1, 3, 19], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 1, 18, 17, 2, 21, 4, 5, 22, 6, 7, 19], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [4, 3, 17, 23, 0, 19, 24], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [4, 18, 8, 23, 25, 3], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [2, 17, 3, 23, 0, 19, 26, 20], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 2, 17, 9, 19, 10, 22], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 10, 17, 8, 18, 3], addr58⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [18, 4, 17, 2, 23, 9, 25, 3, 27, 28, 29, 11, 20, 19, 30], addr60⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [4, 1, 17, 10, 19, 8], addr62⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [4, 0, 17, 1, 6, 22], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x181000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 0, 3, 0, 1, 0], [(8, 5), (7, 5), (6, 8), (6, 7), (6, 1), (4, 5), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3542 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid5.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test grid5.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test grid5.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test grid5.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test grid5.rotate plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage5 : Star.test grid5.rotate plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage8 : Star.test grid5.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage9 : Star.test grid5.rotate plan pool guard hints bank ⟨9, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3542
