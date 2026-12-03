import Levine.RankSevenData.Core16NonSimpleUniform00
import Levine.RankSevenData.Core16NonSimpleUniform01
import Levine.RankSevenData.Core16NonSimpleUniform02
import Levine.RankSevenData.Core16NonSimpleUniform03
import Levine.RankSevenData.Core16NonSimpleUniform04
import Levine.RankSevenData.Core16NonSimpleUniform05
import Levine.RankSevenData.Core16NonSimpleUniform06
import Levine.RankSevenData.Core16NonSimpleUniform07
import Levine.RankSevenData.Core16NonSimpleUniform08
import Levine.RankSevenData.Core16NonSimpleUniform09
import Levine.RankSevenData.Core16NonSimpleUniform10
import Levine.RankSevenData.Core16NonSimpleUniform11
import Levine.RankSevenData.Core16NonSimpleUniform12
import Levine.RankSevenData.Core16NonSimpleUniform13
import Levine.RankSevenData.Core16NonSimpleUniform14
import Levine.RankSevenData.Core16NonSimpleWeighted00
import Levine.RankSevenData.Core16NonSimpleWeighted01
import Levine.RankSevenData.Core16NonSimpleWeighted02
import Levine.RankSevenData.Core16NonSimpleWeighted03
import Levine.RankSevenData.Core16NonSimpleWeighted04
import Levine.RankSevenData.Core16NonSimpleWeighted05
import Levine.RankSevenData.PriceProfile
namespace Levine.RankSeven.Data.Core16NonSimple
open Anchor CutSpace QuotientBridge SpaceCensus LowSigned CoreProfile

theorem row (g : Fin 24) (t : Fin 16) :
    Pays 16 (layout g) ArchiveCore16.loc Chart16.p Chart16.r (Chart16.rep t) := by
  fin_cases g <;> fin_cases t
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P00R00_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P00R01_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P00R02_fits S002.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P00R03_fits S003.small
  · exact W0.P00R04_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P00R05_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P00R06_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P00R07_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P00R08_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P00R09_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P00R10_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P00R11_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P00R12_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P00R13_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P00R14_fits S013.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S014.P00R15_fits S014.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P01R00_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P01R01_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P01R02_fits S013.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S014.P01R03_fits S014.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P01R04_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P01R05_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P01R06_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P01R07_fits S010.small
  · exact W0.P01R08_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P01R09_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P01R10_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P01R11_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P01R12_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P01R13_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P01R14_fits S002.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P01R15_fits S003.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S015.P02R00_fits S015.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S016.P02R01_fits S016.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S017.P02R02_fits S017.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S018.P02R03_fits S018.small
  · exact W1.P02R04_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S019.P02R05_fits S019.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S020.P02R06_fits S020.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S021.P02R07_fits S021.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S022.P02R08_fits S022.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S023.P02R09_fits S023.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S024.P02R10_fits S024.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S025.P02R11_fits S025.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S026.P02R12_fits S026.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S027.P02R13_fits S027.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S028.P02R14_fits S028.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S029.P02R15_fits S029.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S026.P03R00_fits S026.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S027.P03R01_fits S027.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S028.P03R02_fits S028.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S029.P03R03_fits S029.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S022.P03R04_fits S022.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S023.P03R05_fits S023.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S024.P03R06_fits S024.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S025.P03R07_fits S025.small
  · exact W1.P03R08_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S019.P03R09_fits S019.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S020.P03R10_fits S020.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S021.P03R11_fits S021.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S015.P03R12_fits S015.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S016.P03R13_fits S016.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S017.P03R14_fits S017.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S018.P03R15_fits S018.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S022.P04R00_fits S022.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S023.P04R01_fits S023.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S024.P04R02_fits S024.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S025.P04R03_fits S025.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S026.P04R04_fits S026.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S027.P04R05_fits S027.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S028.P04R06_fits S028.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S029.P04R07_fits S029.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S015.P04R08_fits S015.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S016.P04R09_fits S016.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S017.P04R10_fits S017.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S018.P04R11_fits S018.small
  · exact W1.P04R12_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S019.P04R13_fits S019.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S020.P04R14_fits S020.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S021.P04R15_fits S021.small
  · exact W1.P05R00_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S019.P05R01_fits S019.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S020.P05R02_fits S020.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S021.P05R03_fits S021.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S015.P05R04_fits S015.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S016.P05R05_fits S016.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S017.P05R06_fits S017.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S018.P05R07_fits S018.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S026.P05R08_fits S026.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S027.P05R09_fits S027.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S028.P05R10_fits S028.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S029.P05R11_fits S029.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S022.P05R12_fits S022.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S023.P05R13_fits S023.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S024.P05R14_fits S024.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S025.P05R15_fits S025.small
  · exact W0.P06R00_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P06R01_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P06R02_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P06R03_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P06R04_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P06R05_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P06R06_fits S002.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P06R07_fits S003.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P06R08_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P06R09_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P06R10_fits S013.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S014.P06R11_fits S014.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P06R12_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P06R13_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P06R14_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P06R15_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P07R00_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P07R01_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P07R02_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P07R03_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P07R04_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P07R05_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P07R06_fits S013.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S014.P07R07_fits S014.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P07R08_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P07R09_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P07R10_fits S002.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P07R11_fits S003.small
  · exact W0.P07R12_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P07R13_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P07R14_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P07R15_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S030.P08R00_fits S030.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S031.P08R01_fits S031.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S032.P08R02_fits S032.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S033.P08R03_fits S033.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S034.P08R04_fits S034.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S035.P08R05_fits S035.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S036.P08R06_fits S036.small
  · exact W2.P08R07_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S037.P08R08_fits S037.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S038.P08R09_fits S038.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S039.P08R10_fits S039.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S040.P08R11_fits S040.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S041.P08R12_fits S041.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S042.P08R13_fits S042.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S043.P08R14_fits S043.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S044.P08R15_fits S044.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S045.P09R00_fits S045.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S046.P09R01_fits S046.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S047.P09R02_fits S047.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S048.P09R03_fits S048.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S049.P09R04_fits S049.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S050.P09R05_fits S050.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S051.P09R06_fits S051.small
  · exact W3.P09R07_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S052.P09R08_fits S052.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S053.P09R09_fits S053.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S054.P09R10_fits S054.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S055.P09R11_fits S055.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S056.P09R12_fits S056.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S057.P09R13_fits S057.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S058.P09R14_fits S058.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S059.P09R15_fits S059.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S041.P10R00_fits S041.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S042.P10R01_fits S042.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S043.P10R02_fits S043.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S044.P10R03_fits S044.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S037.P10R04_fits S037.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S038.P10R05_fits S038.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S039.P10R06_fits S039.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S040.P10R07_fits S040.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S034.P10R08_fits S034.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S035.P10R09_fits S035.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S036.P10R10_fits S036.small
  · exact W2.P10R11_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S030.P10R12_fits S030.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S031.P10R13_fits S031.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S032.P10R14_fits S032.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S033.P10R15_fits S033.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S056.P11R00_fits S056.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S057.P11R01_fits S057.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S058.P11R02_fits S058.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S059.P11R03_fits S059.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S052.P11R04_fits S052.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S053.P11R05_fits S053.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S054.P11R06_fits S054.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S055.P11R07_fits S055.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S049.P11R08_fits S049.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S050.P11R09_fits S050.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S051.P11R10_fits S051.small
  · exact W3.P11R11_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S045.P11R12_fits S045.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S046.P11R13_fits S046.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S047.P11R14_fits S047.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S048.P11R15_fits S048.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S055.P12R00_fits S055.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S054.P12R01_fits S054.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S053.P12R02_fits S053.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S052.P12R03_fits S052.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S059.P12R04_fits S059.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S058.P12R05_fits S058.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S057.P12R06_fits S057.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S056.P12R07_fits S056.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S048.P12R08_fits S048.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S047.P12R09_fits S047.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S046.P12R10_fits S046.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S045.P12R11_fits S045.small
  · exact W3.P12R12_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S051.P12R13_fits S051.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S050.P12R14_fits S050.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S049.P12R15_fits S049.small
  · exact W2.P13R00_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S036.P13R01_fits S036.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S035.P13R02_fits S035.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S034.P13R03_fits S034.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S033.P13R04_fits S033.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S032.P13R05_fits S032.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S031.P13R06_fits S031.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S030.P13R07_fits S030.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S044.P13R08_fits S044.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S043.P13R09_fits S043.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S042.P13R10_fits S042.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S041.P13R11_fits S041.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S040.P13R12_fits S040.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S039.P13R13_fits S039.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S038.P13R14_fits S038.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S037.P13R15_fits S037.small
  · exact W3.P14R00_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S051.P14R01_fits S051.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S050.P14R02_fits S050.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S049.P14R03_fits S049.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S048.P14R04_fits S048.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S047.P14R05_fits S047.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S046.P14R06_fits S046.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S045.P14R07_fits S045.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S059.P14R08_fits S059.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S058.P14R09_fits S058.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S057.P14R10_fits S057.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S056.P14R11_fits S056.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S055.P14R12_fits S055.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S054.P14R13_fits S054.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S053.P14R14_fits S053.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S052.P14R15_fits S052.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S040.P15R00_fits S040.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S039.P15R01_fits S039.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S038.P15R02_fits S038.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S037.P15R03_fits S037.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S044.P15R04_fits S044.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S043.P15R05_fits S043.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S042.P15R06_fits S042.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S041.P15R07_fits S041.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S033.P15R08_fits S033.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S032.P15R09_fits S032.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S031.P15R10_fits S031.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S030.P15R11_fits S030.small
  · exact W2.P15R12_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S036.P15R13_fits S036.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S035.P15R14_fits S035.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S034.P15R15_fits S034.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S060.P16R00_fits S060.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S061.P16R01_fits S061.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S062.P16R02_fits S062.small
  · exact W4.P16R03_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S063.P16R04_fits S063.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S064.P16R05_fits S064.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S065.P16R06_fits S065.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S066.P16R07_fits S066.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S067.P16R08_fits S067.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S068.P16R09_fits S068.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S069.P16R10_fits S069.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S070.P16R11_fits S070.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S071.P16R12_fits S071.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S072.P16R13_fits S072.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S073.P16R14_fits S073.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S074.P16R15_fits S074.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S075.P17R00_fits S075.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S076.P17R01_fits S076.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S077.P17R02_fits S077.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S078.P17R03_fits S078.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S079.P17R04_fits S079.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S080.P17R05_fits S080.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S081.P17R06_fits S081.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S082.P17R07_fits S082.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S083.P17R08_fits S083.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S084.P17R09_fits S084.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S085.P17R10_fits S085.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S086.P17R11_fits S086.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S087.P17R12_fits S087.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S088.P17R13_fits S088.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S089.P17R14_fits S089.small
  · exact W5.P17R15_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S075.P18R00_fits S075.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S076.P18R01_fits S076.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S077.P18R02_fits S077.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S078.P18R03_fits S078.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S079.P18R04_fits S079.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S080.P18R05_fits S080.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S081.P18R06_fits S081.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S082.P18R07_fits S082.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S083.P18R08_fits S083.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S084.P18R09_fits S084.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S085.P18R10_fits S085.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S086.P18R11_fits S086.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S087.P18R12_fits S087.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S088.P18R13_fits S088.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S089.P18R14_fits S089.small
  · exact W5.P18R15_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S060.P19R00_fits S060.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S061.P19R01_fits S061.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S062.P19R02_fits S062.small
  · exact W4.P19R03_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S063.P19R04_fits S063.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S064.P19R05_fits S064.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S065.P19R06_fits S065.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S066.P19R07_fits S066.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S067.P19R08_fits S067.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S068.P19R09_fits S068.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S069.P19R10_fits S069.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S070.P19R11_fits S070.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S071.P19R12_fits S071.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S072.P19R13_fits S072.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S073.P19R14_fits S073.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S074.P19R15_fits S074.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S074.P20R00_fits S074.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S073.P20R01_fits S073.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S072.P20R02_fits S072.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S071.P20R03_fits S071.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S070.P20R04_fits S070.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S069.P20R05_fits S069.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S068.P20R06_fits S068.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S067.P20R07_fits S067.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S066.P20R08_fits S066.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S065.P20R09_fits S065.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S064.P20R10_fits S064.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S063.P20R11_fits S063.small
  · exact W4.P20R12_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S062.P20R13_fits S062.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S061.P20R14_fits S061.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S060.P20R15_fits S060.small
  · exact W5.P21R00_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S089.P21R01_fits S089.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S088.P21R02_fits S088.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S087.P21R03_fits S087.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S086.P21R04_fits S086.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S085.P21R05_fits S085.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S084.P21R06_fits S084.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S083.P21R07_fits S083.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S082.P21R08_fits S082.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S081.P21R09_fits S081.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S080.P21R10_fits S080.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S079.P21R11_fits S079.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S078.P21R12_fits S078.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S077.P21R13_fits S077.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S076.P21R14_fits S076.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S075.P21R15_fits S075.small
  · exact W5.P22R00_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S089.P22R01_fits S089.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S088.P22R02_fits S088.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S087.P22R03_fits S087.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S086.P22R04_fits S086.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S085.P22R05_fits S085.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S084.P22R06_fits S084.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S083.P22R07_fits S083.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S082.P22R08_fits S082.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S081.P22R09_fits S081.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S080.P22R10_fits S080.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S079.P22R11_fits S079.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S078.P22R12_fits S078.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S077.P22R13_fits S077.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S076.P22R14_fits S076.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S075.P22R15_fits S075.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S074.P23R00_fits S074.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S073.P23R01_fits S073.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S072.P23R02_fits S072.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S071.P23R03_fits S071.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S070.P23R04_fits S070.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S069.P23R05_fits S069.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S068.P23R06_fits S068.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S067.P23R07_fits S067.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S066.P23R08_fits S066.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S065.P23R09_fits S065.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S064.P23R10_fits S064.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S063.P23R11_fits S063.small
  · exact W4.P23R12_pays
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S062.P23R13_fits S062.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S061.P23R14_fits S061.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S060.P23R15_fits S060.small

end Levine.RankSeven.Data.Core16NonSimple
