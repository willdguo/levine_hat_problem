import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8226Part000
import Levine.BookPriceWindows.Row8226Part001
import Levine.BookPriceWindows.Row8226Part002
import Levine.BookPriceWindows.Row8226Part003
import Levine.BookPriceWindows.Row8226Part004
import Levine.BookPriceWindows.Row8226Part005
import Levine.BookPriceWindows.Row8226Part006
import Levine.BookPriceWindows.Row8226Part007
import Levine.BookPriceWindows.Row8226Part008
import Levine.BookPriceWindows.Row8226Part009
import Levine.BookPriceWindows.Row8226Part010
import Levine.BookPriceWindows.Row8226Part011
import Levine.BookPriceWindows.Row8226Part012
import Levine.BookPriceWindows.Row8226Part013
import Levine.BookPriceWindows.Row8226Part014
import Levine.BookPriceWindows.Row8226Part015
import Levine.BookPriceWindows.Row8226Part016
import Levine.BookPriceWindows.Row8226Part017
import Levine.BookPriceWindows.Row8226Part018
import Levine.BookPriceWindows.Row8226Part019
import Levine.BookPriceWindows.Row8226Part020
import Levine.BookPriceWindows.Row8226Part021
import Levine.BookPriceWindows.Row8226Part022
import Levine.BookPriceWindows.Row8226Part023
import Levine.BookPriceWindows.Row8226Part024
import Levine.BookPriceWindows.Row8226Part025
import Levine.BookPairClassNumbers.Part073
import Levine.BookPairPriceData.Part073
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch8226From42To126 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 42 84 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 42) (total := 84)
    batch8226Part001 batch8226Part002 rfl rfl

private theorem residualBatch8226From0To126 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 126 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 84) (total := 126)
    batch8226Part000 residualBatch8226From42To126 rfl rfl

private theorem residualBatch8226From168To252 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 168 84 = true :=
  Projected.append_exact (start := 168) (middle := 210) (a := 42) (b := 42) (total := 84)
    batch8226Part004 batch8226Part005 rfl rfl

private theorem residualBatch8226From126To252 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 126 126 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 84) (total := 126)
    batch8226Part003 residualBatch8226From168To252 rfl rfl

private theorem residualBatch8226From0To252 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 252 = true :=
  Projected.append_exact (start := 0) (middle := 126) (a := 126) (b := 126) (total := 252)
    residualBatch8226From0To126 residualBatch8226From126To252 rfl rfl

private theorem residualBatch8226From294To378 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 294 84 = true :=
  Projected.append_exact (start := 294) (middle := 336) (a := 42) (b := 42) (total := 84)
    batch8226Part007 batch8226Part008 rfl rfl

private theorem residualBatch8226From252To378 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 252 126 = true :=
  Projected.append_exact (start := 252) (middle := 294) (a := 42) (b := 84) (total := 126)
    batch8226Part006 residualBatch8226From294To378 rfl rfl

private theorem residualBatch8226From378To462 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 378 84 = true :=
  Projected.append_exact (start := 378) (middle := 420) (a := 42) (b := 42) (total := 84)
    batch8226Part009 batch8226Part010 rfl rfl

private theorem residualBatch8226From462To546 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 84 = true :=
  Projected.append_exact (start := 462) (middle := 504) (a := 42) (b := 42) (total := 84)
    batch8226Part011 batch8226Part012 rfl rfl

private theorem residualBatch8226From378To546 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 378 168 = true :=
  Projected.append_exact (start := 378) (middle := 462) (a := 84) (b := 84) (total := 168)
    residualBatch8226From378To462 residualBatch8226From462To546 rfl rfl

private theorem residualBatch8226From252To546 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 252 294 = true :=
  Projected.append_exact (start := 252) (middle := 378) (a := 126) (b := 168) (total := 294)
    residualBatch8226From252To378 residualBatch8226From378To546 rfl rfl

private theorem residualBatch8226From0To546 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 546 = true :=
  Projected.append_exact (start := 0) (middle := 252) (a := 252) (b := 294) (total := 546)
    residualBatch8226From0To252 residualBatch8226From252To546 rfl rfl

private theorem residualBatch8226From588To672 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 84 = true :=
  Projected.append_exact (start := 588) (middle := 630) (a := 42) (b := 42) (total := 84)
    batch8226Part014 batch8226Part015 rfl rfl

private theorem residualBatch8226From546To672 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 126 = true :=
  Projected.append_exact (start := 546) (middle := 588) (a := 42) (b := 84) (total := 126)
    batch8226Part013 residualBatch8226From588To672 rfl rfl

private theorem residualBatch8226From714To798 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 84 = true :=
  Projected.append_exact (start := 714) (middle := 756) (a := 42) (b := 42) (total := 84)
    batch8226Part017 batch8226Part018 rfl rfl

private theorem residualBatch8226From672To798 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 672 126 = true :=
  Projected.append_exact (start := 672) (middle := 714) (a := 42) (b := 84) (total := 126)
    batch8226Part016 residualBatch8226From714To798 rfl rfl

private theorem residualBatch8226From546To798 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 252 = true :=
  Projected.append_exact (start := 546) (middle := 672) (a := 126) (b := 126) (total := 252)
    residualBatch8226From546To672 residualBatch8226From672To798 rfl rfl

private theorem residualBatch8226From840To924 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 840 84 = true :=
  Projected.append_exact (start := 840) (middle := 882) (a := 42) (b := 42) (total := 84)
    batch8226Part020 batch8226Part021 rfl rfl

private theorem residualBatch8226From798To924 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 126 = true :=
  Projected.append_exact (start := 798) (middle := 840) (a := 42) (b := 84) (total := 126)
    batch8226Part019 residualBatch8226From840To924 rfl rfl

private theorem residualBatch8226From924To1008 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 84 = true :=
  Projected.append_exact (start := 924) (middle := 966) (a := 42) (b := 42) (total := 84)
    batch8226Part022 batch8226Part023 rfl rfl

private theorem residualBatch8226From1008To1069 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 61 = true :=
  Projected.append_exact (start := 1008) (middle := 1050) (a := 42) (b := 19) (total := 61)
    batch8226Part024 batch8226Part025 rfl rfl

private theorem residualBatch8226From924To1069 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 145 = true :=
  Projected.append_exact (start := 924) (middle := 1008) (a := 84) (b := 61) (total := 145)
    residualBatch8226From924To1008 residualBatch8226From1008To1069 rfl rfl

private theorem residualBatch8226From798To1069 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 271 = true :=
  Projected.append_exact (start := 798) (middle := 924) (a := 126) (b := 145) (total := 271)
    residualBatch8226From798To924 residualBatch8226From924To1069 rfl rfl

private theorem residualBatch8226From546To1069 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 523 = true :=
  Projected.append_exact (start := 546) (middle := 798) (a := 252) (b := 271) (total := 523)
    residualBatch8226From546To798 residualBatch8226From798To1069 rfl rfl

theorem residualBatch8226 :
    Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 1069 = true :=
  Projected.append_exact (start := 0) (middle := 546) (a := 546) (b := 523) (total := 1069)
    residualBatch8226From0To546 residualBatch8226From546To1069 rfl rfl

end Levine.BookPair.IntegerChecks
