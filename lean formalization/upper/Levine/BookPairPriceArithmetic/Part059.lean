import Levine.BookPairInteger.Part059B00
import Levine.BookPairInteger.Part059B01
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core3727 : (catalogue 3727).count=9 ∧ (catalogue 3727).axis=0 ∧
    Numbers.base3727=Block.rawMatrix (catalogue 3727).count (catalogue 3727) := by decide +kernel

private theorem windows3727_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 3727) PriceData.ledger3727 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3727) PriceData.ledger3727 9 0 Numbers.base3727
    (core3727).1 (core3727).2.1 (core3727).2.2 96 0 9 IntegerChecks.batch3727_0000 k

theorem numeric3727 (i : Fin PriceData.ledger3727.ticketCount) :
    Supported (catalogue 3727) (PriceData.ledger3727.ticket i).terms
      (PriceData.ledger3727.ticket i).price (PriceData.ledger3727.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3727_0000 k

private theorem core3734 : (catalogue 3734).count=9 ∧ (catalogue 3734).axis=0 ∧
    Numbers.base3734=Block.rawMatrix (catalogue 3734).count (catalogue 3734) := by decide +kernel

private theorem windows3734_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3734) PriceData.ledger3734 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3734) PriceData.ledger3734 9 0 Numbers.base3734
    (core3734).1 (core3734).2.1 (core3734).2.2 96 0 8 IntegerChecks.batch3734_0000 k

theorem numeric3734 (i : Fin PriceData.ledger3734.ticketCount) :
    Supported (catalogue 3734) (PriceData.ledger3734.ticket i).terms
      (PriceData.ledger3734.ticket i).price (PriceData.ledger3734.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3734_0000 k

private theorem core3738 : (catalogue 3738).count=9 ∧ (catalogue 3738).axis=0 ∧
    Numbers.base3738=Block.rawMatrix (catalogue 3738).count (catalogue 3738) := by decide +kernel

private theorem windows3738_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 3738) PriceData.ledger3738 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3738) PriceData.ledger3738 9 0 Numbers.base3738
    (core3738).1 (core3738).2.1 (core3738).2.2 96 0 9 IntegerChecks.batch3738_0000 k

theorem numeric3738 (i : Fin PriceData.ledger3738.ticketCount) :
    Supported (catalogue 3738) (PriceData.ledger3738.ticket i).terms
      (PriceData.ledger3738.ticket i).price (PriceData.ledger3738.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3738_0000 k

private theorem core3740 : (catalogue 3740).count=9 ∧ (catalogue 3740).axis=0 ∧
    Numbers.base3740=Block.rawMatrix (catalogue 3740).count (catalogue 3740) := by decide +kernel

private theorem windows3740_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3740) PriceData.ledger3740 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3740) PriceData.ledger3740 9 0 Numbers.base3740
    (core3740).1 (core3740).2.1 (core3740).2.2 96 0 8 IntegerChecks.batch3740_0000 k

theorem numeric3740 (i : Fin PriceData.ledger3740.ticketCount) :
    Supported (catalogue 3740) (PriceData.ledger3740.ticket i).terms
      (PriceData.ledger3740.ticket i).price (PriceData.ledger3740.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3740_0000 k

private theorem core3742 : (catalogue 3742).count=9 ∧ (catalogue 3742).axis=0 ∧
    Numbers.base3742=Block.rawMatrix (catalogue 3742).count (catalogue 3742) := by decide +kernel

private theorem windows3742_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 3742) PriceData.ledger3742 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3742) PriceData.ledger3742 9 0 Numbers.base3742
    (core3742).1 (core3742).2.1 (core3742).2.2 96 0 9 IntegerChecks.batch3742_0000 k

theorem numeric3742 (i : Fin PriceData.ledger3742.ticketCount) :
    Supported (catalogue 3742) (PriceData.ledger3742.ticket i).terms
      (PriceData.ledger3742.ticket i).price (PriceData.ledger3742.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3742_0000 k

private theorem core3774 : (catalogue 3774).count=9 ∧ (catalogue 3774).axis=0 ∧
    Numbers.base3774=Block.rawMatrix (catalogue 3774).count (catalogue 3774) := by decide +kernel

private theorem windows3774_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3774) PriceData.ledger3774 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3774) PriceData.ledger3774 9 0 Numbers.base3774
    (core3774).1 (core3774).2.1 (core3774).2.2 96 0 8 IntegerChecks.batch3774_0000 k

theorem numeric3774 (i : Fin PriceData.ledger3774.ticketCount) :
    Supported (catalogue 3774) (PriceData.ledger3774.ticket i).terms
      (PriceData.ledger3774.ticket i).price (PriceData.ledger3774.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3774_0000 k

private theorem core4320 : (catalogue 4320).count=9 ∧ (catalogue 4320).axis=0 ∧
    Numbers.base4320=Block.rawMatrix (catalogue 4320).count (catalogue 4320) := by decide +kernel

private theorem windows4320_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 4320) PriceData.ledger4320 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4320) PriceData.ledger4320 9 0 Numbers.base4320
    (core4320).1 (core4320).2.1 (core4320).2.2 96 0 10 IntegerChecks.batch4320_0000 k

theorem numeric4320 (i : Fin PriceData.ledger4320.ticketCount) :
    Supported (catalogue 4320) (PriceData.ledger4320.ticket i).terms
      (PriceData.ledger4320.ticket i).price (PriceData.ledger4320.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4320_0000 k

private theorem core4483 : (catalogue 4483).count=9 ∧ (catalogue 4483).axis=0 ∧
    Numbers.base4483=Block.rawMatrix (catalogue 4483).count (catalogue 4483) := by decide +kernel

private theorem windows4483_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 4483) PriceData.ledger4483 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4483) PriceData.ledger4483 9 0 Numbers.base4483
    (core4483).1 (core4483).2.1 (core4483).2.2 96 0 10 IntegerChecks.batch4483_0000 k

theorem numeric4483 (i : Fin PriceData.ledger4483.ticketCount) :
    Supported (catalogue 4483) (PriceData.ledger4483.ticket i).terms
      (PriceData.ledger4483.ticket i).price (PriceData.ledger4483.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4483_0000 k

private theorem core4537 : (catalogue 4537).count=9 ∧ (catalogue 4537).axis=0 ∧
    Numbers.base4537=Block.rawMatrix (catalogue 4537).count (catalogue 4537) := by decide +kernel

private theorem windows4537_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 4537) PriceData.ledger4537 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4537) PriceData.ledger4537 9 0 Numbers.base4537
    (core4537).1 (core4537).2.1 (core4537).2.2 96 0 8 IntegerChecks.batch4537_0000 k

theorem numeric4537 (i : Fin PriceData.ledger4537.ticketCount) :
    Supported (catalogue 4537) (PriceData.ledger4537.ticket i).terms
      (PriceData.ledger4537.ticket i).price (PriceData.ledger4537.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4537_0000 k

private theorem core4591 : (catalogue 4591).count=9 ∧ (catalogue 4591).axis=0 ∧
    Numbers.base4591=Block.rawMatrix (catalogue 4591).count (catalogue 4591) := by decide +kernel

private theorem windows4591_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 4591) PriceData.ledger4591 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4591) PriceData.ledger4591 9 0 Numbers.base4591
    (core4591).1 (core4591).2.1 (core4591).2.2 96 0 9 IntegerChecks.batch4591_0000 k

theorem numeric4591 (i : Fin PriceData.ledger4591.ticketCount) :
    Supported (catalogue 4591) (PriceData.ledger4591.ticket i).terms
      (PriceData.ledger4591.ticket i).price (PriceData.ledger4591.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4591_0000 k

private theorem core4652 : (catalogue 4652).count=9 ∧ (catalogue 4652).axis=0 ∧
    Numbers.base4652=Block.rawMatrix (catalogue 4652).count (catalogue 4652) := by decide +kernel

private theorem windows4652_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 4652) PriceData.ledger4652 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4652) PriceData.ledger4652 9 0 Numbers.base4652
    (core4652).1 (core4652).2.1 (core4652).2.2 96 0 8 IntegerChecks.batch4652_0000 k

theorem numeric4652 (i : Fin PriceData.ledger4652.ticketCount) :
    Supported (catalogue 4652) (PriceData.ledger4652.ticket i).terms
      (PriceData.ledger4652.ticket i).price (PriceData.ledger4652.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4652_0000 k

private theorem core4734 : (catalogue 4734).count=9 ∧ (catalogue 4734).axis=0 ∧
    Numbers.base4734=Block.rawMatrix (catalogue 4734).count (catalogue 4734) := by decide +kernel

private theorem windows4734_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 4734) PriceData.ledger4734 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4734) PriceData.ledger4734 9 0 Numbers.base4734
    (core4734).1 (core4734).2.1 (core4734).2.2 96 0 8 IntegerChecks.batch4734_0000 k

theorem numeric4734 (i : Fin PriceData.ledger4734.ticketCount) :
    Supported (catalogue 4734) (PriceData.ledger4734.ticket i).terms
      (PriceData.ledger4734.ticket i).price (PriceData.ledger4734.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4734_0000 k

private theorem core4770 : (catalogue 4770).count=9 ∧ (catalogue 4770).axis=0 ∧
    Numbers.base4770=Block.rawMatrix (catalogue 4770).count (catalogue 4770) := by decide +kernel

private theorem windows4770_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 4770) PriceData.ledger4770 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4770) PriceData.ledger4770 9 0 Numbers.base4770
    (core4770).1 (core4770).2.1 (core4770).2.2 96 0 8 IntegerChecks.batch4770_0000 k

theorem numeric4770 (i : Fin PriceData.ledger4770.ticketCount) :
    Supported (catalogue 4770) (PriceData.ledger4770.ticket i).terms
      (PriceData.ledger4770.ticket i).price (PriceData.ledger4770.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4770_0000 k

private theorem core4861 : (catalogue 4861).count=9 ∧ (catalogue 4861).axis=0 ∧
    Numbers.base4861=Block.rawMatrix (catalogue 4861).count (catalogue 4861) := by decide +kernel

private theorem windows4861_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 4861) PriceData.ledger4861 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4861) PriceData.ledger4861 9 0 Numbers.base4861
    (core4861).1 (core4861).2.1 (core4861).2.2 96 0 15 IntegerChecks.batch4861_0000 k

theorem numeric4861 (i : Fin PriceData.ledger4861.ticketCount) :
    Supported (catalogue 4861) (PriceData.ledger4861.ticket i).terms
      (PriceData.ledger4861.ticket i).price (PriceData.ledger4861.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4861_0000 k

private theorem core4862 : (catalogue 4862).count=10 ∧ (catalogue 4862).axis=0 ∧
    Numbers.base4862=Block.rawMatrix (catalogue 4862).count (catalogue 4862) := by decide +kernel

private theorem windows4862_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 4862) PriceData.ledger4862 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4862) PriceData.ledger4862 10 0 Numbers.base4862
    (core4862).1 (core4862).2.1 (core4862).2.2 96 0 12 IntegerChecks.batch4862_0000 k

theorem numeric4862 (i : Fin PriceData.ledger4862.ticketCount) :
    Supported (catalogue 4862) (PriceData.ledger4862.ticket i).terms
      (PriceData.ledger4862.ticket i).price (PriceData.ledger4862.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4862_0000 k

private theorem core4864 : (catalogue 4864).count=10 ∧ (catalogue 4864).axis=0 ∧
    Numbers.base4864=Block.rawMatrix (catalogue 4864).count (catalogue 4864) := by decide +kernel

private theorem windows4864_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 4864) PriceData.ledger4864 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4864) PriceData.ledger4864 10 0 Numbers.base4864
    (core4864).1 (core4864).2.1 (core4864).2.2 96 0 10 IntegerChecks.batch4864_0000 k

theorem numeric4864 (i : Fin PriceData.ledger4864.ticketCount) :
    Supported (catalogue 4864) (PriceData.ledger4864.ticket i).terms
      (PriceData.ledger4864.ticket i).price (PriceData.ledger4864.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4864_0000 k

end Levine.BookPair.PriceArithmetic
