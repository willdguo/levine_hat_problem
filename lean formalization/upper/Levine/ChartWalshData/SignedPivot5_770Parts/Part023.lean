import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_770Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => readGuide #[0x500000006000006014000000580000000000000068] (j % 6)

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => readGuide #[0x804c00000000000000000000007000000080000000000000803400000000000000000000805c0000000000000078] (j % 14)

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0x804500000088000000000000600c00008004000080440000803c] (j % 7)

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => readGuide #[0x900000009800000000000000910000800c00000000000080150000602400000000000000000000000000008014000000000000000000000000] (j % 15)

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 3 => 32868
      | 10 => 32804
      | 24 => 40964
      | 30 => 32805
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 24580
      | 7 => 32796
      | 21 => 160
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => readGuide #[0x80540000000000000000000000b800000000000000c8000000a800000000000000c00000000000000000000000b0] (j % 12)

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => readGuide #[0xe0000000000000802c000000d000000000000000d80000601c00000000000000e800000000] (j % 10)

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => match j with
      | 847 => 8388
      | _ => 0

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

def addr17 : ℕ → ℕ := fun j => match j with
      | 505 => 8396
      | 815 => 8397
      | _ => 0

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

def addr18 : ℕ → ℕ := fun j => match j with
      | 751 => 16428
      | _ => 0

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => readGuide #[0x20a50000000000000000000000000000000000000000000000000000205c0000207c00000000000020a400002055000000000000000000000000000020740000202c0000000000000000000020240000206400002054000000000000204d0000000000000000000000000000000000000000000000000000000000000000000000000000204c] (j % 35)

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

def addr25 : ℕ → ℕ := fun j => match j with
      | 201 => 8324
      | _ => 0

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

def addr26 : ℕ → ℕ := fun j => match j with
      | 105 => 8244
      | 457 => 8245
      | 489 => 8196
      | 713 => 8197
      | _ => 0

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 566 => 8380
      | _ => 0

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

def addr33 : ℕ → ℕ := fun j => match j with
      | 362 => 8372
      | 449 => 8332
      | 490 => 8204
      | _ => 0

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

def addr36 : ℕ → ℕ := fun j => readGuide #[0x403c000000000000000000002044000000000000401c0000000000000000000000000000000000000000000000000000000000000000000020940000000000000000000000000000000000000000000000000000400400000000000000000000403400000000000000000000209c0000000000000000000000000000000000000000000000000000203c0000000000000000000000000000000000000000000020140000400c000040140000000000000000000020ac00000008000000000000000000004024000000100000201c0000000000000000] (j % 54)

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => match j with
      | 301 => 24
      | 884 => 32
      | _ => 0

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

def addr39 : ℕ → ℕ := fun j => match j with
      | 663 => 40
      | _ => 0

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

def addr45 : ℕ → ℕ := fun j => readGuide #[0x206c000000000000000000000000000000400000000000000031000000000000003900000000000000000000000000000000000000000000404500000000000000380000000000000000000000000000004800000000000000300000404400000000] (j % 25)

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

def addr51 : ℕ → ℕ := fun j => match j with
      | 15043 => 20
      | 24058 => 21
      | _ => 0

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

def addr58 : ℕ → ℕ := fun j => match j with
      | 3817 => 4
      | 7497 => 28
      | 14441 => 5
      | 31049 => 29
      | _ => 0

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

def addr62 : ℕ → ℕ := fun j => match j with
      | 5163 => 12
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [8, 43, 44, 45, 46, 47, 48], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [8, 43, 4, 46, 47, 49, 50], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [8, 4, 43], addr3⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [8, 4, 49, 46], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [4, 8, 43, 0], addr6⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 8, 43, 4, 42, 51], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [8, 43, 44, 46, 47, 50, 48], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [8, 43, 4, 44, 50, 48], addr10⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [4, 8, 43], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [4, 43, 0, 44, 45, 21, 46, 47, 48, 49, 50, 8, 22, 51, 52, 53], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [8, 43, 4, 44, 46, 48, 54, 23, 55, 47, 49, 56, 11, 20, 51, 24, 57, 58], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 59, 4, 44, 25, 49, 60, 26, 61, 62, 43, 63, 11, 64, 56, 58, 27, 65, 66, 67, 51, 45, 28, 29, 30, 68, 69, 70, 71, 72, 73], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 43, 27, 11, 4, 58, 21, 28, 56, 47, 31, 74, 75, 8, 44, 76, 48, 32, 2, 26, 25, 63, 62, 77, 78, 79, 80, 81, 82, 83], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 59, 44, 8, 62, 43, 84, 45, 25, 47, 49, 58, 63], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 59, 44, 61, 4, 85, 51, 63, 49, 56, 8, 43, 86, 87], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 59, 44, 8, 54, 61, 47, 56, 63, 68, 66], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [8, 43, 4, 45, 85, 88, 0, 49, 86, 44, 89, 61, 59, 50, 79], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [4, 43, 0, 64, 56, 20, 81, 60, 90, 44, 63, 52], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 59, 44, 4, 61, 8, 74, 60, 43, 49, 56, 91, 92, 63, 62, 93], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 59, 44, 8, 43, 61, 4, 49, 86, 78], addr28⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [8, 43, 0, 58, 49, 45, 11, 86, 59, 85, 94, 25, 51, 95], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [4, 47, 48, 32, 88, 25, 76, 49, 62, 33, 96, 44, 51, 43, 78, 97, 59, 11, 64, 67, 34, 35, 98, 19, 66, 36, 37], addr31⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [8, 43, 11, 47, 60, 4, 88, 99, 87, 0, 94, 76, 100], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 59, 8, 44, 92, 60, 86, 56, 38, 43, 49, 91, 101, 51, 93, 45], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [0, 59, 47, 8, 49, 51, 67, 44, 63, 94, 102, 103], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 48, 4, 8, 47, 94, 60, 25, 51, 79, 104, 105, 1, 95, 65, 44, 39, 27, 56, 58, 81, 106, 107], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 59, 44, 61, 8, 86, 94, 43, 56, 49], addr37⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 59, 61, 8, 44, 51, 63, 49, 85, 56, 43, 92], addr39⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [8, 64, 4, 43, 56, 51, 63, 87, 94, 60, 100, 44, 88, 50], addr43⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [4, 47, 48, 11, 65, 45, 108, 15, 49, 44, 63, 67, 40, 41, 109, 59, 27, 2, 61, 66, 78, 76, 79], addr45⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 43, 1, 2, 44, 45, 46, 47, 48, 49, 3, 4, 5, 6, 50, 51, 7], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 4, 44, 45, 50, 8, 48, 46], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 4, 45, 8, 50, 52], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 45, 48, 8, 53, 1, 44, 50, 54, 49, 47, 55, 56, 4, 9, 10], addr54⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [8, 45, 43, 50, 44, 52], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [8, 45, 43, 50, 56], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [1, 8, 45, 44, 4, 54, 50, 2, 48, 43, 11, 57, 58, 53, 12, 13, 14, 59], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [4, 45, 1, 8, 44, 50, 11, 43, 60, 53, 49, 15, 61, 16, 17, 62, 18, 19], addr59⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 1, 45, 44, 49, 50, 48, 4, 43, 63, 46, 64, 65, 58, 20], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xc005000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 0, 2, 3], [(8, 6), (8, 3), (6, 8), (6, 4), (6, 3), (6, 1), (8, 6), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 770 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_770
