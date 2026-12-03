import Levine.BookPairInteger.Part026B00
import Levine.BookPairInteger.Part026B01
import Levine.BookPairInteger.Part026B02
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0171 : (catalogue 171).count=11 ∧ (catalogue 171).axis=0 ∧
    Numbers.base0171=Block.rawMatrix (catalogue 171).count (catalogue 171) := by decide +kernel

private theorem windows0171_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 171) PriceData.ledger0171 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 171) PriceData.ledger0171 11 0 Numbers.base0171
    (core0171).1 (core0171).2.1 (core0171).2.2 96 0 15 IntegerChecks.batch0171_0000 k

theorem numeric0171 (i : Fin PriceData.ledger0171.ticketCount) :
    Supported (catalogue 171) (PriceData.ledger0171.ticket i).terms
      (PriceData.ledger0171.ticket i).price (PriceData.ledger0171.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0171_0000 k

private theorem core0173 : (catalogue 173).count=10 ∧ (catalogue 173).axis=0 ∧
    Numbers.base0173=Block.rawMatrix (catalogue 173).count (catalogue 173) := by decide +kernel

private theorem windows0173_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 173) PriceData.ledger0173 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 173) PriceData.ledger0173 10 0 Numbers.base0173
    (core0173).1 (core0173).2.1 (core0173).2.2 96 0 11 IntegerChecks.batch0173_0000 k

theorem numeric0173 (i : Fin PriceData.ledger0173.ticketCount) :
    Supported (catalogue 173) (PriceData.ledger0173.ticket i).terms
      (PriceData.ledger0173.ticket i).price (PriceData.ledger0173.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0173_0000 k

private theorem core0177 : (catalogue 177).count=10 ∧ (catalogue 177).axis=0 ∧
    Numbers.base0177=Block.rawMatrix (catalogue 177).count (catalogue 177) := by decide +kernel

private theorem windows0177_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 177) PriceData.ledger0177 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 177) PriceData.ledger0177 10 0 Numbers.base0177
    (core0177).1 (core0177).2.1 (core0177).2.2 96 0 11 IntegerChecks.batch0177_0000 k

theorem numeric0177 (i : Fin PriceData.ledger0177.ticketCount) :
    Supported (catalogue 177) (PriceData.ledger0177.ticket i).terms
      (PriceData.ledger0177.ticket i).price (PriceData.ledger0177.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0177_0000 k

private theorem core0179 : (catalogue 179).count=11 ∧ (catalogue 179).axis=0 ∧
    Numbers.base0179=Block.rawMatrix (catalogue 179).count (catalogue 179) := by decide +kernel

private theorem windows0179_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 179) PriceData.ledger0179 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 179) PriceData.ledger0179 11 0 Numbers.base0179
    (core0179).1 (core0179).2.1 (core0179).2.2 96 0 12 IntegerChecks.batch0179_0000 k

theorem numeric0179 (i : Fin PriceData.ledger0179.ticketCount) :
    Supported (catalogue 179) (PriceData.ledger0179.ticket i).terms
      (PriceData.ledger0179.ticket i).price (PriceData.ledger0179.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0179_0000 k

private theorem core0180 : (catalogue 180).count=11 ∧ (catalogue 180).axis=0 ∧
    Numbers.base0180=Block.rawMatrix (catalogue 180).count (catalogue 180) := by decide +kernel

private theorem windows0180_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 180) PriceData.ledger0180 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 180) PriceData.ledger0180 11 0 Numbers.base0180
    (core0180).1 (core0180).2.1 (core0180).2.2 96 0 12 IntegerChecks.batch0180_0000 k

theorem numeric0180 (i : Fin PriceData.ledger0180.ticketCount) :
    Supported (catalogue 180) (PriceData.ledger0180.ticket i).terms
      (PriceData.ledger0180.ticket i).price (PriceData.ledger0180.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0180_0000 k

private theorem core0181 : (catalogue 181).count=11 ∧ (catalogue 181).axis=0 ∧
    Numbers.base0181=Block.rawMatrix (catalogue 181).count (catalogue 181) := by decide +kernel

private theorem windows0181_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 181) PriceData.ledger0181 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 181) PriceData.ledger0181 11 0 Numbers.base0181
    (core0181).1 (core0181).2.1 (core0181).2.2 96 0 12 IntegerChecks.batch0181_0000 k

theorem numeric0181 (i : Fin PriceData.ledger0181.ticketCount) :
    Supported (catalogue 181) (PriceData.ledger0181.ticket i).terms
      (PriceData.ledger0181.ticket i).price (PriceData.ledger0181.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0181_0000 k

private theorem core0182 : (catalogue 182).count=11 ∧ (catalogue 182).axis=0 ∧
    Numbers.base0182=Block.rawMatrix (catalogue 182).count (catalogue 182) := by decide +kernel

private theorem windows0182_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 182) PriceData.ledger0182 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 182) PriceData.ledger0182 11 0 Numbers.base0182
    (core0182).1 (core0182).2.1 (core0182).2.2 96 0 12 IntegerChecks.batch0182_0000 k

theorem numeric0182 (i : Fin PriceData.ledger0182.ticketCount) :
    Supported (catalogue 182) (PriceData.ledger0182.ticket i).terms
      (PriceData.ledger0182.ticket i).price (PriceData.ledger0182.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0182_0000 k

private theorem core0183 : (catalogue 183).count=11 ∧ (catalogue 183).axis=0 ∧
    Numbers.base0183=Block.rawMatrix (catalogue 183).count (catalogue 183) := by decide +kernel

private theorem windows0183_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 183) PriceData.ledger0183 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 183) PriceData.ledger0183 11 0 Numbers.base0183
    (core0183).1 (core0183).2.1 (core0183).2.2 96 0 13 IntegerChecks.batch0183_0000 k

theorem numeric0183 (i : Fin PriceData.ledger0183.ticketCount) :
    Supported (catalogue 183) (PriceData.ledger0183.ticket i).terms
      (PriceData.ledger0183.ticket i).price (PriceData.ledger0183.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0183_0000 k

private theorem core0184 : (catalogue 184).count=11 ∧ (catalogue 184).axis=0 ∧
    Numbers.base0184=Block.rawMatrix (catalogue 184).count (catalogue 184) := by decide +kernel

private theorem windows0184_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 184) PriceData.ledger0184 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 184) PriceData.ledger0184 11 0 Numbers.base0184
    (core0184).1 (core0184).2.1 (core0184).2.2 96 0 12 IntegerChecks.batch0184_0000 k

theorem numeric0184 (i : Fin PriceData.ledger0184.ticketCount) :
    Supported (catalogue 184) (PriceData.ledger0184.ticket i).terms
      (PriceData.ledger0184.ticket i).price (PriceData.ledger0184.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0184_0000 k

private theorem core0187 : (catalogue 187).count=12 ∧ (catalogue 187).axis=0 ∧
    Numbers.base0187=Block.rawMatrix (catalogue 187).count (catalogue 187) := by decide +kernel

private theorem windows0187_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 187) PriceData.ledger0187 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 187) PriceData.ledger0187 12 0 Numbers.base0187
    (core0187).1 (core0187).2.1 (core0187).2.2 96 0 14 IntegerChecks.batch0187_0000 k

theorem numeric0187 (i : Fin PriceData.ledger0187.ticketCount) :
    Supported (catalogue 187) (PriceData.ledger0187.ticket i).terms
      (PriceData.ledger0187.ticket i).price (PriceData.ledger0187.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0187_0000 k

private theorem core0194 : (catalogue 194).count=9 ∧ (catalogue 194).axis=0 ∧
    Numbers.base0194=Block.rawMatrix (catalogue 194).count (catalogue 194) := by decide +kernel

private theorem windows0194_0000 (k : Fin 20) :
    Arithmetic.window (catalogue 194) PriceData.ledger0194 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 194) PriceData.ledger0194 9 0 Numbers.base0194
    (core0194).1 (core0194).2.1 (core0194).2.2 96 0 20 IntegerChecks.batch0194_0000 k

theorem numeric0194 (i : Fin PriceData.ledger0194.ticketCount) :
    Supported (catalogue 194) (PriceData.ledger0194.ticket i).terms
      (PriceData.ledger0194.ticket i).price (PriceData.ledger0194.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 20 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0194_0000 k

private theorem core0195 : (catalogue 195).count=9 ∧ (catalogue 195).axis=0 ∧
    Numbers.base0195=Block.rawMatrix (catalogue 195).count (catalogue 195) := by decide +kernel

private theorem windows0195_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 195) PriceData.ledger0195 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 195) PriceData.ledger0195 9 0 Numbers.base0195
    (core0195).1 (core0195).2.1 (core0195).2.2 96 0 9 IntegerChecks.batch0195_0000 k

theorem numeric0195 (i : Fin PriceData.ledger0195.ticketCount) :
    Supported (catalogue 195) (PriceData.ledger0195.ticket i).terms
      (PriceData.ledger0195.ticket i).price (PriceData.ledger0195.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0195_0000 k

private theorem core0196 : (catalogue 196).count=10 ∧ (catalogue 196).axis=0 ∧
    Numbers.base0196=Block.rawMatrix (catalogue 196).count (catalogue 196) := by decide +kernel

private theorem windows0196_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 196) PriceData.ledger0196 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 196) PriceData.ledger0196 10 0 Numbers.base0196
    (core0196).1 (core0196).2.1 (core0196).2.2 96 0 11 IntegerChecks.batch0196_0000 k

theorem numeric0196 (i : Fin PriceData.ledger0196.ticketCount) :
    Supported (catalogue 196) (PriceData.ledger0196.ticket i).terms
      (PriceData.ledger0196.ticket i).price (PriceData.ledger0196.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0196_0000 k

private theorem core0197 : (catalogue 197).count=9 ∧ (catalogue 197).axis=0 ∧
    Numbers.base0197=Block.rawMatrix (catalogue 197).count (catalogue 197) := by decide +kernel

private theorem windows0197_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 197) PriceData.ledger0197 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 197) PriceData.ledger0197 9 0 Numbers.base0197
    (core0197).1 (core0197).2.1 (core0197).2.2 96 0 15 IntegerChecks.batch0197_0000 k

theorem numeric0197 (i : Fin PriceData.ledger0197.ticketCount) :
    Supported (catalogue 197) (PriceData.ledger0197.ticket i).terms
      (PriceData.ledger0197.ticket i).price (PriceData.ledger0197.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0197_0000 k

private theorem core0198 : (catalogue 198).count=10 ∧ (catalogue 198).axis=0 ∧
    Numbers.base0198=Block.rawMatrix (catalogue 198).count (catalogue 198) := by decide +kernel

private theorem windows0198_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 198) PriceData.ledger0198 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 198) PriceData.ledger0198 10 0 Numbers.base0198
    (core0198).1 (core0198).2.1 (core0198).2.2 96 0 12 IntegerChecks.batch0198_0000 k

theorem numeric0198 (i : Fin PriceData.ledger0198.ticketCount) :
    Supported (catalogue 198) (PriceData.ledger0198.ticket i).terms
      (PriceData.ledger0198.ticket i).price (PriceData.ledger0198.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0198_0000 k

end Levine.BookPair.PriceArithmetic
