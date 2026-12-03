import Levine.BookPairInteger.Part070B00
import Levine.BookPairInteger.Part070B01
import Levine.BookPairInteger.Part070B02
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8148 : (catalogue 8148).count=11 ∧ (catalogue 8148).axis=1 ∧
    Numbers.base8148=Block.rawMatrix (catalogue 8148).count (catalogue 8148) := by decide +kernel

private theorem windows8148_0000 (k : Fin 25) :
    Arithmetic.window (catalogue 8148) PriceData.ledger8148 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8148) PriceData.ledger8148 11 1 Numbers.base8148
    (core8148).1 (core8148).2.1 (core8148).2.2 96 0 25 IntegerChecks.batch8148_0000 k

theorem numeric8148 (i : Fin PriceData.ledger8148.ticketCount) :
    Supported (catalogue 8148) (PriceData.ledger8148.ticket i).terms
      (PriceData.ledger8148.ticket i).price (PriceData.ledger8148.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 25 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8148_0000 k

private theorem core8151 : (catalogue 8151).count=10 ∧ (catalogue 8151).axis=1 ∧
    Numbers.base8151=Block.rawMatrix (catalogue 8151).count (catalogue 8151) := by decide +kernel

private theorem windows8151_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8151) PriceData.ledger8151 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8151) PriceData.ledger8151 10 1 Numbers.base8151
    (core8151).1 (core8151).2.1 (core8151).2.2 96 0 10 IntegerChecks.batch8151_0000 k

theorem numeric8151 (i : Fin PriceData.ledger8151.ticketCount) :
    Supported (catalogue 8151) (PriceData.ledger8151.ticket i).terms
      (PriceData.ledger8151.ticket i).price (PriceData.ledger8151.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8151_0000 k

private theorem core8152 : (catalogue 8152).count=11 ∧ (catalogue 8152).axis=1 ∧
    Numbers.base8152=Block.rawMatrix (catalogue 8152).count (catalogue 8152) := by decide +kernel

private theorem windows8152_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8152) PriceData.ledger8152 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8152) PriceData.ledger8152 11 1 Numbers.base8152
    (core8152).1 (core8152).2.1 (core8152).2.2 96 0 12 IntegerChecks.batch8152_0000 k

theorem numeric8152 (i : Fin PriceData.ledger8152.ticketCount) :
    Supported (catalogue 8152) (PriceData.ledger8152.ticket i).terms
      (PriceData.ledger8152.ticket i).price (PriceData.ledger8152.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8152_0000 k

private theorem core8154 : (catalogue 8154).count=11 ∧ (catalogue 8154).axis=1 ∧
    Numbers.base8154=Block.rawMatrix (catalogue 8154).count (catalogue 8154) := by decide +kernel

private theorem windows8154_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8154) PriceData.ledger8154 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8154) PriceData.ledger8154 11 1 Numbers.base8154
    (core8154).1 (core8154).2.1 (core8154).2.2 96 0 12 IntegerChecks.batch8154_0000 k

theorem numeric8154 (i : Fin PriceData.ledger8154.ticketCount) :
    Supported (catalogue 8154) (PriceData.ledger8154.ticket i).terms
      (PriceData.ledger8154.ticket i).price (PriceData.ledger8154.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8154_0000 k

private theorem core8155 : (catalogue 8155).count=12 ∧ (catalogue 8155).axis=1 ∧
    Numbers.base8155=Block.rawMatrix (catalogue 8155).count (catalogue 8155) := by decide +kernel

private theorem windows8155_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 8155) PriceData.ledger8155 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8155) PriceData.ledger8155 12 1 Numbers.base8155
    (core8155).1 (core8155).2.1 (core8155).2.2 96 0 14 IntegerChecks.batch8155_0000 k

theorem numeric8155 (i : Fin PriceData.ledger8155.ticketCount) :
    Supported (catalogue 8155) (PriceData.ledger8155.ticket i).terms
      (PriceData.ledger8155.ticket i).price (PriceData.ledger8155.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8155_0000 k

private theorem core8156 : (catalogue 8156).count=11 ∧ (catalogue 8156).axis=1 ∧
    Numbers.base8156=Block.rawMatrix (catalogue 8156).count (catalogue 8156) := by decide +kernel

private theorem windows8156_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8156) PriceData.ledger8156 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8156) PriceData.ledger8156 11 1 Numbers.base8156
    (core8156).1 (core8156).2.1 (core8156).2.2 96 0 12 IntegerChecks.batch8156_0000 k

theorem numeric8156 (i : Fin PriceData.ledger8156.ticketCount) :
    Supported (catalogue 8156) (PriceData.ledger8156.ticket i).terms
      (PriceData.ledger8156.ticket i).price (PriceData.ledger8156.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8156_0000 k

private theorem core8157 : (catalogue 8157).count=11 ∧ (catalogue 8157).axis=1 ∧
    Numbers.base8157=Block.rawMatrix (catalogue 8157).count (catalogue 8157) := by decide +kernel

private theorem windows8157_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8157) PriceData.ledger8157 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8157) PriceData.ledger8157 11 1 Numbers.base8157
    (core8157).1 (core8157).2.1 (core8157).2.2 96 0 12 IntegerChecks.batch8157_0000 k

theorem numeric8157 (i : Fin PriceData.ledger8157.ticketCount) :
    Supported (catalogue 8157) (PriceData.ledger8157.ticket i).terms
      (PriceData.ledger8157.ticket i).price (PriceData.ledger8157.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8157_0000 k

private theorem core8158 : (catalogue 8158).count=12 ∧ (catalogue 8158).axis=1 ∧
    Numbers.base8158=Block.rawMatrix (catalogue 8158).count (catalogue 8158) := by decide +kernel

private theorem windows8158_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 8158) PriceData.ledger8158 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8158) PriceData.ledger8158 12 1 Numbers.base8158
    (core8158).1 (core8158).2.1 (core8158).2.2 96 0 14 IntegerChecks.batch8158_0000 k

theorem numeric8158 (i : Fin PriceData.ledger8158.ticketCount) :
    Supported (catalogue 8158) (PriceData.ledger8158.ticket i).terms
      (PriceData.ledger8158.ticket i).price (PriceData.ledger8158.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8158_0000 k

private theorem core8159 : (catalogue 8159).count=10 ∧ (catalogue 8159).axis=1 ∧
    Numbers.base8159=Block.rawMatrix (catalogue 8159).count (catalogue 8159) := by decide +kernel

private theorem windows8159_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8159) PriceData.ledger8159 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8159) PriceData.ledger8159 10 1 Numbers.base8159
    (core8159).1 (core8159).2.1 (core8159).2.2 96 0 11 IntegerChecks.batch8159_0000 k

theorem numeric8159 (i : Fin PriceData.ledger8159.ticketCount) :
    Supported (catalogue 8159) (PriceData.ledger8159.ticket i).terms
      (PriceData.ledger8159.ticket i).price (PriceData.ledger8159.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8159_0000 k

private theorem core8161 : (catalogue 8161).count=10 ∧ (catalogue 8161).axis=1 ∧
    Numbers.base8161=Block.rawMatrix (catalogue 8161).count (catalogue 8161) := by decide +kernel

private theorem windows8161_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8161) PriceData.ledger8161 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8161) PriceData.ledger8161 10 1 Numbers.base8161
    (core8161).1 (core8161).2.1 (core8161).2.2 96 0 11 IntegerChecks.batch8161_0000 k

theorem numeric8161 (i : Fin PriceData.ledger8161.ticketCount) :
    Supported (catalogue 8161) (PriceData.ledger8161.ticket i).terms
      (PriceData.ledger8161.ticket i).price (PriceData.ledger8161.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8161_0000 k

private theorem core8162 : (catalogue 8162).count=10 ∧ (catalogue 8162).axis=1 ∧
    Numbers.base8162=Block.rawMatrix (catalogue 8162).count (catalogue 8162) := by decide +kernel

private theorem windows8162_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 8162) PriceData.ledger8162 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8162) PriceData.ledger8162 10 1 Numbers.base8162
    (core8162).1 (core8162).2.1 (core8162).2.2 96 0 13 IntegerChecks.batch8162_0000 k

theorem numeric8162 (i : Fin PriceData.ledger8162.ticketCount) :
    Supported (catalogue 8162) (PriceData.ledger8162.ticket i).terms
      (PriceData.ledger8162.ticket i).price (PriceData.ledger8162.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8162_0000 k

private theorem core8163 : (catalogue 8163).count=10 ∧ (catalogue 8163).axis=1 ∧
    Numbers.base8163=Block.rawMatrix (catalogue 8163).count (catalogue 8163) := by decide +kernel

private theorem windows8163_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8163) PriceData.ledger8163 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8163) PriceData.ledger8163 10 1 Numbers.base8163
    (core8163).1 (core8163).2.1 (core8163).2.2 96 0 10 IntegerChecks.batch8163_0000 k

theorem numeric8163 (i : Fin PriceData.ledger8163.ticketCount) :
    Supported (catalogue 8163) (PriceData.ledger8163.ticket i).terms
      (PriceData.ledger8163.ticket i).price (PriceData.ledger8163.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8163_0000 k

private theorem core8166 : (catalogue 8166).count=10 ∧ (catalogue 8166).axis=1 ∧
    Numbers.base8166=Block.rawMatrix (catalogue 8166).count (catalogue 8166) := by decide +kernel

private theorem windows8166_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8166) PriceData.ledger8166 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8166) PriceData.ledger8166 10 1 Numbers.base8166
    (core8166).1 (core8166).2.1 (core8166).2.2 96 0 10 IntegerChecks.batch8166_0000 k

theorem numeric8166 (i : Fin PriceData.ledger8166.ticketCount) :
    Supported (catalogue 8166) (PriceData.ledger8166.ticket i).terms
      (PriceData.ledger8166.ticket i).price (PriceData.ledger8166.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8166_0000 k

private theorem core8167 : (catalogue 8167).count=11 ∧ (catalogue 8167).axis=1 ∧
    Numbers.base8167=Block.rawMatrix (catalogue 8167).count (catalogue 8167) := by decide +kernel

private theorem windows8167_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8167) PriceData.ledger8167 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8167) PriceData.ledger8167 11 1 Numbers.base8167
    (core8167).1 (core8167).2.1 (core8167).2.2 96 0 12 IntegerChecks.batch8167_0000 k

theorem numeric8167 (i : Fin PriceData.ledger8167.ticketCount) :
    Supported (catalogue 8167) (PriceData.ledger8167.ticket i).terms
      (PriceData.ledger8167.ticket i).price (PriceData.ledger8167.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8167_0000 k

private theorem core8170 : (catalogue 8170).count=11 ∧ (catalogue 8170).axis=1 ∧
    Numbers.base8170=Block.rawMatrix (catalogue 8170).count (catalogue 8170) := by decide +kernel

private theorem windows8170_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8170) PriceData.ledger8170 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8170) PriceData.ledger8170 11 1 Numbers.base8170
    (core8170).1 (core8170).2.1 (core8170).2.2 96 0 12 IntegerChecks.batch8170_0000 k

theorem numeric8170 (i : Fin PriceData.ledger8170.ticketCount) :
    Supported (catalogue 8170) (PriceData.ledger8170.ticket i).terms
      (PriceData.ledger8170.ticket i).price (PriceData.ledger8170.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8170_0000 k

private theorem core8171 : (catalogue 8171).count=9 ∧ (catalogue 8171).axis=1 ∧
    Numbers.base8171=Block.rawMatrix (catalogue 8171).count (catalogue 8171) := by decide +kernel

private theorem windows8171_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8171) PriceData.ledger8171 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8171) PriceData.ledger8171 9 1 Numbers.base8171
    (core8171).1 (core8171).2.1 (core8171).2.2 96 0 12 IntegerChecks.batch8171_0000 k

theorem numeric8171 (i : Fin PriceData.ledger8171.ticketCount) :
    Supported (catalogue 8171) (PriceData.ledger8171.ticket i).terms
      (PriceData.ledger8171.ticket i).price (PriceData.ledger8171.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8171_0000 k

end Levine.BookPair.PriceArithmetic
