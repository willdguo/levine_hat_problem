import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0001_05

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2688 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,10,2)],[0,2,4,5,6,7],307003392⟩

theorem verified0001_2688 : state0001_2688.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2688 (by kernel_check_true)

def state0001_2689 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,3,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0001_2689 : state0001_2689.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2689 (by kernel_check_true)

def state0001_2690 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,8,2)],[0,2,4,5,6,7],300613632⟩

theorem verified0001_2690 : state0001_2690.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2690 (by kernel_check_true)

def state0001_2691 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,9,2)],[0,2,4,5,6,7],300613632⟩

theorem verified0001_2691 : state0001_2691.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2691 (by kernel_check_true)

def state0001_2692 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,6,2)],[0,2,4,5,6,7],294715392⟩

theorem verified0001_2692 : state0001_2692.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2692 (by kernel_check_true)

def state0001_2693 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,5,2)],[0,2,4,5,6,7],292749312⟩

theorem verified0001_2693 : state0001_2693.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2693 (by kernel_check_true)

def state0001_2694 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,7,2)],[0,2,4,5,6,7],290783232⟩

theorem verified0001_2694 : state0001_2694.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2694 (by kernel_check_true)

def state0001_2695 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,1,2)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2695 : state0001_2695.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2695 (by kernel_check_true)

def state0001_2696 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,10,1)],[0,2,4,5,6,7],266698752⟩

theorem verified0001_2696 : state0001_2696.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2696 (by kernel_check_true)

def state0001_2697 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,10,7)],[0,2,4,5,6,7],256376832⟩

theorem verified0001_2697 : state0001_2697.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2697 (by kernel_check_true)

def state0001_2698 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,10,5)],[0,2,4,5,6,7],256376832⟩

theorem verified0001_2698 : state0001_2698.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2698 (by kernel_check_true)

def state0001_2699 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,10,6)],[0,2,4,5,6,7],255393792⟩

theorem verified0001_2699 : state0001_2699.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2699 (by kernel_check_true)

def state0001_2700 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,3,10)],[0,2,4,5,6,7],262275072⟩

theorem verified0001_2700 : state0001_2700.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2700 (by kernel_check_true)

def state0001_2701 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,4,10)],[0,2,4,5,6,7],256376832⟩

theorem verified0001_2701 : state0001_2701.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2701 (by kernel_check_true)

def state0001_2702 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,3,1)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2702 : state0001_2702.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2702 (by kernel_check_true)

def state0001_2703 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,4,1)],[0,2,4,5,6,7],265224192⟩

theorem verified0001_2703 : state0001_2703.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2703 (by kernel_check_true)

def state0001_2704 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,8,1)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2704 : state0001_2704.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2704 (by kernel_check_true)

def state0001_2705 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,9,1)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2705 : state0001_2705.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2705 (by kernel_check_true)

def state0001_2706 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,3,4)],[0,2,4,5,6,7],254410752⟩

theorem verified0001_2706 : state0001_2706.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2706 (by kernel_check_true)

def state0001_2707 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,3,5)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_2707 : state0001_2707.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2707 (by kernel_check_true)

def state0001_2708 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,4,6)],[0,2,4,5,6,7],264241152⟩

theorem verified0001_2708 : state0001_2708.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2708 (by kernel_check_true)

def state0001_2709 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,3,6)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2709 : state0001_2709.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2709 (by kernel_check_true)

def state0001_2710 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,3,7)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2710 : state0001_2710.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2710 (by kernel_check_true)

def state0001_2711 : PriceSearch.SearchPosition := ⟨3,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1065910272⟩

theorem verified0001_2711 : state0001_2711.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2711 (by kernel_check_true)

def state0001_2712 : PriceSearch.SearchPosition := ⟨4,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],867827712⟩

private def saved0001_2712 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2711 verified0001_2711 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2712 : state0001_2712.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2712 state0001_2712 (by kernel_check_true)

def state0001_2713 : PriceSearch.SearchPosition := ⟨4,12,[(3,10,1),(1,0,2),(2,1,2),(4,1,11)],[0,5,6,7],811794432⟩

theorem verified0001_2713 : state0001_2713.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2713 (by kernel_check_true)

def state0001_2714 : PriceSearch.SearchPosition := ⟨4,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],810319872⟩

theorem verified0001_2714 : state0001_2714.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2714 (by kernel_check_true)

def state0001_2715 : PriceSearch.SearchPosition := ⟨4,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],809828352⟩

theorem verified0001_2715 : state0001_2715.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2715 (by kernel_check_true)

def state0001_2716 : PriceSearch.SearchPosition := ⟨4,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],809828352⟩

theorem verified0001_2716 : state0001_2716.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2716 (by kernel_check_true)

def state0001_2717 : PriceSearch.SearchPosition := ⟨4,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],807862272⟩

theorem verified0001_2717 : state0001_2717.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2717 (by kernel_check_true)

def state0001_2718 : PriceSearch.SearchPosition := ⟨4,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],807862272⟩

theorem verified0001_2718 : state0001_2718.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2718 (by kernel_check_true)

def state0001_2719 : PriceSearch.SearchPosition := ⟨4,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],806879232⟩

theorem verified0001_2719 : state0001_2719.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2719 (by kernel_check_true)

def state0001_2720 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,2)],[0,4,5,6,7],639762432⟩

private def saved0001_2720 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2712 verified0001_2712 (
    PriceSearch.Saved.insert state0001_2713 verified0001_2713 (
    PriceSearch.Saved.insert state0001_2714 verified0001_2714 (
    PriceSearch.Saved.insert state0001_2715 verified0001_2715 (
    PriceSearch.Saved.insert state0001_2716 verified0001_2716 (
    PriceSearch.Saved.insert state0001_2717 verified0001_2717 (
    PriceSearch.Saved.insert state0001_2718 verified0001_2718 (
    PriceSearch.Saved.insert state0001_2719 verified0001_2719 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_2720 : state0001_2720.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2720 state0001_2720 (by kernel_check_true)

def state0001_2721 : PriceSearch.SearchPosition := ⟨5,12,[(3,10,1),(1,0,2),(2,1,11)],[0,4,5,6,7],565788672⟩

theorem verified0001_2721 : state0001_2721.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2721 (by kernel_check_true)

def state0001_2722 : PriceSearch.SearchPosition := ⟨5,12,[(3,10,1),(1,0,2),(2,11,2)],[0,4,5,6,7],539983872⟩

theorem verified0001_2722 : state0001_2722.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2722 (by kernel_check_true)

def state0001_2723 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,3)],[0,4,5,6,7],562593792⟩

theorem verified0001_2723 : state0001_2723.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2723 (by kernel_check_true)

def state0001_2724 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,4)],[0,4,5,6,7],562593792⟩

theorem verified0001_2724 : state0001_2724.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2724 (by kernel_check_true)

def state0001_2725 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,10)],[0,4,5,6,7],561610752⟩

theorem verified0001_2725 : state0001_2725.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2725 (by kernel_check_true)

def state0001_2726 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,8)],[0,4,5,6,7],563085312⟩

theorem verified0001_2726 : state0001_2726.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2726 (by kernel_check_true)

def state0001_2727 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,9)],[0,4,5,6,7],563085312⟩

theorem verified0001_2727 : state0001_2727.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2727 (by kernel_check_true)

def state0001_2728 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,5)],[0,4,5,6,7],560627712⟩

theorem verified0001_2728 : state0001_2728.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2728 (by kernel_check_true)

def state0001_2729 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,6)],[0,4,5,6,7],560627712⟩

theorem verified0001_2729 : state0001_2729.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2729 (by kernel_check_true)

def state0001_2730 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,7)],[0,4,5,6,7],558661632⟩

theorem verified0001_2730 : state0001_2730.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2730 (by kernel_check_true)

def state0001_2731 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,0)],[0,4,5,6,7],536543232⟩

theorem verified0001_2731 : state0001_2731.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2731 (by kernel_check_true)

def state0001_2732 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,10,2)],[0,4,5,6,7],542932992⟩

theorem verified0001_2732 : state0001_2732.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2732 (by kernel_check_true)

def state0001_2733 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,3,2)],[0,4,5,6,7],536543232⟩

theorem verified0001_2733 : state0001_2733.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2733 (by kernel_check_true)

def state0001_2734 : PriceSearch.SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,4,2)],[0,4,5,6,7],536543232⟩

theorem verified0001_2734 : state0001_2734.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2734 (by kernel_check_true)

def state0001_2735 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,2)],[0,2,4,5,6,7],402849792⟩

private def saved0001_2735 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2720 verified0001_2720 (
    PriceSearch.Saved.insert state0001_2721 verified0001_2721 (
    PriceSearch.Saved.insert state0001_2722 verified0001_2722 (
    PriceSearch.Saved.insert state0001_2723 verified0001_2723 (
    PriceSearch.Saved.insert state0001_2724 verified0001_2724 (
    PriceSearch.Saved.insert state0001_2725 verified0001_2725 (
    PriceSearch.Saved.insert state0001_2726 verified0001_2726 (
    PriceSearch.Saved.insert state0001_2727 verified0001_2727 (
    PriceSearch.Saved.insert state0001_2728 verified0001_2728 (
    PriceSearch.Saved.insert state0001_2729 verified0001_2729 (
    PriceSearch.Saved.insert state0001_2730 verified0001_2730 (
    PriceSearch.Saved.insert state0001_2731 verified0001_2731 (
    PriceSearch.Saved.insert state0001_2732 verified0001_2732 (
    PriceSearch.Saved.insert state0001_2733 verified0001_2733 (
    PriceSearch.Saved.insert state0001_2734 verified0001_2734 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))

theorem verified0001_2735 : state0001_2735.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2735 state0001_2735 (by kernel_check_true)

def state0001_2736 : PriceSearch.SearchPosition := ⟨6,12,[(3,10,1),(1,0,11)],[0,2,4,5,6,7],355418112⟩

theorem verified0001_2736 : state0001_2736.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2736 (by kernel_check_true)

def state0001_2737 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,10)],[0,2,4,5,6,7],355172352⟩

theorem verified0001_2737 : state0001_2737.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2737 (by kernel_check_true)

def state0001_2738 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,8)],[0,2,4,5,6,7],353697792⟩

theorem verified0001_2738 : state0001_2738.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2738 (by kernel_check_true)

def state0001_2739 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,9)],[0,2,4,5,6,7],353697792⟩

theorem verified0001_2739 : state0001_2739.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2739 (by kernel_check_true)

def state0001_2740 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,3)],[0,2,4,5,6,7],351240192⟩

theorem verified0001_2740 : state0001_2740.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2740 (by kernel_check_true)

def state0001_2741 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,4)],[0,2,4,5,6,7],351240192⟩

theorem verified0001_2741 : state0001_2741.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2741 (by kernel_check_true)

def state0001_2742 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,5)],[0,2,4,5,6,7],352223232⟩

theorem verified0001_2742 : state0001_2742.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2742 (by kernel_check_true)

def state0001_2743 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,6)],[0,2,4,5,6,7],352223232⟩

theorem verified0001_2743 : state0001_2743.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2743 (by kernel_check_true)

def state0001_2744 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,7)],[0,2,4,5,6,7],350257152⟩

theorem verified0001_2744 : state0001_2744.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2744 (by kernel_check_true)

def state0001_2745 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,1)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_2745 : state0001_2745.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2745 (by kernel_check_true)

def state0001_2746 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,2)],[0,2,4,5,6,7],314867712⟩

theorem verified0001_2746 : state0001_2746.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2746 (by kernel_check_true)

def state0001_2747 : PriceSearch.SearchPosition := ⟨6,12,[(3,10,1),(1,11,2)],[0,2,4,5,6,7],305037312⟩

theorem verified0001_2747 : state0001_2747.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2747 (by kernel_check_true)

def state0001_2748 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,3,2)],[0,2,4,5,6,7],302579712⟩

theorem verified0001_2748 : state0001_2748.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2748 (by kernel_check_true)

def state0001_2749 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,4,2)],[0,2,4,5,6,7],302579712⟩

theorem verified0001_2749 : state0001_2749.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2749 (by kernel_check_true)

def state0001_2750 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,8,2)],[0,2,4,5,6,7],299139072⟩

theorem verified0001_2750 : state0001_2750.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2750 (by kernel_check_true)

def state0001_2751 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,9,2)],[0,2,4,5,6,7],299139072⟩

theorem verified0001_2751 : state0001_2751.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2751 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2752 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,5,2)],[0,2,4,5,6,7],292257792⟩

theorem verified0001_2752 : state0001_2752.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2752 (by kernel_check_true)

def state0001_2753 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,6,2)],[0,2,4,5,6,7],292257792⟩

theorem verified0001_2753 : state0001_2753.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2753 (by kernel_check_true)

def state0001_2754 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,7,2)],[0,2,4,5,6,7],290291712⟩

theorem verified0001_2754 : state0001_2754.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2754 (by kernel_check_true)

def state0001_2755 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,1,2)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2755 : state0001_2755.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2755 (by kernel_check_true)

def state0001_2756 : PriceSearch.SearchPosition := ⟨6,12,[(3,10,1),(1,11,1)],[0,2,4,5,6,7],263503872⟩

theorem verified0001_2756 : state0001_2756.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2756 (by kernel_check_true)

def state0001_2757 : PriceSearch.SearchPosition := ⟨6,12,[(3,10,1),(1,11,7)],[0,2,4,5,6,7],255639552⟩

theorem verified0001_2757 : state0001_2757.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2757 (by kernel_check_true)

def state0001_2758 : PriceSearch.SearchPosition := ⟨6,12,[(3,10,1),(1,11,5)],[0,2,4,5,6,7],255148032⟩

theorem verified0001_2758 : state0001_2758.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2758 (by kernel_check_true)

def state0001_2759 : PriceSearch.SearchPosition := ⟨6,12,[(3,10,1),(1,11,6)],[0,2,4,5,6,7],255148032⟩

theorem verified0001_2759 : state0001_2759.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2759 (by kernel_check_true)

def state0001_2760 : PriceSearch.SearchPosition := ⟨6,12,[(3,10,1),(1,10,11)],[0,2,4,5,6,7],255148032⟩

theorem verified0001_2760 : state0001_2760.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2760 (by kernel_check_true)

def state0001_2761 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,1)],[0,2,4,5,6,7],262766592⟩

theorem verified0001_2761 : state0001_2761.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2761 (by kernel_check_true)

def state0001_2762 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,3,1)],[0,2,4,5,6,7],262766592⟩

theorem verified0001_2762 : state0001_2762.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2762 (by kernel_check_true)

def state0001_2763 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,4,1)],[0,2,4,5,6,7],262766592⟩

theorem verified0001_2763 : state0001_2763.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2763 (by kernel_check_true)

def state0001_2764 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,7)],[0,2,4,5,6,7],263258112⟩

theorem verified0001_2764 : state0001_2764.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2764 (by kernel_check_true)

def state0001_2765 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,5)],[0,2,4,5,6,7],263258112⟩

theorem verified0001_2765 : state0001_2765.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2765 (by kernel_check_true)

def state0001_2766 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,6)],[0,2,4,5,6,7],263258112⟩

theorem verified0001_2766 : state0001_2766.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2766 (by kernel_check_true)

def state0001_2767 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,8,1)],[0,2,4,5,6,7],255885312⟩

theorem verified0001_2767 : state0001_2767.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2767 (by kernel_check_true)

def state0001_2768 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,9,1)],[0,2,4,5,6,7],255885312⟩

theorem verified0001_2768 : state0001_2768.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2768 (by kernel_check_true)

def state0001_2769 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,3)],[0,2,4,5,6,7],253919232⟩

theorem verified0001_2769 : state0001_2769.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2769 (by kernel_check_true)

def state0001_2770 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,4)],[0,2,4,5,6,7],253919232⟩

theorem verified0001_2770 : state0001_2770.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2770 (by kernel_check_true)

def state0001_2771 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,8)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2771 : state0001_2771.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2771 (by kernel_check_true)

def state0001_2772 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,10,9)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2772 : state0001_2772.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2772 (by kernel_check_true)

def state0001_2773 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,3,5)],[0,2,4,5,6,7],255885312⟩

theorem verified0001_2773 : state0001_2773.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2773 (by kernel_check_true)

def state0001_2774 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,4,6)],[0,2,4,5,6,7],255885312⟩

theorem verified0001_2774 : state0001_2774.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2774 (by kernel_check_true)

def state0001_2775 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,3,6)],[0,2,4,5,6,7],254902272⟩

theorem verified0001_2775 : state0001_2775.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2775 (by kernel_check_true)

def state0001_2776 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,3,7)],[0,2,4,5,6,7],253919232⟩

theorem verified0001_2776 : state0001_2776.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2776 (by kernel_check_true)

def state0001_2777 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,4,5)],[0,2,4,5,6,7],254902272⟩

theorem verified0001_2777 : state0001_2777.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2777 (by kernel_check_true)

def state0001_2778 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,4,7)],[0,2,4,5,6,7],253919232⟩

theorem verified0001_2778 : state0001_2778.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2778 (by kernel_check_true)

def state0001_2779 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,8,7)],[0,2,4,5,6,7],252444672⟩

theorem verified0001_2779 : state0001_2779.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2779 (by kernel_check_true)

def state0001_2780 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,9,7)],[0,2,4,5,6,7],252444672⟩

theorem verified0001_2780 : state0001_2780.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2780 (by kernel_check_true)

def state0001_2781 : PriceSearch.SearchPosition := ⟨6,12,[(3,10,1),(1,11,8)],[0,2,4,5,6,7],250478592⟩

theorem verified0001_2781 : state0001_2781.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2781 (by kernel_check_true)

def state0001_2782 : PriceSearch.SearchPosition := ⟨4,10,[(3,8,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],866844672⟩

theorem verified0001_2782 : state0001_2782.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2782 (by kernel_check_true)

def state0001_2783 : PriceSearch.SearchPosition := ⟨4,11,[(3,8,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],810319872⟩

theorem verified0001_2783 : state0001_2783.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2783 (by kernel_check_true)

def state0001_2784 : PriceSearch.SearchPosition := ⟨4,10,[(3,8,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],806879232⟩

theorem verified0001_2784 : state0001_2784.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2784 (by kernel_check_true)

def state0001_2785 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,2)],[0,4,5,6,7],637796352⟩

private def saved0001_2785 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2782 verified0001_2782 (
    PriceSearch.Saved.insert state0001_2783 verified0001_2783 (
    PriceSearch.Saved.insert state0001_2784 verified0001_2784 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_2785 : state0001_2785.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2785 state0001_2785 (by kernel_check_true)

def state0001_2786 : PriceSearch.SearchPosition := ⟨5,11,[(3,8,1),(1,0,2),(2,1,10)],[0,4,5,6,7],564068352⟩

theorem verified0001_2786 : state0001_2786.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2786 (by kernel_check_true)

def state0001_2787 : PriceSearch.SearchPosition := ⟨5,11,[(3,8,1),(1,0,2),(2,10,2)],[0,4,5,6,7],537526272⟩

theorem verified0001_2787 : state0001_2787.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2787 (by kernel_check_true)

def state0001_2788 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,3)],[0,4,5,6,7],561119232⟩

theorem verified0001_2788 : state0001_2788.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2788 (by kernel_check_true)

def state0001_2789 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,4)],[0,4,5,6,7],561119232⟩

theorem verified0001_2789 : state0001_2789.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2789 (by kernel_check_true)

def state0001_2790 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,8)],[0,4,5,6,7],557187072⟩

theorem verified0001_2790 : state0001_2790.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2790 (by kernel_check_true)

def state0001_2791 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,9)],[0,4,5,6,7],564068352⟩

theorem verified0001_2791 : state0001_2791.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2791 (by kernel_check_true)

def state0001_2792 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,5)],[0,4,5,6,7],558170112⟩

theorem verified0001_2792 : state0001_2792.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2792 (by kernel_check_true)

def state0001_2793 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,6)],[0,4,5,6,7],558170112⟩

theorem verified0001_2793 : state0001_2793.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2793 (by kernel_check_true)

def state0001_2794 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,7)],[0,4,5,6,7],556204032⟩

theorem verified0001_2794 : state0001_2794.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2794 (by kernel_check_true)

def state0001_2795 : PriceSearch.SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,0)],[0,4,5,6,7],534577152⟩

theorem verified0001_2795 : state0001_2795.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2795 (by kernel_check_true)

def state0001_2796 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,2)],[0,2,4,5,6,7],400883712⟩

private def saved0001_2796 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2785 verified0001_2785 (
    PriceSearch.Saved.insert state0001_2786 verified0001_2786 (
    PriceSearch.Saved.insert state0001_2787 verified0001_2787 (
    PriceSearch.Saved.insert state0001_2788 verified0001_2788 (
    PriceSearch.Saved.insert state0001_2789 verified0001_2789 (
    PriceSearch.Saved.insert state0001_2790 verified0001_2790 (
    PriceSearch.Saved.insert state0001_2791 verified0001_2791 (
    PriceSearch.Saved.insert state0001_2792 verified0001_2792 (
    PriceSearch.Saved.insert state0001_2793 verified0001_2793 (
    PriceSearch.Saved.insert state0001_2794 verified0001_2794 (
    PriceSearch.Saved.insert state0001_2795 verified0001_2795 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_2796 : state0001_2796.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2796 state0001_2796 (by kernel_check_true)

def state0001_2797 : PriceSearch.SearchPosition := ⟨6,11,[(3,8,1),(1,0,10)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_2797 : state0001_2797.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2797 (by kernel_check_true)

def state0001_2798 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,9)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2798 : state0001_2798.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2798 (by kernel_check_true)

def state0001_2799 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,3)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2799 : state0001_2799.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2799 (by kernel_check_true)

def state0001_2800 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,5)],[0,2,4,5,6,7],347799552⟩

theorem verified0001_2800 : state0001_2800.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2800 (by kernel_check_true)

def state0001_2801 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,6)],[0,2,4,5,6,7],347799552⟩

theorem verified0001_2801 : state0001_2801.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2801 (by kernel_check_true)

def state0001_2802 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,4)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2802 : state0001_2802.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2802 (by kernel_check_true)

def state0001_2803 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,8)],[0,2,4,5,6,7],350748672⟩

theorem verified0001_2803 : state0001_2803.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2803 (by kernel_check_true)

def state0001_2804 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,7)],[0,2,4,5,6,7],344850432⟩

theorem verified0001_2804 : state0001_2804.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2804 (by kernel_check_true)

def state0001_2805 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,1)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2805 : state0001_2805.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2805 (by kernel_check_true)

def state0001_2806 : PriceSearch.SearchPosition := ⟨6,11,[(3,8,1),(1,10,2)],[0,2,4,5,6,7],301596672⟩

theorem verified0001_2806 : state0001_2806.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2806 (by kernel_check_true)

def state0001_2807 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,4,2)],[0,2,4,5,6,7],298647552⟩

theorem verified0001_2807 : state0001_2807.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2807 (by kernel_check_true)

def state0001_2808 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,8,2)],[0,2,4,5,6,7],305528832⟩

theorem verified0001_2808 : state0001_2808.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2808 (by kernel_check_true)

def state0001_2809 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,9,2)],[0,2,4,5,6,7],291766272⟩

theorem verified0001_2809 : state0001_2809.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2809 (by kernel_check_true)

def state0001_2810 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,3,2)],[0,2,4,5,6,7],298647552⟩

theorem verified0001_2810 : state0001_2810.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2810 (by kernel_check_true)

def state0001_2811 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,6,2)],[0,2,4,5,6,7],289800192⟩

theorem verified0001_2811 : state0001_2811.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2811 (by kernel_check_true)

def state0001_2812 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,5,2)],[0,2,4,5,6,7],289800192⟩

theorem verified0001_2812 : state0001_2812.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2812 (by kernel_check_true)

def state0001_2813 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,7,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_2813 : state0001_2813.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2813 (by kernel_check_true)

def state0001_2814 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,1,2)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_2814 : state0001_2814.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2814 (by kernel_check_true)

def state0001_2815 : PriceSearch.SearchPosition := ⟨6,11,[(3,8,1),(1,10,1)],[0,2,4,5,6,7],257851392⟩

theorem verified0001_2815 : state0001_2815.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2815 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2816 : PriceSearch.SearchPosition := ⟨4,10,[(3,9,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],866844672⟩

theorem verified0001_2816 : state0001_2816.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2816 (by kernel_check_true)

def state0001_2817 : PriceSearch.SearchPosition := ⟨4,11,[(3,9,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],810319872⟩

theorem verified0001_2817 : state0001_2817.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2817 (by kernel_check_true)

def state0001_2818 : PriceSearch.SearchPosition := ⟨4,10,[(3,9,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],808845312⟩

theorem verified0001_2818 : state0001_2818.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2818 (by kernel_check_true)

def state0001_2819 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,2)],[0,4,5,6,7],637796352⟩

private def saved0001_2819 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2816 verified0001_2816 (
    PriceSearch.Saved.insert state0001_2817 verified0001_2817 (
    PriceSearch.Saved.insert state0001_2818 verified0001_2818 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_2819 : state0001_2819.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2819 state0001_2819 (by kernel_check_true)

def state0001_2820 : PriceSearch.SearchPosition := ⟨5,11,[(3,9,1),(1,0,2),(2,1,10)],[0,4,5,6,7],564068352⟩

theorem verified0001_2820 : state0001_2820.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2820 (by kernel_check_true)

def state0001_2821 : PriceSearch.SearchPosition := ⟨5,11,[(3,9,1),(1,0,2),(2,10,2)],[0,4,5,6,7],537526272⟩

theorem verified0001_2821 : state0001_2821.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2821 (by kernel_check_true)

def state0001_2822 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,3)],[0,4,5,6,7],561119232⟩

theorem verified0001_2822 : state0001_2822.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2822 (by kernel_check_true)

def state0001_2823 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,4)],[0,4,5,6,7],561119232⟩

theorem verified0001_2823 : state0001_2823.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2823 (by kernel_check_true)

def state0001_2824 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,8)],[0,4,5,6,7],564068352⟩

theorem verified0001_2824 : state0001_2824.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2824 (by kernel_check_true)

def state0001_2825 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,9)],[0,4,5,6,7],557187072⟩

theorem verified0001_2825 : state0001_2825.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2825 (by kernel_check_true)

def state0001_2826 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,5)],[0,4,5,6,7],558170112⟩

theorem verified0001_2826 : state0001_2826.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2826 (by kernel_check_true)

def state0001_2827 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,6)],[0,4,5,6,7],558170112⟩

theorem verified0001_2827 : state0001_2827.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2827 (by kernel_check_true)

def state0001_2828 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,7)],[0,4,5,6,7],556204032⟩

theorem verified0001_2828 : state0001_2828.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2828 (by kernel_check_true)

def state0001_2829 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,0)],[0,4,5,6,7],534577152⟩

theorem verified0001_2829 : state0001_2829.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2829 (by kernel_check_true)

def state0001_2830 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,2)],[0,2,4,5,6,7],400883712⟩

private def saved0001_2830 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2819 verified0001_2819 (
    PriceSearch.Saved.insert state0001_2820 verified0001_2820 (
    PriceSearch.Saved.insert state0001_2821 verified0001_2821 (
    PriceSearch.Saved.insert state0001_2822 verified0001_2822 (
    PriceSearch.Saved.insert state0001_2823 verified0001_2823 (
    PriceSearch.Saved.insert state0001_2824 verified0001_2824 (
    PriceSearch.Saved.insert state0001_2825 verified0001_2825 (
    PriceSearch.Saved.insert state0001_2826 verified0001_2826 (
    PriceSearch.Saved.insert state0001_2827 verified0001_2827 (
    PriceSearch.Saved.insert state0001_2828 verified0001_2828 (
    PriceSearch.Saved.insert state0001_2829 verified0001_2829 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_2830 : state0001_2830.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2830 state0001_2830 (by kernel_check_true)

def state0001_2831 : PriceSearch.SearchPosition := ⟨6,11,[(3,9,1),(1,0,10)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_2831 : state0001_2831.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2831 (by kernel_check_true)

def state0001_2832 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,8)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2832 : state0001_2832.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2832 (by kernel_check_true)

def state0001_2833 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,3)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2833 : state0001_2833.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2833 (by kernel_check_true)

def state0001_2834 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,5)],[0,2,4,5,6,7],347799552⟩

theorem verified0001_2834 : state0001_2834.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2834 (by kernel_check_true)

def state0001_2835 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,6)],[0,2,4,5,6,7],347799552⟩

theorem verified0001_2835 : state0001_2835.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2835 (by kernel_check_true)

def state0001_2836 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,4)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2836 : state0001_2836.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2836 (by kernel_check_true)

def state0001_2837 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,9)],[0,2,4,5,6,7],350748672⟩

theorem verified0001_2837 : state0001_2837.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2837 (by kernel_check_true)

def state0001_2838 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,7)],[0,2,4,5,6,7],344850432⟩

theorem verified0001_2838 : state0001_2838.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2838 (by kernel_check_true)

def state0001_2839 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,1)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2839 : state0001_2839.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2839 (by kernel_check_true)

def state0001_2840 : PriceSearch.SearchPosition := ⟨6,11,[(3,9,1),(1,10,2)],[0,2,4,5,6,7],301596672⟩

theorem verified0001_2840 : state0001_2840.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2840 (by kernel_check_true)

def state0001_2841 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,4,2)],[0,2,4,5,6,7],298647552⟩

theorem verified0001_2841 : state0001_2841.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2841 (by kernel_check_true)

def state0001_2842 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,8,2)],[0,2,4,5,6,7],291766272⟩

theorem verified0001_2842 : state0001_2842.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2842 (by kernel_check_true)

def state0001_2843 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,9,2)],[0,2,4,5,6,7],305528832⟩

theorem verified0001_2843 : state0001_2843.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2843 (by kernel_check_true)

def state0001_2844 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,3,2)],[0,2,4,5,6,7],298647552⟩

theorem verified0001_2844 : state0001_2844.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2844 (by kernel_check_true)

def state0001_2845 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,6,2)],[0,2,4,5,6,7],289800192⟩

theorem verified0001_2845 : state0001_2845.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2845 (by kernel_check_true)

def state0001_2846 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,5,2)],[0,2,4,5,6,7],289800192⟩

theorem verified0001_2846 : state0001_2846.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2846 (by kernel_check_true)

def state0001_2847 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,7,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_2847 : state0001_2847.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2847 (by kernel_check_true)

def state0001_2848 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,1,2)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_2848 : state0001_2848.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2848 (by kernel_check_true)

def state0001_2849 : PriceSearch.SearchPosition := ⟨6,11,[(3,9,1),(1,10,1)],[0,2,4,5,6,7],257851392⟩

theorem verified0001_2849 : state0001_2849.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2849 (by kernel_check_true)

def state0001_2850 : PriceSearch.SearchPosition := ⟨4,10,[(3,5,1),(1,0,2),(2,1,2),(5,0,4)],[0,4,6,7],864878592⟩

theorem verified0001_2850 : state0001_2850.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2850 (by kernel_check_true)

def state0001_2851 : PriceSearch.SearchPosition := ⟨4,11,[(3,5,1),(1,0,2),(2,1,2),(5,0,10)],[0,4,6,7],807370752⟩

theorem verified0001_2851 : state0001_2851.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2851 (by kernel_check_true)

def state0001_2852 : PriceSearch.SearchPosition := ⟨5,10,[(3,5,1),(1,0,2),(2,1,2)],[0,4,5,6,7],633864192⟩

private def saved0001_2852 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2850 verified0001_2850 (
    PriceSearch.Saved.insert state0001_2851 verified0001_2851 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2852 : state0001_2852.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2852 state0001_2852 (by kernel_check_true)

def state0001_2853 : PriceSearch.SearchPosition := ⟨5,11,[(3,5,1),(1,0,2),(2,1,10)],[0,4,5,6,7],560627712⟩

theorem verified0001_2853 : state0001_2853.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2853 (by kernel_check_true)

def state0001_2854 : PriceSearch.SearchPosition := ⟨5,11,[(3,5,1),(1,0,2),(2,10,2)],[0,4,5,6,7],531628032⟩

theorem verified0001_2854 : state0001_2854.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2854 (by kernel_check_true)

def state0001_2855 : PriceSearch.SearchPosition := ⟨5,10,[(3,5,1),(1,0,2),(2,1,3)],[0,4,5,6,7],558170112⟩

theorem verified0001_2855 : state0001_2855.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2855 (by kernel_check_true)

def state0001_2856 : PriceSearch.SearchPosition := ⟨5,10,[(3,5,1),(1,0,2),(2,1,4)],[0,4,5,6,7],558170112⟩

theorem verified0001_2856 : state0001_2856.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2856 (by kernel_check_true)

def state0001_2857 : PriceSearch.SearchPosition := ⟨5,10,[(3,5,1),(1,0,2),(2,1,8)],[0,4,5,6,7],557187072⟩

theorem verified0001_2857 : state0001_2857.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2857 (by kernel_check_true)

def state0001_2858 : PriceSearch.SearchPosition := ⟨5,10,[(3,5,1),(1,0,2),(2,1,9)],[0,4,5,6,7],557187072⟩

theorem verified0001_2858 : state0001_2858.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2858 (by kernel_check_true)

def state0001_2859 : PriceSearch.SearchPosition := ⟨5,10,[(3,5,1),(1,0,2),(2,1,5)],[0,4,5,6,7],551288832⟩

theorem verified0001_2859 : state0001_2859.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2859 (by kernel_check_true)

def state0001_2860 : PriceSearch.SearchPosition := ⟨5,10,[(3,5,1),(1,0,2),(2,1,6)],[0,4,5,6,7],555220992⟩

theorem verified0001_2860 : state0001_2860.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2860 (by kernel_check_true)

def state0001_2861 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,2)],[0,2,4,5,6,7],396951552⟩

private def saved0001_2861 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2852 verified0001_2852 (
    PriceSearch.Saved.insert state0001_2853 verified0001_2853 (
    PriceSearch.Saved.insert state0001_2854 verified0001_2854 (
    PriceSearch.Saved.insert state0001_2855 verified0001_2855 (
    PriceSearch.Saved.insert state0001_2856 verified0001_2856 (
    PriceSearch.Saved.insert state0001_2857 verified0001_2857 (
    PriceSearch.Saved.insert state0001_2858 verified0001_2858 (
    PriceSearch.Saved.insert state0001_2859 verified0001_2859 (
    PriceSearch.Saved.insert state0001_2860 verified0001_2860 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))

theorem verified0001_2861 : state0001_2861.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2861 state0001_2861 (by kernel_check_true)

def state0001_2862 : PriceSearch.SearchPosition := ⟨6,11,[(3,5,1),(1,0,10)],[0,2,4,5,6,7],347308032⟩

theorem verified0001_2862 : state0001_2862.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2862 (by kernel_check_true)

def state0001_2863 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,3)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2863 : state0001_2863.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2863 (by kernel_check_true)

def state0001_2864 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,8)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2864 : state0001_2864.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2864 (by kernel_check_true)

def state0001_2865 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,9)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2865 : state0001_2865.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2865 (by kernel_check_true)

def state0001_2866 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,6)],[0,2,4,5,6,7],341901312⟩

theorem verified0001_2866 : state0001_2866.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2866 (by kernel_check_true)

def state0001_2867 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,5)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2867 : state0001_2867.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2867 (by kernel_check_true)

def state0001_2868 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,7)],[0,2,4,5,6,7],336986112⟩

theorem verified0001_2868 : state0001_2868.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2868 (by kernel_check_true)

def state0001_2869 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,4)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2869 : state0001_2869.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2869 (by kernel_check_true)

def state0001_2870 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,1)],[0,2,4,5,6,7],340918272⟩

theorem verified0001_2870 : state0001_2870.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2870 (by kernel_check_true)

def state0001_2871 : PriceSearch.SearchPosition := ⟨6,11,[(3,5,1),(1,10,2)],[0,2,4,5,6,7],293732352⟩

theorem verified0001_2871 : state0001_2871.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2871 (by kernel_check_true)

def state0001_2872 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,8,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_2872 : state0001_2872.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2872 (by kernel_check_true)

def state0001_2873 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,9,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_2873 : state0001_2873.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2873 (by kernel_check_true)

def state0001_2874 : PriceSearch.SearchPosition := ⟨4,10,[(3,6,1),(1,0,2),(2,1,2),(5,0,4)],[0,4,6,7],864878592⟩

theorem verified0001_2874 : state0001_2874.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2874 (by kernel_check_true)

def state0001_2875 : PriceSearch.SearchPosition := ⟨4,11,[(3,6,1),(1,0,2),(2,1,2),(5,0,10)],[0,4,6,7],807370752⟩

theorem verified0001_2875 : state0001_2875.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2875 (by kernel_check_true)

def state0001_2876 : PriceSearch.SearchPosition := ⟨5,10,[(3,6,1),(1,0,2),(2,1,2)],[0,4,5,6,7],633864192⟩

private def saved0001_2876 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2874 verified0001_2874 (
    PriceSearch.Saved.insert state0001_2875 verified0001_2875 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2876 : state0001_2876.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2876 state0001_2876 (by kernel_check_true)

def state0001_2877 : PriceSearch.SearchPosition := ⟨5,11,[(3,6,1),(1,0,2),(2,1,10)],[0,4,5,6,7],560627712⟩

theorem verified0001_2877 : state0001_2877.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2877 (by kernel_check_true)

def state0001_2878 : PriceSearch.SearchPosition := ⟨5,11,[(3,6,1),(1,0,2),(2,10,2)],[0,4,5,6,7],531628032⟩

theorem verified0001_2878 : state0001_2878.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2878 (by kernel_check_true)

def state0001_2879 : PriceSearch.SearchPosition := ⟨5,10,[(3,6,1),(1,0,2),(2,1,3)],[0,4,5,6,7],558170112⟩

theorem verified0001_2879 : state0001_2879.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2879 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2880 : PriceSearch.SearchPosition := ⟨5,10,[(3,6,1),(1,0,2),(2,1,4)],[0,4,5,6,7],558170112⟩

theorem verified0001_2880 : state0001_2880.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2880 (by kernel_check_true)

def state0001_2881 : PriceSearch.SearchPosition := ⟨5,10,[(3,6,1),(1,0,2),(2,1,8)],[0,4,5,6,7],557187072⟩

theorem verified0001_2881 : state0001_2881.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2881 (by kernel_check_true)

def state0001_2882 : PriceSearch.SearchPosition := ⟨5,10,[(3,6,1),(1,0,2),(2,1,9)],[0,4,5,6,7],557187072⟩

theorem verified0001_2882 : state0001_2882.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2882 (by kernel_check_true)

def state0001_2883 : PriceSearch.SearchPosition := ⟨5,10,[(3,6,1),(1,0,2),(2,1,5)],[0,4,5,6,7],555220992⟩

theorem verified0001_2883 : state0001_2883.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2883 (by kernel_check_true)

def state0001_2884 : PriceSearch.SearchPosition := ⟨5,10,[(3,6,1),(1,0,2),(2,1,6)],[0,4,5,6,7],551288832⟩

theorem verified0001_2884 : state0001_2884.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2884 (by kernel_check_true)

def state0001_2885 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,2)],[0,2,4,5,6,7],396951552⟩

private def saved0001_2885 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2876 verified0001_2876 (
    PriceSearch.Saved.insert state0001_2877 verified0001_2877 (
    PriceSearch.Saved.insert state0001_2878 verified0001_2878 (
    PriceSearch.Saved.insert state0001_2879 verified0001_2879 (
    PriceSearch.Saved.insert state0001_2880 verified0001_2880 (
    PriceSearch.Saved.insert state0001_2881 verified0001_2881 (
    PriceSearch.Saved.insert state0001_2882 verified0001_2882 (
    PriceSearch.Saved.insert state0001_2883 verified0001_2883 (
    PriceSearch.Saved.insert state0001_2884 verified0001_2884 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))

theorem verified0001_2885 : state0001_2885.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2885 state0001_2885 (by kernel_check_true)

def state0001_2886 : PriceSearch.SearchPosition := ⟨6,11,[(3,6,1),(1,0,10)],[0,2,4,5,6,7],347308032⟩

theorem verified0001_2886 : state0001_2886.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2886 (by kernel_check_true)

def state0001_2887 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,3)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2887 : state0001_2887.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2887 (by kernel_check_true)

def state0001_2888 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,8)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2888 : state0001_2888.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2888 (by kernel_check_true)

def state0001_2889 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,9)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2889 : state0001_2889.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2889 (by kernel_check_true)

def state0001_2890 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,7)],[0,2,4,5,6,7],336986112⟩

theorem verified0001_2890 : state0001_2890.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2890 (by kernel_check_true)

def state0001_2891 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,5)],[0,2,4,5,6,7],341901312⟩

theorem verified0001_2891 : state0001_2891.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2891 (by kernel_check_true)

def state0001_2892 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,6)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2892 : state0001_2892.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2892 (by kernel_check_true)

def state0001_2893 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,4)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2893 : state0001_2893.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2893 (by kernel_check_true)

def state0001_2894 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,1)],[0,2,4,5,6,7],340918272⟩

theorem verified0001_2894 : state0001_2894.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2894 (by kernel_check_true)

def state0001_2895 : PriceSearch.SearchPosition := ⟨6,11,[(3,6,1),(1,10,2)],[0,2,4,5,6,7],293732352⟩

theorem verified0001_2895 : state0001_2895.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2895 (by kernel_check_true)

def state0001_2896 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,8,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_2896 : state0001_2896.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2896 (by kernel_check_true)

def state0001_2897 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,9,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_2897 : state0001_2897.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2897 (by kernel_check_true)

def state0001_2898 : PriceSearch.SearchPosition := ⟨4,10,[(3,7,1),(1,0,2),(2,1,2),(5,0,4)],[0,4,6,7],864878592⟩

theorem verified0001_2898 : state0001_2898.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2898 (by kernel_check_true)

def state0001_2899 : PriceSearch.SearchPosition := ⟨4,11,[(3,7,1),(1,0,2),(2,1,2),(5,0,10)],[0,4,6,7],807370752⟩

theorem verified0001_2899 : state0001_2899.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2899 (by kernel_check_true)

def state0001_2900 : PriceSearch.SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,2)],[0,4,5,6,7],633864192⟩

private def saved0001_2900 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2898 verified0001_2898 (
    PriceSearch.Saved.insert state0001_2899 verified0001_2899 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2900 : state0001_2900.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2900 state0001_2900 (by kernel_check_true)

def state0001_2901 : PriceSearch.SearchPosition := ⟨5,11,[(3,7,1),(1,0,2),(2,1,10)],[0,4,5,6,7],560627712⟩

theorem verified0001_2901 : state0001_2901.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2901 (by kernel_check_true)

def state0001_2902 : PriceSearch.SearchPosition := ⟨5,11,[(3,7,1),(1,0,2),(2,10,2)],[0,4,5,6,7],533594112⟩

theorem verified0001_2902 : state0001_2902.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2902 (by kernel_check_true)

def state0001_2903 : PriceSearch.SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,3)],[0,4,5,6,7],558170112⟩

theorem verified0001_2903 : state0001_2903.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2903 (by kernel_check_true)

def state0001_2904 : PriceSearch.SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,4)],[0,4,5,6,7],558170112⟩

theorem verified0001_2904 : state0001_2904.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2904 (by kernel_check_true)

def state0001_2905 : PriceSearch.SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,8)],[0,4,5,6,7],557187072⟩

theorem verified0001_2905 : state0001_2905.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2905 (by kernel_check_true)

def state0001_2906 : PriceSearch.SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,9)],[0,4,5,6,7],557187072⟩

theorem verified0001_2906 : state0001_2906.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2906 (by kernel_check_true)

def state0001_2907 : PriceSearch.SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,5)],[0,4,5,6,7],553254912⟩

theorem verified0001_2907 : state0001_2907.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2907 (by kernel_check_true)

def state0001_2908 : PriceSearch.SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,6)],[0,4,5,6,7],553254912⟩

theorem verified0001_2908 : state0001_2908.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2908 (by kernel_check_true)

def state0001_2909 : PriceSearch.SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,7)],[0,4,5,6,7],549322752⟩

theorem verified0001_2909 : state0001_2909.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2909 (by kernel_check_true)

def state0001_2910 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,2)],[0,2,4,5,6,7],396951552⟩

private def saved0001_2910 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2900 verified0001_2900 (
    PriceSearch.Saved.insert state0001_2901 verified0001_2901 (
    PriceSearch.Saved.insert state0001_2902 verified0001_2902 (
    PriceSearch.Saved.insert state0001_2903 verified0001_2903 (
    PriceSearch.Saved.insert state0001_2904 verified0001_2904 (
    PriceSearch.Saved.insert state0001_2905 verified0001_2905 (
    PriceSearch.Saved.insert state0001_2906 verified0001_2906 (
    PriceSearch.Saved.insert state0001_2907 verified0001_2907 (
    PriceSearch.Saved.insert state0001_2908 verified0001_2908 (
    PriceSearch.Saved.insert state0001_2909 verified0001_2909 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_2910 : state0001_2910.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2910 state0001_2910 (by kernel_check_true)

def state0001_2911 : PriceSearch.SearchPosition := ⟨6,11,[(3,7,1),(1,0,10)],[0,2,4,5,6,7],347308032⟩

theorem verified0001_2911 : state0001_2911.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2911 (by kernel_check_true)

def state0001_2912 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,3)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2912 : state0001_2912.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2912 (by kernel_check_true)

def state0001_2913 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,8)],[0,2,4,5,6,7],342884352⟩

theorem verified0001_2913 : state0001_2913.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2913 (by kernel_check_true)

def state0001_2914 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,9)],[0,2,4,5,6,7],342884352⟩

theorem verified0001_2914 : state0001_2914.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2914 (by kernel_check_true)

def state0001_2915 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,6)],[0,2,4,5,6,7],338952192⟩

theorem verified0001_2915 : state0001_2915.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2915 (by kernel_check_true)

def state0001_2916 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,5)],[0,2,4,5,6,7],338952192⟩

theorem verified0001_2916 : state0001_2916.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2916 (by kernel_check_true)

def state0001_2917 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,7)],[0,2,4,5,6,7],341901312⟩

theorem verified0001_2917 : state0001_2917.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2917 (by kernel_check_true)

def state0001_2918 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,4)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_2918 : state0001_2918.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2918 (by kernel_check_true)

def state0001_2919 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,1)],[0,2,4,5,6,7],340918272⟩

theorem verified0001_2919 : state0001_2919.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2919 (by kernel_check_true)

def state0001_2920 : PriceSearch.SearchPosition := ⟨6,11,[(3,7,1),(1,10,2)],[0,2,4,5,6,7],295698432⟩

theorem verified0001_2920 : state0001_2920.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2920 (by kernel_check_true)

def state0001_2921 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,8,2)],[0,2,4,5,6,7],291766272⟩

theorem verified0001_2921 : state0001_2921.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2921 (by kernel_check_true)

def state0001_2922 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,9,2)],[0,2,4,5,6,7],291766272⟩

theorem verified0001_2922 : state0001_2922.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2922 (by kernel_check_true)

def state0001_2923 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,3,2)],[0,2,4,5,6,7],291766272⟩

theorem verified0001_2923 : state0001_2923.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2923 (by kernel_check_true)

def state0001_2924 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,1)],[0,1,2,4,5,6,7],177733632⟩

private def saved0001_2924 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2593 verified0001_2593 (
    PriceSearch.Saved.insert state0001_2594 verified0001_2594 (
    PriceSearch.Saved.insert state0001_2595 verified0001_2595 (
    PriceSearch.Saved.insert state0001_2596 verified0001_2596 (
    PriceSearch.Saved.insert state0001_2597 verified0001_2597 (
    PriceSearch.Saved.insert state0001_2598 verified0001_2598 (
    PriceSearch.Saved.insert state0001_2599 verified0001_2599 (
    PriceSearch.Saved.insert state0001_2600 verified0001_2600 (
    PriceSearch.Saved.insert state0001_2601 verified0001_2601 (
    PriceSearch.Saved.insert state0001_2602 verified0001_2602 (
    PriceSearch.Saved.insert state0001_2603 verified0001_2603 (
    PriceSearch.Saved.insert state0001_2604 verified0001_2604 (
    PriceSearch.Saved.insert state0001_2605 verified0001_2605 (
    PriceSearch.Saved.insert state0001_2606 verified0001_2606 (
    PriceSearch.Saved.insert state0001_2607 verified0001_2607 (
    PriceSearch.Saved.insert state0001_2608 verified0001_2608 (
    PriceSearch.Saved.insert state0001_2609 verified0001_2609 (
    PriceSearch.Saved.insert state0001_2610 verified0001_2610 (
    PriceSearch.Saved.insert state0001_2611 verified0001_2611 (
    PriceSearch.Saved.insert state0001_2612 verified0001_2612 (
    PriceSearch.Saved.insert state0001_2613 verified0001_2613 (
    PriceSearch.Saved.insert state0001_2614 verified0001_2614 (
    PriceSearch.Saved.insert state0001_2615 verified0001_2615 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))

theorem verified0001_2924 : state0001_2924.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2924 state0001_2924 (by kernel_check_true)

def state0001_2925 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],291766272⟩

private def saved0001_2925 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1426 verified0001_1426 (
    PriceSearch.Saved.insert state0001_1427 verified0001_1427 (
    PriceSearch.Saved.insert state0001_1428 verified0001_1428 (
    PriceSearch.Saved.insert state0001_1429 verified0001_1429 (
    PriceSearch.Saved.insert state0001_1430 verified0001_1430 (
    PriceSearch.Saved.insert state0001_1431 verified0001_1431 (
    PriceSearch.Saved.insert state0001_1432 verified0001_1432 (
    PriceSearch.Saved.insert state0001_1433 verified0001_1433 (
    PriceSearch.Saved.insert state0001_1434 verified0001_1434 (
    PriceSearch.Saved.insert state0001_1435 verified0001_1435 (
    PriceSearch.Saved.insert state0001_1436 verified0001_1436 (
    PriceSearch.Saved.insert state0001_1437 verified0001_1437 (
    PriceSearch.Saved.insert state0001_1438 verified0001_1438 (
    PriceSearch.Saved.insert state0001_1439 verified0001_1439 (
    PriceSearch.Saved.insert state0001_1440 verified0001_1440 (
    PriceSearch.Saved.insert state0001_1441 verified0001_1441 (
    PriceSearch.Saved.insert state0001_1442 verified0001_1442 (
    PriceSearch.Saved.insert state0001_1443 verified0001_1443 (
    PriceSearch.Saved.insert state0001_1444 verified0001_1444 (
    PriceSearch.Saved.insert state0001_1445 verified0001_1445 (
    PriceSearch.Saved.insert state0001_1446 verified0001_1446 (
    PriceSearch.Saved.insert state0001_1447 verified0001_1447 (
    PriceSearch.Saved.insert state0001_1448 verified0001_1448 (
    PriceSearch.Saved.insert state0001_1449 verified0001_1449 (
    PriceSearch.Saved.insert state0001_1450 verified0001_1450 (
    PriceSearch.Saved.insert state0001_1451 verified0001_1451 (
    PriceSearch.Saved.insert state0001_1452 verified0001_1452 (
    PriceSearch.Saved.insert state0001_1453 verified0001_1453 (
    PriceSearch.Saved.insert state0001_1454 verified0001_1454 (
    PriceSearch.Saved.insert state0001_1455 verified0001_1455 (
    PriceSearch.Saved.insert state0001_1456 verified0001_1456 (
    PriceSearch.Saved.insert state0001_1457 verified0001_1457 (
    PriceSearch.Saved.insert state0001_1458 verified0001_1458 (
    PriceSearch.Saved.insert state0001_1459 verified0001_1459 (
    PriceSearch.Saved.insert state0001_1460 verified0001_1460 (
    PriceSearch.Saved.insert state0001_1461 verified0001_1461 (
    PriceSearch.Saved.insert state0001_1462 verified0001_1462 (
    PriceSearch.Saved.insert state0001_1463 verified0001_1463 (
    PriceSearch.Saved.insert state0001_1464 verified0001_1464 (
    PriceSearch.Saved.insert state0001_1465 verified0001_1465 (
    PriceSearch.Saved.insert state0001_1466 verified0001_1466 (
    PriceSearch.Saved.insert state0001_1467 verified0001_1467 (
    PriceSearch.Saved.insert state0001_1468 verified0001_1468 (
    PriceSearch.Saved.insert state0001_1469 verified0001_1469 (
    PriceSearch.Saved.insert state0001_1470 verified0001_1470 (
    PriceSearch.Saved.insert state0001_1471 verified0001_1471 (
    PriceSearch.Saved.insert state0001_1472 verified0001_1472 (
    PriceSearch.Saved.insert state0001_1473 verified0001_1473 (
    PriceSearch.Saved.insert state0001_1474 verified0001_1474 (
    PriceSearch.Saved.insert state0001_1475 verified0001_1475 (
    PriceSearch.Saved.insert state0001_1476 verified0001_1476 (
    PriceSearch.Saved.insert state0001_1477 verified0001_1477 (
    PriceSearch.Saved.insert state0001_1478 verified0001_1478 (
    PriceSearch.Saved.insert state0001_1479 verified0001_1479 (
    PriceSearch.Saved.insert state0001_1480 verified0001_1480 (
    PriceSearch.Saved.insert state0001_1481 verified0001_1481 (
    PriceSearch.Saved.insert state0001_1482 verified0001_1482 (
    PriceSearch.Saved.insert state0001_1483 verified0001_1483 (
    PriceSearch.Saved.insert state0001_1484 verified0001_1484 (
    PriceSearch.Saved.insert state0001_1485 verified0001_1485 (
    PriceSearch.Saved.insert state0001_1486 verified0001_1486 (
    PriceSearch.Saved.insert state0001_1487 verified0001_1487 (
    PriceSearch.Saved.insert state0001_1488 verified0001_1488 (
    PriceSearch.Saved.insert state0001_1489 verified0001_1489 (
    PriceSearch.Saved.insert state0001_1490 verified0001_1490 (
    PriceSearch.Saved.insert state0001_1491 verified0001_1491 (
    PriceSearch.Saved.insert state0001_1492 verified0001_1492 (
    PriceSearch.Saved.insert state0001_1493 verified0001_1493 (
    PriceSearch.Saved.insert state0001_1494 verified0001_1494 (
    PriceSearch.Saved.insert state0001_1495 verified0001_1495 (
    PriceSearch.Saved.insert state0001_1496 verified0001_1496 (
    PriceSearch.Saved.insert state0001_1497 verified0001_1497 (
    PriceSearch.Saved.insert state0001_1498 verified0001_1498 (
    PriceSearch.Saved.insert state0001_1499 verified0001_1499 (
    PriceSearch.Saved.insert state0001_1500 verified0001_1500 (
    PriceSearch.Saved.insert state0001_1501 verified0001_1501 (
    PriceSearch.Saved.insert state0001_1502 verified0001_1502 (
    PriceSearch.Saved.insert state0001_1503 verified0001_1503 (
    PriceSearch.Saved.insert state0001_1504 verified0001_1504 (
    PriceSearch.Saved.insert state0001_1505 verified0001_1505 (
    PriceSearch.Saved.insert state0001_1506 verified0001_1506 (
    PriceSearch.Saved.insert state0001_1507 verified0001_1507 (
    PriceSearch.Saved.insert state0001_1508 verified0001_1508 (
    PriceSearch.Saved.insert state0001_1509 verified0001_1509 (
    PriceSearch.Saved.insert state0001_1510 verified0001_1510 (
    PriceSearch.Saved.insert state0001_1511 verified0001_1511 (
    PriceSearch.Saved.insert state0001_1512 verified0001_1512 (
    PriceSearch.Saved.insert state0001_1513 verified0001_1513 (
    PriceSearch.Saved.insert state0001_1514 verified0001_1514 (
    PriceSearch.Saved.insert state0001_1515 verified0001_1515 (
    PriceSearch.Saved.insert state0001_1516 verified0001_1516 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2925 : state0001_2925.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2925 state0001_2925 (by kernel_check_true)

def state0001_2926 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],177733632⟩

private def saved0001_2926 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2735 verified0001_2735 (
    PriceSearch.Saved.insert state0001_2736 verified0001_2736 (
    PriceSearch.Saved.insert state0001_2737 verified0001_2737 (
    PriceSearch.Saved.insert state0001_2738 verified0001_2738 (
    PriceSearch.Saved.insert state0001_2739 verified0001_2739 (
    PriceSearch.Saved.insert state0001_2740 verified0001_2740 (
    PriceSearch.Saved.insert state0001_2741 verified0001_2741 (
    PriceSearch.Saved.insert state0001_2742 verified0001_2742 (
    PriceSearch.Saved.insert state0001_2743 verified0001_2743 (
    PriceSearch.Saved.insert state0001_2744 verified0001_2744 (
    PriceSearch.Saved.insert state0001_2745 verified0001_2745 (
    PriceSearch.Saved.insert state0001_2746 verified0001_2746 (
    PriceSearch.Saved.insert state0001_2747 verified0001_2747 (
    PriceSearch.Saved.insert state0001_2748 verified0001_2748 (
    PriceSearch.Saved.insert state0001_2749 verified0001_2749 (
    PriceSearch.Saved.insert state0001_2750 verified0001_2750 (
    PriceSearch.Saved.insert state0001_2751 verified0001_2751 (
    PriceSearch.Saved.insert state0001_2752 verified0001_2752 (
    PriceSearch.Saved.insert state0001_2753 verified0001_2753 (
    PriceSearch.Saved.insert state0001_2754 verified0001_2754 (
    PriceSearch.Saved.insert state0001_2755 verified0001_2755 (
    PriceSearch.Saved.insert state0001_2756 verified0001_2756 (
    PriceSearch.Saved.insert state0001_2757 verified0001_2757 (
    PriceSearch.Saved.insert state0001_2758 verified0001_2758 (
    PriceSearch.Saved.insert state0001_2759 verified0001_2759 (
    PriceSearch.Saved.insert state0001_2760 verified0001_2760 (
    PriceSearch.Saved.insert state0001_2761 verified0001_2761 (
    PriceSearch.Saved.insert state0001_2762 verified0001_2762 (
    PriceSearch.Saved.insert state0001_2763 verified0001_2763 (
    PriceSearch.Saved.insert state0001_2764 verified0001_2764 (
    PriceSearch.Saved.insert state0001_2765 verified0001_2765 (
    PriceSearch.Saved.insert state0001_2766 verified0001_2766 (
    PriceSearch.Saved.insert state0001_2767 verified0001_2767 (
    PriceSearch.Saved.insert state0001_2768 verified0001_2768 (
    PriceSearch.Saved.insert state0001_2769 verified0001_2769 (
    PriceSearch.Saved.insert state0001_2770 verified0001_2770 (
    PriceSearch.Saved.insert state0001_2771 verified0001_2771 (
    PriceSearch.Saved.insert state0001_2772 verified0001_2772 (
    PriceSearch.Saved.insert state0001_2773 verified0001_2773 (
    PriceSearch.Saved.insert state0001_2774 verified0001_2774 (
    PriceSearch.Saved.insert state0001_2775 verified0001_2775 (
    PriceSearch.Saved.insert state0001_2776 verified0001_2776 (
    PriceSearch.Saved.insert state0001_2777 verified0001_2777 (
    PriceSearch.Saved.insert state0001_2778 verified0001_2778 (
    PriceSearch.Saved.insert state0001_2779 verified0001_2779 (
    PriceSearch.Saved.insert state0001_2780 verified0001_2780 (
    PriceSearch.Saved.insert state0001_2781 verified0001_2781 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2926 : state0001_2926.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2926 state0001_2926 (by kernel_check_true)

def state0001_2927 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],210173952⟩

private def saved0001_2927 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1936 verified0001_1936 (
    PriceSearch.Saved.insert state0001_1937 verified0001_1937 (
    PriceSearch.Saved.insert state0001_1938 verified0001_1938 (
    PriceSearch.Saved.insert state0001_1939 verified0001_1939 (
    PriceSearch.Saved.insert state0001_1940 verified0001_1940 (
    PriceSearch.Saved.insert state0001_1941 verified0001_1941 (
    PriceSearch.Saved.insert state0001_1942 verified0001_1942 (
    PriceSearch.Saved.insert state0001_1943 verified0001_1943 (
    PriceSearch.Saved.insert state0001_1944 verified0001_1944 (
    PriceSearch.Saved.insert state0001_1945 verified0001_1945 (
    PriceSearch.Saved.insert state0001_1946 verified0001_1946 (
    PriceSearch.Saved.insert state0001_1947 verified0001_1947 (
    PriceSearch.Saved.insert state0001_1948 verified0001_1948 (
    PriceSearch.Saved.insert state0001_1949 verified0001_1949 (
    PriceSearch.Saved.insert state0001_1950 verified0001_1950 (
    PriceSearch.Saved.insert state0001_1951 verified0001_1951 (
    PriceSearch.Saved.insert state0001_1952 verified0001_1952 (
    PriceSearch.Saved.insert state0001_1953 verified0001_1953 (
    PriceSearch.Saved.insert state0001_1954 verified0001_1954 (
    PriceSearch.Saved.insert state0001_1955 verified0001_1955 (
    PriceSearch.Saved.insert state0001_1956 verified0001_1956 (
    PriceSearch.Saved.insert state0001_1957 verified0001_1957 (
    PriceSearch.Saved.insert state0001_1958 verified0001_1958 (
    PriceSearch.Saved.insert state0001_1959 verified0001_1959 (
    PriceSearch.Saved.insert state0001_1960 verified0001_1960 (
    PriceSearch.Saved.insert state0001_1961 verified0001_1961 (
    PriceSearch.Saved.insert state0001_1962 verified0001_1962 (
    PriceSearch.Saved.insert state0001_1963 verified0001_1963 (
    PriceSearch.Saved.insert state0001_1964 verified0001_1964 (
    PriceSearch.Saved.insert state0001_1965 verified0001_1965 (
    PriceSearch.Saved.insert state0001_1966 verified0001_1966 (
    PriceSearch.Saved.insert state0001_1967 verified0001_1967 (
    PriceSearch.Saved.insert state0001_1968 verified0001_1968 (
    PriceSearch.Saved.insert state0001_1969 verified0001_1969 (
    PriceSearch.Saved.insert state0001_1970 verified0001_1970 (
    PriceSearch.Saved.insert state0001_1971 verified0001_1971 (
    PriceSearch.Saved.insert state0001_1972 verified0001_1972 (
    PriceSearch.Saved.insert state0001_1973 verified0001_1973 (
    PriceSearch.Saved.insert state0001_1974 verified0001_1974 (
    PriceSearch.Saved.insert state0001_1975 verified0001_1975 (
    PriceSearch.Saved.insert state0001_1976 verified0001_1976 (
    PriceSearch.Saved.insert state0001_1977 verified0001_1977 (
    PriceSearch.Saved.insert state0001_1978 verified0001_1978 (
    PriceSearch.Saved.insert state0001_1979 verified0001_1979 (
    PriceSearch.Saved.insert state0001_1980 verified0001_1980 (
    PriceSearch.Saved.insert state0001_1981 verified0001_1981 (
    PriceSearch.Saved.insert state0001_1982 verified0001_1982 (
    PriceSearch.Saved.insert state0001_1983 verified0001_1983 (
    PriceSearch.Saved.insert state0001_1984 verified0001_1984 (
    PriceSearch.Saved.insert state0001_1985 verified0001_1985 (
    PriceSearch.Saved.insert state0001_1986 verified0001_1986 (
    PriceSearch.Saved.insert state0001_1987 verified0001_1987 (
    PriceSearch.Saved.insert state0001_1988 verified0001_1988 (
    PriceSearch.Saved.insert state0001_1989 verified0001_1989 (
    PriceSearch.Saved.insert state0001_1990 verified0001_1990 (
    PriceSearch.Saved.insert state0001_1991 verified0001_1991 (
    PriceSearch.Saved.insert state0001_1992 verified0001_1992 (
    PriceSearch.Saved.insert state0001_1993 verified0001_1993 (
    PriceSearch.Saved.insert state0001_1994 verified0001_1994 (
    PriceSearch.Saved.insert state0001_1995 verified0001_1995 (
    PriceSearch.Saved.insert state0001_1996 verified0001_1996 (
    PriceSearch.Saved.insert state0001_1997 verified0001_1997 (
    PriceSearch.Saved.insert state0001_1998 verified0001_1998 (
    PriceSearch.Saved.insert state0001_1999 verified0001_1999 (
    PriceSearch.Saved.insert state0001_2000 verified0001_2000 (
    PriceSearch.Saved.insert state0001_2001 verified0001_2001 (
    PriceSearch.Saved.insert state0001_2002 verified0001_2002 (
    PriceSearch.Saved.insert state0001_2003 verified0001_2003 (
    PriceSearch.Saved.insert state0001_2004 verified0001_2004 (
    PriceSearch.Saved.insert state0001_2005 verified0001_2005 (
    PriceSearch.Saved.insert state0001_2006 verified0001_2006 (
    PriceSearch.Saved.insert state0001_2007 verified0001_2007 (
    PriceSearch.Saved.insert state0001_2008 verified0001_2008 (
    PriceSearch.Saved.insert state0001_2009 verified0001_2009 (
    PriceSearch.Saved.insert state0001_2010 verified0001_2010 (
    PriceSearch.Saved.insert state0001_2011 verified0001_2011 (
    PriceSearch.Saved.insert state0001_2012 verified0001_2012 (
    PriceSearch.Saved.insert state0001_2013 verified0001_2013 (
    PriceSearch.Saved.insert state0001_2014 verified0001_2014 (
    PriceSearch.Saved.insert state0001_2015 verified0001_2015 (
    PriceSearch.Saved.insert state0001_2016 verified0001_2016 (
    PriceSearch.Saved.insert state0001_2017 verified0001_2017 (
    PriceSearch.Saved.insert state0001_2018 verified0001_2018 (
    PriceSearch.Saved.insert state0001_2019 verified0001_2019 (
    PriceSearch.Saved.insert state0001_2020 verified0001_2020 (
    PriceSearch.Saved.insert state0001_2021 verified0001_2021 (
    PriceSearch.Saved.insert state0001_2022 verified0001_2022 (
    PriceSearch.Saved.insert state0001_2023 verified0001_2023 (
    PriceSearch.Saved.insert state0001_2024 verified0001_2024 (
    PriceSearch.Saved.insert state0001_2025 verified0001_2025 (
    PriceSearch.Saved.insert state0001_2026 verified0001_2026 (
    PriceSearch.Saved.insert state0001_2027 verified0001_2027 (
    PriceSearch.Saved.insert state0001_2028 verified0001_2028 (
    PriceSearch.Saved.insert state0001_2029 verified0001_2029 (
    PriceSearch.Saved.insert state0001_2030 verified0001_2030 (
    PriceSearch.Saved.insert state0001_2031 verified0001_2031 (
    PriceSearch.Saved.insert state0001_2032 verified0001_2032 (
    PriceSearch.Saved.insert state0001_2033 verified0001_2033 (
    PriceSearch.Saved.insert state0001_2034 verified0001_2034 (
    PriceSearch.Saved.insert state0001_2035 verified0001_2035 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2927 : state0001_2927.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2927 state0001_2927 (by kernel_check_true)

def state0001_2928 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],216072192⟩

private def saved0001_2928 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1531 verified0001_1531 (
    PriceSearch.Saved.insert state0001_1532 verified0001_1532 (
    PriceSearch.Saved.insert state0001_1533 verified0001_1533 (
    PriceSearch.Saved.insert state0001_1534 verified0001_1534 (
    PriceSearch.Saved.insert state0001_1535 verified0001_1535 (
    PriceSearch.Saved.insert state0001_1536 verified0001_1536 (
    PriceSearch.Saved.insert state0001_1537 verified0001_1537 (
    PriceSearch.Saved.insert state0001_1538 verified0001_1538 (
    PriceSearch.Saved.insert state0001_1539 verified0001_1539 (
    PriceSearch.Saved.insert state0001_1540 verified0001_1540 (
    PriceSearch.Saved.insert state0001_1541 verified0001_1541 (
    PriceSearch.Saved.insert state0001_1542 verified0001_1542 (
    PriceSearch.Saved.insert state0001_1543 verified0001_1543 (
    PriceSearch.Saved.insert state0001_1544 verified0001_1544 (
    PriceSearch.Saved.insert state0001_1545 verified0001_1545 (
    PriceSearch.Saved.insert state0001_1546 verified0001_1546 (
    PriceSearch.Saved.insert state0001_1547 verified0001_1547 (
    PriceSearch.Saved.insert state0001_1548 verified0001_1548 (
    PriceSearch.Saved.insert state0001_1549 verified0001_1549 (
    PriceSearch.Saved.insert state0001_1550 verified0001_1550 (
    PriceSearch.Saved.insert state0001_1551 verified0001_1551 (
    PriceSearch.Saved.insert state0001_1552 verified0001_1552 (
    PriceSearch.Saved.insert state0001_1553 verified0001_1553 (
    PriceSearch.Saved.insert state0001_1554 verified0001_1554 (
    PriceSearch.Saved.insert state0001_1555 verified0001_1555 (
    PriceSearch.Saved.insert state0001_1556 verified0001_1556 (
    PriceSearch.Saved.insert state0001_1557 verified0001_1557 (
    PriceSearch.Saved.insert state0001_1558 verified0001_1558 (
    PriceSearch.Saved.insert state0001_1559 verified0001_1559 (
    PriceSearch.Saved.insert state0001_1560 verified0001_1560 (
    PriceSearch.Saved.insert state0001_1561 verified0001_1561 (
    PriceSearch.Saved.insert state0001_1562 verified0001_1562 (
    PriceSearch.Saved.insert state0001_1563 verified0001_1563 (
    PriceSearch.Saved.insert state0001_1564 verified0001_1564 (
    PriceSearch.Saved.insert state0001_1565 verified0001_1565 (
    PriceSearch.Saved.insert state0001_1566 verified0001_1566 (
    PriceSearch.Saved.insert state0001_1567 verified0001_1567 (
    PriceSearch.Saved.insert state0001_1568 verified0001_1568 (
    PriceSearch.Saved.insert state0001_1569 verified0001_1569 (
    PriceSearch.Saved.insert state0001_1570 verified0001_1570 (
    PriceSearch.Saved.insert state0001_1571 verified0001_1571 (
    PriceSearch.Saved.insert state0001_1572 verified0001_1572 (
    PriceSearch.Saved.insert state0001_1573 verified0001_1573 (
    PriceSearch.Saved.insert state0001_1574 verified0001_1574 (
    PriceSearch.Saved.insert state0001_1575 verified0001_1575 (
    PriceSearch.Saved.insert state0001_1576 verified0001_1576 (
    PriceSearch.Saved.insert state0001_1577 verified0001_1577 (
    PriceSearch.Saved.insert state0001_1578 verified0001_1578 (
    PriceSearch.Saved.insert state0001_1579 verified0001_1579 (
    PriceSearch.Saved.insert state0001_1580 verified0001_1580 (
    PriceSearch.Saved.insert state0001_1581 verified0001_1581 (
    PriceSearch.Saved.insert state0001_1582 verified0001_1582 (
    PriceSearch.Saved.insert state0001_1583 verified0001_1583 (
    PriceSearch.Saved.insert state0001_1584 verified0001_1584 (
    PriceSearch.Saved.insert state0001_1585 verified0001_1585 (
    PriceSearch.Saved.insert state0001_1586 verified0001_1586 (
    PriceSearch.Saved.insert state0001_1587 verified0001_1587 (
    PriceSearch.Saved.insert state0001_1588 verified0001_1588 (
    PriceSearch.Saved.insert state0001_1589 verified0001_1589 (
    PriceSearch.Saved.insert state0001_1590 verified0001_1590 (
    PriceSearch.Saved.insert state0001_1591 verified0001_1591 (
    PriceSearch.Saved.insert state0001_1592 verified0001_1592 (
    PriceSearch.Saved.insert state0001_1593 verified0001_1593 (
    PriceSearch.Saved.insert state0001_1594 verified0001_1594 (
    PriceSearch.Saved.insert state0001_1595 verified0001_1595 (
    PriceSearch.Saved.insert state0001_1596 verified0001_1596 (
    PriceSearch.Saved.insert state0001_1597 verified0001_1597 (
    PriceSearch.Saved.insert state0001_1598 verified0001_1598 (
    PriceSearch.Saved.insert state0001_1599 verified0001_1599 (
    PriceSearch.Saved.insert state0001_1600 verified0001_1600 (
    PriceSearch.Saved.insert state0001_1601 verified0001_1601 (
    PriceSearch.Saved.insert state0001_1602 verified0001_1602 (
    PriceSearch.Saved.insert state0001_1603 verified0001_1603 (
    PriceSearch.Saved.insert state0001_1604 verified0001_1604 (
    PriceSearch.Saved.insert state0001_1605 verified0001_1605 (
    PriceSearch.Saved.insert state0001_1606 verified0001_1606 (
    PriceSearch.Saved.insert state0001_1607 verified0001_1607 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2928 : state0001_2928.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2928 state0001_2928 (by kernel_check_true)

def state0001_2929 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,1)],[0,1,2,4,5,6,7],173801472⟩

private def saved0001_2929 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2796 verified0001_2796 (
    PriceSearch.Saved.insert state0001_2797 verified0001_2797 (
    PriceSearch.Saved.insert state0001_2798 verified0001_2798 (
    PriceSearch.Saved.insert state0001_2799 verified0001_2799 (
    PriceSearch.Saved.insert state0001_2800 verified0001_2800 (
    PriceSearch.Saved.insert state0001_2801 verified0001_2801 (
    PriceSearch.Saved.insert state0001_2802 verified0001_2802 (
    PriceSearch.Saved.insert state0001_2803 verified0001_2803 (
    PriceSearch.Saved.insert state0001_2804 verified0001_2804 (
    PriceSearch.Saved.insert state0001_2805 verified0001_2805 (
    PriceSearch.Saved.insert state0001_2806 verified0001_2806 (
    PriceSearch.Saved.insert state0001_2807 verified0001_2807 (
    PriceSearch.Saved.insert state0001_2808 verified0001_2808 (
    PriceSearch.Saved.insert state0001_2809 verified0001_2809 (
    PriceSearch.Saved.insert state0001_2810 verified0001_2810 (
    PriceSearch.Saved.insert state0001_2811 verified0001_2811 (
    PriceSearch.Saved.insert state0001_2812 verified0001_2812 (
    PriceSearch.Saved.insert state0001_2813 verified0001_2813 (
    PriceSearch.Saved.insert state0001_2814 verified0001_2814 (
    PriceSearch.Saved.insert state0001_2815 verified0001_2815 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))

theorem verified0001_2929 : state0001_2929.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2929 state0001_2929 (by kernel_check_true)

def state0001_2930 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],173801472⟩

private def saved0001_2930 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2830 verified0001_2830 (
    PriceSearch.Saved.insert state0001_2831 verified0001_2831 (
    PriceSearch.Saved.insert state0001_2832 verified0001_2832 (
    PriceSearch.Saved.insert state0001_2833 verified0001_2833 (
    PriceSearch.Saved.insert state0001_2834 verified0001_2834 (
    PriceSearch.Saved.insert state0001_2835 verified0001_2835 (
    PriceSearch.Saved.insert state0001_2836 verified0001_2836 (
    PriceSearch.Saved.insert state0001_2837 verified0001_2837 (
    PriceSearch.Saved.insert state0001_2838 verified0001_2838 (
    PriceSearch.Saved.insert state0001_2839 verified0001_2839 (
    PriceSearch.Saved.insert state0001_2840 verified0001_2840 (
    PriceSearch.Saved.insert state0001_2841 verified0001_2841 (
    PriceSearch.Saved.insert state0001_2842 verified0001_2842 (
    PriceSearch.Saved.insert state0001_2843 verified0001_2843 (
    PriceSearch.Saved.insert state0001_2844 verified0001_2844 (
    PriceSearch.Saved.insert state0001_2845 verified0001_2845 (
    PriceSearch.Saved.insert state0001_2846 verified0001_2846 (
    PriceSearch.Saved.insert state0001_2847 verified0001_2847 (
    PriceSearch.Saved.insert state0001_2848 verified0001_2848 (
    PriceSearch.Saved.insert state0001_2849 verified0001_2849 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))

theorem verified0001_2930 : state0001_2930.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2930 state0001_2930 (by kernel_check_true)

def state0001_2931 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],208207872⟩

private def saved0001_2931 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2071 verified0001_2071 (
    PriceSearch.Saved.insert state0001_2072 verified0001_2072 (
    PriceSearch.Saved.insert state0001_2073 verified0001_2073 (
    PriceSearch.Saved.insert state0001_2074 verified0001_2074 (
    PriceSearch.Saved.insert state0001_2075 verified0001_2075 (
    PriceSearch.Saved.insert state0001_2076 verified0001_2076 (
    PriceSearch.Saved.insert state0001_2077 verified0001_2077 (
    PriceSearch.Saved.insert state0001_2078 verified0001_2078 (
    PriceSearch.Saved.insert state0001_2079 verified0001_2079 (
    PriceSearch.Saved.insert state0001_2080 verified0001_2080 (
    PriceSearch.Saved.insert state0001_2081 verified0001_2081 (
    PriceSearch.Saved.insert state0001_2082 verified0001_2082 (
    PriceSearch.Saved.insert state0001_2083 verified0001_2083 (
    PriceSearch.Saved.insert state0001_2084 verified0001_2084 (
    PriceSearch.Saved.insert state0001_2085 verified0001_2085 (
    PriceSearch.Saved.insert state0001_2086 verified0001_2086 (
    PriceSearch.Saved.insert state0001_2087 verified0001_2087 (
    PriceSearch.Saved.insert state0001_2088 verified0001_2088 (
    PriceSearch.Saved.insert state0001_2089 verified0001_2089 (
    PriceSearch.Saved.insert state0001_2090 verified0001_2090 (
    PriceSearch.Saved.insert state0001_2091 verified0001_2091 (
    PriceSearch.Saved.insert state0001_2092 verified0001_2092 (
    PriceSearch.Saved.insert state0001_2093 verified0001_2093 (
    PriceSearch.Saved.insert state0001_2094 verified0001_2094 (
    PriceSearch.Saved.insert state0001_2095 verified0001_2095 (
    PriceSearch.Saved.insert state0001_2096 verified0001_2096 (
    PriceSearch.Saved.insert state0001_2097 verified0001_2097 (
    PriceSearch.Saved.insert state0001_2098 verified0001_2098 (
    PriceSearch.Saved.insert state0001_2099 verified0001_2099 (
    PriceSearch.Saved.insert state0001_2100 verified0001_2100 (
    PriceSearch.Saved.insert state0001_2101 verified0001_2101 (
    PriceSearch.Saved.insert state0001_2102 verified0001_2102 (
    PriceSearch.Saved.insert state0001_2103 verified0001_2103 (
    PriceSearch.Saved.insert state0001_2104 verified0001_2104 (
    PriceSearch.Saved.insert state0001_2105 verified0001_2105 (
    PriceSearch.Saved.insert state0001_2106 verified0001_2106 (
    PriceSearch.Saved.insert state0001_2107 verified0001_2107 (
    PriceSearch.Saved.insert state0001_2108 verified0001_2108 (
    PriceSearch.Saved.insert state0001_2109 verified0001_2109 (
    PriceSearch.Saved.insert state0001_2110 verified0001_2110 (
    PriceSearch.Saved.insert state0001_2111 verified0001_2111 (
    PriceSearch.Saved.insert state0001_2112 verified0001_2112 (
    PriceSearch.Saved.insert state0001_2113 verified0001_2113 (
    PriceSearch.Saved.insert state0001_2114 verified0001_2114 (
    PriceSearch.Saved.insert state0001_2115 verified0001_2115 (
    PriceSearch.Saved.insert state0001_2116 verified0001_2116 (
    PriceSearch.Saved.insert state0001_2117 verified0001_2117 (
    PriceSearch.Saved.insert state0001_2118 verified0001_2118 (
    PriceSearch.Saved.insert state0001_2119 verified0001_2119 (
    PriceSearch.Saved.insert state0001_2120 verified0001_2120 (
    PriceSearch.Saved.insert state0001_2121 verified0001_2121 (
    PriceSearch.Saved.insert state0001_2122 verified0001_2122 (
    PriceSearch.Saved.insert state0001_2123 verified0001_2123 (
    PriceSearch.Saved.insert state0001_2124 verified0001_2124 (
    PriceSearch.Saved.insert state0001_2125 verified0001_2125 (
    PriceSearch.Saved.insert state0001_2126 verified0001_2126 (
    PriceSearch.Saved.insert state0001_2127 verified0001_2127 (
    PriceSearch.Saved.insert state0001_2128 verified0001_2128 (
    PriceSearch.Saved.insert state0001_2129 verified0001_2129 (
    PriceSearch.Saved.insert state0001_2130 verified0001_2130 (
    PriceSearch.Saved.insert state0001_2131 verified0001_2131 (
    PriceSearch.Saved.insert state0001_2132 verified0001_2132 (
    PriceSearch.Saved.insert state0001_2133 verified0001_2133 (
    PriceSearch.Saved.insert state0001_2134 verified0001_2134 (
    PriceSearch.Saved.insert state0001_2135 verified0001_2135 (
    PriceSearch.Saved.insert state0001_2136 verified0001_2136 (
    PriceSearch.Saved.insert state0001_2137 verified0001_2137 (
    PriceSearch.Saved.insert state0001_2138 verified0001_2138 (
    PriceSearch.Saved.insert state0001_2139 verified0001_2139 (
    PriceSearch.Saved.insert state0001_2140 verified0001_2140 (
    PriceSearch.Saved.insert state0001_2141 verified0001_2141 (
    PriceSearch.Saved.insert state0001_2142 verified0001_2142 (
    PriceSearch.Saved.insert state0001_2143 verified0001_2143 (
    PriceSearch.Saved.insert state0001_2144 verified0001_2144 (
    PriceSearch.Saved.insert state0001_2145 verified0001_2145 (
    PriceSearch.Saved.insert state0001_2146 verified0001_2146 (
    PriceSearch.Saved.insert state0001_2147 verified0001_2147 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2931 : state0001_2931.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2931 state0001_2931 (by kernel_check_true)

def state0001_2932 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],208207872⟩

private def saved0001_2932 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2183 verified0001_2183 (
    PriceSearch.Saved.insert state0001_2184 verified0001_2184 (
    PriceSearch.Saved.insert state0001_2185 verified0001_2185 (
    PriceSearch.Saved.insert state0001_2186 verified0001_2186 (
    PriceSearch.Saved.insert state0001_2187 verified0001_2187 (
    PriceSearch.Saved.insert state0001_2188 verified0001_2188 (
    PriceSearch.Saved.insert state0001_2189 verified0001_2189 (
    PriceSearch.Saved.insert state0001_2190 verified0001_2190 (
    PriceSearch.Saved.insert state0001_2191 verified0001_2191 (
    PriceSearch.Saved.insert state0001_2192 verified0001_2192 (
    PriceSearch.Saved.insert state0001_2193 verified0001_2193 (
    PriceSearch.Saved.insert state0001_2194 verified0001_2194 (
    PriceSearch.Saved.insert state0001_2195 verified0001_2195 (
    PriceSearch.Saved.insert state0001_2196 verified0001_2196 (
    PriceSearch.Saved.insert state0001_2197 verified0001_2197 (
    PriceSearch.Saved.insert state0001_2198 verified0001_2198 (
    PriceSearch.Saved.insert state0001_2199 verified0001_2199 (
    PriceSearch.Saved.insert state0001_2200 verified0001_2200 (
    PriceSearch.Saved.insert state0001_2201 verified0001_2201 (
    PriceSearch.Saved.insert state0001_2202 verified0001_2202 (
    PriceSearch.Saved.insert state0001_2203 verified0001_2203 (
    PriceSearch.Saved.insert state0001_2204 verified0001_2204 (
    PriceSearch.Saved.insert state0001_2205 verified0001_2205 (
    PriceSearch.Saved.insert state0001_2206 verified0001_2206 (
    PriceSearch.Saved.insert state0001_2207 verified0001_2207 (
    PriceSearch.Saved.insert state0001_2208 verified0001_2208 (
    PriceSearch.Saved.insert state0001_2209 verified0001_2209 (
    PriceSearch.Saved.insert state0001_2210 verified0001_2210 (
    PriceSearch.Saved.insert state0001_2211 verified0001_2211 (
    PriceSearch.Saved.insert state0001_2212 verified0001_2212 (
    PriceSearch.Saved.insert state0001_2213 verified0001_2213 (
    PriceSearch.Saved.insert state0001_2214 verified0001_2214 (
    PriceSearch.Saved.insert state0001_2215 verified0001_2215 (
    PriceSearch.Saved.insert state0001_2216 verified0001_2216 (
    PriceSearch.Saved.insert state0001_2217 verified0001_2217 (
    PriceSearch.Saved.insert state0001_2218 verified0001_2218 (
    PriceSearch.Saved.insert state0001_2219 verified0001_2219 (
    PriceSearch.Saved.insert state0001_2220 verified0001_2220 (
    PriceSearch.Saved.insert state0001_2221 verified0001_2221 (
    PriceSearch.Saved.insert state0001_2222 verified0001_2222 (
    PriceSearch.Saved.insert state0001_2223 verified0001_2223 (
    PriceSearch.Saved.insert state0001_2224 verified0001_2224 (
    PriceSearch.Saved.insert state0001_2225 verified0001_2225 (
    PriceSearch.Saved.insert state0001_2226 verified0001_2226 (
    PriceSearch.Saved.insert state0001_2227 verified0001_2227 (
    PriceSearch.Saved.insert state0001_2228 verified0001_2228 (
    PriceSearch.Saved.insert state0001_2229 verified0001_2229 (
    PriceSearch.Saved.insert state0001_2230 verified0001_2230 (
    PriceSearch.Saved.insert state0001_2231 verified0001_2231 (
    PriceSearch.Saved.insert state0001_2232 verified0001_2232 (
    PriceSearch.Saved.insert state0001_2233 verified0001_2233 (
    PriceSearch.Saved.insert state0001_2234 verified0001_2234 (
    PriceSearch.Saved.insert state0001_2235 verified0001_2235 (
    PriceSearch.Saved.insert state0001_2236 verified0001_2236 (
    PriceSearch.Saved.insert state0001_2237 verified0001_2237 (
    PriceSearch.Saved.insert state0001_2238 verified0001_2238 (
    PriceSearch.Saved.insert state0001_2239 verified0001_2239 (
    PriceSearch.Saved.insert state0001_2240 verified0001_2240 (
    PriceSearch.Saved.insert state0001_2241 verified0001_2241 (
    PriceSearch.Saved.insert state0001_2242 verified0001_2242 (
    PriceSearch.Saved.insert state0001_2243 verified0001_2243 (
    PriceSearch.Saved.insert state0001_2244 verified0001_2244 (
    PriceSearch.Saved.insert state0001_2245 verified0001_2245 (
    PriceSearch.Saved.insert state0001_2246 verified0001_2246 (
    PriceSearch.Saved.insert state0001_2247 verified0001_2247 (
    PriceSearch.Saved.insert state0001_2248 verified0001_2248 (
    PriceSearch.Saved.insert state0001_2249 verified0001_2249 (
    PriceSearch.Saved.insert state0001_2250 verified0001_2250 (
    PriceSearch.Saved.insert state0001_2251 verified0001_2251 (
    PriceSearch.Saved.insert state0001_2252 verified0001_2252 (
    PriceSearch.Saved.insert state0001_2253 verified0001_2253 (
    PriceSearch.Saved.insert state0001_2254 verified0001_2254 (
    PriceSearch.Saved.insert state0001_2255 verified0001_2255 (
    PriceSearch.Saved.insert state0001_2256 verified0001_2256 (
    PriceSearch.Saved.insert state0001_2257 verified0001_2257 (
    PriceSearch.Saved.insert state0001_2258 verified0001_2258 (
    PriceSearch.Saved.insert state0001_2259 verified0001_2259 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2932 : state0001_2932.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2932 state0001_2932 (by kernel_check_true)

def state0001_2933 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],204275712⟩

private def saved0001_2933 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2290 verified0001_2290 (
    PriceSearch.Saved.insert state0001_2291 verified0001_2291 (
    PriceSearch.Saved.insert state0001_2292 verified0001_2292 (
    PriceSearch.Saved.insert state0001_2293 verified0001_2293 (
    PriceSearch.Saved.insert state0001_2294 verified0001_2294 (
    PriceSearch.Saved.insert state0001_2295 verified0001_2295 (
    PriceSearch.Saved.insert state0001_2296 verified0001_2296 (
    PriceSearch.Saved.insert state0001_2297 verified0001_2297 (
    PriceSearch.Saved.insert state0001_2298 verified0001_2298 (
    PriceSearch.Saved.insert state0001_2299 verified0001_2299 (
    PriceSearch.Saved.insert state0001_2300 verified0001_2300 (
    PriceSearch.Saved.insert state0001_2301 verified0001_2301 (
    PriceSearch.Saved.insert state0001_2302 verified0001_2302 (
    PriceSearch.Saved.insert state0001_2303 verified0001_2303 (
    PriceSearch.Saved.insert state0001_2304 verified0001_2304 (
    PriceSearch.Saved.insert state0001_2305 verified0001_2305 (
    PriceSearch.Saved.insert state0001_2306 verified0001_2306 (
    PriceSearch.Saved.insert state0001_2307 verified0001_2307 (
    PriceSearch.Saved.insert state0001_2308 verified0001_2308 (
    PriceSearch.Saved.insert state0001_2309 verified0001_2309 (
    PriceSearch.Saved.insert state0001_2310 verified0001_2310 (
    PriceSearch.Saved.insert state0001_2311 verified0001_2311 (
    PriceSearch.Saved.insert state0001_2312 verified0001_2312 (
    PriceSearch.Saved.insert state0001_2313 verified0001_2313 (
    PriceSearch.Saved.insert state0001_2314 verified0001_2314 (
    PriceSearch.Saved.insert state0001_2315 verified0001_2315 (
    PriceSearch.Saved.insert state0001_2316 verified0001_2316 (
    PriceSearch.Saved.insert state0001_2317 verified0001_2317 (
    PriceSearch.Saved.insert state0001_2318 verified0001_2318 (
    PriceSearch.Saved.insert state0001_2319 verified0001_2319 (
    PriceSearch.Saved.insert state0001_2320 verified0001_2320 (
    PriceSearch.Saved.insert state0001_2321 verified0001_2321 (
    PriceSearch.Saved.insert state0001_2322 verified0001_2322 (
    PriceSearch.Saved.insert state0001_2323 verified0001_2323 (
    PriceSearch.Saved.insert state0001_2324 verified0001_2324 (
    PriceSearch.Saved.insert state0001_2325 verified0001_2325 (
    PriceSearch.Saved.insert state0001_2326 verified0001_2326 (
    PriceSearch.Saved.insert state0001_2327 verified0001_2327 (
    PriceSearch.Saved.insert state0001_2328 verified0001_2328 (
    PriceSearch.Saved.insert state0001_2329 verified0001_2329 (
    PriceSearch.Saved.insert state0001_2330 verified0001_2330 (
    PriceSearch.Saved.insert state0001_2331 verified0001_2331 (
    PriceSearch.Saved.insert state0001_2332 verified0001_2332 (
    PriceSearch.Saved.insert state0001_2333 verified0001_2333 (
    PriceSearch.Saved.insert state0001_2334 verified0001_2334 (
    PriceSearch.Saved.insert state0001_2335 verified0001_2335 (
    PriceSearch.Saved.insert state0001_2336 verified0001_2336 (
    PriceSearch.Saved.insert state0001_2337 verified0001_2337 (
    PriceSearch.Saved.insert state0001_2338 verified0001_2338 (
    PriceSearch.Saved.insert state0001_2339 verified0001_2339 (
    PriceSearch.Saved.insert state0001_2340 verified0001_2340 (
    PriceSearch.Saved.insert state0001_2341 verified0001_2341 (
    PriceSearch.Saved.insert state0001_2342 verified0001_2342 (
    PriceSearch.Saved.insert state0001_2343 verified0001_2343 (
    PriceSearch.Saved.insert state0001_2344 verified0001_2344 (
    PriceSearch.Saved.insert state0001_2345 verified0001_2345 (
    PriceSearch.Saved.insert state0001_2346 verified0001_2346 (
    PriceSearch.Saved.insert state0001_2347 verified0001_2347 (
    PriceSearch.Saved.insert state0001_2348 verified0001_2348 (
    PriceSearch.Saved.insert state0001_2349 verified0001_2349 (
    PriceSearch.Saved.insert state0001_2350 verified0001_2350 (
    PriceSearch.Saved.insert state0001_2351 verified0001_2351 (
    PriceSearch.Saved.insert state0001_2352 verified0001_2352 (
    PriceSearch.Saved.insert state0001_2353 verified0001_2353 (
    PriceSearch.Saved.insert state0001_2354 verified0001_2354 (
    PriceSearch.Saved.insert state0001_2355 verified0001_2355 (
    PriceSearch.Saved.insert state0001_2356 verified0001_2356 (
    PriceSearch.Saved.insert state0001_2357 verified0001_2357 (
    PriceSearch.Saved.insert state0001_2358 verified0001_2358 (
    PriceSearch.Saved.insert state0001_2359 verified0001_2359 (
    PriceSearch.Saved.insert state0001_2360 verified0001_2360 (
    PriceSearch.Saved.insert state0001_2361 verified0001_2361 (
    PriceSearch.Saved.insert state0001_2362 verified0001_2362 (
    PriceSearch.Saved.insert state0001_2363 verified0001_2363 (
    PriceSearch.Saved.insert state0001_2364 verified0001_2364 (
    PriceSearch.Saved.insert state0001_2365 verified0001_2365 (
    PriceSearch.Saved.insert state0001_2366 verified0001_2366 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2933 : state0001_2933.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2933 state0001_2933 (by kernel_check_true)

def state0001_2934 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],204275712⟩

private def saved0001_2934 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2397 verified0001_2397 (
    PriceSearch.Saved.insert state0001_2398 verified0001_2398 (
    PriceSearch.Saved.insert state0001_2399 verified0001_2399 (
    PriceSearch.Saved.insert state0001_2400 verified0001_2400 (
    PriceSearch.Saved.insert state0001_2401 verified0001_2401 (
    PriceSearch.Saved.insert state0001_2402 verified0001_2402 (
    PriceSearch.Saved.insert state0001_2403 verified0001_2403 (
    PriceSearch.Saved.insert state0001_2404 verified0001_2404 (
    PriceSearch.Saved.insert state0001_2405 verified0001_2405 (
    PriceSearch.Saved.insert state0001_2406 verified0001_2406 (
    PriceSearch.Saved.insert state0001_2407 verified0001_2407 (
    PriceSearch.Saved.insert state0001_2408 verified0001_2408 (
    PriceSearch.Saved.insert state0001_2409 verified0001_2409 (
    PriceSearch.Saved.insert state0001_2410 verified0001_2410 (
    PriceSearch.Saved.insert state0001_2411 verified0001_2411 (
    PriceSearch.Saved.insert state0001_2412 verified0001_2412 (
    PriceSearch.Saved.insert state0001_2413 verified0001_2413 (
    PriceSearch.Saved.insert state0001_2414 verified0001_2414 (
    PriceSearch.Saved.insert state0001_2415 verified0001_2415 (
    PriceSearch.Saved.insert state0001_2416 verified0001_2416 (
    PriceSearch.Saved.insert state0001_2417 verified0001_2417 (
    PriceSearch.Saved.insert state0001_2418 verified0001_2418 (
    PriceSearch.Saved.insert state0001_2419 verified0001_2419 (
    PriceSearch.Saved.insert state0001_2420 verified0001_2420 (
    PriceSearch.Saved.insert state0001_2421 verified0001_2421 (
    PriceSearch.Saved.insert state0001_2422 verified0001_2422 (
    PriceSearch.Saved.insert state0001_2423 verified0001_2423 (
    PriceSearch.Saved.insert state0001_2424 verified0001_2424 (
    PriceSearch.Saved.insert state0001_2425 verified0001_2425 (
    PriceSearch.Saved.insert state0001_2426 verified0001_2426 (
    PriceSearch.Saved.insert state0001_2427 verified0001_2427 (
    PriceSearch.Saved.insert state0001_2428 verified0001_2428 (
    PriceSearch.Saved.insert state0001_2429 verified0001_2429 (
    PriceSearch.Saved.insert state0001_2430 verified0001_2430 (
    PriceSearch.Saved.insert state0001_2431 verified0001_2431 (
    PriceSearch.Saved.insert state0001_2432 verified0001_2432 (
    PriceSearch.Saved.insert state0001_2433 verified0001_2433 (
    PriceSearch.Saved.insert state0001_2434 verified0001_2434 (
    PriceSearch.Saved.insert state0001_2435 verified0001_2435 (
    PriceSearch.Saved.insert state0001_2436 verified0001_2436 (
    PriceSearch.Saved.insert state0001_2437 verified0001_2437 (
    PriceSearch.Saved.insert state0001_2438 verified0001_2438 (
    PriceSearch.Saved.insert state0001_2439 verified0001_2439 (
    PriceSearch.Saved.insert state0001_2440 verified0001_2440 (
    PriceSearch.Saved.insert state0001_2441 verified0001_2441 (
    PriceSearch.Saved.insert state0001_2442 verified0001_2442 (
    PriceSearch.Saved.insert state0001_2443 verified0001_2443 (
    PriceSearch.Saved.insert state0001_2444 verified0001_2444 (
    PriceSearch.Saved.insert state0001_2445 verified0001_2445 (
    PriceSearch.Saved.insert state0001_2446 verified0001_2446 (
    PriceSearch.Saved.insert state0001_2447 verified0001_2447 (
    PriceSearch.Saved.insert state0001_2448 verified0001_2448 (
    PriceSearch.Saved.insert state0001_2449 verified0001_2449 (
    PriceSearch.Saved.insert state0001_2450 verified0001_2450 (
    PriceSearch.Saved.insert state0001_2451 verified0001_2451 (
    PriceSearch.Saved.insert state0001_2452 verified0001_2452 (
    PriceSearch.Saved.insert state0001_2453 verified0001_2453 (
    PriceSearch.Saved.insert state0001_2454 verified0001_2454 (
    PriceSearch.Saved.insert state0001_2455 verified0001_2455 (
    PriceSearch.Saved.insert state0001_2456 verified0001_2456 (
    PriceSearch.Saved.insert state0001_2457 verified0001_2457 (
    PriceSearch.Saved.insert state0001_2458 verified0001_2458 (
    PriceSearch.Saved.insert state0001_2459 verified0001_2459 (
    PriceSearch.Saved.insert state0001_2460 verified0001_2460 (
    PriceSearch.Saved.insert state0001_2461 verified0001_2461 (
    PriceSearch.Saved.insert state0001_2462 verified0001_2462 (
    PriceSearch.Saved.insert state0001_2463 verified0001_2463 (
    PriceSearch.Saved.insert state0001_2464 verified0001_2464 (
    PriceSearch.Saved.insert state0001_2465 verified0001_2465 (
    PriceSearch.Saved.insert state0001_2466 verified0001_2466 (
    PriceSearch.Saved.insert state0001_2467 verified0001_2467 (
    PriceSearch.Saved.insert state0001_2468 verified0001_2468 (
    PriceSearch.Saved.insert state0001_2469 verified0001_2469 (
    PriceSearch.Saved.insert state0001_2470 verified0001_2470 (
    PriceSearch.Saved.insert state0001_2471 verified0001_2471 (
    PriceSearch.Saved.insert state0001_2472 verified0001_2472 (
    PriceSearch.Saved.insert state0001_2473 verified0001_2473 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2934 : state0001_2934.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2934 state0001_2934 (by kernel_check_true)

def state0001_2935 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],204275712⟩

private def saved0001_2935 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2504 verified0001_2504 (
    PriceSearch.Saved.insert state0001_2505 verified0001_2505 (
    PriceSearch.Saved.insert state0001_2506 verified0001_2506 (
    PriceSearch.Saved.insert state0001_2507 verified0001_2507 (
    PriceSearch.Saved.insert state0001_2508 verified0001_2508 (
    PriceSearch.Saved.insert state0001_2509 verified0001_2509 (
    PriceSearch.Saved.insert state0001_2510 verified0001_2510 (
    PriceSearch.Saved.insert state0001_2511 verified0001_2511 (
    PriceSearch.Saved.insert state0001_2512 verified0001_2512 (
    PriceSearch.Saved.insert state0001_2513 verified0001_2513 (
    PriceSearch.Saved.insert state0001_2514 verified0001_2514 (
    PriceSearch.Saved.insert state0001_2515 verified0001_2515 (
    PriceSearch.Saved.insert state0001_2516 verified0001_2516 (
    PriceSearch.Saved.insert state0001_2517 verified0001_2517 (
    PriceSearch.Saved.insert state0001_2518 verified0001_2518 (
    PriceSearch.Saved.insert state0001_2519 verified0001_2519 (
    PriceSearch.Saved.insert state0001_2520 verified0001_2520 (
    PriceSearch.Saved.insert state0001_2521 verified0001_2521 (
    PriceSearch.Saved.insert state0001_2522 verified0001_2522 (
    PriceSearch.Saved.insert state0001_2523 verified0001_2523 (
    PriceSearch.Saved.insert state0001_2524 verified0001_2524 (
    PriceSearch.Saved.insert state0001_2525 verified0001_2525 (
    PriceSearch.Saved.insert state0001_2526 verified0001_2526 (
    PriceSearch.Saved.insert state0001_2527 verified0001_2527 (
    PriceSearch.Saved.insert state0001_2528 verified0001_2528 (
    PriceSearch.Saved.insert state0001_2529 verified0001_2529 (
    PriceSearch.Saved.insert state0001_2530 verified0001_2530 (
    PriceSearch.Saved.insert state0001_2531 verified0001_2531 (
    PriceSearch.Saved.insert state0001_2532 verified0001_2532 (
    PriceSearch.Saved.insert state0001_2533 verified0001_2533 (
    PriceSearch.Saved.insert state0001_2534 verified0001_2534 (
    PriceSearch.Saved.insert state0001_2535 verified0001_2535 (
    PriceSearch.Saved.insert state0001_2536 verified0001_2536 (
    PriceSearch.Saved.insert state0001_2537 verified0001_2537 (
    PriceSearch.Saved.insert state0001_2538 verified0001_2538 (
    PriceSearch.Saved.insert state0001_2539 verified0001_2539 (
    PriceSearch.Saved.insert state0001_2540 verified0001_2540 (
    PriceSearch.Saved.insert state0001_2541 verified0001_2541 (
    PriceSearch.Saved.insert state0001_2542 verified0001_2542 (
    PriceSearch.Saved.insert state0001_2543 verified0001_2543 (
    PriceSearch.Saved.insert state0001_2544 verified0001_2544 (
    PriceSearch.Saved.insert state0001_2545 verified0001_2545 (
    PriceSearch.Saved.insert state0001_2546 verified0001_2546 (
    PriceSearch.Saved.insert state0001_2547 verified0001_2547 (
    PriceSearch.Saved.insert state0001_2548 verified0001_2548 (
    PriceSearch.Saved.insert state0001_2549 verified0001_2549 (
    PriceSearch.Saved.insert state0001_2550 verified0001_2550 (
    PriceSearch.Saved.insert state0001_2551 verified0001_2551 (
    PriceSearch.Saved.insert state0001_2552 verified0001_2552 (
    PriceSearch.Saved.insert state0001_2553 verified0001_2553 (
    PriceSearch.Saved.insert state0001_2554 verified0001_2554 (
    PriceSearch.Saved.insert state0001_2555 verified0001_2555 (
    PriceSearch.Saved.insert state0001_2556 verified0001_2556 (
    PriceSearch.Saved.insert state0001_2557 verified0001_2557 (
    PriceSearch.Saved.insert state0001_2558 verified0001_2558 (
    PriceSearch.Saved.insert state0001_2559 verified0001_2559 (
    PriceSearch.Saved.insert state0001_2560 verified0001_2560 (
    PriceSearch.Saved.insert state0001_2561 verified0001_2561 (
    PriceSearch.Saved.insert state0001_2562 verified0001_2562 (
    PriceSearch.Saved.insert state0001_2563 verified0001_2563 (
    PriceSearch.Saved.insert state0001_2564 verified0001_2564 (
    PriceSearch.Saved.insert state0001_2565 verified0001_2565 (
    PriceSearch.Saved.insert state0001_2566 verified0001_2566 (
    PriceSearch.Saved.insert state0001_2567 verified0001_2567 (
    PriceSearch.Saved.insert state0001_2568 verified0001_2568 (
    PriceSearch.Saved.insert state0001_2569 verified0001_2569 (
    PriceSearch.Saved.insert state0001_2570 verified0001_2570 (
    PriceSearch.Saved.insert state0001_2571 verified0001_2571 (
    PriceSearch.Saved.insert state0001_2572 verified0001_2572 (
    PriceSearch.Saved.insert state0001_2573 verified0001_2573 (
    PriceSearch.Saved.insert state0001_2574 verified0001_2574 (
    PriceSearch.Saved.insert state0001_2575 verified0001_2575 (
    PriceSearch.Saved.insert state0001_2576 verified0001_2576 (
    PriceSearch.Saved.insert state0001_2577 verified0001_2577 (
    PriceSearch.Saved.insert state0001_2578 verified0001_2578 (
    PriceSearch.Saved.insert state0001_2579 verified0001_2579 (
    PriceSearch.Saved.insert state0001_2580 verified0001_2580 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2935 : state0001_2935.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2935 state0001_2935 (by kernel_check_true)

def state0001_2936 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,1)],[0,1,2,4,5,6,7],177733632⟩

private def saved0001_2936 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2629 verified0001_2629 (
    PriceSearch.Saved.insert state0001_2630 verified0001_2630 (
    PriceSearch.Saved.insert state0001_2631 verified0001_2631 (
    PriceSearch.Saved.insert state0001_2632 verified0001_2632 (
    PriceSearch.Saved.insert state0001_2633 verified0001_2633 (
    PriceSearch.Saved.insert state0001_2634 verified0001_2634 (
    PriceSearch.Saved.insert state0001_2635 verified0001_2635 (
    PriceSearch.Saved.insert state0001_2636 verified0001_2636 (
    PriceSearch.Saved.insert state0001_2637 verified0001_2637 (
    PriceSearch.Saved.insert state0001_2638 verified0001_2638 (
    PriceSearch.Saved.insert state0001_2639 verified0001_2639 (
    PriceSearch.Saved.insert state0001_2640 verified0001_2640 (
    PriceSearch.Saved.insert state0001_2641 verified0001_2641 (
    PriceSearch.Saved.insert state0001_2642 verified0001_2642 (
    PriceSearch.Saved.insert state0001_2643 verified0001_2643 (
    PriceSearch.Saved.insert state0001_2644 verified0001_2644 (
    PriceSearch.Saved.insert state0001_2645 verified0001_2645 (
    PriceSearch.Saved.insert state0001_2646 verified0001_2646 (
    PriceSearch.Saved.insert state0001_2647 verified0001_2647 (
    PriceSearch.Saved.insert state0001_2648 verified0001_2648 (
    PriceSearch.Saved.insert state0001_2649 verified0001_2649 (
    PriceSearch.Saved.insert state0001_2650 verified0001_2650 (
    PriceSearch.Saved.insert state0001_2651 verified0001_2651 (
    PriceSearch.Saved.insert state0001_2652 verified0001_2652 (
    PriceSearch.Saved.insert state0001_2653 verified0001_2653 (
    PriceSearch.Saved.insert state0001_2654 verified0001_2654 (
    PriceSearch.Saved.insert state0001_2655 verified0001_2655 (
    PriceSearch.Saved.insert state0001_2656 verified0001_2656 (
    PriceSearch.Saved.insert state0001_2657 verified0001_2657 (
    PriceSearch.Saved.insert state0001_2658 verified0001_2658 (
    PriceSearch.Saved.insert state0001_2659 verified0001_2659 (
    PriceSearch.Saved.insert state0001_2660 verified0001_2660 (
    PriceSearch.Saved.insert state0001_2661 verified0001_2661 (
    PriceSearch.Saved.insert state0001_2662 verified0001_2662 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))

theorem verified0001_2936 : state0001_2936.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2936 state0001_2936 (by kernel_check_true)

def state0001_2937 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,1)],[0,1,2,4,5,6,7],177733632⟩

private def saved0001_2937 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2677 verified0001_2677 (
    PriceSearch.Saved.insert state0001_2678 verified0001_2678 (
    PriceSearch.Saved.insert state0001_2679 verified0001_2679 (
    PriceSearch.Saved.insert state0001_2680 verified0001_2680 (
    PriceSearch.Saved.insert state0001_2681 verified0001_2681 (
    PriceSearch.Saved.insert state0001_2682 verified0001_2682 (
    PriceSearch.Saved.insert state0001_2683 verified0001_2683 (
    PriceSearch.Saved.insert state0001_2684 verified0001_2684 (
    PriceSearch.Saved.insert state0001_2685 verified0001_2685 (
    PriceSearch.Saved.insert state0001_2686 verified0001_2686 (
    PriceSearch.Saved.insert state0001_2687 verified0001_2687 (
    PriceSearch.Saved.insert state0001_2688 verified0001_2688 (
    PriceSearch.Saved.insert state0001_2689 verified0001_2689 (
    PriceSearch.Saved.insert state0001_2690 verified0001_2690 (
    PriceSearch.Saved.insert state0001_2691 verified0001_2691 (
    PriceSearch.Saved.insert state0001_2692 verified0001_2692 (
    PriceSearch.Saved.insert state0001_2693 verified0001_2693 (
    PriceSearch.Saved.insert state0001_2694 verified0001_2694 (
    PriceSearch.Saved.insert state0001_2695 verified0001_2695 (
    PriceSearch.Saved.insert state0001_2696 verified0001_2696 (
    PriceSearch.Saved.insert state0001_2697 verified0001_2697 (
    PriceSearch.Saved.insert state0001_2698 verified0001_2698 (
    PriceSearch.Saved.insert state0001_2699 verified0001_2699 (
    PriceSearch.Saved.insert state0001_2700 verified0001_2700 (
    PriceSearch.Saved.insert state0001_2701 verified0001_2701 (
    PriceSearch.Saved.insert state0001_2702 verified0001_2702 (
    PriceSearch.Saved.insert state0001_2703 verified0001_2703 (
    PriceSearch.Saved.insert state0001_2704 verified0001_2704 (
    PriceSearch.Saved.insert state0001_2705 verified0001_2705 (
    PriceSearch.Saved.insert state0001_2706 verified0001_2706 (
    PriceSearch.Saved.insert state0001_2707 verified0001_2707 (
    PriceSearch.Saved.insert state0001_2708 verified0001_2708 (
    PriceSearch.Saved.insert state0001_2709 verified0001_2709 (
    PriceSearch.Saved.insert state0001_2710 verified0001_2710 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))

theorem verified0001_2937 : state0001_2937.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2937 state0001_2937 (by kernel_check_true)

def state0001_2938 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],216072192⟩

private def saved0001_2938 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1650 verified0001_1650 (
    PriceSearch.Saved.insert state0001_1651 verified0001_1651 (
    PriceSearch.Saved.insert state0001_1652 verified0001_1652 (
    PriceSearch.Saved.insert state0001_1653 verified0001_1653 (
    PriceSearch.Saved.insert state0001_1654 verified0001_1654 (
    PriceSearch.Saved.insert state0001_1655 verified0001_1655 (
    PriceSearch.Saved.insert state0001_1656 verified0001_1656 (
    PriceSearch.Saved.insert state0001_1657 verified0001_1657 (
    PriceSearch.Saved.insert state0001_1658 verified0001_1658 (
    PriceSearch.Saved.insert state0001_1659 verified0001_1659 (
    PriceSearch.Saved.insert state0001_1660 verified0001_1660 (
    PriceSearch.Saved.insert state0001_1661 verified0001_1661 (
    PriceSearch.Saved.insert state0001_1662 verified0001_1662 (
    PriceSearch.Saved.insert state0001_1663 verified0001_1663 (
    PriceSearch.Saved.insert state0001_1664 verified0001_1664 (
    PriceSearch.Saved.insert state0001_1665 verified0001_1665 (
    PriceSearch.Saved.insert state0001_1666 verified0001_1666 (
    PriceSearch.Saved.insert state0001_1667 verified0001_1667 (
    PriceSearch.Saved.insert state0001_1668 verified0001_1668 (
    PriceSearch.Saved.insert state0001_1669 verified0001_1669 (
    PriceSearch.Saved.insert state0001_1670 verified0001_1670 (
    PriceSearch.Saved.insert state0001_1671 verified0001_1671 (
    PriceSearch.Saved.insert state0001_1672 verified0001_1672 (
    PriceSearch.Saved.insert state0001_1673 verified0001_1673 (
    PriceSearch.Saved.insert state0001_1674 verified0001_1674 (
    PriceSearch.Saved.insert state0001_1675 verified0001_1675 (
    PriceSearch.Saved.insert state0001_1676 verified0001_1676 (
    PriceSearch.Saved.insert state0001_1677 verified0001_1677 (
    PriceSearch.Saved.insert state0001_1678 verified0001_1678 (
    PriceSearch.Saved.insert state0001_1679 verified0001_1679 (
    PriceSearch.Saved.insert state0001_1680 verified0001_1680 (
    PriceSearch.Saved.insert state0001_1681 verified0001_1681 (
    PriceSearch.Saved.insert state0001_1682 verified0001_1682 (
    PriceSearch.Saved.insert state0001_1683 verified0001_1683 (
    PriceSearch.Saved.insert state0001_1684 verified0001_1684 (
    PriceSearch.Saved.insert state0001_1685 verified0001_1685 (
    PriceSearch.Saved.insert state0001_1686 verified0001_1686 (
    PriceSearch.Saved.insert state0001_1687 verified0001_1687 (
    PriceSearch.Saved.insert state0001_1688 verified0001_1688 (
    PriceSearch.Saved.insert state0001_1689 verified0001_1689 (
    PriceSearch.Saved.insert state0001_1690 verified0001_1690 (
    PriceSearch.Saved.insert state0001_1691 verified0001_1691 (
    PriceSearch.Saved.insert state0001_1692 verified0001_1692 (
    PriceSearch.Saved.insert state0001_1693 verified0001_1693 (
    PriceSearch.Saved.insert state0001_1694 verified0001_1694 (
    PriceSearch.Saved.insert state0001_1695 verified0001_1695 (
    PriceSearch.Saved.insert state0001_1696 verified0001_1696 (
    PriceSearch.Saved.insert state0001_1697 verified0001_1697 (
    PriceSearch.Saved.insert state0001_1698 verified0001_1698 (
    PriceSearch.Saved.insert state0001_1699 verified0001_1699 (
    PriceSearch.Saved.insert state0001_1700 verified0001_1700 (
    PriceSearch.Saved.insert state0001_1701 verified0001_1701 (
    PriceSearch.Saved.insert state0001_1702 verified0001_1702 (
    PriceSearch.Saved.insert state0001_1703 verified0001_1703 (
    PriceSearch.Saved.insert state0001_1704 verified0001_1704 (
    PriceSearch.Saved.insert state0001_1705 verified0001_1705 (
    PriceSearch.Saved.insert state0001_1706 verified0001_1706 (
    PriceSearch.Saved.insert state0001_1707 verified0001_1707 (
    PriceSearch.Saved.insert state0001_1708 verified0001_1708 (
    PriceSearch.Saved.insert state0001_1709 verified0001_1709 (
    PriceSearch.Saved.insert state0001_1710 verified0001_1710 (
    PriceSearch.Saved.insert state0001_1711 verified0001_1711 (
    PriceSearch.Saved.insert state0001_1712 verified0001_1712 (
    PriceSearch.Saved.insert state0001_1713 verified0001_1713 (
    PriceSearch.Saved.insert state0001_1714 verified0001_1714 (
    PriceSearch.Saved.insert state0001_1715 verified0001_1715 (
    PriceSearch.Saved.insert state0001_1716 verified0001_1716 (
    PriceSearch.Saved.insert state0001_1717 verified0001_1717 (
    PriceSearch.Saved.insert state0001_1718 verified0001_1718 (
    PriceSearch.Saved.insert state0001_1719 verified0001_1719 (
    PriceSearch.Saved.insert state0001_1720 verified0001_1720 (
    PriceSearch.Saved.insert state0001_1721 verified0001_1721 (
    PriceSearch.Saved.insert state0001_1722 verified0001_1722 (
    PriceSearch.Saved.insert state0001_1723 verified0001_1723 (
    PriceSearch.Saved.insert state0001_1724 verified0001_1724 (
    PriceSearch.Saved.insert state0001_1725 verified0001_1725 (
    PriceSearch.Saved.insert state0001_1726 verified0001_1726 (
    PriceSearch.Saved.insert state0001_1727 verified0001_1727 (
    PriceSearch.Saved.insert state0001_1728 verified0001_1728 (
    PriceSearch.Saved.insert state0001_1729 verified0001_1729 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2938 : state0001_2938.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2938 state0001_2938 (by kernel_check_true)

def state0001_2939 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],216072192⟩

private def saved0001_2939 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1792 verified0001_1792 (
    PriceSearch.Saved.insert state0001_1793 verified0001_1793 (
    PriceSearch.Saved.insert state0001_1794 verified0001_1794 (
    PriceSearch.Saved.insert state0001_1795 verified0001_1795 (
    PriceSearch.Saved.insert state0001_1796 verified0001_1796 (
    PriceSearch.Saved.insert state0001_1797 verified0001_1797 (
    PriceSearch.Saved.insert state0001_1798 verified0001_1798 (
    PriceSearch.Saved.insert state0001_1799 verified0001_1799 (
    PriceSearch.Saved.insert state0001_1800 verified0001_1800 (
    PriceSearch.Saved.insert state0001_1801 verified0001_1801 (
    PriceSearch.Saved.insert state0001_1802 verified0001_1802 (
    PriceSearch.Saved.insert state0001_1803 verified0001_1803 (
    PriceSearch.Saved.insert state0001_1804 verified0001_1804 (
    PriceSearch.Saved.insert state0001_1805 verified0001_1805 (
    PriceSearch.Saved.insert state0001_1806 verified0001_1806 (
    PriceSearch.Saved.insert state0001_1807 verified0001_1807 (
    PriceSearch.Saved.insert state0001_1808 verified0001_1808 (
    PriceSearch.Saved.insert state0001_1809 verified0001_1809 (
    PriceSearch.Saved.insert state0001_1810 verified0001_1810 (
    PriceSearch.Saved.insert state0001_1811 verified0001_1811 (
    PriceSearch.Saved.insert state0001_1812 verified0001_1812 (
    PriceSearch.Saved.insert state0001_1813 verified0001_1813 (
    PriceSearch.Saved.insert state0001_1814 verified0001_1814 (
    PriceSearch.Saved.insert state0001_1815 verified0001_1815 (
    PriceSearch.Saved.insert state0001_1816 verified0001_1816 (
    PriceSearch.Saved.insert state0001_1817 verified0001_1817 (
    PriceSearch.Saved.insert state0001_1818 verified0001_1818 (
    PriceSearch.Saved.insert state0001_1819 verified0001_1819 (
    PriceSearch.Saved.insert state0001_1820 verified0001_1820 (
    PriceSearch.Saved.insert state0001_1821 verified0001_1821 (
    PriceSearch.Saved.insert state0001_1822 verified0001_1822 (
    PriceSearch.Saved.insert state0001_1823 verified0001_1823 (
    PriceSearch.Saved.insert state0001_1824 verified0001_1824 (
    PriceSearch.Saved.insert state0001_1825 verified0001_1825 (
    PriceSearch.Saved.insert state0001_1826 verified0001_1826 (
    PriceSearch.Saved.insert state0001_1827 verified0001_1827 (
    PriceSearch.Saved.insert state0001_1828 verified0001_1828 (
    PriceSearch.Saved.insert state0001_1829 verified0001_1829 (
    PriceSearch.Saved.insert state0001_1830 verified0001_1830 (
    PriceSearch.Saved.insert state0001_1831 verified0001_1831 (
    PriceSearch.Saved.insert state0001_1832 verified0001_1832 (
    PriceSearch.Saved.insert state0001_1833 verified0001_1833 (
    PriceSearch.Saved.insert state0001_1834 verified0001_1834 (
    PriceSearch.Saved.insert state0001_1835 verified0001_1835 (
    PriceSearch.Saved.insert state0001_1836 verified0001_1836 (
    PriceSearch.Saved.insert state0001_1837 verified0001_1837 (
    PriceSearch.Saved.insert state0001_1838 verified0001_1838 (
    PriceSearch.Saved.insert state0001_1839 verified0001_1839 (
    PriceSearch.Saved.insert state0001_1840 verified0001_1840 (
    PriceSearch.Saved.insert state0001_1841 verified0001_1841 (
    PriceSearch.Saved.insert state0001_1842 verified0001_1842 (
    PriceSearch.Saved.insert state0001_1843 verified0001_1843 (
    PriceSearch.Saved.insert state0001_1844 verified0001_1844 (
    PriceSearch.Saved.insert state0001_1845 verified0001_1845 (
    PriceSearch.Saved.insert state0001_1846 verified0001_1846 (
    PriceSearch.Saved.insert state0001_1847 verified0001_1847 (
    PriceSearch.Saved.insert state0001_1848 verified0001_1848 (
    PriceSearch.Saved.insert state0001_1849 verified0001_1849 (
    PriceSearch.Saved.insert state0001_1850 verified0001_1850 (
    PriceSearch.Saved.insert state0001_1851 verified0001_1851 (
    PriceSearch.Saved.insert state0001_1852 verified0001_1852 (
    PriceSearch.Saved.insert state0001_1853 verified0001_1853 (
    PriceSearch.Saved.insert state0001_1854 verified0001_1854 (
    PriceSearch.Saved.insert state0001_1855 verified0001_1855 (
    PriceSearch.Saved.insert state0001_1856 verified0001_1856 (
    PriceSearch.Saved.insert state0001_1857 verified0001_1857 (
    PriceSearch.Saved.insert state0001_1858 verified0001_1858 (
    PriceSearch.Saved.insert state0001_1859 verified0001_1859 (
    PriceSearch.Saved.insert state0001_1860 verified0001_1860 (
    PriceSearch.Saved.insert state0001_1861 verified0001_1861 (
    PriceSearch.Saved.insert state0001_1862 verified0001_1862 (
    PriceSearch.Saved.insert state0001_1863 verified0001_1863 (
    PriceSearch.Saved.insert state0001_1864 verified0001_1864 (
    PriceSearch.Saved.insert state0001_1865 verified0001_1865 (
    PriceSearch.Saved.insert state0001_1866 verified0001_1866 (
    PriceSearch.Saved.insert state0001_1867 verified0001_1867 (
    PriceSearch.Saved.insert state0001_1868 verified0001_1868 (
    PriceSearch.Saved.insert state0001_1869 verified0001_1869 (
    PriceSearch.Saved.insert state0001_1870 verified0001_1870 (
    PriceSearch.Saved.insert state0001_1871 verified0001_1871 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_2939 : state0001_2939.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2939 state0001_2939 (by kernel_check_true)

def state0001_2940 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,1)],[0,1,2,4,5,6,7],165937152⟩

private def saved0001_2940 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2885 verified0001_2885 (
    PriceSearch.Saved.insert state0001_2886 verified0001_2886 (
    PriceSearch.Saved.insert state0001_2887 verified0001_2887 (
    PriceSearch.Saved.insert state0001_2888 verified0001_2888 (
    PriceSearch.Saved.insert state0001_2889 verified0001_2889 (
    PriceSearch.Saved.insert state0001_2890 verified0001_2890 (
    PriceSearch.Saved.insert state0001_2891 verified0001_2891 (
    PriceSearch.Saved.insert state0001_2892 verified0001_2892 (
    PriceSearch.Saved.insert state0001_2893 verified0001_2893 (
    PriceSearch.Saved.insert state0001_2894 verified0001_2894 (
    PriceSearch.Saved.insert state0001_2895 verified0001_2895 (
    PriceSearch.Saved.insert state0001_2896 verified0001_2896 (
    PriceSearch.Saved.insert state0001_2897 verified0001_2897 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))

theorem verified0001_2940 : state0001_2940.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2940 state0001_2940 (by kernel_check_true)

def state0001_2941 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,1)],[0,1,2,4,5,6,7],165937152⟩

private def saved0001_2941 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2861 verified0001_2861 (
    PriceSearch.Saved.insert state0001_2862 verified0001_2862 (
    PriceSearch.Saved.insert state0001_2863 verified0001_2863 (
    PriceSearch.Saved.insert state0001_2864 verified0001_2864 (
    PriceSearch.Saved.insert state0001_2865 verified0001_2865 (
    PriceSearch.Saved.insert state0001_2866 verified0001_2866 (
    PriceSearch.Saved.insert state0001_2867 verified0001_2867 (
    PriceSearch.Saved.insert state0001_2868 verified0001_2868 (
    PriceSearch.Saved.insert state0001_2869 verified0001_2869 (
    PriceSearch.Saved.insert state0001_2870 verified0001_2870 (
    PriceSearch.Saved.insert state0001_2871 verified0001_2871 (
    PriceSearch.Saved.insert state0001_2872 verified0001_2872 (
    PriceSearch.Saved.insert state0001_2873 verified0001_2873 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))

theorem verified0001_2941 : state0001_2941.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2941 state0001_2941 (by kernel_check_true)

def state0001_2942 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,1)],[0,1,2,4,5,6,7],165937152⟩

private def saved0001_2942 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2910 verified0001_2910 (
    PriceSearch.Saved.insert state0001_2911 verified0001_2911 (
    PriceSearch.Saved.insert state0001_2912 verified0001_2912 (
    PriceSearch.Saved.insert state0001_2913 verified0001_2913 (
    PriceSearch.Saved.insert state0001_2914 verified0001_2914 (
    PriceSearch.Saved.insert state0001_2915 verified0001_2915 (
    PriceSearch.Saved.insert state0001_2916 verified0001_2916 (
    PriceSearch.Saved.insert state0001_2917 verified0001_2917 (
    PriceSearch.Saved.insert state0001_2918 verified0001_2918 (
    PriceSearch.Saved.insert state0001_2919 verified0001_2919 (
    PriceSearch.Saved.insert state0001_2920 verified0001_2920 (
    PriceSearch.Saved.insert state0001_2921 verified0001_2921 (
    PriceSearch.Saved.insert state0001_2922 verified0001_2922 (
    PriceSearch.Saved.insert state0001_2923 verified0001_2923 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))

theorem verified0001_2942 : state0001_2942.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2942 state0001_2942 (by kernel_check_true)

def state0001_2943 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,4)],[0,1,2,4,5,6,7],100073472⟩

theorem verified0001_2943 : state0001_2943.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2943 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2944 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,3)],[0,1,2,4,5,6,7],100073472⟩

theorem verified0001_2944 : state0001_2944.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2944 (by kernel_check_true)

def state0001_2945 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,4)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0001_2945 : state0001_2945.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2945 (by kernel_check_true)

def state0001_2946 : PriceSearch.SearchPosition := ⟨7,12,[(3,10,11)],[0,1,2,4,5,6,7],95649792⟩

theorem verified0001_2946 : state0001_2946.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2946 (by kernel_check_true)

def state0001_2947 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,3)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0001_2947 : state0001_2947.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2947 (by kernel_check_true)

def state0001_2948 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,10)],[0,1,2,4,5,6,7],92700672⟩

theorem verified0001_2948 : state0001_2948.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2948 (by kernel_check_true)

def state0001_2949 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,8)],[0,1,2,4,5,6,7],96632832⟩

theorem verified0001_2949 : state0001_2949.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2949 (by kernel_check_true)

def state0001_2950 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,9)],[0,1,2,4,5,6,7],96632832⟩

theorem verified0001_2950 : state0001_2950.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2950 (by kernel_check_true)

def state0001_2951 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,5)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0001_2951 : state0001_2951.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2951 (by kernel_check_true)

def state0001_2952 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,6)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0001_2952 : state0001_2952.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2952 (by kernel_check_true)

def state0001_2953 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,7)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0001_2953 : state0001_2953.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2953 (by kernel_check_true)

def state0001_2954 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,10)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0001_2954 : state0001_2954.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2954 (by kernel_check_true)

def state0001_2955 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,10)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0001_2955 : state0001_2955.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2955 (by kernel_check_true)

def state0001_2956 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,10)],[0,1,2,4,5,6,7],92700672⟩

theorem verified0001_2956 : state0001_2956.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2956 (by kernel_check_true)

def state0001_2957 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,10)],[0,1,2,4,5,6,7],92700672⟩

theorem verified0001_2957 : state0001_2957.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2957 (by kernel_check_true)

def state0001_2958 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,4)],[0,1,2,4,5,6,7],97124352⟩

theorem verified0001_2958 : state0001_2958.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2958 (by kernel_check_true)

def state0001_2959 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,4)],[0,1,2,4,5,6,7],97124352⟩

theorem verified0001_2959 : state0001_2959.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2959 (by kernel_check_true)

def state0001_2960 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,3)],[0,1,2,4,5,6,7],97124352⟩

theorem verified0001_2960 : state0001_2960.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2960 (by kernel_check_true)

def state0001_2961 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,3)],[0,1,2,4,5,6,7],97124352⟩

theorem verified0001_2961 : state0001_2961.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2961 (by kernel_check_true)

def state0001_2962 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,10)],[0,1,2,4,5,6,7],92700672⟩

theorem verified0001_2962 : state0001_2962.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2962 (by kernel_check_true)

def state0001_2963 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,4)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2963 : state0001_2963.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2963 (by kernel_check_true)

def state0001_2964 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,2)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0001_2964 : state0001_2964.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2964 (by kernel_check_true)

def state0001_2965 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,9)],[0,1,2,4,5,6,7],112852992⟩

theorem verified0001_2965 : state0001_2965.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2965 (by kernel_check_true)

def state0001_2966 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,8)],[0,1,2,4,5,6,7],112852992⟩

theorem verified0001_2966 : state0001_2966.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2966 (by kernel_check_true)

def state0001_2967 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,4)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2967 : state0001_2967.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2967 (by kernel_check_true)

def state0001_2968 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,4)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2968 : state0001_2968.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2968 (by kernel_check_true)

def state0001_2969 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,3)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2969 : state0001_2969.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2969 (by kernel_check_true)

def state0001_2970 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,3)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2970 : state0001_2970.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2970 (by kernel_check_true)

def state0001_2971 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,3)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2971 : state0001_2971.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2971 (by kernel_check_true)

def state0001_2972 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,10)],[0,1,2,4,5,6,7],92700672⟩

theorem verified0001_2972 : state0001_2972.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2972 (by kernel_check_true)

def state0001_2973 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,10)],[0,1,2,4,5,6,7],92700672⟩

theorem verified0001_2973 : state0001_2973.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2973 (by kernel_check_true)

def state0001_2974 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,8)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0001_2974 : state0001_2974.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2974 (by kernel_check_true)

def state0001_2975 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,9)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0001_2975 : state0001_2975.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2975 (by kernel_check_true)

def state0001_2976 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,5)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2976 : state0001_2976.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2976 (by kernel_check_true)

def state0001_2977 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,6)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2977 : state0001_2977.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2977 (by kernel_check_true)

def state0001_2978 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,7)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2978 : state0001_2978.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2978 (by kernel_check_true)

def state0001_2979 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,4)],[0,1,2,4,5,6,7],100073472⟩

theorem verified0001_2979 : state0001_2979.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2979 (by kernel_check_true)

def state0001_2980 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,3)],[0,1,2,4,5,6,7],100073472⟩

theorem verified0001_2980 : state0001_2980.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2980 (by kernel_check_true)

def state0001_2981 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,7)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2981 : state0001_2981.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2981 (by kernel_check_true)

def state0001_2982 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,7)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2982 : state0001_2982.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2982 (by kernel_check_true)

def state0001_2983 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,5)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2983 : state0001_2983.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2983 (by kernel_check_true)

def state0001_2984 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,6)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2984 : state0001_2984.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2984 (by kernel_check_true)

def state0001_2985 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,5)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2985 : state0001_2985.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2985 (by kernel_check_true)

def state0001_2986 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,6)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2986 : state0001_2986.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2986 (by kernel_check_true)

def state0001_2987 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,8)],[0,1,2,4,5,6,7],90243072⟩

theorem verified0001_2987 : state0001_2987.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2987 (by kernel_check_true)

def state0001_2988 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,9)],[0,1,2,4,5,6,7],90243072⟩

theorem verified0001_2988 : state0001_2988.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2988 (by kernel_check_true)

def state0001_2989 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,8)],[0,1,2,4,5,6,7],90243072⟩

theorem verified0001_2989 : state0001_2989.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2989 (by kernel_check_true)

def state0001_2990 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,9)],[0,1,2,4,5,6,7],90243072⟩

theorem verified0001_2990 : state0001_2990.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2990 (by kernel_check_true)

def state0001_2991 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,8)],[0,1,2,4,5,6,7],90243072⟩

theorem verified0001_2991 : state0001_2991.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2991 (by kernel_check_true)

def state0001_2992 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,9)],[0,1,2,4,5,6,7],90243072⟩

theorem verified0001_2992 : state0001_2992.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2992 (by kernel_check_true)

def state0001_2993 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,8)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0001_2993 : state0001_2993.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2993 (by kernel_check_true)

def state0001_2994 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,9)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0001_2994 : state0001_2994.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2994 (by kernel_check_true)

def state0001_2995 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,2)],[0,1,2,4,5,6,7],100073472⟩

theorem verified0001_2995 : state0001_2995.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2995 (by kernel_check_true)

def state0001_2996 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,5)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2996 : state0001_2996.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2996 (by kernel_check_true)

def state0001_2997 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,6)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2997 : state0001_2997.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2997 (by kernel_check_true)

def state0001_2998 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,7)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2998 : state0001_2998.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2998 (by kernel_check_true)

def state0001_2999 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,5)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_2999 : state0001_2999.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2999 (by kernel_check_true)

def state0001_3000 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,6)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_3000 : state0001_3000.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3000 (by kernel_check_true)

def state0001_3001 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,7)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_3001 : state0001_3001.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3001 (by kernel_check_true)

def state0001_3002 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,8)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0001_3002 : state0001_3002.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3002 (by kernel_check_true)

def state0001_3003 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,9)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0001_3003 : state0001_3003.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3003 (by kernel_check_true)

def state0001_3004 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,2)],[0,1,2,4,5,6,7],100073472⟩

theorem verified0001_3004 : state0001_3004.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3004 (by kernel_check_true)

def state0001_3005 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,2)],[0,1,2,4,5,6,7],97124352⟩

theorem verified0001_3005 : state0001_3005.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3005 (by kernel_check_true)

def state0001_3006 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,2)],[0,1,2,4,5,6,7],97124352⟩

theorem verified0001_3006 : state0001_3006.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3006 (by kernel_check_true)

def state0001_3007 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,2)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_3007 : state0001_3007.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3007 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_3008 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,2)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_3008 : state0001_3008.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3008 (by kernel_check_true)

def state0001_3009 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,2)],[0,1,2,4,5,6,7],94175232⟩

theorem verified0001_3009 : state0001_3009.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3009 (by kernel_check_true)

def state0001_3010 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,6)],[0,1,2,4,5,6,7],85327872⟩

theorem verified0001_3010 : state0001_3010.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3010 (by kernel_check_true)

def state0001_3011 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,5)],[0,1,2,4,5,6,7],85327872⟩

theorem verified0001_3011 : state0001_3011.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3011 (by kernel_check_true)

def state0001_3012 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,7)],[0,1,2,4,5,6,7],85327872⟩

theorem verified0001_3012 : state0001_3012.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3012 (by kernel_check_true)

def state0001_3013 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,7)],[0,1,2,4,5,6,7],85327872⟩

theorem verified0001_3013 : state0001_3013.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3013 (by kernel_check_true)

def state0001_3014 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,5)],[0,1,2,4,5,6,7],85327872⟩

theorem verified0001_3014 : state0001_3014.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3014 (by kernel_check_true)

def state0001_3015 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,6)],[0,1,2,4,5,6,7],85327872⟩

theorem verified0001_3015 : state0001_3015.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_3015 (by kernel_check_true)

def state0001_3016 : PriceSearch.SearchPosition := ledger0001.rootPosition

private def saved0001_3016 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2924 verified0001_2924 (
    PriceSearch.Saved.insert state0001_2925 verified0001_2925 (
    PriceSearch.Saved.insert state0001_2926 verified0001_2926 (
    PriceSearch.Saved.insert state0001_2927 verified0001_2927 (
    PriceSearch.Saved.insert state0001_2928 verified0001_2928 (
    PriceSearch.Saved.insert state0001_2929 verified0001_2929 (
    PriceSearch.Saved.insert state0001_2930 verified0001_2930 (
    PriceSearch.Saved.insert state0001_2931 verified0001_2931 (
    PriceSearch.Saved.insert state0001_2932 verified0001_2932 (
    PriceSearch.Saved.insert state0001_2933 verified0001_2933 (
    PriceSearch.Saved.insert state0001_2934 verified0001_2934 (
    PriceSearch.Saved.insert state0001_2935 verified0001_2935 (
    PriceSearch.Saved.insert state0001_2936 verified0001_2936 (
    PriceSearch.Saved.insert state0001_2937 verified0001_2937 (
    PriceSearch.Saved.insert state0001_2938 verified0001_2938 (
    PriceSearch.Saved.insert state0001_2939 verified0001_2939 (
    PriceSearch.Saved.insert state0001_2940 verified0001_2940 (
    PriceSearch.Saved.insert state0001_2941 verified0001_2941 (
    PriceSearch.Saved.insert state0001_2942 verified0001_2942 (
    PriceSearch.Saved.insert state0001_2943 verified0001_2943 (
    PriceSearch.Saved.insert state0001_2944 verified0001_2944 (
    PriceSearch.Saved.insert state0001_2945 verified0001_2945 (
    PriceSearch.Saved.insert state0001_2946 verified0001_2946 (
    PriceSearch.Saved.insert state0001_2947 verified0001_2947 (
    PriceSearch.Saved.insert state0001_2948 verified0001_2948 (
    PriceSearch.Saved.insert state0001_2949 verified0001_2949 (
    PriceSearch.Saved.insert state0001_2950 verified0001_2950 (
    PriceSearch.Saved.insert state0001_2951 verified0001_2951 (
    PriceSearch.Saved.insert state0001_2952 verified0001_2952 (
    PriceSearch.Saved.insert state0001_2953 verified0001_2953 (
    PriceSearch.Saved.insert state0001_2954 verified0001_2954 (
    PriceSearch.Saved.insert state0001_2955 verified0001_2955 (
    PriceSearch.Saved.insert state0001_2956 verified0001_2956 (
    PriceSearch.Saved.insert state0001_2957 verified0001_2957 (
    PriceSearch.Saved.insert state0001_2958 verified0001_2958 (
    PriceSearch.Saved.insert state0001_2959 verified0001_2959 (
    PriceSearch.Saved.insert state0001_2960 verified0001_2960 (
    PriceSearch.Saved.insert state0001_2961 verified0001_2961 (
    PriceSearch.Saved.insert state0001_2962 verified0001_2962 (
    PriceSearch.Saved.insert state0001_2963 verified0001_2963 (
    PriceSearch.Saved.insert state0001_2964 verified0001_2964 (
    PriceSearch.Saved.insert state0001_2965 verified0001_2965 (
    PriceSearch.Saved.insert state0001_2966 verified0001_2966 (
    PriceSearch.Saved.insert state0001_2967 verified0001_2967 (
    PriceSearch.Saved.insert state0001_2968 verified0001_2968 (
    PriceSearch.Saved.insert state0001_2969 verified0001_2969 (
    PriceSearch.Saved.insert state0001_2970 verified0001_2970 (
    PriceSearch.Saved.insert state0001_2971 verified0001_2971 (
    PriceSearch.Saved.insert state0001_2972 verified0001_2972 (
    PriceSearch.Saved.insert state0001_2973 verified0001_2973 (
    PriceSearch.Saved.insert state0001_2974 verified0001_2974 (
    PriceSearch.Saved.insert state0001_2975 verified0001_2975 (
    PriceSearch.Saved.insert state0001_2976 verified0001_2976 (
    PriceSearch.Saved.insert state0001_2977 verified0001_2977 (
    PriceSearch.Saved.insert state0001_2978 verified0001_2978 (
    PriceSearch.Saved.insert state0001_2979 verified0001_2979 (
    PriceSearch.Saved.insert state0001_2980 verified0001_2980 (
    PriceSearch.Saved.insert state0001_2981 verified0001_2981 (
    PriceSearch.Saved.insert state0001_2982 verified0001_2982 (
    PriceSearch.Saved.insert state0001_2983 verified0001_2983 (
    PriceSearch.Saved.insert state0001_2984 verified0001_2984 (
    PriceSearch.Saved.insert state0001_2985 verified0001_2985 (
    PriceSearch.Saved.insert state0001_2986 verified0001_2986 (
    PriceSearch.Saved.insert state0001_2987 verified0001_2987 (
    PriceSearch.Saved.insert state0001_2988 verified0001_2988 (
    PriceSearch.Saved.insert state0001_2989 verified0001_2989 (
    PriceSearch.Saved.insert state0001_2990 verified0001_2990 (
    PriceSearch.Saved.insert state0001_2991 verified0001_2991 (
    PriceSearch.Saved.insert state0001_2992 verified0001_2992 (
    PriceSearch.Saved.insert state0001_2993 verified0001_2993 (
    PriceSearch.Saved.insert state0001_2994 verified0001_2994 (
    PriceSearch.Saved.insert state0001_2995 verified0001_2995 (
    PriceSearch.Saved.insert state0001_2996 verified0001_2996 (
    PriceSearch.Saved.insert state0001_2997 verified0001_2997 (
    PriceSearch.Saved.insert state0001_2998 verified0001_2998 (
    PriceSearch.Saved.insert state0001_2999 verified0001_2999 (
    PriceSearch.Saved.insert state0001_3000 verified0001_3000 (
    PriceSearch.Saved.insert state0001_3001 verified0001_3001 (
    PriceSearch.Saved.insert state0001_3002 verified0001_3002 (
    PriceSearch.Saved.insert state0001_3003 verified0001_3003 (
    PriceSearch.Saved.insert state0001_3004 verified0001_3004 (
    PriceSearch.Saved.insert state0001_3005 verified0001_3005 (
    PriceSearch.Saved.insert state0001_3006 verified0001_3006 (
    PriceSearch.Saved.insert state0001_3007 verified0001_3007 (
    PriceSearch.Saved.insert state0001_3008 verified0001_3008 (
    PriceSearch.Saved.insert state0001_3009 verified0001_3009 (
    PriceSearch.Saved.insert state0001_3010 verified0001_3010 (
    PriceSearch.Saved.insert state0001_3011 verified0001_3011 (
    PriceSearch.Saved.insert state0001_3012 verified0001_3012 (
    PriceSearch.Saved.insert state0001_3013 verified0001_3013 (
    PriceSearch.Saved.insert state0001_3014 verified0001_3014 (
    PriceSearch.Saved.insert state0001_3015 verified0001_3015 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_3016 : state0001_3016.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_3016 state0001_3016 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
