import Levine.RankThreeLowCharts.Insert
import Levine.RankThreeLowCharts.Replay0732
import Levine.RankThreeLowCharts.Replay0735
import Levine.RankThreeLowCharts.Replay0739
import Levine.RankThreeLowCharts.Replay0747
import Levine.RankThreeLowCharts.Replay0766
import Levine.RankThreeLowCharts.Replay0770
import Levine.RankThreeLowCharts.Replay0778
import Levine.RankThreeLowCharts.Replay0781
import Levine.RankThreeLowCharts.Replay0786
import Levine.RankThreeLowCharts.Replay0790
import Levine.RankThreeLowCharts.Replay0791
import Levine.RankThreeLowCharts.Replay0792

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result732 : Row 732 :=
  of_insert 732 (by decide) row732 index732 (by kernel_check_true) tags732 replay732

private theorem result735 : Row 735 :=
  of_insert 735 (by decide) row735 index735 (by kernel_check_true) tags735 replay735

private theorem result739 : Row 739 :=
  of_insert 739 (by decide) row739 index739 (by kernel_check_true) tags739 replay739

private theorem result747 : Row 747 :=
  of_insert 747 (by decide) row747 index747 (by kernel_check_true) tags747 replay747

private theorem result766 : Row 766 :=
  of_insert 766 (by decide) row766 index766 (by kernel_check_true) tags766 replay766

private theorem result770 : Row 770 :=
  of_insert 770 (by decide) row770 index770 (by kernel_check_true) tags770 replay770

private theorem result778 : Row 778 :=
  of_insert 778 (by decide) row778 index778 (by kernel_check_true) tags778 replay778

private theorem result781 : Row 781 :=
  of_insert 781 (by decide) row781 index781 (by kernel_check_true) tags781 replay781

private theorem result786 : Row 786 :=
  of_insert 786 (by decide) row786 index786 (by kernel_check_true) tags786 replay786

private theorem result790 : Row 790 :=
  of_insert 790 (by decide) row790 index790 (by kernel_check_true) tags790 replay790

private theorem result791 : Row 791 :=
  of_insert 791 (by decide) row791 index791 (by kernel_check_true) tags791 replay791

private theorem result792 : Row 792 :=
  of_insert 792 (by decide) row792 index792 (by kernel_check_true) tags792 replay792

def keys39 : List ℕ := [732, 735, 739, 747, 766, 770, 778, 781, 786, 790, 791, 792]

theorem rows39 : Rows keys39 :=
  (cons result732 (cons result735 (cons result739 (cons result747 (cons result766 (cons result770 (cons result778 (cons result781 (cons result786 (cons result790 (cons result791 (cons result792 empty))))))))))))

end Levine.RankThreeLowCharts
