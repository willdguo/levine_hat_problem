import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Part024B00
import Levine.BookPairInteger.Part024B01
import Levine.BookPairInteger.Part025B00
import Levine.BookPairInteger.Part025B01
import Levine.BookPairInteger.Part025B02
import Levine.BookPairInteger.Part025B03
import Levine.BookPairInteger.Part025B04
import Levine.BookPairInteger.Part027B00
import Levine.BookPairInteger.Part027B01
import Levine.BookPairInteger.Part028B00
import Levine.BookPairInteger.Part028B01
import Levine.BookPairInteger.Part029B00
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0151 : (catalogue 151).count=10 ∧ (catalogue 151).axis=0 ∧
    Numbers.base0151=Block.rawMatrix (catalogue 151).count (catalogue 151) := by decide +kernel

private theorem windows0151_0000 (k : Fin 42) :
    Arithmetic.window (catalogue 151) PriceData.ledger0151 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 151) PriceData.ledger0151 10 0 Numbers.base0151
    (core0151).1 (core0151).2.1 (core0151).2.2 96 0 42 IntegerChecks.batch0151_0000 k

theorem numeric0151 (i : Fin PriceData.ledger0151.ticketCount) :
    Supported (catalogue 151) (PriceData.ledger0151.ticket i).terms
      (PriceData.ledger0151.ticket i).price (PriceData.ledger0151.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 42 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0151_0000 k

private theorem core0152 : (catalogue 152).count=9 ∧ (catalogue 152).axis=0 ∧
    Numbers.base0152=Block.rawMatrix (catalogue 152).count (catalogue 152) := by decide +kernel

private theorem windows0152_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 152) PriceData.ledger0152 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 152) PriceData.ledger0152 9 0 Numbers.base0152
    (core0152).1 (core0152).2.1 (core0152).2.2 96 0 11 IntegerChecks.batch0152_0000 k

theorem numeric0152 (i : Fin PriceData.ledger0152.ticketCount) :
    Supported (catalogue 152) (PriceData.ledger0152.ticket i).terms
      (PriceData.ledger0152.ticket i).price (PriceData.ledger0152.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0152_0000 k

private theorem core0153 : (catalogue 153).count=10 ∧ (catalogue 153).axis=0 ∧
    Numbers.base0153=Block.rawMatrix (catalogue 153).count (catalogue 153) := by decide +kernel

private theorem windows0153_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 153) PriceData.ledger0153 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 153) PriceData.ledger0153 10 0 Numbers.base0153
    (core0153).1 (core0153).2.1 (core0153).2.2 96 0 11 IntegerChecks.batch0153_0000 k

theorem numeric0153 (i : Fin PriceData.ledger0153.ticketCount) :
    Supported (catalogue 153) (PriceData.ledger0153.ticket i).terms
      (PriceData.ledger0153.ticket i).price (PriceData.ledger0153.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0153_0000 k

private theorem core0154 : (catalogue 154).count=11 ∧ (catalogue 154).axis=0 ∧
    Numbers.base0154=Block.rawMatrix (catalogue 154).count (catalogue 154) := by decide +kernel

private theorem windows0154_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 154) PriceData.ledger0154 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 154) PriceData.ledger0154 11 0 Numbers.base0154
    (core0154).1 (core0154).2.1 (core0154).2.2 96 0 13 IntegerChecks.batch0154_0000 k

theorem numeric0154 (i : Fin PriceData.ledger0154.ticketCount) :
    Supported (catalogue 154) (PriceData.ledger0154.ticket i).terms
      (PriceData.ledger0154.ticket i).price (PriceData.ledger0154.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0154_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0155 : (catalogue 155).count=10 ∧ (catalogue 155).axis=0 ∧
    Numbers.base0155=Block.rawMatrix (catalogue 155).count (catalogue 155) := by decide +kernel

private theorem windows0155_0000 (k : Fin 33) :
    Arithmetic.window (catalogue 155) PriceData.ledger0155 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 155) PriceData.ledger0155 10 0 Numbers.base0155
    (core0155).1 (core0155).2.1 (core0155).2.2 96 0 33 IntegerChecks.batch0155_0000 k

theorem numeric0155 (i : Fin PriceData.ledger0155.ticketCount) :
    Supported (catalogue 155) (PriceData.ledger0155.ticket i).terms
      (PriceData.ledger0155.ticket i).price (PriceData.ledger0155.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 33 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0155_0000 k

private theorem core0156 : (catalogue 156).count=10 ∧ (catalogue 156).axis=0 ∧
    Numbers.base0156=Block.rawMatrix (catalogue 156).count (catalogue 156) := by decide +kernel

private theorem windows0156_0000 (k : Fin 34) :
    Arithmetic.window (catalogue 156) PriceData.ledger0156 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 156) PriceData.ledger0156 10 0 Numbers.base0156
    (core0156).1 (core0156).2.1 (core0156).2.2 96 0 34 IntegerChecks.batch0156_0000 k

theorem numeric0156 (i : Fin PriceData.ledger0156.ticketCount) :
    Supported (catalogue 156) (PriceData.ledger0156.ticket i).terms
      (PriceData.ledger0156.ticket i).price (PriceData.ledger0156.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 34 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0156_0000 k

private theorem core0157 : (catalogue 157).count=10 ∧ (catalogue 157).axis=0 ∧
    Numbers.base0157=Block.rawMatrix (catalogue 157).count (catalogue 157) := by decide +kernel

private theorem windows0157_0000 (k : Fin 49) :
    Arithmetic.window (catalogue 157) PriceData.ledger0157 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 157) PriceData.ledger0157 10 0 Numbers.base0157
    (core0157).1 (core0157).2.1 (core0157).2.2 96 0 49 IntegerChecks.batch0157_0000 k

theorem numeric0157 (i : Fin PriceData.ledger0157.ticketCount) :
    Supported (catalogue 157) (PriceData.ledger0157.ticket i).terms
      (PriceData.ledger0157.ticket i).price (PriceData.ledger0157.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 49 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0157_0000 k

private theorem core0158 : (catalogue 158).count=9 ∧ (catalogue 158).axis=0 ∧
    Numbers.base0158=Block.rawMatrix (catalogue 158).count (catalogue 158) := by decide +kernel

private theorem windows0158_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 158) PriceData.ledger0158 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 158) PriceData.ledger0158 9 0 Numbers.base0158
    (core0158).1 (core0158).2.1 (core0158).2.2 96 0 8 IntegerChecks.batch0158_0000 k

theorem numeric0158 (i : Fin PriceData.ledger0158.ticketCount) :
    Supported (catalogue 158) (PriceData.ledger0158.ticket i).terms
      (PriceData.ledger0158.ticket i).price (PriceData.ledger0158.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0158_0000 k

private theorem core0159 : (catalogue 159).count=10 ∧ (catalogue 159).axis=0 ∧
    Numbers.base0159=Block.rawMatrix (catalogue 159).count (catalogue 159) := by decide +kernel

private theorem windows0159_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 159) PriceData.ledger0159 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 159) PriceData.ledger0159 10 0 Numbers.base0159
    (core0159).1 (core0159).2.1 (core0159).2.2 96 0 10 IntegerChecks.batch0159_0000 k

theorem numeric0159 (i : Fin PriceData.ledger0159.ticketCount) :
    Supported (catalogue 159) (PriceData.ledger0159.ticket i).terms
      (PriceData.ledger0159.ticket i).price (PriceData.ledger0159.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0159_0000 k

private theorem core0160 : (catalogue 160).count=10 ∧ (catalogue 160).axis=0 ∧
    Numbers.base0160=Block.rawMatrix (catalogue 160).count (catalogue 160) := by decide +kernel

private theorem windows0160_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 160) PriceData.ledger0160 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 160) PriceData.ledger0160 10 0 Numbers.base0160
    (core0160).1 (core0160).2.1 (core0160).2.2 96 0 10 IntegerChecks.batch0160_0000 k

theorem numeric0160 (i : Fin PriceData.ledger0160.ticketCount) :
    Supported (catalogue 160) (PriceData.ledger0160.ticket i).terms
      (PriceData.ledger0160.ticket i).price (PriceData.ledger0160.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0160_0000 k

private theorem core0161 : (catalogue 161).count=10 ∧ (catalogue 161).axis=0 ∧
    Numbers.base0161=Block.rawMatrix (catalogue 161).count (catalogue 161) := by decide +kernel

private theorem windows0161_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 161) PriceData.ledger0161 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 161) PriceData.ledger0161 10 0 Numbers.base0161
    (core0161).1 (core0161).2.1 (core0161).2.2 96 0 10 IntegerChecks.batch0161_0000 k

theorem numeric0161 (i : Fin PriceData.ledger0161.ticketCount) :
    Supported (catalogue 161) (PriceData.ledger0161.ticket i).terms
      (PriceData.ledger0161.ticket i).price (PriceData.ledger0161.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0161_0000 k

private theorem core0162 : (catalogue 162).count=10 ∧ (catalogue 162).axis=0 ∧
    Numbers.base0162=Block.rawMatrix (catalogue 162).count (catalogue 162) := by decide +kernel

private theorem windows0162_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 162) PriceData.ledger0162 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 162) PriceData.ledger0162 10 0 Numbers.base0162
    (core0162).1 (core0162).2.1 (core0162).2.2 96 0 10 IntegerChecks.batch0162_0000 k

theorem numeric0162 (i : Fin PriceData.ledger0162.ticketCount) :
    Supported (catalogue 162) (PriceData.ledger0162.ticket i).terms
      (PriceData.ledger0162.ticket i).price (PriceData.ledger0162.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0162_0000 k

private theorem core0163 : (catalogue 163).count=10 ∧ (catalogue 163).axis=0 ∧
    Numbers.base0163=Block.rawMatrix (catalogue 163).count (catalogue 163) := by decide +kernel

private theorem windows0163_0000 (k : Fin 40) :
    Arithmetic.window (catalogue 163) PriceData.ledger0163 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 163) PriceData.ledger0163 10 0 Numbers.base0163
    (core0163).1 (core0163).2.1 (core0163).2.2 96 0 40 IntegerChecks.batch0163_0000 k

theorem numeric0163 (i : Fin PriceData.ledger0163.ticketCount) :
    Supported (catalogue 163) (PriceData.ledger0163.ticket i).terms
      (PriceData.ledger0163.ticket i).price (PriceData.ledger0163.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 40 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0163_0000 k

private theorem core0165 : (catalogue 165).count=11 ∧ (catalogue 165).axis=0 ∧
    Numbers.base0165=Block.rawMatrix (catalogue 165).count (catalogue 165) := by decide +kernel

private theorem windows0165_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 165) PriceData.ledger0165 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 165) PriceData.ledger0165 11 0 Numbers.base0165
    (core0165).1 (core0165).2.1 (core0165).2.2 96 0 15 IntegerChecks.batch0165_0000 k

theorem numeric0165 (i : Fin PriceData.ledger0165.ticketCount) :
    Supported (catalogue 165) (PriceData.ledger0165.ticket i).terms
      (PriceData.ledger0165.ticket i).price (PriceData.ledger0165.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0165_0000 k

private theorem core0166 : (catalogue 166).count=11 ∧ (catalogue 166).axis=0 ∧
    Numbers.base0166=Block.rawMatrix (catalogue 166).count (catalogue 166) := by decide +kernel

private theorem windows0166_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 166) PriceData.ledger0166 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 166) PriceData.ledger0166 11 0 Numbers.base0166
    (core0166).1 (core0166).2.1 (core0166).2.2 96 0 12 IntegerChecks.batch0166_0000 k

theorem numeric0166 (i : Fin PriceData.ledger0166.ticketCount) :
    Supported (catalogue 166) (PriceData.ledger0166.ticket i).terms
      (PriceData.ledger0166.ticket i).price (PriceData.ledger0166.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0166_0000 k

private theorem core0167 : (catalogue 167).count=11 ∧ (catalogue 167).axis=0 ∧
    Numbers.base0167=Block.rawMatrix (catalogue 167).count (catalogue 167) := by decide +kernel

private theorem windows0167_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 167) PriceData.ledger0167 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 167) PriceData.ledger0167 11 0 Numbers.base0167
    (core0167).1 (core0167).2.1 (core0167).2.2 96 0 13 IntegerChecks.batch0167_0000 k

theorem numeric0167 (i : Fin PriceData.ledger0167.ticketCount) :
    Supported (catalogue 167) (PriceData.ledger0167.ticket i).terms
      (PriceData.ledger0167.ticket i).price (PriceData.ledger0167.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0167_0000 k

private theorem core0168 : (catalogue 168).count=11 ∧ (catalogue 168).axis=0 ∧
    Numbers.base0168=Block.rawMatrix (catalogue 168).count (catalogue 168) := by decide +kernel

private theorem windows0168_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 168) PriceData.ledger0168 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 168) PriceData.ledger0168 11 0 Numbers.base0168
    (core0168).1 (core0168).2.1 (core0168).2.2 96 0 14 IntegerChecks.batch0168_0000 k

theorem numeric0168 (i : Fin PriceData.ledger0168.ticketCount) :
    Supported (catalogue 168) (PriceData.ledger0168.ticket i).terms
      (PriceData.ledger0168.ticket i).price (PriceData.ledger0168.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0168_0000 k

private theorem core0169 : (catalogue 169).count=10 ∧ (catalogue 169).axis=0 ∧
    Numbers.base0169=Block.rawMatrix (catalogue 169).count (catalogue 169) := by decide +kernel

private theorem windows0169_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 169) PriceData.ledger0169 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 169) PriceData.ledger0169 10 0 Numbers.base0169
    (core0169).1 (core0169).2.1 (core0169).2.2 96 0 11 IntegerChecks.batch0169_0000 k

theorem numeric0169 (i : Fin PriceData.ledger0169.ticketCount) :
    Supported (catalogue 169) (PriceData.ledger0169.ticket i).terms
      (PriceData.ledger0169.ticket i).price (PriceData.ledger0169.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0169_0000 k

private theorem core0170 : (catalogue 170).count=10 ∧ (catalogue 170).axis=0 ∧
    Numbers.base0170=Block.rawMatrix (catalogue 170).count (catalogue 170) := by decide +kernel

private theorem windows0170_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 170) PriceData.ledger0170 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 170) PriceData.ledger0170 10 0 Numbers.base0170
    (core0170).1 (core0170).2.1 (core0170).2.2 96 0 11 IntegerChecks.batch0170_0000 k

theorem numeric0170 (i : Fin PriceData.ledger0170.ticketCount) :
    Supported (catalogue 170) (PriceData.ledger0170.ticket i).terms
      (PriceData.ledger0170.ticket i).price (PriceData.ledger0170.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0170_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0200 : (catalogue 200).count=10 ∧ (catalogue 200).axis=0 ∧
    Numbers.base0200=Block.rawMatrix (catalogue 200).count (catalogue 200) := by decide +kernel

private theorem windows0200_0000 (k : Fin 23) :
    Arithmetic.window (catalogue 200) PriceData.ledger0200 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 200) PriceData.ledger0200 10 0 Numbers.base0200
    (core0200).1 (core0200).2.1 (core0200).2.2 96 0 23 IntegerChecks.batch0200_0000 k

theorem numeric0200 (i : Fin PriceData.ledger0200.ticketCount) :
    Supported (catalogue 200) (PriceData.ledger0200.ticket i).terms
      (PriceData.ledger0200.ticket i).price (PriceData.ledger0200.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 23 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0200_0000 k

private theorem core0201 : (catalogue 201).count=11 ∧ (catalogue 201).axis=0 ∧
    Numbers.base0201=Block.rawMatrix (catalogue 201).count (catalogue 201) := by decide +kernel

private theorem windows0201_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 201) PriceData.ledger0201 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 201) PriceData.ledger0201 11 0 Numbers.base0201
    (core0201).1 (core0201).2.1 (core0201).2.2 96 0 12 IntegerChecks.batch0201_0000 k

theorem numeric0201 (i : Fin PriceData.ledger0201.ticketCount) :
    Supported (catalogue 201) (PriceData.ledger0201.ticket i).terms
      (PriceData.ledger0201.ticket i).price (PriceData.ledger0201.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0201_0000 k

private theorem core0202 : (catalogue 202).count=10 ∧ (catalogue 202).axis=0 ∧
    Numbers.base0202=Block.rawMatrix (catalogue 202).count (catalogue 202) := by decide +kernel

private theorem windows0202_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 202) PriceData.ledger0202 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 202) PriceData.ledger0202 10 0 Numbers.base0202
    (core0202).1 (core0202).2.1 (core0202).2.2 96 0 15 IntegerChecks.batch0202_0000 k

theorem numeric0202 (i : Fin PriceData.ledger0202.ticketCount) :
    Supported (catalogue 202) (PriceData.ledger0202.ticket i).terms
      (PriceData.ledger0202.ticket i).price (PriceData.ledger0202.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0202_0000 k

private theorem core0203 : (catalogue 203).count=10 ∧ (catalogue 203).axis=0 ∧
    Numbers.base0203=Block.rawMatrix (catalogue 203).count (catalogue 203) := by decide +kernel

private theorem windows0203_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 203) PriceData.ledger0203 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 203) PriceData.ledger0203 10 0 Numbers.base0203
    (core0203).1 (core0203).2.1 (core0203).2.2 96 0 10 IntegerChecks.batch0203_0000 k

theorem numeric0203 (i : Fin PriceData.ledger0203.ticketCount) :
    Supported (catalogue 203) (PriceData.ledger0203.ticket i).terms
      (PriceData.ledger0203.ticket i).price (PriceData.ledger0203.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0203_0000 k

private theorem core0204 : (catalogue 204).count=11 ∧ (catalogue 204).axis=0 ∧
    Numbers.base0204=Block.rawMatrix (catalogue 204).count (catalogue 204) := by decide +kernel

private theorem windows0204_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 204) PriceData.ledger0204 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 204) PriceData.ledger0204 11 0 Numbers.base0204
    (core0204).1 (core0204).2.1 (core0204).2.2 96 0 12 IntegerChecks.batch0204_0000 k

theorem numeric0204 (i : Fin PriceData.ledger0204.ticketCount) :
    Supported (catalogue 204) (PriceData.ledger0204.ticket i).terms
      (PriceData.ledger0204.ticket i).price (PriceData.ledger0204.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0204_0000 k

private theorem core0205 : (catalogue 205).count=12 ∧ (catalogue 205).axis=0 ∧
    Numbers.base0205=Block.rawMatrix (catalogue 205).count (catalogue 205) := by decide +kernel

private theorem windows0205_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 205) PriceData.ledger0205 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 205) PriceData.ledger0205 12 0 Numbers.base0205
    (core0205).1 (core0205).2.1 (core0205).2.2 96 0 14 IntegerChecks.batch0205_0000 k

theorem numeric0205 (i : Fin PriceData.ledger0205.ticketCount) :
    Supported (catalogue 205) (PriceData.ledger0205.ticket i).terms
      (PriceData.ledger0205.ticket i).price (PriceData.ledger0205.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0205_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0206 : (catalogue 206).count=9 ∧ (catalogue 206).axis=0 ∧
    Numbers.base0206=Block.rawMatrix (catalogue 206).count (catalogue 206) := by decide +kernel

private theorem windows0206_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 206) PriceData.ledger0206 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 206) PriceData.ledger0206 9 0 Numbers.base0206
    (core0206).1 (core0206).2.1 (core0206).2.2 96 0 19 IntegerChecks.batch0206_0000 k

theorem numeric0206 (i : Fin PriceData.ledger0206.ticketCount) :
    Supported (catalogue 206) (PriceData.ledger0206.ticket i).terms
      (PriceData.ledger0206.ticket i).price (PriceData.ledger0206.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0206_0000 k

private theorem core0207 : (catalogue 207).count=9 ∧ (catalogue 207).axis=0 ∧
    Numbers.base0207=Block.rawMatrix (catalogue 207).count (catalogue 207) := by decide +kernel

private theorem windows0207_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 207) PriceData.ledger0207 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 207) PriceData.ledger0207 9 0 Numbers.base0207
    (core0207).1 (core0207).2.1 (core0207).2.2 96 0 9 IntegerChecks.batch0207_0000 k

theorem numeric0207 (i : Fin PriceData.ledger0207.ticketCount) :
    Supported (catalogue 207) (PriceData.ledger0207.ticket i).terms
      (PriceData.ledger0207.ticket i).price (PriceData.ledger0207.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0207_0000 k

private theorem core0208 : (catalogue 208).count=10 ∧ (catalogue 208).axis=0 ∧
    Numbers.base0208=Block.rawMatrix (catalogue 208).count (catalogue 208) := by decide +kernel

private theorem windows0208_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 208) PriceData.ledger0208 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 208) PriceData.ledger0208 10 0 Numbers.base0208
    (core0208).1 (core0208).2.1 (core0208).2.2 96 0 10 IntegerChecks.batch0208_0000 k

theorem numeric0208 (i : Fin PriceData.ledger0208.ticketCount) :
    Supported (catalogue 208) (PriceData.ledger0208.ticket i).terms
      (PriceData.ledger0208.ticket i).price (PriceData.ledger0208.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0208_0000 k

private theorem core0209 : (catalogue 209).count=9 ∧ (catalogue 209).axis=0 ∧
    Numbers.base0209=Block.rawMatrix (catalogue 209).count (catalogue 209) := by decide +kernel

private theorem windows0209_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 209) PriceData.ledger0209 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 209) PriceData.ledger0209 9 0 Numbers.base0209
    (core0209).1 (core0209).2.1 (core0209).2.2 96 0 15 IntegerChecks.batch0209_0000 k

theorem numeric0209 (i : Fin PriceData.ledger0209.ticketCount) :
    Supported (catalogue 209) (PriceData.ledger0209.ticket i).terms
      (PriceData.ledger0209.ticket i).price (PriceData.ledger0209.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0209_0000 k

private theorem core0210 : (catalogue 210).count=10 ∧ (catalogue 210).axis=0 ∧
    Numbers.base0210=Block.rawMatrix (catalogue 210).count (catalogue 210) := by decide +kernel

private theorem windows0210_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 210) PriceData.ledger0210 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 210) PriceData.ledger0210 10 0 Numbers.base0210
    (core0210).1 (core0210).2.1 (core0210).2.2 96 0 12 IntegerChecks.batch0210_0000 k

theorem numeric0210 (i : Fin PriceData.ledger0210.ticketCount) :
    Supported (catalogue 210) (PriceData.ledger0210.ticket i).terms
      (PriceData.ledger0210.ticket i).price (PriceData.ledger0210.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0210_0000 k

private theorem core0212 : (catalogue 212).count=10 ∧ (catalogue 212).axis=0 ∧
    Numbers.base0212=Block.rawMatrix (catalogue 212).count (catalogue 212) := by decide +kernel

private theorem windows0212_0000 (k : Fin 22) :
    Arithmetic.window (catalogue 212) PriceData.ledger0212 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 212) PriceData.ledger0212 10 0 Numbers.base0212
    (core0212).1 (core0212).2.1 (core0212).2.2 96 0 22 IntegerChecks.batch0212_0000 k

theorem numeric0212 (i : Fin PriceData.ledger0212.ticketCount) :
    Supported (catalogue 212) (PriceData.ledger0212.ticket i).terms
      (PriceData.ledger0212.ticket i).price (PriceData.ledger0212.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0212_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0213 : (catalogue 213).count=11 ∧ (catalogue 213).axis=0 ∧
    Numbers.base0213=Block.rawMatrix (catalogue 213).count (catalogue 213) := by decide +kernel

private theorem windows0213_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 213) PriceData.ledger0213 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 213) PriceData.ledger0213 11 0 Numbers.base0213
    (core0213).1 (core0213).2.1 (core0213).2.2 96 0 12 IntegerChecks.batch0213_0000 k

theorem numeric0213 (i : Fin PriceData.ledger0213.ticketCount) :
    Supported (catalogue 213) (PriceData.ledger0213.ticket i).terms
      (PriceData.ledger0213.ticket i).price (PriceData.ledger0213.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0213_0000 k

private theorem core0214 : (catalogue 214).count=10 ∧ (catalogue 214).axis=0 ∧
    Numbers.base0214=Block.rawMatrix (catalogue 214).count (catalogue 214) := by decide +kernel

private theorem windows0214_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 214) PriceData.ledger0214 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 214) PriceData.ledger0214 10 0 Numbers.base0214
    (core0214).1 (core0214).2.1 (core0214).2.2 96 0 15 IntegerChecks.batch0214_0000 k

theorem numeric0214 (i : Fin PriceData.ledger0214.ticketCount) :
    Supported (catalogue 214) (PriceData.ledger0214.ticket i).terms
      (PriceData.ledger0214.ticket i).price (PriceData.ledger0214.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0214_0000 k

private theorem core0215 : (catalogue 215).count=10 ∧ (catalogue 215).axis=0 ∧
    Numbers.base0215=Block.rawMatrix (catalogue 215).count (catalogue 215) := by decide +kernel

private theorem windows0215_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 215) PriceData.ledger0215 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 215) PriceData.ledger0215 10 0 Numbers.base0215
    (core0215).1 (core0215).2.1 (core0215).2.2 96 0 10 IntegerChecks.batch0215_0000 k

theorem numeric0215 (i : Fin PriceData.ledger0215.ticketCount) :
    Supported (catalogue 215) (PriceData.ledger0215.ticket i).terms
      (PriceData.ledger0215.ticket i).price (PriceData.ledger0215.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0215_0000 k

private theorem core0216 : (catalogue 216).count=11 ∧ (catalogue 216).axis=0 ∧
    Numbers.base0216=Block.rawMatrix (catalogue 216).count (catalogue 216) := by decide +kernel

private theorem windows0216_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 216) PriceData.ledger0216 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 216) PriceData.ledger0216 11 0 Numbers.base0216
    (core0216).1 (core0216).2.1 (core0216).2.2 96 0 12 IntegerChecks.batch0216_0000 k

theorem numeric0216 (i : Fin PriceData.ledger0216.ticketCount) :
    Supported (catalogue 216) (PriceData.ledger0216.ticket i).terms
      (PriceData.ledger0216.ticket i).price (PriceData.ledger0216.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0216_0000 k

private theorem core0217 : (catalogue 217).count=12 ∧ (catalogue 217).axis=0 ∧
    Numbers.base0217=Block.rawMatrix (catalogue 217).count (catalogue 217) := by decide +kernel

private theorem windows0217_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 217) PriceData.ledger0217 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 217) PriceData.ledger0217 12 0 Numbers.base0217
    (core0217).1 (core0217).2.1 (core0217).2.2 96 0 14 IntegerChecks.batch0217_0000 k

theorem numeric0217 (i : Fin PriceData.ledger0217.ticketCount) :
    Supported (catalogue 217) (PriceData.ledger0217.ticket i).terms
      (PriceData.ledger0217.ticket i).price (PriceData.ledger0217.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0217_0000 k

end Levine.BookPair.PriceArithmetic
