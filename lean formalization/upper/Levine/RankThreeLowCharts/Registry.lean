import Levine.RankThreeLowCharts.Checked00
import Levine.RankThreeLowCharts.Checked01
import Levine.RankThreeLowCharts.Checked02
import Levine.RankThreeLowCharts.Checked03
import Levine.RankThreeLowCharts.Checked04
import Levine.RankThreeLowCharts.Checked05
import Levine.RankThreeLowCharts.Checked06
import Levine.RankThreeLowCharts.Checked07
import Levine.RankThreeLowCharts.Checked08
import Levine.RankThreeLowCharts.Checked09
import Levine.RankThreeLowCharts.Checked10
import Levine.RankThreeLowCharts.Checked11
import Levine.RankThreeLowCharts.Checked12
import Levine.RankThreeLowCharts.Checked13
import Levine.RankThreeLowCharts.Checked14
import Levine.RankThreeLowCharts.Checked15
import Levine.RankThreeLowCharts.Checked16
import Levine.RankThreeLowCharts.Checked17
import Levine.RankThreeLowCharts.Checked18
import Levine.RankThreeLowCharts.Checked19
import Levine.RankThreeLowCharts.Checked20
import Levine.RankThreeLowCharts.Checked21
import Levine.RankThreeLowCharts.Checked22
import Levine.RankThreeLowCharts.Checked23
import Levine.RankThreeLowCharts.Checked24
import Levine.RankThreeLowCharts.Checked25
import Levine.RankThreeLowCharts.Checked26
import Levine.RankThreeLowCharts.Checked27
import Levine.RankThreeLowCharts.Checked28
import Levine.RankThreeLowCharts.Checked29
import Levine.RankThreeLowCharts.Checked30
import Levine.RankThreeLowCharts.Checked31
import Levine.RankThreeLowCharts.Checked32
import Levine.RankThreeLowCharts.Checked33
import Levine.RankThreeLowCharts.Checked34
import Levine.RankThreeLowCharts.Checked35
import Levine.RankThreeLowCharts.Checked36
import Levine.RankThreeLowCharts.Checked37
import Levine.RankThreeLowCharts.Checked38
import Levine.RankThreeLowCharts.Checked39
import Levine.RankThreeLowCharts.Checked40
import Levine.RankThreeLowCharts.Checked41
import Levine.RankThreeLowCharts.Checked42
import Levine.RankThreeLowCharts.Checked43
import Levine.RankThreeLowCharts.Checked44
import Levine.RankThreeLowCharts.Checked45
import Levine.RankThreeLowCharts.Checked46
import Levine.RankThreeLowCharts.Checked47
import Levine.RankThreeLowCharts.Checked48
import Levine.RankThreeLowCharts.Checked49
import Levine.RankThreeLowCharts.Checked50
import Levine.RankThreeLowCharts.Checked51
import Levine.RankThreeLowCharts.Checked52
import Levine.RankThreeLowCharts.Checked53
import Levine.RankThreeLowCharts.Checked54

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def indices : List ℕ :=
  (List.append (List.append (List.append (List.append (List.append keys00 (List.append keys01 keys02)) (List.append keys03 (List.append keys04 keys05))) (List.append (List.append keys06 (List.append keys07 keys08)) (List.append (List.append keys09 keys10) (List.append keys11 keys12)))) (List.append (List.append (List.append keys13 (List.append keys14 keys15)) (List.append (List.append keys16 keys17) (List.append keys18 keys19))) (List.append (List.append keys20 (List.append keys21 keys22)) (List.append (List.append keys23 keys24) (List.append keys25 keys26))))) (List.append (List.append (List.append (List.append keys27 (List.append keys28 keys29)) (List.append (List.append keys30 keys31) (List.append keys32 keys33))) (List.append (List.append keys34 (List.append keys35 keys36)) (List.append (List.append keys37 keys38) (List.append keys39 keys40)))) (List.append (List.append (List.append keys41 (List.append keys42 keys43)) (List.append (List.append keys44 keys45) (List.append keys46 keys47))) (List.append (List.append keys48 (List.append keys49 keys50)) (List.append (List.append keys51 keys52) (List.append keys53 keys54))))))

theorem registry : Rows indices :=
  (append (append (append (append (append rows00 (append rows01 rows02)) (append rows03 (append rows04 rows05))) (append (append rows06 (append rows07 rows08)) (append (append rows09 rows10) (append rows11 rows12)))) (append (append (append rows13 (append rows14 rows15)) (append (append rows16 rows17) (append rows18 rows19))) (append (append rows20 (append rows21 rows22)) (append (append rows23 rows24) (append rows25 rows26))))) (append (append (append (append rows27 (append rows28 rows29)) (append (append rows30 rows31) (append rows32 rows33))) (append (append rows34 (append rows35 rows36)) (append (append rows37 rows38) (append rows39 rows40)))) (append (append (append rows41 (append rows42 rows43)) (append (append rows44 rows45) (append rows46 rows47))) (append (append rows48 (append rows49 rows50)) (append (append rows51 rows52) (append rows53 rows54))))))

end Levine.RankThreeLowCharts
