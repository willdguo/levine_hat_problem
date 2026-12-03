import Levine.LowSignedInputs
import Levine.Quotient.CensusBoolean

namespace Levine.LowSigned.Rows
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 520000000
set_option exponentiation.threshold 4096

private def row556 : Row := ⟨556,[356,7710,10945,21553,24970],⟨4,0x321111020011012,0x443232442334143⟩,#[0,27,308,327,420,435,564,581,938,961,802,822,1389,1398,1072,1080,1080,1072,1398,1389,822,802,961,938,581,564,435,420,327,308,27,0],[],[]⟩
private theorem checked556 : row556.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case556 : Checked := ⟨row556,checked556⟩

private def row557 : Row := ⟨557,[20,8046,10945,21553,24970],⟨4,0x321111121101012,0x443232442334143⟩,#[0,2,326,327,420,424,580,581,938,937,825,822,1389,1388,1082,1080,1080,1082,1388,1389,822,825,937,938,581,580,424,420,327,326,2,0],[],[]⟩
private theorem checked557 : row557.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case557 : Checked := ⟨row557,checked557⟩

private def row559 : Row := ⟨559,[20,7690,11173,21825,24826],⟨4,0x321111223201012,0x443232344444243⟩,#[0,2,306,308,435,436,580,581,957,961,822,825,1388,1389,1072,1073,1073,1072,1389,1388,825,822,961,957,581,580,436,435,308,306,2,0],[],[]⟩
private theorem checked559 : row559.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case559 : Checked := ⟨row559,checked559⟩

private def row562 : Row := ⟨562,[20,356,1672,12867,19635,30984],⟨5,0x433422121102033,0x555543543445144⟩,#[0,2,27,28,87,90,108,109,517,520,532,535,562,564,580,581,846,843,866,863,803,802,825,822,1389,1388,1398,1396,1314,1313,1321,1318,1318,1321,1313,1314,1396,1398,1388,1389,822,825,802,803,863,866,843,846,581,580,564,562,535,532,520,517,109,108,90,87,28,27,2,0],[],[]⟩
private theorem checked562 : row562.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case562 : Checked := ⟨row562,checked562⟩

private def row563 : Row := ⟨563,[356,1672,12867,19635,31004],⟨4,0x322311010031022,0x444432432344433⟩,#[0,27,87,108,517,532,562,580,846,866,803,825,1389,1398,1314,1321,1321,1314,1398,1389,825,803,866,846,580,562,532,517,108,87,27,0],[],[]⟩
private theorem checked563 : row563.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case563 : Checked := ⟨row563,checked563⟩

private def row564 : Row := ⟨564,[356,1692,12867,19635,30984],⟨4,0x322311010011022,0x444432432334133⟩,#[0,27,90,109,517,532,564,581,846,866,802,822,1389,1398,1313,1318,1318,1313,1398,1389,822,802,866,846,581,564,532,517,109,90,27,0],[],[]⟩
private theorem checked564 : row564.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case564 : Checked := ⟨row564,checked564⟩

private def row565 : Row := ⟨565,[20,2028,12867,19635,30984],⟨4,0x322311111101022,0x444432432334133⟩,#[0,2,108,109,517,520,580,581,846,843,825,822,1389,1388,1321,1318,1318,1321,1388,1389,822,825,843,846,581,580,520,517,109,108,2,0],[],[]⟩
private theorem checked565 : row565.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case565 : Checked := ⟨row565,checked565⟩

private def row567 : Row := ⟨567,[20,356,6274,11337,21177,26370],⟨5,0x432234121103023,0x554355543444154⟩,#[0,2,27,28,248,250,269,270,441,442,456,459,562,564,580,581,915,912,932,930,803,802,825,822,1389,1388,1398,1396,1138,1137,1145,1144,1144,1145,1137,1138,1396,1398,1388,1389,822,825,802,803,930,932,912,915,581,580,564,562,459,456,442,441,270,269,250,248,28,27,2,0],[],[]⟩
private theorem checked567 : row567.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case567 : Checked := ⟨row567,checked567⟩

private def row568 : Row := ⟨568,[356,6274,11337,21177,26390],⟨4,0x321123010032012,0x443244432343443⟩,#[0,27,248,269,441,456,562,580,915,932,803,825,1389,1398,1138,1145,1145,1138,1398,1389,825,803,932,915,580,562,456,441,269,248,27,0],[],[]⟩
private theorem checked568 : row568.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case568 : Checked := ⟨row568,checked568⟩

private def row569 : Row := ⟨569,[356,6294,11337,21177,26370],⟨4,0x321123010012012,0x443244432333143⟩,#[0,27,250,270,441,456,564,581,915,932,802,822,1389,1398,1137,1144,1144,1137,1398,1389,822,802,932,915,581,564,456,441,270,250,27,0],[],[]⟩
private theorem checked569 : row569.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case569 : Checked := ⟨row569,checked569⟩

private def row570 : Row := ⟨570,[20,2040,12867,19623,30984],⟨4,0x322311111101022,0x444432432314333⟩,#[0,2,109,108,517,520,581,580,843,846,825,822,1388,1389,1321,1318,1318,1321,1389,1388,822,825,846,843,580,581,520,517,108,109,2,0],[],[]⟩
private theorem checked570 : row570.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case570 : Checked := ⟨row570,checked570⟩

private def row572 : Row := ⟨572,[20,1672,13095,19907,30840],⟨4,0x322311213201022,0x444432334444233⟩,#[0,2,87,90,532,535,580,581,863,866,822,825,1388,1389,1313,1314,1314,1313,1389,1388,825,822,866,863,581,580,535,532,90,87,2,0],[],[]⟩
private theorem checked572 : row572.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case572 : Checked := ⟨row572,checked572⟩

private def row575 : Row := ⟨575,[20,356,13515,19003,32640],⟨4,0x322323121102022,0x444444442333133⟩,#[0,2,27,28,562,564,580,581,803,802,825,822,1389,1388,1398,1396,1396,1398,1388,1389,822,825,802,803,581,580,564,562,28,27,2,0],[(832,5),(848,20),(864,4),(880,3),(960,3),(976,4),(992,1),(1008,20)],[]⟩
private theorem checked575 : row575.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case575 : Checked := ⟨row575,checked575⟩

private def row579 : Row := ⟨579,[20,6642,11817,21825,25230],⟨4,0x321122111102012,0x443234343214443⟩,#[0,2,270,269,473,474,603,602,957,961,846,843,1353,1354,1097,1096,1096,1097,1354,1353,843,846,961,957,602,603,474,473,269,270,2,0],[],[]⟩
private theorem checked579 : row579.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case579 : Checked := ⟨row579,checked579⟩

private def row584 : Row := ⟨584,[20,6630,11817,21825,25242],⟨4,0x321122111102012,0x443234343244143⟩,#[0,2,269,270,473,474,602,603,957,961,843,846,1353,1354,1096,1097,1097,1096,1354,1353,846,843,961,957,603,602,474,473,270,269,2,0],[],[]⟩
private theorem checked584 : row584.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case584 : Checked := ⟨row584,checked584⟩

private def row586 : Row := ⟨586,[20,20,6882,11817,21825,24970],⟨5,0x432232422203023,0x554343554315154⟩,#[0,2,2,0,279,280,280,279,473,474,474,473,562,564,564,562,957,961,961,957,885,886,886,885,1353,1354,1354,1353,1080,1082,1082,1080,1080,1082,1082,1080,1353,1354,1354,1353,885,886,886,885,957,961,961,957,562,564,564,562,473,474,474,473,279,280,280,279,0,2,2,0],[],[]⟩
private theorem checked586 : row586.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case586 : Checked := ⟨row586,checked586⟩

private def row587 : Row := ⟨587,[20,6882,11837,21825,24970],⟨4,0x321121311102012,0x443232443224243⟩,#[0,2,279,280,474,473,564,562,957,961,885,886,1354,1353,1082,1080,1080,1082,1353,1354,886,885,961,957,562,564,473,474,280,279,2,0],[],[]⟩
private theorem checked587 : row587.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case587 : Checked := ⟨row587,checked587⟩

private def row588 : Row := ⟨588,[20,6882,11817,21825,24990],⟨4,0x321121311102012,0x443232443244443⟩,#[0,2,279,280,473,474,562,564,957,961,885,886,1353,1354,1080,1082,1082,1080,1354,1353,886,885,961,957,564,562,474,473,280,279,2,0],[],[]⟩
private theorem checked588 : row588.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case588 : Checked := ⟨row588,checked588⟩

private def row591 : Row := ⟨591,[20,784,1256,12323,18511,32640],⟨5,0x433421122202033,0x555555554314444⟩,#[0,2,45,44,68,69,109,108,496,497,535,532,562,564,603,602,781,782,825,822,843,846,886,885,1313,1314,1354,1353,1357,1358,1398,1396,1396,1398,1358,1357,1353,1354,1314,1313,885,886,846,843,822,825,782,781,602,603,564,562,532,535,497,496,108,109,69,68,44,45,2,0],[],[]⟩
private theorem checked591 : row591.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case591 : Checked := ⟨row591,checked591⟩

private def row592 : Row := ⟨592,[20,1256,13107,18511,32640],⟨4,0x322312211101022,0x444444443223333⟩,#[0,2,68,69,535,532,603,602,781,782,843,846,1354,1353,1398,1396,1396,1398,1353,1354,846,843,782,781,602,603,532,535,69,68,2,0],[(48,0),(176,19),(768,19),(896,0)],[]⟩
private theorem checked592 : row592.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case592 : Checked := ⟨row592,checked592⟩

private def row593 : Row := ⟨593,[772,784,1256,12323,18511,31888],⟨5,0x433420022212033,0x555551154354444⟩,#[0,44,45,2,68,108,109,69,496,532,535,497,562,602,603,564,781,822,825,782,843,885,886,846,1313,1353,1354,1314,1357,1396,1398,1358,1358,1398,1396,1357,1314,1354,1353,1313,846,886,885,843,782,825,822,781,564,603,602,562,497,535,532,496,69,109,108,68,2,45,44,0],[],[]⟩
private theorem checked593 : row593.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case593 : Checked := ⟨row593,checked593⟩

private def row594 : Row := ⟨594,[772,1256,13107,18511,31888],⟨4,0x322310011121022,0x444442243243333⟩,#[0,44,68,108,535,497,603,564,781,822,843,885,1354,1314,1398,1358,1358,1398,1314,1354,885,843,822,781,564,603,497,535,108,68,44,0],[],[]⟩
private theorem checked594 : row594.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case594 : Checked := ⟨row594,checked594⟩

private def row595 : Row := ⟨595,[784,1256,12343,18511,32640],⟨4,0x322310011101222,0x444444443223333⟩,#[0,45,68,109,497,532,564,602,781,825,843,886,1314,1353,1358,1396,1396,1358,1353,1314,886,843,825,781,602,564,532,497,109,68,45,0],[(0,4),(128,5)],[]⟩
private theorem checked595 : row595.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case595 : Checked := ⟨row595,checked595⟩

private def row596 : Row := ⟨596,[784,1256,13095,18511,31888],⟨4,0x322310011101222,0x444442243243333⟩,#[0,45,68,109,532,497,602,564,781,825,843,886,1353,1314,1396,1358,1358,1396,1314,1353,886,843,825,781,564,602,497,532,109,68,45,0],[],[]⟩
private theorem checked596 : row596.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case596 : Checked := ⟨row596,checked596⟩

private def row597 : Row := ⟨597,[784,784,1256,12323,18511,31876],⟨5,0x433420022202433,0x555551154314544⟩,#[0,45,45,0,68,109,109,68,496,535,535,496,562,603,603,562,781,825,825,781,843,886,886,843,1313,1354,1354,1313,1357,1398,1398,1357,1357,1398,1398,1357,1313,1354,1354,1313,843,886,886,843,781,825,825,781,562,603,603,562,496,535,535,496,68,109,109,68,0,45,45,0],[],[]⟩
private theorem checked597 : row597.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case597 : Checked := ⟨row597,checked597⟩

private def row598 : Row := ⟨598,[784,1256,13107,18511,31876],⟨4,0x322310011101322,0x444442243223433⟩,#[0,45,68,109,535,496,603,562,781,825,843,886,1354,1313,1398,1357,1357,1398,1313,1354,886,843,825,781,562,603,496,535,109,68,45,0],[],[]⟩
private theorem checked598 : row598.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case598 : Checked := ⟨row598,checked598⟩

private def row599 : Row := ⟨599,[784,1256,12323,18511,32660],⟨4,0x322310011101322,0x444444443243433⟩,#[0,45,68,109,496,535,562,603,781,825,843,886,1313,1354,1357,1398,1398,1357,1354,1313,886,843,825,781,603,562,535,496,109,68,45,0],[],[]⟩
private theorem checked599 : row599.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case599 : Checked := ⟨row599,checked599⟩

private def row601 : Row := ⟨601,[20,772,1256,12323,18523,32640],⟨5,0x433421122202033,0x555555554344144⟩,#[0,2,44,45,68,69,108,109,496,497,532,535,562,564,602,603,782,781,825,822,846,843,886,885,1314,1313,1354,1353,1358,1357,1398,1396,1396,1398,1357,1358,1353,1354,1313,1314,885,886,843,846,822,825,781,782,603,602,564,562,535,532,497,496,109,108,69,68,45,44,2,0],[(0,5),(16,5),(128,5),(144,5)],[]⟩
private theorem checked601 : row601.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case601 : Checked := ⟨row601,checked601⟩

private def row602 : Row := ⟨602,[20,1256,13095,18523,32640],⟨4,0x322312211101022,0x444444443233233⟩,#[0,2,68,69,532,535,602,603,782,781,846,843,1354,1353,1398,1396,1396,1398,1353,1354,843,846,781,782,603,602,535,532,69,68,2,0],[(16,26),(144,19)],[]⟩
private theorem checked602 : row602.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case602 : Checked := ⟨row602,checked602⟩

private def row603 : Row := ⟨603,[772,772,1256,12323,18523,31888],⟨5,0x433420022242033,0x555551154354144⟩,#[0,44,44,0,68,108,108,68,496,532,532,496,562,602,602,562,782,825,825,782,846,886,886,846,1314,1354,1354,1314,1358,1398,1398,1358,1358,1398,1398,1358,1314,1354,1354,1314,846,886,886,846,782,825,825,782,562,602,602,562,496,532,532,496,68,108,108,68,0,44,44,0],[],[]⟩
private theorem checked603 : row603.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case603 : Checked := ⟨row603,checked603⟩

private def row604 : Row := ⟨604,[772,1256,12343,18523,32640],⟨4,0x322310011121022,0x444444443233233⟩,#[0,44,68,108,497,535,564,603,782,825,846,886,1313,1353,1357,1396,1396,1357,1353,1313,886,846,825,782,603,564,535,497,108,68,44,0],[(16,12),(144,27)],[]⟩
private theorem checked604 : row604.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case604 : Checked := ⟨row604,checked604⟩

private def row605 : Row := ⟨605,[772,1256,13095,18523,31888],⟨4,0x322310011131022,0x444442243243233⟩,#[0,44,68,108,532,496,602,562,782,825,846,886,1354,1314,1398,1358,1358,1398,1314,1354,886,846,825,782,562,602,496,532,108,68,44,0],[],[]⟩
private theorem checked605 : row605.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case605 : Checked := ⟨row605,checked605⟩

private def row606 : Row := ⟨606,[772,1256,12323,18523,32660],⟨4,0x322310011131022,0x444444443243433⟩,#[0,44,68,108,496,532,562,602,782,825,846,886,1314,1354,1358,1398,1398,1358,1354,1314,886,846,825,782,602,562,532,496,108,68,44,0],[],[]⟩
private theorem checked606 : row606.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case606 : Checked := ⟨row606,checked606⟩

private def row608 : Row := ⟨608,[20,20,1256,12323,19275,32640],⟨5,0x433424422202033,0x555555554314144⟩,#[0,2,2,0,68,69,69,68,496,497,497,496,562,564,564,562,822,825,825,822,885,886,886,885,1353,1354,1354,1353,1396,1398,1398,1396,1396,1398,1398,1396,1353,1354,1354,1353,885,886,886,885,822,825,825,822,562,564,564,562,496,497,497,496,68,69,69,68,0,2,2,0],[],[]⟩
private theorem checked608 : row608.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case608 : Checked := ⟨row608,checked608⟩

private def row609 : Row := ⟨609,[20,1256,12343,19275,32640],⟨4,0x322313311101022,0x444444443223233⟩,#[0,2,68,69,497,496,564,562,822,825,885,886,1354,1353,1398,1396,1396,1398,1353,1354,886,885,825,822,562,564,496,497,69,68,2,0],[(0,8),(48,4),(128,4),(176,8)],[]⟩
private theorem checked609 : row609.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case609 : Checked := ⟨row609,checked609⟩

private def row610 : Row := ⟨610,[20,1256,12323,19275,32660],⟨4,0x322313311101022,0x444444443243433⟩,#[0,2,68,69,496,497,562,564,822,825,885,886,1353,1354,1396,1398,1398,1396,1354,1353,886,885,825,822,564,562,497,496,69,68,2,0],[(32,4),(48,4),(160,28),(176,28)],[]⟩
private theorem checked610 : row610.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case610 : Checked := ⟨row610,checked610⟩

private def row633 : Row := ⟨633,[20,6642,11789,21825,25258],⟨4,0x321122111102012,0x443234343414243⟩,#[0,2,270,269,470,471,607,604,957,961,846,843,1350,1351,1101,1098,1098,1101,1351,1350,843,846,961,957,604,607,471,470,269,270,2,0],[],[]⟩
private theorem checked633 : row633.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case633 : Checked := ⟨row633,checked633⟩

private def row635 : Row := ⟨635,[20,6630,11801,21825,25258],⟨4,0x321122111102012,0x443234343424143⟩,#[0,2,269,270,471,470,607,604,957,961,843,846,1351,1350,1101,1098,1098,1101,1350,1351,846,843,961,957,604,607,470,471,270,269,2,0],[],[]⟩
private theorem checked635 : row635.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case635 : Checked := ⟨row635,checked635⟩

private def row636 : Row := ⟨636,[20,20,7466,10945,21825,25258],⟨5,0x432223233202023,0x554345454515154⟩,#[0,2,2,0,298,301,301,298,420,424,424,420,604,607,607,604,957,961,961,957,783,786,786,783,1396,1398,1398,1396,1098,1101,1101,1098,1098,1101,1101,1098,1396,1398,1398,1396,783,786,786,783,957,961,961,957,604,607,607,604,420,424,424,420,298,301,301,298,0,2,2,0],[],[]⟩
private theorem checked636 : row636.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case636 : Checked := ⟨row636,checked636⟩

private def row637 : Row := ⟨637,[20,7466,10945,21825,25278],⟨4,0x321112122101012,0x443234343444443⟩,#[0,2,298,301,420,424,604,607,957,961,783,786,1396,1398,1098,1101,1101,1098,1398,1396,786,783,961,957,607,604,424,420,301,298,2,0],[],[]⟩
private theorem checked637 : row637.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case637 : Checked := ⟨row637,checked637⟩

private def row638 : Row := ⟨638,[20,7466,10945,21845,25258],⟨4,0x321112122101012,0x443234343434343⟩,#[0,2,298,301,420,424,604,607,961,957,786,783,1398,1396,1101,1098,1098,1101,1396,1398,783,786,957,961,607,604,424,420,301,298,2,0],[],[]⟩
private theorem checked638 : row638.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case638 : Checked := ⟨row638,checked638⟩

private def row647 : Row := ⟨647,[20,800,1228,12307,18539,32640],⟨5,0x433421122102033,0x555555554434244⟩,#[0,2,46,49,65,66,108,109,494,493,535,532,564,562,607,604,783,786,822,825,843,846,882,883,1314,1313,1351,1350,1362,1359,1398,1396,1396,1398,1359,1362,1350,1351,1313,1314,883,882,846,843,825,822,786,783,604,607,562,564,532,535,493,494,109,108,66,65,49,46,2,0],[(0,19),(32,0),(128,0),(160,29)],[]⟩
private theorem checked647 : row647.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case647 : Checked := ⟨row647,checked647⟩

private def row649 : Row := ⟨649,[820,1228,12307,18539,32640],⟨4,0x322310011001022,0x444444443323133⟩,#[0,49,65,109,494,532,564,604,783,825,843,883,1314,1350,1362,1396,1396,1362,1350,1314,883,843,825,783,604,564,532,494,109,65,49,0],[(0,8),(128,0)],[]⟩
private theorem checked649 : row649.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case649 : Checked := ⟨row649,checked649⟩

private def row689 : Row := ⟨689,[20,6642,11785,21825,25262],⟨4,0x321122111102012,0x443234343414443⟩,#[0,2,270,269,469,472,606,605,957,961,846,843,1349,1352,1100,1099,1099,1100,1352,1349,843,846,961,957,605,606,472,469,269,270,2,0],[],[]⟩
private theorem checked689 : row689.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case689 : Checked := ⟨row689,checked689⟩

private def row692 : Row := ⟨692,[20,7470,10945,21825,25274],⟨4,0x321112122101012,0x443234343444143⟩,#[0,2,299,300,420,424,605,606,957,961,784,785,1396,1398,1099,1100,1100,1099,1398,1396,785,784,961,957,606,605,424,420,300,299,2,0],[],[]⟩
private theorem checked692 : row692.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case692 : Checked := ⟨row692,checked692⟩

private def row695 : Row := ⟨695,[20,6630,11785,21825,25274],⟨4,0x321122111102012,0x443234343444143⟩,#[0,2,269,270,469,472,605,606,957,961,843,846,1349,1352,1099,1100,1100,1099,1352,1349,846,843,961,957,606,605,472,469,270,269,2,0],[],[]⟩
private theorem checked695 : row695.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case695 : Checked := ⟨row695,checked695⟩

private def row700 : Row := ⟨700,[20,816,1224,12291,18543,32640],⟨5,0x433421122102033,0x555555554414444⟩,#[0,2,48,47,64,67,109,108,492,495,535,532,562,564,606,605,784,785,825,822,843,846,884,881,1313,1314,1352,1349,1360,1361,1398,1396,1396,1398,1361,1360,1349,1352,1314,1313,881,884,846,843,822,825,785,784,605,606,564,562,532,535,495,492,108,109,67,64,47,48,2,0],[(32,19),(160,26)],[]⟩
private theorem checked700 : row700.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case700 : Checked := ⟨row700,checked700⟩

private def row702 : Row := ⟨702,[816,1224,12311,18543,32640],⟨4,0x322310011001222,0x444444443323333⟩,#[0,48,64,109,495,532,564,605,784,825,843,884,1314,1349,1361,1396,1396,1361,1349,1314,884,843,825,784,605,564,532,495,109,64,48,0],[(0,0),(128,5)],[]⟩
private theorem checked702 : row702.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case702 : Checked := ⟨row702,checked702⟩

private def row703 : Row := ⟨703,[816,1224,12291,18543,32660],⟨4,0x322310011001322,0x444444443343433⟩,#[0,48,64,109,492,535,562,606,784,825,843,884,1313,1352,1360,1398,1398,1360,1352,1313,884,843,825,784,606,562,535,492,109,64,48,0],[(0,12),(128,0)],[]⟩
private theorem checked703 : row703.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case703 : Checked := ⟨row703,checked703⟩

private def row705 : Row := ⟨705,[20,804,1224,12291,18555,32640],⟨5,0x433421122102033,0x555555554444144⟩,#[0,2,47,48,64,67,108,109,492,495,532,535,562,564,605,606,785,784,825,822,846,843,884,881,1314,1313,1352,1349,1361,1360,1398,1396,1396,1398,1360,1361,1349,1352,1313,1314,881,884,843,846,822,825,784,785,606,605,564,562,535,532,495,492,109,108,67,64,48,47,2,0],[(0,7),(128,19)],[]⟩
private theorem checked705 : row705.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case705 : Checked := ⟨row705,checked705⟩

private def row707 : Row := ⟨707,[804,1224,12311,18555,32640],⟨4,0x322310011021022,0x444444443333233⟩,#[0,47,64,108,495,535,564,606,785,825,846,884,1313,1349,1360,1396,1396,1360,1349,1313,884,846,825,785,606,564,535,495,108,64,47,0],[(0,0),(128,8)],[]⟩
private theorem checked707 : row707.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case707 : Checked := ⟨row707,checked707⟩

private def row708 : Row := ⟨708,[804,1224,12291,18555,32660],⟨4,0x322310011031022,0x444444443343433⟩,#[0,47,64,108,492,532,562,605,785,825,846,884,1314,1352,1361,1398,1398,1361,1352,1314,884,846,825,785,605,562,532,492,108,64,47,0],[(32,0),(160,30)],[]⟩
private theorem checked708 : row708.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case708 : Checked := ⟨row708,checked708⟩

private def row710 : Row := ⟨710,[20,816,1224,12291,19623,31560],⟨5,0x433421122102033,0x555545545415444⟩,#[0,2,48,47,64,67,109,108,492,495,535,532,562,564,606,605,843,846,884,881,784,785,825,822,1360,1361,1398,1396,1313,1314,1352,1349,1349,1352,1314,1313,1396,1398,1361,1360,822,825,785,784,881,884,846,843,605,606,564,562,532,535,495,492,108,109,67,64,47,48,2,0],[(22,19),(150,8)],[]⟩
private theorem checked710 : row710.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case710 : Checked := ⟨row710,checked710⟩

private def row712 : Row := ⟨712,[816,1224,12311,19623,31560],⟨4,0x322310011001222,0x444434434324333⟩,#[0,48,64,109,495,532,564,605,843,884,784,825,1361,1396,1314,1349,1349,1314,1396,1361,825,784,884,843,605,564,532,495,109,64,48,0],[(54,19),(182,0)],[]⟩
private theorem checked712 : row712.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case712 : Checked := ⟨row712,checked712⟩

private def row713 : Row := ⟨713,[816,1224,12291,19623,31580],⟨4,0x322310011001322,0x444434434344433⟩,#[0,48,64,109,492,535,562,606,843,884,784,825,1360,1398,1313,1352,1352,1313,1398,1360,825,784,884,843,606,562,535,492,109,64,48,0],[(54,12),(182,0)],[]⟩
private theorem checked713 : row713.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case713 : Checked := ⟨row713,checked713⟩

private def row715 : Row := ⟨715,[20,804,1224,12291,19635,31560],⟨5,0x433421122102033,0x555545545445144⟩,#[0,2,47,48,64,67,108,109,492,495,532,535,562,564,605,606,846,843,884,881,785,784,825,822,1361,1360,1398,1396,1314,1313,1352,1349,1349,1352,1313,1314,1396,1398,1360,1361,822,825,784,785,881,884,843,846,606,605,564,562,535,532,495,492,109,108,67,64,48,47,2,0],[(54,17),(182,19)],[]⟩
private theorem checked715 : row715.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case715 : Checked := ⟨row715,checked715⟩

private def row717 : Row := ⟨717,[804,1224,12311,19635,31560],⟨4,0x322310011021022,0x444434434334233⟩,#[0,47,64,108,495,535,564,606,846,884,785,825,1360,1396,1313,1349,1349,1313,1396,1360,825,785,884,846,606,564,535,495,108,64,47,0],[(54,19),(182,8)],[]⟩
private theorem checked717 : row717.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case717 : Checked := ⟨row717,checked717⟩

private def row718 : Row := ⟨718,[804,1224,12291,19635,31580],⟨4,0x322310011031022,0x444434434344433⟩,#[0,47,64,108,492,532,562,605,846,884,785,825,1361,1398,1314,1352,1352,1314,1398,1361,825,785,884,846,605,562,532,492,108,64,47,0],[(22,4),(150,30)],[]⟩
private theorem checked718 : row718.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case718 : Checked := ⟨row718,checked718⟩

private def row741 : Row := ⟨741,[20,6642,11885,22017,24970],⟨4,0x321122111102012,0x443233442214243⟩,#[0,2,270,269,477,478,599,596,970,973,891,890,1313,1314,1082,1080,1080,1082,1314,1313,890,891,973,970,596,599,478,477,269,270,2,0],[],[]⟩
private theorem checked741 : row741.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case741 : Checked := ⟨row741,checked741⟩

private def row743 : Row := ⟨743,[20,6630,11897,22017,24970],⟨4,0x321122111102012,0x443233442224143⟩,#[0,2,269,270,478,477,599,596,970,973,890,891,1314,1313,1082,1080,1080,1082,1313,1314,891,890,973,970,596,599,477,478,270,269,2,0],[],[]⟩
private theorem checked743 : row743.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case743 : Checked := ⟨row743,checked743⟩

private def row744 : Row := ⟨744,[20,6642,11565,22017,25290],⟨4,0x321123111102012,0x443234244214243⟩,#[0,2,270,269,456,459,564,562,970,973,891,890,1346,1347,1105,1102,1102,1105,1347,1346,890,891,973,970,562,564,459,456,269,270,2,0],[],[]⟩
private theorem checked744 : row744.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case744 : Checked := ⟨row744,checked744⟩

private def row746 : Row := ⟨746,[20,6630,11577,22017,25290],⟨4,0x321123111102012,0x443234244224143⟩,#[0,2,269,270,459,456,564,562,970,973,890,891,1347,1346,1105,1102,1102,1105,1346,1347,891,890,973,970,562,564,456,459,270,269,2,0],[],[]⟩
private theorem checked746 : row746.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case746 : Checked := ⟨row746,checked746⟩

private def row752 : Row := ⟨752,[20,6834,11885,21825,24970],⟨4,0x321121312102012,0x443232443214243⟩,#[0,2,276,275,477,478,564,562,957,961,891,890,1346,1347,1082,1080,1080,1082,1347,1346,890,891,961,957,562,564,478,477,275,276,2,0],[],[]⟩
private theorem checked752 : row752.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case752 : Checked := ⟨row752,checked752⟩

private def row754 : Row := ⟨754,[20,6822,11897,21825,24970],⟨4,0x321121312102012,0x443232443224143⟩,#[0,2,275,276,478,477,564,562,957,961,890,891,1347,1346,1082,1080,1080,1082,1346,1347,891,890,961,957,562,564,477,478,276,275,2,0],[],[]⟩
private theorem checked754 : row754.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case754 : Checked := ⟨row754,checked754⟩

private def row756 : Row := ⟨756,[20,6834,11565,21825,25290],⟨4,0x321121213102012,0x443234344214243⟩,#[0,2,276,275,456,459,599,596,957,961,891,890,1313,1314,1105,1102,1102,1105,1314,1313,890,891,961,957,596,599,459,456,275,276,2,0],[],[]⟩
private theorem checked756 : row756.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case756 : Checked := ⟨row756,checked756⟩

private def row758 : Row := ⟨758,[20,6822,11577,21825,25290],⟨4,0x321121213102012,0x443234344224143⟩,#[0,2,275,276,459,456,599,596,957,961,890,891,1314,1313,1105,1102,1102,1105,1313,1314,891,890,961,957,596,599,456,459,276,275,2,0],[],[]⟩
private theorem checked758 : row758.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case758 : Checked := ⟨row758,checked758⟩

private def row763 : Row := ⟨763,[20,832,1208,12391,18443,32640],⟨5,0x433421121202033,0x555555553324344⟩,#[0,2,50,53,62,61,109,108,501,502,532,535,564,562,599,596,775,778,822,825,846,843,891,890,1313,1314,1346,1347,1366,1363,1398,1396,1396,1398,1363,1366,1347,1346,1314,1313,890,891,843,846,825,822,778,775,596,599,562,564,535,532,502,501,108,109,61,62,53,50,2,0],[],[]⟩
private theorem checked763 : row763.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case763 : Checked := ⟨row763,checked763⟩

private def row764 : Row := ⟨764,[20,2040,12391,18443,32640],⟨4,0x322311111101022,0x444444442213233⟩,#[0,2,109,108,501,502,599,596,775,778,891,890,1313,1314,1398,1396,1396,1398,1314,1313,890,891,778,775,596,599,502,501,108,109,2,0],[],[]⟩
private theorem checked764 : row764.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case764 : Checked := ⟨row764,checked764⟩

private def row765 : Row := ⟨765,[852,1208,12391,18443,32640],⟨4,0x322310010101022,0x444444442213233⟩,#[0,53,62,108,501,535,564,596,775,825,846,890,1313,1347,1366,1396,1396,1366,1347,1313,890,846,825,775,596,564,535,501,108,62,53,0],[],[]⟩
private theorem checked765 : row765.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case765 : Checked := ⟨row765,checked765⟩

private def row766 : Row := ⟨766,[832,1208,12391,18443,32660],⟨4,0x322310010111222,0x444444442243433⟩,#[0,50,62,109,501,532,564,599,775,822,846,891,1313,1346,1366,1398,1398,1366,1346,1313,891,846,822,775,599,564,532,501,109,62,50,0],[],[]⟩
private theorem checked766 : row766.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case766 : Checked := ⟨row766,checked766⟩

private def row768 : Row := ⟨768,[832,1208,12391,18463,32640],⟨4,0x322310010111222,0x444444442233333⟩,#[0,50,62,109,501,532,564,599,778,825,843,890,1314,1347,1363,1396,1396,1363,1347,1314,890,843,825,778,599,564,532,501,109,62,50,0],[],[]⟩
private theorem checked768 : row768.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case768 : Checked := ⟨row768,checked768⟩

private def row769 : Row := ⟨769,[20,1208,12391,19275,32640],⟨4,0x322313312101022,0x444444443213233⟩,#[0,2,62,61,501,502,564,562,822,825,891,890,1346,1347,1398,1396,1396,1398,1347,1346,890,891,825,822,562,564,502,501,61,62,2,0],[(16,21),(32,4),(144,0),(160,21)],[]⟩
private theorem checked769 : row769.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case769 : Checked := ⟨row769,checked769⟩

private def row772 : Row := ⟨772,[20,832,1196,12403,18443,32640],⟨5,0x433421121202033,0x555555553334244⟩,#[0,2,50,53,61,62,108,109,502,501,535,532,564,562,599,596,775,778,822,825,843,846,890,891,1314,1313,1347,1346,1366,1363,1398,1396,1396,1398,1363,1366,1346,1347,1313,1314,891,890,846,843,825,822,778,775,596,599,562,564,532,535,501,502,109,108,62,61,53,50,2,0],[],[]⟩
private theorem checked772 : row772.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case772 : Checked := ⟨row772,checked772⟩

private def row773 : Row := ⟨773,[20,2028,12403,18443,32640],⟨4,0x322311111101022,0x444444442223133⟩,#[0,2,108,109,502,501,599,596,775,778,890,891,1314,1313,1398,1396,1396,1398,1313,1314,891,890,778,775,596,599,501,502,109,108,2,0],[(768,21),(896,0)],[]⟩
private theorem checked773 : row773.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case773 : Checked := ⟨row773,checked773⟩

private def row774 : Row := ⟨774,[852,1196,12403,18443,32640],⟨4,0x322310010101022,0x444444442223133⟩,#[0,53,61,109,502,532,564,596,775,825,843,891,1314,1346,1366,1396,1396,1366,1346,1314,891,843,825,775,596,564,532,502,109,61,53,0],[],[]⟩
private theorem checked774 : row774.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case774 : Checked := ⟨row774,checked774⟩

private def row775 : Row := ⟨775,[832,1196,12403,18443,32660],⟨4,0x322310010121122,0x444444442243433⟩,#[0,50,61,108,502,535,564,599,775,822,843,890,1314,1347,1366,1398,1398,1366,1347,1314,890,843,822,775,599,564,535,502,108,61,50,0],[],[]⟩
private theorem checked775 : row775.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case775 : Checked := ⟨row775,checked775⟩

private def row777 : Row := ⟨777,[832,1196,12403,18463,32640],⟨4,0x322310010121122,0x444444442233333⟩,#[0,50,61,108,502,535,564,599,778,825,846,891,1313,1346,1363,1396,1396,1363,1346,1313,891,846,825,778,599,564,535,502,108,61,50,0],[],[]⟩
private theorem checked777 : row777.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case777 : Checked := ⟨row777,checked777⟩

private def row779 : Row := ⟨779,[20,1196,12403,19275,32640],⟨4,0x322313312101022,0x444444443223133⟩,#[0,2,61,62,502,501,564,562,822,825,890,891,1347,1346,1398,1396,1396,1398,1346,1347,891,890,825,822,562,564,501,502,62,61,2,0],[(0,21),(48,0),(128,4),(176,21)],[]⟩
private theorem checked779 : row779.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case779 : Checked := ⟨row779,checked779⟩

private def row782 : Row := ⟨782,[20,832,1208,13095,18443,31936],⟨5,0x433421121202033,0x555553355324344⟩,#[0,2,50,53,62,61,109,108,532,535,501,502,599,596,564,562,775,778,822,825,846,843,891,890,1346,1347,1313,1314,1398,1396,1366,1363,1363,1366,1396,1398,1314,1313,1347,1346,890,891,843,846,825,822,778,775,562,564,596,599,502,501,535,532,108,109,61,62,53,50,2,0],[],[]⟩
private theorem checked782 : row782.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case782 : Checked := ⟨row782,checked782⟩

private def row783 : Row := ⟨783,[20,2040,13095,18443,31936],⟨4,0x322311111101022,0x444442244213233⟩,#[0,2,109,108,532,535,564,562,775,778,891,890,1346,1347,1366,1363,1363,1366,1347,1346,890,891,778,775,562,564,535,532,108,109,2,0],[(22,29),(150,0)],[]⟩
private theorem checked783 : row783.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case783 : Checked := ⟨row783,checked783⟩

private def row784 : Row := ⟨784,[852,1208,13095,18443,31936],⟨4,0x322310010101022,0x444442244213233⟩,#[0,53,62,108,532,502,599,562,775,825,846,890,1346,1314,1398,1363,1363,1398,1314,1346,890,846,825,775,562,599,502,532,108,62,53,0],[],[]⟩
private theorem checked784 : row784.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case784 : Checked := ⟨row784,checked784⟩

private def row785 : Row := ⟨785,[832,1208,13095,18443,31956],⟨4,0x322310010111222,0x444442244243433⟩,#[0,50,62,109,532,501,599,564,775,822,846,891,1346,1313,1398,1366,1366,1398,1313,1346,891,846,822,775,564,599,501,532,109,62,50,0],[],[]⟩
private theorem checked785 : row785.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case785 : Checked := ⟨row785,checked785⟩

private def row787 : Row := ⟨787,[832,1208,13095,18463,31936],⟨4,0x322310010111222,0x444442244233333⟩,#[0,50,62,109,532,501,599,564,778,825,843,890,1347,1314,1396,1363,1363,1396,1314,1347,890,843,825,778,564,599,501,532,109,62,50,0],[],[]⟩
private theorem checked787 : row787.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case787 : Checked := ⟨row787,checked787⟩

private def row789 : Row := ⟨789,[20,1208,13095,19275,31936],⟨4,0x322312213101022,0x444443344213233⟩,#[0,2,62,61,532,535,599,596,822,825,891,890,1313,1314,1366,1363,1363,1366,1314,1313,890,891,825,822,596,599,535,532,61,62,2,0],[(854,3),(982,0)],[]⟩
private theorem checked789 : row789.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case789 : Checked := ⟨row789,checked789⟩

private def row792 : Row := ⟨792,[20,832,1196,13107,18443,31936],⟨5,0x433421121202033,0x555553355334244⟩,#[0,2,50,53,61,62,108,109,535,532,502,501,599,596,564,562,775,778,822,825,843,846,890,891,1347,1346,1314,1313,1398,1396,1366,1363,1363,1366,1396,1398,1313,1314,1346,1347,891,890,846,843,825,822,778,775,562,564,596,599,501,502,532,535,109,108,62,61,53,50,2,0],[],[]⟩
private theorem checked792 : row792.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case792 : Checked := ⟨row792,checked792⟩

private def row793 : Row := ⟨793,[20,2028,13107,18443,31936],⟨4,0x322311111101022,0x444442244223133⟩,#[0,2,108,109,535,532,564,562,775,778,890,891,1347,1346,1366,1363,1363,1366,1346,1347,891,890,778,775,562,564,532,535,109,108,2,0],[(54,0),(182,31)],[]⟩
private theorem checked793 : row793.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case793 : Checked := ⟨row793,checked793⟩

private def row794 : Row := ⟨794,[852,1196,13107,18443,31936],⟨4,0x322310010101022,0x444442244223133⟩,#[0,53,61,109,535,501,599,562,775,825,843,891,1347,1313,1398,1363,1363,1398,1313,1347,891,843,825,775,562,599,501,535,109,61,53,0],[],[]⟩
private theorem checked794 : row794.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case794 : Checked := ⟨row794,checked794⟩

private def row795 : Row := ⟨795,[832,1196,13107,18443,31956],⟨4,0x322310010121122,0x444442244243433⟩,#[0,50,61,108,535,502,599,564,775,822,843,890,1347,1314,1398,1366,1366,1398,1314,1347,890,843,822,775,564,599,502,535,108,61,50,0],[],[]⟩
private theorem checked795 : row795.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case795 : Checked := ⟨row795,checked795⟩

private def row797 : Row := ⟨797,[832,1196,13107,18463,31936],⟨4,0x322310010121122,0x444442244233333⟩,#[0,50,61,108,535,502,599,564,778,825,846,891,1346,1313,1396,1363,1363,1396,1313,1346,891,846,825,778,564,599,502,535,108,61,50,0],[],[]⟩
private theorem checked797 : row797.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case797 : Checked := ⟨row797,checked797⟩

private def row799 : Row := ⟨799,[20,1196,13107,19275,31936],⟨4,0x322312213101022,0x444443344223133⟩,#[0,2,61,62,535,532,599,596,822,825,890,891,1314,1313,1366,1363,1363,1366,1313,1314,891,890,825,822,596,599,532,535,62,61,2,0],[(112,0),(240,32),(886,4),(1014,21)],[]⟩
private theorem checked799 : row799.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case799 : Checked := ⟨row799,checked799⟩

private def row819 : Row := ⟨819,[20,6642,11881,22021,24970],⟨4,0x321122111102012,0x443233442214343⟩,#[0,2,270,269,476,479,598,597,971,972,892,889,1313,1314,1082,1080,1080,1082,1314,1313,889,892,972,971,597,598,479,476,269,270,2,0],[],[]⟩
private theorem checked819 : row819.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case819 : Checked := ⟨row819,checked819⟩

private def row825 : Row := ⟨825,[20,6630,11881,22033,24970],⟨4,0x321122111102012,0x443233442234143⟩,#[0,2,269,270,476,479,597,598,972,971,892,889,1314,1313,1082,1080,1080,1082,1313,1314,889,892,971,972,598,597,479,476,270,269,2,0],[],[]⟩
private theorem checked825 : row825.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case825 : Checked := ⟨row825,checked825⟩

private def row829 : Row := ⟨829,[20,20,6818,11881,21825,24970],⟨5,0x432232423203023,0x554343554315154⟩,#[0,2,2,0,274,277,277,274,476,479,479,476,562,564,564,562,957,961,961,957,889,892,892,889,1345,1348,1348,1345,1080,1082,1082,1080,1080,1082,1082,1080,1345,1348,1348,1345,889,892,892,889,957,961,961,957,562,564,564,562,476,479,479,476,274,277,277,274,0,2,2,0],[],[]⟩
private theorem checked829 : row829.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case829 : Checked := ⟨row829,checked829⟩

private def row830 : Row := ⟨830,[20,6838,11881,21825,24970],⟨4,0x321121312102012,0x443232443214143⟩,#[0,2,277,274,476,479,564,562,957,961,892,889,1345,1348,1082,1080,1080,1082,1348,1345,889,892,961,957,562,564,479,476,274,277,2,0],[],[]⟩
private theorem checked830 : row830.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case830 : Checked := ⟨row830,checked830⟩

private def row831 : Row := ⟨831,[20,6818,11881,21825,24990],⟨4,0x321121312102012,0x443232443244443⟩,#[0,2,274,277,476,479,562,564,957,961,889,892,1345,1348,1080,1082,1082,1080,1348,1345,892,889,961,957,564,562,479,476,277,274,2,0],[],[]⟩
private theorem checked831 : row831.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case831 : Checked := ⟨row831,checked831⟩

private def row833 : Row := ⟨833,[20,6818,11901,21825,24970],⟨4,0x321121312102012,0x443232443224243⟩,#[0,2,274,277,479,476,564,562,957,961,889,892,1348,1345,1082,1080,1080,1082,1345,1348,892,889,961,957,562,564,476,479,277,274,2,0],[],[]⟩
private theorem checked833 : row833.matrixChecked profile matrixPrice terminalPairs=true := by kernel_check_true
def case833 : Checked := ⟨row833,checked833⟩

def table02 : Array Checked := #[
  case556,
  case557,
  case559,
  case562,
  case563,
  case564,
  case565,
  case567,
  case568,
  case569,
  case570,
  case572,
  case575,
  case579,
  case584,
  case586,
  case587,
  case588,
  case591,
  case592,
  case593,
  case594,
  case595,
  case596,
  case597,
  case598,
  case599,
  case601,
  case602,
  case603,
  case604,
  case605,
  case606,
  case608,
  case609,
  case610,
  case633,
  case635,
  case636,
  case637,
  case638,
  case647,
  case649,
  case689,
  case692,
  case695,
  case700,
  case702,
  case703,
  case705,
  case707,
  case708,
  case710,
  case712,
  case713,
  case715,
  case717,
  case718,
  case741,
  case743,
  case744,
  case746,
  case752,
  case754,
  case756,
  case758,
  case763,
  case764,
  case765,
  case766,
  case768,
  case769,
  case772,
  case773,
  case774,
  case775,
  case777,
  case779,
  case782,
  case783,
  case784,
  case785,
  case787,
  case789,
  case792,
  case793,
  case794,
  case795,
  case797,
  case799,
  case819,
  case825,
  case829,
  case830,
  case831,
  case833]

end Levine.LowSigned.Rows
