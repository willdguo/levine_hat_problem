import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_598Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot6_598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50a949e052c4201b

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_c99f6e3d59b99a3c

def addr2 : ℕ → ℕ := fun j => match j with
      | 18 => 1728
      | 21 => 1731
      | 25 => 1792
      | 30 => 1794
      | _ => 0

abbrev scheme3 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f55e7c12bae5dbbb

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_acb43fe6b3eeb8c5

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_589bac0bd4a0783e

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

def addr16 : ℕ → ℕ := fun j => readGuide #[0x4100000000000000000000004000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000188000000000000018600000000000000000000000000000000000001480000018700000146000001850000000000000000000000000000000000000000000001830000014400000180000000000000000000000000000000000000014300000000000001400000000000000002000000000000000000000000000000000000000000000043000000000000000000000042000000000000000000000100000000c000000000000000000000000000000000000000000000000000000020000000000000018e0000018d0000014e0000014d000000000000000000000000000000000000018c0000018b0000014a000001490000000000000080000000000000000000000181000001820000014100000142000000000000000000000000000000000000000000000000] (j % 122)

abbrev scheme17 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3c11b64cb9f4a589

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

def addr18 : ℕ → ℕ := fun j => readGuide #[0x444000000000000030200000000000000000000000000000000000000000000000000000000000002020000000000000000000000000000044900000382000000000000000000000000000004090000000000000000000000000000000000000000000000000000000000000000000002c2000000000000000000000000000000000000000000000000000000000000044000000000000000000000000000000000000000000000000000000000000000000000000000000000000004450000000000000280000000000000000000000000000003400000000000000000000001c000000000000000000000024000000000000000000000000000000000000000000000000000000000000000000000000000000282000000000000000000000000000002000000000000000000000000000000040400000000000000000000000000000000000000000000000000000000000000000000044b000003800000000000000000000001c20000040b0000000000000000000000000000000000000000000004420000000000000000000000000000000000000402000000000000000000000000000002420000030000000000000002c00000000000000000000003c000000400] (j % 119)

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

def addr24 : ℕ → ℕ := fun j => readGuide #[0x60300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004c200000000000005020000050000000000000004c000000000000000000000000000000580000000000000054000000000000000000000000000000000000000000000000000000000000005440000048000000000000000000000000000000542000000000000058200000000000000000000000000000000000000000000000000000000000000000000058400000000000000000000000000000000000000000000000000000000000000000000000000000581000000000000050400000000000005c400000000000005c20000058f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060200000000000004c40000000000000000000000000000058a000004840000000000000000000000000000000000000489000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004c900000000000000000000000000000000000005c900000000000005c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050900000600000000000000000000000549] (j % 146)

abbrev scheme25 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_793cf3fcf9749efd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3893178e4d8d96bf

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c1d3d2235859bc2e

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3ce8454a6dbfbcd5

def addr42 : ℕ → ℕ := fun j => readGuide #[0x68000000644000006420000064800000000000000000000000000000000000000000000064700000649000006400000000000000000] (j % 14)

abbrev scheme43 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32df1a1fc81ee662

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_be21c50ab7491dc1

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_23de92493b697418

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_0900035163e1c441

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [1, 7], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [1], addr3⟩⟩
  | 4 => ⟨6, some ⟨scheme4, [1], addr4⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [1], addr8⟩⟩
  | 12 => ⟨6, some ⟨scheme12, [1], addr12⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1, 7, 18, 19, 6, 4, 20, 5, 8, 9, 21, 10, 11, 22, 23, 24, 25], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [1], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1, 2, 18, 12, 20, 6, 25, 19, 8, 13, 9, 21, 22, 14], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1], addr19⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [1], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [8, 2, 18, 1, 25, 6, 20, 26, 27, 28, 13, 22, 15, 16, 29], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [1], addr25⟩⟩
  | 29 => ⟨12, some ⟨scheme29, [1], addr29⟩⟩
  | 37 => ⟨12, some ⟨scheme37, [1, 18], addr37⟩⟩
  | 42 => ⟨12, some ⟨scheme42, [8, 2, 18, 1, 7, 20, 25, 28, 17, 16, 13], addr42⟩⟩
  | 43 => ⟨12, some ⟨scheme43, [1], addr43⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 2, 18, 3], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [1, 2, 18, 3, 4, 5], addr52⟩⟩
  | 53 => ⟨18, some ⟨scheme53, [1, 18], addr53⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [3, 18, 1, 2, 6, 7], addr55⟩⟩
  | 57 => ⟨18, some ⟨scheme57, [1, 18], addr57⟩⟩
  | 65 => ⟨18, some ⟨scheme65, [1, 6, 18, 7, 4, 3], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 2, 1, 3, 1, 2, 3, 1], [(8, 9), (8, 3), (7, 9), (7, 3), (6, 5), (5, 6), (6, 5), (4, 9), (4, 6), (4, 5), (4, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_598
