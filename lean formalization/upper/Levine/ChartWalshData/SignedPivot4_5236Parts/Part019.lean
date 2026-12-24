import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_5236Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 3 => 16
      | 7 => 40972
      | 13 => 49188
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 57380
      | 9 => 65540
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 7 => 49196
      | 13 => 40964
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0xc0040000c0050001800400016004000140040001201400000000] (j % 7)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0xc0340000c0350000c01c0000c014000000000001801c0001a004] (j % 7)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0xc00c0000c00d0001802c0001600c0001c0040001000c00000000] (j % 7)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0xc054000000000000a0140000e00400000020000000000000001800000000] (j % 8)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0xe0140000e015000100140001e00c0000e00c0000000000000000] (j % 7)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x38000000000001801400000000000000000000c0440000003000000028000200040000c04c0001800c] (j % 13)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x4000000000000000000000c03d0000c03c0001200c000000000002200400018024] (j % 9)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x1e00400000048000120040000e01c0001e005] (j % 7)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 39 => 4
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 7 => 8196
      | 15 => 8197
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 91 => 16388
      | 92 => 16396
      | 246 => 16397
      | 251 => 16389
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 45 => 1
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 71 => 8
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 92 => 24580
      | 246 => 24581
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 115 => 32772
      | 195 => 32773
      | _ => 0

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

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [22, 73, 74, 75, 76, 77, 78], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 73, 74, 78, 79, 80, 81, 82], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [8, 73, 28, 56, 74, 76, 77, 72], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [73, 0, 74, 80, 78, 83], addr4⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [73, 28, 84, 74, 78], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [73, 18, 74, 84, 83, 78], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 73, 84, 80, 85], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [73, 0, 86, 74, 87], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [73, 67, 85, 88], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [73, 86, 12, 74, 81, 87, 89], addr12⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [31, 86, 74, 80, 81, 82, 78], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 73, 74, 75, 19, 15, 76, 77, 20, 78], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 73, 78, 75, 77, 79, 21, 22, 80, 15, 8, 81, 82, 83, 84, 85], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 73, 77, 3, 76, 78, 86, 87, 23, 8, 88, 15, 75, 24, 25, 26, 27, 89, 90, 91], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 73, 81, 10, 92, 15, 8, 28, 93, 29, 94, 75], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 73, 75, 28, 8, 95, 84, 92, 29, 21, 26, 27, 22, 78], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 73, 95, 92, 78, 18, 30, 96, 77, 97, 31, 98, 99], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 73, 78, 77, 18, 30, 90, 100, 76, 32, 101, 91, 33, 102, 103], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 73, 95, 104, 92, 8, 22, 34, 84, 35], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 73, 77, 90, 104, 18, 36, 37, 105, 82, 38, 6, 76, 39, 40, 106], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 73, 76, 77, 78, 79, 3, 101, 87, 31, 40, 103, 107], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 73, 77, 95, 96, 41, 108, 42, 109, 22, 106, 110, 111], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 92, 18, 95, 105, 100, 15, 24, 78, 73, 77, 112, 8, 17, 9, 16, 43, 44, 45, 46, 47, 113], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 73, 78, 92, 15, 95, 106, 21, 48, 114, 81, 115], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 73, 77, 92, 10, 96, 48, 111, 90, 78, 116, 28, 29, 93, 115, 49, 50, 51, 52, 117, 118], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 73, 96, 77, 78, 95, 119, 101, 114, 120, 81, 110, 76], addr32⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 73, 104, 76, 87, 8, 79, 121, 23, 105, 114, 2, 84, 115, 53, 54, 55, 122, 123], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 73, 95, 90, 29, 92, 118, 124, 28, 37, 97, 10, 53, 41, 102, 76, 56, 57, 58, 59], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 73, 10, 103, 77, 18, 96, 29, 108, 60, 30, 21, 89, 110, 122, 116, 61, 62, 125, 126], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 73, 96, 8, 78, 76, 92, 127, 28, 63], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 73, 77, 115, 100, 96, 76, 105, 64, 89, 86, 65, 66, 128], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 73, 77, 76, 100, 37, 75, 67, 15, 80, 125], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 73, 77, 100, 75, 61, 78, 129, 130, 15, 8, 51, 52, 56, 91, 131], addr42⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 73, 95, 28, 87, 86, 132, 68, 69, 130, 70, 71], addr45⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 73, 1, 2, 3, 74, 4], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 5, 73, 75, 6, 2, 76, 7, 77], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 8], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 2, 9, 10, 5], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 76, 11, 10, 78, 12, 13, 2], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 73, 8, 6, 75, 76, 79, 14], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 73, 10, 15], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [10, 8, 76, 9, 73, 77], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 8, 10, 73, 76, 3], addr59⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 73, 11, 16, 80, 17, 76, 75, 7], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 18, 73, 75, 8], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x240050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(7, 6), (5, 6), (5, 0), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 5236 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5236
