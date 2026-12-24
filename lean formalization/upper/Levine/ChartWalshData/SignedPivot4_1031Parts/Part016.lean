import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1031Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1031 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 7 => 24596
      | 12 => 24
      | 15 => 32796
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x800c00008034000000000000802c0000a0040000809c0000c004] (j % 8)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 7 => 24588
      | 9 => 32
      | 12 => 40
      | 15 => 32828
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 5 => 32836
      | 6 => 48
      | 12 => 56
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 3 => 24580
      | 4 => 32876
      | 5 => 32788
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x40000080040000805c000000480000808c0000805400000000] (j % 9)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 32844
      | 5 => 32804
      | 11 => 32900
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x80640000005000008074000080940000000000000058] (j % 9)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 12 => 96
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 1 => 32892
      | 6 => 104
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 1 => 32932
      | 4 => 112
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => readGuide #[0x740000000000000000000000000000006c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d4000000040000000000000000000000000000000000000000000000000000001c000000640000008400000000000000bc000000000000005c00000000] (j % 32)

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 117 => 36
      | 118 => 8220
      | 242 => 172
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => readGuide #[0xcc0000400c00000000000000540000000000000000000000000000009c0000002c000000000000200c00000000000000000000000000000014000040040000000000002004] (j % 18)

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x3400000035000000000000008c0000008d000000b4000000b500000000000000000000000000000000] (j % 11)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => readGuide #[0x3c000000000000000c00000001000000000000000000000000000000c400000000000000c50000000d0000003d] (j % 13)

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 52 => 164
      | 180 => 148
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 22 => 8212
      | 118 => 8213
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => readGuide #[0x7d0000007c000000000000000000000000000000000000000800000000000000000000000000000000000000000000004c000000000000004500000044000000000000004d00000010] (j % 19)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [7, 8, 9, 10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [7, 8, 3, 11], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [7, 8, 9, 10], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [7, 8, 12, 13], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [7, 14], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [7, 12, 13], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [7, 14], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [7, 8, 15, 16, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [14, 7, 18, 19], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [7, 14, 20, 21, 22, 23], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [7, 8, 18, 10, 24, 25, 26], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 8, 9, 10, 11, 12, 13, 3, 4, 14, 15], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 15, 13, 10, 16, 11, 5], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 10, 2, 11, 17, 13, 18, 6, 19, 14], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 8, 13, 10, 11, 20], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 8, 10, 21, 6, 11], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 10, 6, 2, 22, 23, 15, 21, 24, 25], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [21, 13, 26, 14, 7], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 15, 13, 26, 27], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 3, 18, 11, 28, 29, 13, 26, 8, 30], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 29, 13, 11, 28, 23], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 13, 3, 18, 29, 28, 26, 24, 31, 32, 16, 33], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 10, 29, 11, 34], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 35, 15, 6, 28], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 11, 34, 26, 13], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 26, 8, 36, 5, 18], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 13, 11, 37, 38], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 29, 13, 9, 38], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 10, 35, 9, 11], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 13, 15, 11, 34, 39], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 36, 29, 35, 9, 15], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 26, 10, 3, 11, 9, 40, 41, 42, 43, 34, 44], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 29, 8, 45, 46], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 26, 3, 13, 25, 9, 28, 47, 11, 24, 34, 18, 48, 49, 50], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 8, 9, 10, 1, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 2, 1], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 2], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 2, 8], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 2, 8], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 2], addr62⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 2, 1], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xe0050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1031 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test grid4.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test grid4.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test grid4.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test grid4.rotate plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage5 : Star.test grid4.rotate plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test grid4.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test grid4.rotate plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1031
