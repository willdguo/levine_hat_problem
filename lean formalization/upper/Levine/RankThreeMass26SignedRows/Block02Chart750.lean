import Levine.RankThreeMass26SignedRows.Block02Chart750Price
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup000
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup001
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup002
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup003
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup004
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup005
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup006
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup007
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup008
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup009
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup010
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup011
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup012
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup013
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup014
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup015
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup016
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup017
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup018
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup019
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup020
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup021
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup022
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup023
import Levine.RankThreeMass26SignedRows.Block02Chart750cellGroup024

namespace Levine.RankThreeMass26Signed

def circuitBlock2Chart750 : Verified := ⟨Split750.receipt, by
  apply test_of_parts
  · exact Split750.price_ok
  · change (Split750.cellGroup000 ++ Split750.cellGroup001 ++ Split750.cellGroup002 ++ Split750.cellGroup003 ++ Split750.cellGroup004 ++ Split750.cellGroup005 ++ Split750.cellGroup006 ++ Split750.cellGroup007 ++ Split750.cellGroup008 ++ Split750.cellGroup009 ++ Split750.cellGroup010 ++ Split750.cellGroup011 ++ Split750.cellGroup012 ++ Split750.cellGroup013 ++ Split750.cellGroup014 ++ Split750.cellGroup015 ++ Split750.cellGroup016 ++ Split750.cellGroup017 ++ Split750.cellGroup018 ++ Split750.cellGroup019 ++ Split750.cellGroup020 ++ Split750.cellGroup021 ++ Split750.cellGroup022 ++ Split750.cellGroup023 ++ Split750.cellGroup024).all (cellPart Split750.receipt) = true
    simp only [List.all_append, Split750.cellGroup000_ok, Split750.cellGroup001_ok, Split750.cellGroup002_ok, Split750.cellGroup003_ok, Split750.cellGroup004_ok, Split750.cellGroup005_ok, Split750.cellGroup006_ok, Split750.cellGroup007_ok, Split750.cellGroup008_ok, Split750.cellGroup009_ok, Split750.cellGroup010_ok, Split750.cellGroup011_ok, Split750.cellGroup012_ok, Split750.cellGroup013_ok, Split750.cellGroup014_ok, Split750.cellGroup015_ok, Split750.cellGroup016_ok, Split750.cellGroup017_ok, Split750.cellGroup018_ok, Split750.cellGroup019_ok, Split750.cellGroup020_ok, Split750.cellGroup021_ok, Split750.cellGroup022_ok, Split750.cellGroup023_ok, Split750.cellGroup024_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
