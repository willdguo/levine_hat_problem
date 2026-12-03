import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8133_01

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0896 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,4,9)],[0,2,3,4,5,6],314370048⟩

theorem verified8133_0896 : state8133_0896.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0896 (by kernel_check_true)

def state8133_0897 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,3,9)],[0,2,3,4,5,6],320151552⟩

theorem verified8133_0897 : state8133_0897.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0897 (by kernel_check_true)

def state8133_0898 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,8,10)],[0,2,3,4,5,6],299655168⟩

theorem verified8133_0898 : state8133_0898.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0898 (by kernel_check_true)

def state8133_0899 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,8,2)],[0,2,3,4,5,6],302481408⟩

theorem verified8133_0899 : state8133_0899.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0899 (by kernel_check_true)

def state8133_0900 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,2,9)],[0,2,3,4,5,6],308785152⟩

theorem verified8133_0900 : state8133_0900.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0900 (by kernel_check_true)

def state8133_0901 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,5,10)],[0,2,3,4,5,6],279656448⟩

theorem verified8133_0901 : state8133_0901.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0901 (by kernel_check_true)

def state8133_0902 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,6,10)],[0,2,3,4,5,6],288313344⟩

theorem verified8133_0902 : state8133_0902.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0902 (by kernel_check_true)

def state8133_0903 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,5,2)],[0,2,3,4,5,6],284811264⟩

theorem verified8133_0903 : state8133_0903.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0903 (by kernel_check_true)

def state8133_0904 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,4),(7,10,11)],[0,2,3,4,5,6],276639744⟩

theorem verified8133_0904 : state8133_0904.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0904 (by kernel_check_true)

def state8133_0905 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,10,2)],[0,2,3,4,5,6],281124864⟩

theorem verified8133_0905 : state8133_0905.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0905 (by kernel_check_true)

def state8133_0906 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,8,1)],[0,2,3,4,5,6],298702848⟩

theorem verified8133_0906 : state8133_0906.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0906 (by kernel_check_true)

def state8133_0907 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,8,3)],[0,2,3,4,5,6],294893568⟩

theorem verified8133_0907 : state8133_0907.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0907 (by kernel_check_true)

def state8133_0908 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,8,4)],[0,2,3,4,5,6],293449728⟩

theorem verified8133_0908 : state8133_0908.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0908 (by kernel_check_true)

def state8133_0909 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,8,5)],[0,2,3,4,5,6],291852288⟩

theorem verified8133_0909 : state8133_0909.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0909 (by kernel_check_true)

def state8133_0910 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,8,6)],[0,2,3,4,5,6],281745408⟩

theorem verified8133_0910 : state8133_0910.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0910 (by kernel_check_true)

def state8133_0911 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,7,9)],[0,2,3,4,5,6],283213824⟩

theorem verified8133_0911 : state8133_0911.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0911 (by kernel_check_true)

def state8133_0912 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,1,10)],[0,2,3,4,5,6],276461568⟩

theorem verified8133_0912 : state8133_0912.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0912 (by kernel_check_true)

def state8133_0913 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,3,10)],[0,2,3,4,5,6],276354048⟩

theorem verified8133_0913 : state8133_0913.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0913 (by kernel_check_true)

def state8133_0914 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,6,1)],[0,2,3,4,5,6],288743424⟩

theorem verified8133_0914 : state8133_0914.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0914 (by kernel_check_true)

def state8133_0915 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,10,1)],[0,2,3,4,5,6],276332544⟩

theorem verified8133_0915 : state8133_0915.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0915 (by kernel_check_true)

def state8133_0916 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,4,2)],[0,2,3,4,5,6],281247744⟩

theorem verified8133_0916 : state8133_0916.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0916 (by kernel_check_true)

def state8133_0917 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,5,1)],[0,2,3,4,5,6],280264704⟩

theorem verified8133_0917 : state8133_0917.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0917 (by kernel_check_true)

def state8133_0918 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,6,2)],[0,2,3,4,5,6],290955264⟩

theorem verified8133_0918 : state8133_0918.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0918 (by kernel_check_true)

def state8133_0919 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,6,3)],[0,2,3,4,5,6],284811264⟩

theorem verified8133_0919 : state8133_0919.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0919 (by kernel_check_true)

def state8133_0920 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(7,0,7),(2,0,2),(3,0,3)],[0,4,5,6],881836032⟩

theorem verified8133_0920 : state8133_0920.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0920 (by kernel_check_true)

def state8133_0921 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,5),(7,0,7),(2,0,2),(3,0,10)],[0,4,5,6],835534848⟩

theorem verified8133_0921 : state8133_0921.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0921 (by kernel_check_true)

def state8133_0922 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(7,0,7),(2,0,2),(3,0,6)],[0,4,5,6],838207488⟩

theorem verified8133_0922 : state8133_0922.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0922 (by kernel_check_true)

def state8133_0923 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(7,0,7),(2,0,2),(3,0,8)],[0,4,5,6],832493568⟩

theorem verified8133_0923 : state8133_0923.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0923 (by kernel_check_true)

def state8133_0924 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(7,0,7),(2,0,2),(3,0,9)],[0,4,5,6],830896128⟩

theorem verified8133_0924 : state8133_0924.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0924 (by kernel_check_true)

def state8133_0925 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(7,0,7),(2,0,2),(3,0,5)],[0,4,5,6],821219328⟩

theorem verified8133_0925 : state8133_0925.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0925 (by kernel_check_true)

def state8133_0926 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(7,0,7),(2,0,2),(3,0,1)],[0,4,5,6],818491392⟩

theorem verified8133_0926 : state8133_0926.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0926 (by kernel_check_true)

def state8133_0927 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,2)],[0,3,4,5,6],668516352⟩

private def saved8133_0927 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0920 verified8133_0920 (
    PriceSearch.Saved.insert state8133_0921 verified8133_0921 (
    PriceSearch.Saved.insert state8133_0922 verified8133_0922 (
    PriceSearch.Saved.insert state8133_0923 verified8133_0923 (
    PriceSearch.Saved.insert state8133_0924 verified8133_0924 (
    PriceSearch.Saved.insert state8133_0925 verified8133_0925 (
    PriceSearch.Saved.insert state8133_0926 verified8133_0926 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))

theorem verified8133_0927 : state8133_0927.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0927 state8133_0927 (by kernel_check_true)

def state8133_0928 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,7),(2,0,10)],[0,3,4,5,6],620064768⟩

theorem verified8133_0928 : state8133_0928.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0928 (by kernel_check_true)

def state8133_0929 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,7)],[0,3,4,5,6],618190848⟩

theorem verified8133_0929 : state8133_0929.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0929 (by kernel_check_true)

def state8133_0930 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,8)],[0,3,4,5,6],621047808⟩

theorem verified8133_0930 : state8133_0930.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0930 (by kernel_check_true)

def state8133_0931 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,4)],[0,3,4,5,6],622116864⟩

theorem verified8133_0931 : state8133_0931.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0931 (by kernel_check_true)

def state8133_0932 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,6)],[0,3,4,5,6],618676224⟩

theorem verified8133_0932 : state8133_0932.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0932 (by kernel_check_true)

def state8133_0933 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,9)],[0,3,4,5,6],609828864⟩

theorem verified8133_0933 : state8133_0933.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0933 (by kernel_check_true)

def state8133_0934 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,1)],[0,3,4,5,6],615481344⟩

theorem verified8133_0934 : state8133_0934.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0934 (by kernel_check_true)

def state8133_0935 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,3)],[0,3,4,5,6],602677248⟩

theorem verified8133_0935 : state8133_0935.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0935 (by kernel_check_true)

def state8133_0936 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,0,5)],[0,3,4,5,6],597178368⟩

theorem verified8133_0936 : state8133_0936.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0936 (by kernel_check_true)

def state8133_0937 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,7),(2,10,2)],[0,3,4,5,6],565874688⟩

theorem verified8133_0937 : state8133_0937.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0937 (by kernel_check_true)

def state8133_0938 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,3,2)],[0,3,4,5,6],566028288⟩

theorem verified8133_0938 : state8133_0938.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0938 (by kernel_check_true)

def state8133_0939 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,9,2)],[0,3,4,5,6],568270848⟩

theorem verified8133_0939 : state8133_0939.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0939 (by kernel_check_true)

def state8133_0940 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(2,7,2)],[0,3,4,5,6],565051392⟩

theorem verified8133_0940 : state8133_0940.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0940 (by kernel_check_true)

def state8133_0941 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(7,0,9),(2,0,2),(5,0,5)],[0,3,4,6],847552512⟩

theorem verified8133_0941 : state8133_0941.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0941 (by kernel_check_true)

def state8133_0942 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,2)],[0,3,4,5,6],653340672⟩

private def saved8133_0942 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0941 verified8133_0941 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0942 : state8133_0942.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0942 state8133_0942 (by kernel_check_true)

def state8133_0943 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,9),(2,0,10)],[0,3,4,5,6],615088128⟩

theorem verified8133_0943 : state8133_0943.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0943 (by kernel_check_true)

def state8133_0944 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,7)],[0,3,4,5,6],623781888⟩

theorem verified8133_0944 : state8133_0944.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0944 (by kernel_check_true)

def state8133_0945 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,6)],[0,3,4,5,6],621201408⟩

theorem verified8133_0945 : state8133_0945.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0945 (by kernel_check_true)

def state8133_0946 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,4)],[0,3,4,5,6],617975808⟩

theorem verified8133_0946 : state8133_0946.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0946 (by kernel_check_true)

def state8133_0947 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,8)],[0,3,4,5,6],611248128⟩

theorem verified8133_0947 : state8133_0947.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0947 (by kernel_check_true)

def state8133_0948 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,1)],[0,3,4,5,6],619235328⟩

theorem verified8133_0948 : state8133_0948.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0948 (by kernel_check_true)

def state8133_0949 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,3)],[0,3,4,5,6],597946368⟩

theorem verified8133_0949 : state8133_0949.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0949 (by kernel_check_true)

def state8133_0950 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,9)],[0,3,4,5,6],595673088⟩

theorem verified8133_0950 : state8133_0950.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0950 (by kernel_check_true)

def state8133_0951 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(2,0,5)],[0,3,4,5,6],581971968⟩

theorem verified8133_0951 : state8133_0951.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0951 (by kernel_check_true)

def state8133_0952 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,9),(2,10,2)],[0,3,4,5,6],552394752⟩

theorem verified8133_0952 : state8133_0952.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0952 (by kernel_check_true)

def state8133_0953 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,10),(2,0,2)],[0,3,4,5,6],628850688⟩

theorem verified8133_0953 : state8133_0953.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0953 (by kernel_check_true)

def state8133_0954 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,10),(2,0,10)],[0,3,4,5,6],575536128⟩

theorem verified8133_0954 : state8133_0954.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0954 (by kernel_check_true)

def state8133_0955 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,5),(7,0,10),(2,0,11)],[0,3,4,5,6],581289984⟩

theorem verified8133_0955 : state8133_0955.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0955 (by kernel_check_true)

def state8133_0956 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,10),(2,0,7)],[0,3,4,5,6],587096064⟩

theorem verified8133_0956 : state8133_0956.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0956 (by kernel_check_true)

def state8133_0957 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,10),(2,0,8)],[0,3,4,5,6],582303744⟩

theorem verified8133_0957 : state8133_0957.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0957 (by kernel_check_true)

def state8133_0958 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,10),(2,0,1)],[0,3,4,5,6],580706304⟩

theorem verified8133_0958 : state8133_0958.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0958 (by kernel_check_true)

def state8133_0959 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,1),(2,0,2)],[0,3,4,5,6],627007488⟩

theorem verified8133_0959 : state8133_0959.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0959 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0960 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,1),(2,0,10)],[0,3,4,5,6],580767744⟩

theorem verified8133_0960 : state8133_0960.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0960 (by kernel_check_true)

def state8133_0961 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,1),(2,0,9)],[0,3,4,5,6],572596224⟩

theorem verified8133_0961 : state8133_0961.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0961 (by kernel_check_true)

def state8133_0962 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,2),(2,0,2)],[0,3,4,5,6],620218368⟩

theorem verified8133_0962 : state8133_0962.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0962 (by kernel_check_true)

def state8133_0963 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,2),(2,0,4)],[0,3,4,5,6],579846144⟩

theorem verified8133_0963 : state8133_0963.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0963 (by kernel_check_true)

def state8133_0964 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,2),(2,0,10)],[0,3,4,5,6],579170304⟩

theorem verified8133_0964 : state8133_0964.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0964 (by kernel_check_true)

def state8133_0965 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,3),(2,0,2)],[0,3,4,5,6],630786048⟩

theorem verified8133_0965 : state8133_0965.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0965 (by kernel_check_true)

def state8133_0966 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,3),(2,0,9)],[0,3,4,5,6],571121664⟩

theorem verified8133_0966 : state8133_0966.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0966 (by kernel_check_true)

def state8133_0967 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,3),(2,0,10)],[0,3,4,5,6],583593984⟩

theorem verified8133_0967 : state8133_0967.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0967 (by kernel_check_true)

def state8133_0968 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,4),(2,0,2)],[0,3,4,5,6],625317888⟩

theorem verified8133_0968 : state8133_0968.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0968 (by kernel_check_true)

def state8133_0969 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,4),(2,0,10)],[0,3,4,5,6],578433024⟩

theorem verified8133_0969 : state8133_0969.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0969 (by kernel_check_true)

def state8133_0970 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,5),(2,0,2)],[0,3,4,5,6],611125248⟩

theorem verified8133_0970 : state8133_0970.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0970 (by kernel_check_true)

def state8133_0971 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,6),(2,0,2)],[0,3,4,5,6],611868672⟩

theorem verified8133_0971 : state8133_0971.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0971 (by kernel_check_true)

def state8133_0972 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(7,0,6),(2,0,10)],[0,3,4,5,6],566943744⟩

theorem verified8133_0972 : state8133_0972.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0972 (by kernel_check_true)

def state8133_0973 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(7,0,8),(2,0,2)],[0,3,4,5,6],604299264⟩

theorem verified8133_0973 : state8133_0973.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0973 (by kernel_check_true)

def state8133_0974 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,5)],[0,2,3,4,5,6],401799168⟩

private def saved8133_0974 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0970 verified8133_0970 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0974 : state8133_0974.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0974 state8133_0974 (by kernel_check_true)

def state8133_0975 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,7)],[0,2,3,4,5,6],441556992⟩

private def saved8133_0975 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0927 verified8133_0927 (
    PriceSearch.Saved.insert state8133_0928 verified8133_0928 (
    PriceSearch.Saved.insert state8133_0929 verified8133_0929 (
    PriceSearch.Saved.insert state8133_0930 verified8133_0930 (
    PriceSearch.Saved.insert state8133_0931 verified8133_0931 (
    PriceSearch.Saved.insert state8133_0932 verified8133_0932 (
    PriceSearch.Saved.insert state8133_0933 verified8133_0933 (
    PriceSearch.Saved.insert state8133_0934 verified8133_0934 (
    PriceSearch.Saved.insert state8133_0935 verified8133_0935 (
    PriceSearch.Saved.insert state8133_0936 verified8133_0936 (
    PriceSearch.Saved.insert state8133_0937 verified8133_0937 (
    PriceSearch.Saved.insert state8133_0938 verified8133_0938 (
    PriceSearch.Saved.insert state8133_0939 verified8133_0939 (
    PriceSearch.Saved.insert state8133_0940 verified8133_0940 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))))))

theorem verified8133_0975 : state8133_0975.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0975 state8133_0975 (by kernel_check_true)

def state8133_0976 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,4)],[0,2,3,4,5,6],407076864⟩

private def saved8133_0976 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0968 verified8133_0968 (
    PriceSearch.Saved.insert state8133_0969 verified8133_0969 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0976 : state8133_0976.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0976 state8133_0976 (by kernel_check_true)

def state8133_0977 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,3)],[0,2,3,4,5,6],410640384⟩

private def saved8133_0977 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0965 verified8133_0965 (
    PriceSearch.Saved.insert state8133_0966 verified8133_0966 (
    PriceSearch.Saved.insert state8133_0967 verified8133_0967 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0977 : state8133_0977.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0977 state8133_0977 (by kernel_check_true)

def state8133_0978 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,1)],[0,2,3,4,5,6],403488768⟩

private def saved8133_0978 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0959 verified8133_0959 (
    PriceSearch.Saved.insert state8133_0960 verified8133_0960 (
    PriceSearch.Saved.insert state8133_0961 verified8133_0961 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0978 : state8133_0978.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0978 state8133_0978 (by kernel_check_true)

def state8133_0979 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,9)],[0,2,3,4,5,6],438239232⟩

private def saved8133_0979 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0942 verified8133_0942 (
    PriceSearch.Saved.insert state8133_0943 verified8133_0943 (
    PriceSearch.Saved.insert state8133_0944 verified8133_0944 (
    PriceSearch.Saved.insert state8133_0945 verified8133_0945 (
    PriceSearch.Saved.insert state8133_0946 verified8133_0946 (
    PriceSearch.Saved.insert state8133_0947 verified8133_0947 (
    PriceSearch.Saved.insert state8133_0948 verified8133_0948 (
    PriceSearch.Saved.insert state8133_0949 verified8133_0949 (
    PriceSearch.Saved.insert state8133_0950 verified8133_0950 (
    PriceSearch.Saved.insert state8133_0951 verified8133_0951 (
    PriceSearch.Saved.insert state8133_0952 verified8133_0952 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))

theorem verified8133_0979 : state8133_0979.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0979 state8133_0979 (by kernel_check_true)

def state8133_0980 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,6)],[0,2,3,4,5,6],391170048⟩

private def saved8133_0980 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0971 verified8133_0971 (
    PriceSearch.Saved.insert state8133_0972 verified8133_0972 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0980 : state8133_0980.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0980 state8133_0980 (by kernel_check_true)

def state8133_0981 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,0,10)],[0,2,3,4,5,6],408972288⟩

private def saved8133_0981 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0953 verified8133_0953 (
    PriceSearch.Saved.insert state8133_0954 verified8133_0954 (
    PriceSearch.Saved.insert state8133_0955 verified8133_0955 (
    PriceSearch.Saved.insert state8133_0956 verified8133_0956 (
    PriceSearch.Saved.insert state8133_0957 verified8133_0957 (
    PriceSearch.Saved.insert state8133_0958 verified8133_0958 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_0981 : state8133_0981.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0981 state8133_0981 (by kernel_check_true)

def state8133_0982 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,2)],[0,2,3,4,5,6],408059904⟩

private def saved8133_0982 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0962 verified8133_0962 (
    PriceSearch.Saved.insert state8133_0963 verified8133_0963 (
    PriceSearch.Saved.insert state8133_0964 verified8133_0964 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0982 : state8133_0982.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0982 state8133_0982 (by kernel_check_true)

def state8133_0983 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,0,8)],[0,2,3,4,5,6],380289024⟩

private def saved8133_0983 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0973 verified8133_0973 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0983 : state8133_0983.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0983 state8133_0983 (by kernel_check_true)

def state8133_0984 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,8,7)],[0,2,3,4,5,6],333852672⟩

theorem verified8133_0984 : state8133_0984.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0984 (by kernel_check_true)

def state8133_0985 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,10,7)],[0,2,3,4,5,6],321558528⟩

theorem verified8133_0985 : state8133_0985.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0985 (by kernel_check_true)

def state8133_0986 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,6,7)],[0,2,3,4,5,6],327149568⟩

theorem verified8133_0986 : state8133_0986.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0986 (by kernel_check_true)

def state8133_0987 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,5,7)],[0,2,3,4,5,6],320667648⟩

theorem verified8133_0987 : state8133_0987.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0987 (by kernel_check_true)

def state8133_0988 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,2,7)],[0,2,3,4,5,6],318148608⟩

theorem verified8133_0988 : state8133_0988.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0988 (by kernel_check_true)

def state8133_0989 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,4,7)],[0,2,3,4,5,6],322572288⟩

theorem verified8133_0989 : state8133_0989.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0989 (by kernel_check_true)

def state8133_0990 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,1,7)],[0,2,3,4,5,6],317196288⟩

theorem verified8133_0990 : state8133_0990.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0990 (by kernel_check_true)

def state8133_0991 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,6,9)],[0,2,3,4,5,6],332279808⟩

theorem verified8133_0991 : state8133_0991.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0991 (by kernel_check_true)

def state8133_0992 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,8,9)],[0,2,3,4,5,6],328937472⟩

theorem verified8133_0992 : state8133_0992.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0992 (by kernel_check_true)

def state8133_0993 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,10,9)],[0,2,3,4,5,6],323908608⟩

theorem verified8133_0993 : state8133_0993.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0993 (by kernel_check_true)

def state8133_0994 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,5,9)],[0,2,3,4,5,6],314370048⟩

theorem verified8133_0994 : state8133_0994.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0994 (by kernel_check_true)

def state8133_0995 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,4,9)],[0,2,3,4,5,6],321564672⟩

theorem verified8133_0995 : state8133_0995.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0995 (by kernel_check_true)

def state8133_0996 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,3,7)],[0,2,3,4,5,6],310321152⟩

theorem verified8133_0996 : state8133_0996.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0996 (by kernel_check_true)

def state8133_0997 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,1,9)],[0,2,3,4,5,6],322301952⟩

theorem verified8133_0997 : state8133_0997.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0997 (by kernel_check_true)

def state8133_0998 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,2,9)],[0,2,3,4,5,6],320151552⟩

theorem verified8133_0998 : state8133_0998.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0998 (by kernel_check_true)

def state8133_0999 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,3,9)],[0,2,3,4,5,6],308785152⟩

theorem verified8133_0999 : state8133_0999.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0999 (by kernel_check_true)

def state8133_1000 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,8,10)],[0,2,3,4,5,6],299655168⟩

theorem verified8133_1000 : state8133_1000.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1000 (by kernel_check_true)

def state8133_1001 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,4,10)],[0,2,3,4,5,6],279656448⟩

theorem verified8133_1001 : state8133_1001.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1001 (by kernel_check_true)

def state8133_1002 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,6,10)],[0,2,3,4,5,6],288313344⟩

theorem verified8133_1002 : state8133_1002.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1002 (by kernel_check_true)

def state8133_1003 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,5),(7,10,11)],[0,2,3,4,5,6],276639744⟩

theorem verified8133_1003 : state8133_1003.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1003 (by kernel_check_true)

def state8133_1004 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,10,3)],[0,2,3,4,5,6],281124864⟩

theorem verified8133_1004 : state8133_1004.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1004 (by kernel_check_true)

def state8133_1005 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,8,1)],[0,2,3,4,5,6],298702848⟩

theorem verified8133_1005 : state8133_1005.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1005 (by kernel_check_true)

def state8133_1006 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,8,2)],[0,2,3,4,5,6],294893568⟩

theorem verified8133_1006 : state8133_1006.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1006 (by kernel_check_true)

def state8133_1007 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,8,3)],[0,2,3,4,5,6],302481408⟩

theorem verified8133_1007 : state8133_1007.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1007 (by kernel_check_true)

def state8133_1008 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,8,4)],[0,2,3,4,5,6],291852288⟩

theorem verified8133_1008 : state8133_1008.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1008 (by kernel_check_true)

def state8133_1009 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,8,5)],[0,2,3,4,5,6],293449728⟩

theorem verified8133_1009 : state8133_1009.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1009 (by kernel_check_true)

def state8133_1010 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,8,6)],[0,2,3,4,5,6],281745408⟩

theorem verified8133_1010 : state8133_1010.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1010 (by kernel_check_true)

def state8133_1011 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,1,10)],[0,2,3,4,5,6],276461568⟩

theorem verified8133_1011 : state8133_1011.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1011 (by kernel_check_true)

def state8133_1012 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,2,10)],[0,2,3,4,5,6],276354048⟩

theorem verified8133_1012 : state8133_1012.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1012 (by kernel_check_true)

def state8133_1013 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,4,3)],[0,2,3,4,5,6],284811264⟩

theorem verified8133_1013 : state8133_1013.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1013 (by kernel_check_true)

def state8133_1014 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,6,1)],[0,2,3,4,5,6],288743424⟩

theorem verified8133_1014 : state8133_1014.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1014 (by kernel_check_true)

def state8133_1015 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(7,10,1)],[0,2,3,4,5,6],276332544⟩

theorem verified8133_1015 : state8133_1015.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1015 (by kernel_check_true)

def state8133_1016 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,4,1)],[0,2,3,4,5,6],280264704⟩

theorem verified8133_1016 : state8133_1016.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1016 (by kernel_check_true)

def state8133_1017 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,5,3)],[0,2,3,4,5,6],281247744⟩

theorem verified8133_1017 : state8133_1017.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1017 (by kernel_check_true)

def state8133_1018 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,6,2)],[0,2,3,4,5,6],284811264⟩

theorem verified8133_1018 : state8133_1018.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1018 (by kernel_check_true)

def state8133_1019 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,6,3)],[0,2,3,4,5,6],290955264⟩

theorem verified8133_1019 : state8133_1019.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1019 (by kernel_check_true)

def state8133_1020 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(7,6,4)],[0,2,3,4,5,6],282599424⟩

theorem verified8133_1020 : state8133_1020.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1020 (by kernel_check_true)

def state8133_1021 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,6),(7,0,7),(2,0,2),(5,0,5)],[0,3,4,6],854925312⟩

theorem verified8133_1021 : state8133_1021.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1021 (by kernel_check_true)

def state8133_1022 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,6),(7,0,7),(2,0,2),(5,0,10)],[0,3,4,6],815321088⟩

theorem verified8133_1022 : state8133_1022.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1022 (by kernel_check_true)

def state8133_1023 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(2,0,2)],[0,3,4,5,6],654446592⟩

private def saved8133_1023 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1021 verified8133_1021 (
    PriceSearch.Saved.insert state8133_1022 verified8133_1022 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_1023 : state8133_1023.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1023 state8133_1023 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_1024 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(2,0,8)],[0,3,4,5,6],605779968⟩

theorem verified8133_1024 : state8133_1024.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1024 (by kernel_check_true)

def state8133_1025 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(2,0,4)],[0,3,4,5,6],607408128⟩

theorem verified8133_1025 : state8133_1025.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1025 (by kernel_check_true)

def state8133_1026 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,6),(7,0,7),(2,0,10)],[0,3,4,5,6],604796928⟩

theorem verified8133_1026 : state8133_1026.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1026 (by kernel_check_true)

def state8133_1027 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(2,0,1)],[0,3,4,5,6],598069248⟩

theorem verified8133_1027 : state8133_1027.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1027 (by kernel_check_true)

def state8133_1028 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(2,0,9)],[0,3,4,5,6],595949568⟩

theorem verified8133_1028 : state8133_1028.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1028 (by kernel_check_true)

def state8133_1029 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(2,0,7)],[0,3,4,5,6],602923008⟩

theorem verified8133_1029 : state8133_1029.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1029 (by kernel_check_true)

def state8133_1030 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(2,0,6)],[0,3,4,5,6],597178368⟩

theorem verified8133_1030 : state8133_1030.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1030 (by kernel_check_true)

def state8133_1031 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,6),(7,0,7),(2,10,2)],[0,3,4,5,6],549660672⟩

theorem verified8133_1031 : state8133_1031.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1031 (by kernel_check_true)

def state8133_1032 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(2,0,3)],[0,3,4,5,6],587409408⟩

theorem verified8133_1032 : state8133_1032.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1032 (by kernel_check_true)

def state8133_1033 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,9),(2,0,2)],[0,3,4,5,6],629809152⟩

theorem verified8133_1033 : state8133_1033.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1033 (by kernel_check_true)

def state8133_1034 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,9),(2,0,4)],[0,3,4,5,6],596840448⟩

theorem verified8133_1034 : state8133_1034.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1034 (by kernel_check_true)

def state8133_1035 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,9),(2,0,1)],[0,3,4,5,6],594720768⟩

theorem verified8133_1035 : state8133_1035.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1035 (by kernel_check_true)

def state8133_1036 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,9),(2,0,7)],[0,3,4,5,6],602468352⟩

theorem verified8133_1036 : state8133_1036.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1036 (by kernel_check_true)

def state8133_1037 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,6),(7,0,10),(2,0,2)],[0,3,4,5,6],607936512⟩

theorem verified8133_1037 : state8133_1037.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1037 (by kernel_check_true)

def state8133_1038 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,6),(7,0,10),(2,0,11)],[0,3,4,5,6],560959488⟩

theorem verified8133_1038 : state8133_1038.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1038 (by kernel_check_true)

def state8133_1039 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,6),(7,0,10),(2,0,7)],[0,3,4,5,6],567303168⟩

theorem verified8133_1039 : state8133_1039.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1039 (by kernel_check_true)

def state8133_1040 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,2),(2,0,2)],[0,3,4,5,6],602038272⟩

theorem verified8133_1040 : state8133_1040.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1040 (by kernel_check_true)

def state8133_1041 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,3),(2,0,2)],[0,3,4,5,6],608919552⟩

theorem verified8133_1041 : state8133_1041.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1041 (by kernel_check_true)

def state8133_1042 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(7,0,4),(2,0,2)],[0,3,4,5,6],607076352⟩

theorem verified8133_1042 : state8133_1042.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1042 (by kernel_check_true)

def state8133_1043 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(7,0,10)],[0,2,3,4,5,6],385247232⟩

private def saved8133_1043 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1037 verified8133_1037 (
    PriceSearch.Saved.insert state8133_1038 verified8133_1038 (
    PriceSearch.Saved.insert state8133_1039 verified8133_1039 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_1043 : state8133_1043.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1043 state8133_1043 (by kernel_check_true)

def state8133_1044 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,9)],[0,2,3,4,5,6],413786112⟩

private def saved8133_1044 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1033 verified8133_1033 (
    PriceSearch.Saved.insert state8133_1034 verified8133_1034 (
    PriceSearch.Saved.insert state8133_1035 verified8133_1035 (
    PriceSearch.Saved.insert state8133_1036 verified8133_1036 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_1044 : state8133_1044.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1044 state8133_1044 (by kernel_check_true)

def state8133_1045 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,2)],[0,2,3,4,5,6],384841728⟩

private def saved8133_1045 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1040 verified8133_1040 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1045 : state8133_1045.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1045 state8133_1045 (by kernel_check_true)

def state8133_1046 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,7)],[0,2,3,4,5,6],423923712⟩

private def saved8133_1046 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1023 verified8133_1023 (
    PriceSearch.Saved.insert state8133_1024 verified8133_1024 (
    PriceSearch.Saved.insert state8133_1025 verified8133_1025 (
    PriceSearch.Saved.insert state8133_1026 verified8133_1026 (
    PriceSearch.Saved.insert state8133_1027 verified8133_1027 (
    PriceSearch.Saved.insert state8133_1028 verified8133_1028 (
    PriceSearch.Saved.insert state8133_1029 verified8133_1029 (
    PriceSearch.Saved.insert state8133_1030 verified8133_1030 (
    PriceSearch.Saved.insert state8133_1031 verified8133_1031 (
    PriceSearch.Saved.insert state8133_1032 verified8133_1032 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_1046 : state8133_1046.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1046 state8133_1046 (by kernel_check_true)

def state8133_1047 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,3)],[0,2,3,4,5,6],384841728⟩

private def saved8133_1047 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1041 verified8133_1041 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1047 : state8133_1047.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1047 state8133_1047 (by kernel_check_true)

def state8133_1048 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,4)],[0,2,3,4,5,6],384841728⟩

private def saved8133_1048 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1042 verified8133_1042 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1048 : state8133_1048.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1048 state8133_1048 (by kernel_check_true)

def state8133_1049 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,5)],[0,2,3,4,5,6],384841728⟩

theorem verified8133_1049 : state8133_1049.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1049 (by kernel_check_true)

def state8133_1050 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,1)],[0,2,3,4,5,6],387612672⟩

theorem verified8133_1050 : state8133_1050.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1050 (by kernel_check_true)

def state8133_1051 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,6)],[0,2,3,4,5,6],356954112⟩

theorem verified8133_1051 : state8133_1051.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1051 (by kernel_check_true)

def state8133_1052 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,0,8)],[0,2,3,4,5,6],360327168⟩

theorem verified8133_1052 : state8133_1052.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1052 (by kernel_check_true)

def state8133_1053 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,8,7)],[0,2,3,4,5,6],329367552⟩

theorem verified8133_1053 : state8133_1053.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1053 (by kernel_check_true)

def state8133_1054 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,5,7)],[0,2,3,4,5,6],311881728⟩

theorem verified8133_1054 : state8133_1054.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1054 (by kernel_check_true)

def state8133_1055 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,6,7)],[0,2,3,4,5,6],320360448⟩

theorem verified8133_1055 : state8133_1055.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1055 (by kernel_check_true)

def state8133_1056 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(7,10,7)],[0,2,3,4,5,6],313771008⟩

theorem verified8133_1056 : state8133_1056.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1056 (by kernel_check_true)

def state8133_1057 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,5,9)],[0,2,3,4,5,6],309583872⟩

theorem verified8133_1057 : state8133_1057.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1057 (by kernel_check_true)

def state8133_1058 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,8,9)],[0,2,3,4,5,6],321196032⟩

theorem verified8133_1058 : state8133_1058.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1058 (by kernel_check_true)

def state8133_1059 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,4,7)],[0,2,3,4,5,6],311881728⟩

theorem verified8133_1059 : state8133_1059.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1059 (by kernel_check_true)

def state8133_1060 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,3,7)],[0,2,3,4,5,6],311881728⟩

theorem verified8133_1060 : state8133_1060.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1060 (by kernel_check_true)

def state8133_1061 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,1,7)],[0,2,3,4,5,6],305891328⟩

theorem verified8133_1061 : state8133_1061.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1061 (by kernel_check_true)

def state8133_1062 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,2,7)],[0,2,3,4,5,6],311881728⟩

theorem verified8133_1062 : state8133_1062.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1062 (by kernel_check_true)

def state8133_1063 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,6,9)],[0,2,3,4,5,6],316674048⟩

theorem verified8133_1063 : state8133_1063.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1063 (by kernel_check_true)

def state8133_1064 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(7,10,9)],[0,2,3,4,5,6],314492928⟩

theorem verified8133_1064 : state8133_1064.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1064 (by kernel_check_true)

def state8133_1065 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,1,9)],[0,2,3,4,5,6],311857152⟩

theorem verified8133_1065 : state8133_1065.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1065 (by kernel_check_true)

def state8133_1066 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(7,3,9)],[0,2,3,4,5,6],309583872⟩

theorem verified8133_1066 : state8133_1066.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1066 (by kernel_check_true)

def state8133_1067 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,7),(2,0,2),(3,0,3)],[0,4,5,6],881037312⟩

theorem verified8133_1067 : state8133_1067.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1067 (by kernel_check_true)

def state8133_1068 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,9),(7,0,7),(2,0,2),(3,0,10)],[0,4,5,6],831049728⟩

theorem verified8133_1068 : state8133_1068.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1068 (by kernel_check_true)

def state8133_1069 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,7),(2,0,2),(3,0,5)],[0,4,5,6],830896128⟩

theorem verified8133_1069 : state8133_1069.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1069 (by kernel_check_true)

def state8133_1070 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,7),(2,0,2),(3,0,6)],[0,4,5,6],832770048⟩

theorem verified8133_1070 : state8133_1070.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1070 (by kernel_check_true)

def state8133_1071 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,7),(2,0,2),(3,0,8)],[0,4,5,6],828592128⟩

theorem verified8133_1071 : state8133_1071.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1071 (by kernel_check_true)

def state8133_1072 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,7),(2,0,2),(3,0,1)],[0,4,5,6],816918528⟩

theorem verified8133_1072 : state8133_1072.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1072 (by kernel_check_true)

def state8133_1073 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,7),(2,0,2),(3,0,7)],[0,4,5,6],824598528⟩

theorem verified8133_1073 : state8133_1073.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1073 (by kernel_check_true)

def state8133_1074 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,2)],[0,3,4,5,6],664461312⟩

private def saved8133_1074 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1067 verified8133_1067 (
    PriceSearch.Saved.insert state8133_1068 verified8133_1068 (
    PriceSearch.Saved.insert state8133_1069 verified8133_1069 (
    PriceSearch.Saved.insert state8133_1070 verified8133_1070 (
    PriceSearch.Saved.insert state8133_1071 verified8133_1071 (
    PriceSearch.Saved.insert state8133_1072 verified8133_1072 (
    PriceSearch.Saved.insert state8133_1073 verified8133_1073 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))

theorem verified8133_1074 : state8133_1074.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1074 state8133_1074 (by kernel_check_true)

def state8133_1075 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,7),(2,0,10)],[0,3,4,5,6],611801088⟩

theorem verified8133_1075 : state8133_1075.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1075 (by kernel_check_true)

def state8133_1076 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,4)],[0,3,4,5,6],612292608⟩

theorem verified8133_1076 : state8133_1076.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1076 (by kernel_check_true)

def state8133_1077 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,8)],[0,3,4,5,6],608575488⟩

theorem verified8133_1077 : state8133_1077.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1077 (by kernel_check_true)

def state8133_1078 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,6)],[0,3,4,5,6],609828864⟩

theorem verified8133_1078 : state8133_1078.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1078 (by kernel_check_true)

def state8133_1079 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,7)],[0,3,4,5,6],608421888⟩

theorem verified8133_1079 : state8133_1079.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1079 (by kernel_check_true)

def state8133_1080 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,1)],[0,3,4,5,6],608698368⟩

theorem verified8133_1080 : state8133_1080.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1080 (by kernel_check_true)

def state8133_1081 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,9)],[0,3,4,5,6],595918848⟩

theorem verified8133_1081 : state8133_1081.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1081 (by kernel_check_true)

def state8133_1082 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,3)],[0,3,4,5,6],594167808⟩

theorem verified8133_1082 : state8133_1082.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1082 (by kernel_check_true)

def state8133_1083 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,0,5)],[0,3,4,5,6],595949568⟩

theorem verified8133_1083 : state8133_1083.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1083 (by kernel_check_true)

def state8133_1084 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,7),(2,10,2)],[0,3,4,5,6],559623168⟩

theorem verified8133_1084 : state8133_1084.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1084 (by kernel_check_true)

def state8133_1085 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,9,2)],[0,3,4,5,6],555614208⟩

theorem verified8133_1085 : state8133_1085.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1085 (by kernel_check_true)

def state8133_1086 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,1,2)],[0,3,4,5,6],554723328⟩

theorem verified8133_1086 : state8133_1086.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1086 (by kernel_check_true)

def state8133_1087 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(2,3,2)],[0,3,4,5,6],559362048⟩

theorem verified8133_1087 : state8133_1087.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1087 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_1088 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,9),(2,0,2)],[0,3,4,5,6],636813312⟩

theorem verified8133_1088 : state8133_1088.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1088 (by kernel_check_true)

def state8133_1089 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,9),(2,0,7)],[0,3,4,5,6],607807488⟩

theorem verified8133_1089 : state8133_1089.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1089 (by kernel_check_true)

def state8133_1090 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,9),(2,0,1)],[0,3,4,5,6],600219648⟩

theorem verified8133_1090 : state8133_1090.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1090 (by kernel_check_true)

def state8133_1091 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,9),(2,0,6)],[0,3,4,5,6],595673088⟩

theorem verified8133_1091 : state8133_1091.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1091 (by kernel_check_true)

def state8133_1092 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,9),(2,0,10)],[0,3,4,5,6],596333568⟩

theorem verified8133_1092 : state8133_1092.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1092 (by kernel_check_true)

def state8133_1093 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,9),(2,0,8)],[0,3,4,5,6],596871168⟩

theorem verified8133_1093 : state8133_1093.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1093 (by kernel_check_true)

def state8133_1094 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,10),(2,0,2)],[0,3,4,5,6],621001728⟩

theorem verified8133_1094 : state8133_1094.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1094 (by kernel_check_true)

def state8133_1095 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,9),(7,0,10),(2,0,11)],[0,3,4,5,6],570322944⟩

theorem verified8133_1095 : state8133_1095.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1095 (by kernel_check_true)

def state8133_1096 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,10),(2,0,7)],[0,3,4,5,6],578801664⟩

theorem verified8133_1096 : state8133_1096.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1096 (by kernel_check_true)

def state8133_1097 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,10),(2,0,8)],[0,3,4,5,6],571981824⟩

theorem verified8133_1097 : state8133_1097.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1097 (by kernel_check_true)

def state8133_1098 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,10),(2,0,10)],[0,3,4,5,6],559140864⟩

theorem verified8133_1098 : state8133_1098.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1098 (by kernel_check_true)

def state8133_1099 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,2),(2,0,2)],[0,3,4,5,6],613398528⟩

theorem verified8133_1099 : state8133_1099.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1099 (by kernel_check_true)

def state8133_1100 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,2),(2,0,10)],[0,3,4,5,6],572411904⟩

theorem verified8133_1100 : state8133_1100.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1100 (by kernel_check_true)

def state8133_1101 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,3),(2,0,2)],[0,3,4,5,6],619911168⟩

theorem verified8133_1101 : state8133_1101.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1101 (by kernel_check_true)

def state8133_1102 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,3),(2,0,6)],[0,3,4,5,6],571121664⟩

theorem verified8133_1102 : state8133_1102.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1102 (by kernel_check_true)

def state8133_1103 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,4),(2,0,2)],[0,3,4,5,6],618743808⟩

theorem verified8133_1103 : state8133_1103.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1103 (by kernel_check_true)

def state8133_1104 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,4),(2,0,10)],[0,3,4,5,6],567619584⟩

theorem verified8133_1104 : state8133_1104.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1104 (by kernel_check_true)

def state8133_1105 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,5),(2,0,2)],[0,3,4,5,6],611063808⟩

theorem verified8133_1105 : state8133_1105.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1105 (by kernel_check_true)

def state8133_1106 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,0,10)],[0,2,3,4,5,6],399771648⟩

private def saved8133_1106 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1094 verified8133_1094 (
    PriceSearch.Saved.insert state8133_1095 verified8133_1095 (
    PriceSearch.Saved.insert state8133_1096 verified8133_1096 (
    PriceSearch.Saved.insert state8133_1097 verified8133_1097 (
    PriceSearch.Saved.insert state8133_1098 verified8133_1098 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_1106 : state8133_1106.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1106 state8133_1106 (by kernel_check_true)

def state8133_1107 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,3)],[0,2,3,4,5,6],400601088⟩

private def saved8133_1107 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1101 verified8133_1101 (
    PriceSearch.Saved.insert state8133_1102 verified8133_1102 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_1107 : state8133_1107.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1107 state8133_1107 (by kernel_check_true)

def state8133_1108 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,6)],[0,2,3,4,5,6],382943232⟩

theorem verified8133_1108 : state8133_1108.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1108 (by kernel_check_true)

def state8133_1109 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,2)],[0,2,3,4,5,6],400601088⟩

private def saved8133_1109 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1099 verified8133_1099 (
    PriceSearch.Saved.insert state8133_1100 verified8133_1100 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_1109 : state8133_1109.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1109 state8133_1109 (by kernel_check_true)

def state8133_1110 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,4)],[0,2,3,4,5,6],400601088⟩

private def saved8133_1110 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1103 verified8133_1103 (
    PriceSearch.Saved.insert state8133_1104 verified8133_1104 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_1110 : state8133_1110.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1110 state8133_1110 (by kernel_check_true)

def state8133_1111 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,7)],[0,2,3,4,5,6],438607872⟩

private def saved8133_1111 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1074 verified8133_1074 (
    PriceSearch.Saved.insert state8133_1075 verified8133_1075 (
    PriceSearch.Saved.insert state8133_1076 verified8133_1076 (
    PriceSearch.Saved.insert state8133_1077 verified8133_1077 (
    PriceSearch.Saved.insert state8133_1078 verified8133_1078 (
    PriceSearch.Saved.insert state8133_1079 verified8133_1079 (
    PriceSearch.Saved.insert state8133_1080 verified8133_1080 (
    PriceSearch.Saved.insert state8133_1081 verified8133_1081 (
    PriceSearch.Saved.insert state8133_1082 verified8133_1082 (
    PriceSearch.Saved.insert state8133_1083 verified8133_1083 (
    PriceSearch.Saved.insert state8133_1084 verified8133_1084 (
    PriceSearch.Saved.insert state8133_1085 verified8133_1085 (
    PriceSearch.Saved.insert state8133_1086 verified8133_1086 (
    PriceSearch.Saved.insert state8133_1087 verified8133_1087 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))))))

theorem verified8133_1111 : state8133_1111.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1111 state8133_1111 (by kernel_check_true)

def state8133_1112 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,9)],[0,2,3,4,5,6],419561472⟩

private def saved8133_1112 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1088 verified8133_1088 (
    PriceSearch.Saved.insert state8133_1089 verified8133_1089 (
    PriceSearch.Saved.insert state8133_1090 verified8133_1090 (
    PriceSearch.Saved.insert state8133_1091 verified8133_1091 (
    PriceSearch.Saved.insert state8133_1092 verified8133_1092 (
    PriceSearch.Saved.insert state8133_1093 verified8133_1093 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_1112 : state8133_1112.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1112 state8133_1112 (by kernel_check_true)

def state8133_1113 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,5)],[0,2,3,4,5,6],400601088⟩

private def saved8133_1113 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1105 verified8133_1105 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1113 : state8133_1113.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1113 state8133_1113 (by kernel_check_true)

def state8133_1114 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,1)],[0,2,3,4,5,6],388743168⟩

theorem verified8133_1114 : state8133_1114.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1114 (by kernel_check_true)

def state8133_1115 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,8)],[0,2,3,4,5,6],371933184⟩

theorem verified8133_1115 : state8133_1115.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1115 (by kernel_check_true)

def state8133_1116 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,7)],[0,2,3,4,5,6],319807488⟩

theorem verified8133_1116 : state8133_1116.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1116 (by kernel_check_true)

def state8133_1117 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,7)],[0,2,3,4,5,6],329515008⟩

theorem verified8133_1117 : state8133_1117.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1117 (by kernel_check_true)

def state8133_1118 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,5,7)],[0,2,3,4,5,6],314953728⟩

theorem verified8133_1118 : state8133_1118.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1118 (by kernel_check_true)

def state8133_1119 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,2,7)],[0,2,3,4,5,6],314953728⟩

theorem verified8133_1119 : state8133_1119.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1119 (by kernel_check_true)

def state8133_1120 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,7)],[0,2,3,4,5,6],314953728⟩

theorem verified8133_1120 : state8133_1120.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1120 (by kernel_check_true)

def state8133_1121 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,9)],[0,2,3,4,5,6],327892992⟩

theorem verified8133_1121 : state8133_1121.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1121 (by kernel_check_true)

def state8133_1122 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,3,7)],[0,2,3,4,5,6],314953728⟩

theorem verified8133_1122 : state8133_1122.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1122 (by kernel_check_true)

def state8133_1123 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,6,7)],[0,2,3,4,5,6],324009984⟩

theorem verified8133_1123 : state8133_1123.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1123 (by kernel_check_true)

def state8133_1124 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,1,7)],[0,2,3,4,5,6],313663488⟩

theorem verified8133_1124 : state8133_1124.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1124 (by kernel_check_true)

def state8133_1125 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,5,9)],[0,2,3,4,5,6],309301248⟩

theorem verified8133_1125 : state8133_1125.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1125 (by kernel_check_true)

def state8133_1126 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,9)],[0,2,3,4,5,6],316274688⟩

theorem verified8133_1126 : state8133_1126.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1126 (by kernel_check_true)

def state8133_1127 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,1,9)],[0,2,3,4,5,6],321159168⟩

theorem verified8133_1127 : state8133_1127.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1127 (by kernel_check_true)

def state8133_1128 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,8,10)],[0,2,3,4,5,6],299378688⟩

theorem verified8133_1128 : state8133_1128.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1128 (by kernel_check_true)

def state8133_1129 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,6,10)],[0,2,3,4,5,6],282230784⟩

theorem verified8133_1129 : state8133_1129.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1129 (by kernel_check_true)

def state8133_1130 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,2,9)],[0,2,3,4,5,6],309301248⟩

theorem verified8133_1130 : state8133_1130.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1130 (by kernel_check_true)

def state8133_1131 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,3,9)],[0,2,3,4,5,6],309301248⟩

theorem verified8133_1131 : state8133_1131.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1131 (by kernel_check_true)

def state8133_1132 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,9)],[0,2,3,4,5,6],309301248⟩

theorem verified8133_1132 : state8133_1132.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1132 (by kernel_check_true)

def state8133_1133 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,6,9)],[0,2,3,4,5,6],324108288⟩

theorem verified8133_1133 : state8133_1133.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1133 (by kernel_check_true)

def state8133_1134 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,1)],[0,2,3,4,5,6],294709248⟩

theorem verified8133_1134 : state8133_1134.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1134 (by kernel_check_true)

def state8133_1135 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,2)],[0,2,3,4,5,6],296306688⟩

theorem verified8133_1135 : state8133_1135.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1135 (by kernel_check_true)

def state8133_1136 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,3)],[0,2,3,4,5,6],296306688⟩

theorem verified8133_1136 : state8133_1136.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1136 (by kernel_check_true)

def state8133_1137 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,4)],[0,2,3,4,5,6],296306688⟩

theorem verified8133_1137 : state8133_1137.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1137 (by kernel_check_true)

def state8133_1138 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,5)],[0,2,3,4,5,6],296306688⟩

theorem verified8133_1138 : state8133_1138.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1138 (by kernel_check_true)

def state8133_1139 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,6)],[0,2,3,4,5,6],281561088⟩

theorem verified8133_1139 : state8133_1139.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1139 (by kernel_check_true)

def state8133_1140 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,6,1)],[0,2,3,4,5,6],283951104⟩

theorem verified8133_1140 : state8133_1140.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1140 (by kernel_check_true)

def state8133_1141 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,9),(7,10,11)],[0,2,3,4,5,6],272769024⟩

theorem verified8133_1141 : state8133_1141.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1141 (by kernel_check_true)

def state8133_1142 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,6,2)],[0,2,3,4,5,6],281493504⟩

theorem verified8133_1142 : state8133_1142.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1142 (by kernel_check_true)

def state8133_1143 : PriceSearch.SearchPosition := ⟨5,11,[(1,10,1),(7,0,7),(2,0,2)],[0,3,4,5,6],621023232⟩

theorem verified8133_1143 : state8133_1143.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1143 (by kernel_check_true)

def state8133_1144 : PriceSearch.SearchPosition := ⟨5,12,[(1,10,1),(7,0,7),(2,0,11)],[0,3,4,5,6],567324672⟩

theorem verified8133_1144 : state8133_1144.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1144 (by kernel_check_true)

def state8133_1145 : PriceSearch.SearchPosition := ⟨5,11,[(1,10,1),(7,0,7),(2,0,7)],[0,3,4,5,6],564959232⟩

theorem verified8133_1145 : state8133_1145.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1145 (by kernel_check_true)

def state8133_1146 : PriceSearch.SearchPosition := ⟨5,11,[(1,10,1),(7,0,7),(2,0,8)],[0,3,4,5,6],567211008⟩

theorem verified8133_1146 : state8133_1146.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1146 (by kernel_check_true)

def state8133_1147 : PriceSearch.SearchPosition := ⟨5,11,[(1,10,1),(7,0,7),(2,0,10)],[0,3,4,5,6],564492288⟩

theorem verified8133_1147 : state8133_1147.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1147 (by kernel_check_true)

def state8133_1148 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,1),(7,0,7)],[0,2,3,4,5,6],390531072⟩

private def saved8133_1148 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1143 verified8133_1143 (
    PriceSearch.Saved.insert state8133_1144 verified8133_1144 (
    PriceSearch.Saved.insert state8133_1145 verified8133_1145 (
    PriceSearch.Saved.insert state8133_1146 verified8133_1146 (
    PriceSearch.Saved.insert state8133_1147 verified8133_1147 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_1148 : state8133_1148.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1148 state8133_1148 (by kernel_check_true)

def state8133_1149 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,1),(7,0,9)],[0,2,3,4,5,6],372406272⟩

theorem verified8133_1149 : state8133_1149.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1149 (by kernel_check_true)

def state8133_1150 : PriceSearch.SearchPosition := ⟨6,12,[(1,10,1),(7,0,11)],[0,2,3,4,5,6],350011392⟩

theorem verified8133_1150 : state8133_1150.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1150 (by kernel_check_true)

def state8133_1151 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,1),(7,0,10)],[0,2,3,4,5,6],347707392⟩

theorem verified8133_1151 : state8133_1151.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1151 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_1152 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,1),(7,0,1)],[0,2,3,4,5,6],348874752⟩

theorem verified8133_1152 : state8133_1152.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1152 (by kernel_check_true)

def state8133_1153 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,1),(7,0,2)],[0,2,3,4,5,6],347246592⟩

theorem verified8133_1153 : state8133_1153.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1153 (by kernel_check_true)

def state8133_1154 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,1),(7,0,6)],[0,2,3,4,5,6],342177792⟩

theorem verified8133_1154 : state8133_1154.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1154 (by kernel_check_true)

def state8133_1155 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,1),(7,0,3)],[0,2,3,4,5,6],347246592⟩

theorem verified8133_1155 : state8133_1155.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1155 (by kernel_check_true)

def state8133_1156 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,1),(7,0,4)],[0,2,3,4,5,6],347246592⟩

theorem verified8133_1156 : state8133_1156.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1156 (by kernel_check_true)

def state8133_1157 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,1),(6,0,6),(7,0,7)],[0,2,3,4,5],605786112⟩

theorem verified8133_1157 : state8133_1157.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1157 (by kernel_check_true)

def state8133_1158 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(6,0,6)],[0,2,3,4,5,7],393142272⟩

private def saved8133_1158 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1157 verified8133_1157 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1158 : state8133_1158.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1158 state8133_1158 (by kernel_check_true)

def state8133_1159 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(6,0,5)],[0,2,3,4,5,7],336617472⟩

theorem verified8133_1159 : state8133_1159.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1159 (by kernel_check_true)

def state8133_1160 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,1),(6,0,10)],[0,2,3,4,5,7],339474432⟩

theorem verified8133_1160 : state8133_1160.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1160 (by kernel_check_true)

def state8133_1161 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(6,0,8)],[0,2,3,4,5,7],338890752⟩

theorem verified8133_1161 : state8133_1161.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1161 (by kernel_check_true)

def state8133_1162 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(6,0,2)],[0,2,3,4,5,7],336617472⟩

theorem verified8133_1162 : state8133_1162.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1162 (by kernel_check_true)

def state8133_1163 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(6,0,3)],[0,2,3,4,5,7],336617472⟩

theorem verified8133_1163 : state8133_1163.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1163 (by kernel_check_true)

def state8133_1164 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(6,0,4)],[0,2,3,4,5,7],336617472⟩

theorem verified8133_1164 : state8133_1164.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1164 (by kernel_check_true)

def state8133_1165 : PriceSearch.SearchPosition := ⟨5,10,[(1,7,1),(6,0,6),(7,0,7)],[0,2,3,4,5],619364352⟩

theorem verified8133_1165 : state8133_1165.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1165 (by kernel_check_true)

def state8133_1166 : PriceSearch.SearchPosition := ⟨5,10,[(1,7,1),(6,0,6),(7,0,9)],[0,2,3,4,5],598351872⟩

theorem verified8133_1166 : state8133_1166.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1166 (by kernel_check_true)

def state8133_1167 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(6,0,6)],[0,2,3,4,5,7],397320192⟩

private def saved8133_1167 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1165 verified8133_1165 (
    PriceSearch.Saved.insert state8133_1166 verified8133_1166 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_1167 : state8133_1167.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1167 state8133_1167 (by kernel_check_true)

def state8133_1168 : PriceSearch.SearchPosition := ⟨6,11,[(1,7,1),(6,0,10)],[0,2,3,4,5,7],350011392⟩

theorem verified8133_1168 : state8133_1168.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1168 (by kernel_check_true)

def state8133_1169 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(6,0,5)],[0,2,3,4,5,7],350441472⟩

theorem verified8133_1169 : state8133_1169.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1169 (by kernel_check_true)

def state8133_1170 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(6,0,3)],[0,2,3,4,5,7],350441472⟩

theorem verified8133_1170 : state8133_1170.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1170 (by kernel_check_true)

def state8133_1171 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(6,0,2)],[0,2,3,4,5,7],350441472⟩

theorem verified8133_1171 : state8133_1171.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1171 (by kernel_check_true)

def state8133_1172 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(6,0,4)],[0,2,3,4,5,7],350441472⟩

theorem verified8133_1172 : state8133_1172.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1172 (by kernel_check_true)

def state8133_1173 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(6,0,7)],[0,2,3,4,5,7],346079232⟩

theorem verified8133_1173 : state8133_1173.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1173 (by kernel_check_true)

def state8133_1174 : PriceSearch.SearchPosition := ⟨5,10,[(1,2,1),(6,0,6),(2,0,2)],[0,3,4,5,7],610455552⟩

theorem verified8133_1174 : state8133_1174.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1174 (by kernel_check_true)

def state8133_1175 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,1),(6,0,6)],[0,2,3,4,5,7],383311872⟩

private def saved8133_1175 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1174 verified8133_1174 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1175 : state8133_1175.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1175 state8133_1175 (by kernel_check_true)

def state8133_1176 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,1),(6,0,3)],[0,2,3,4,5,7],338583552⟩

theorem verified8133_1176 : state8133_1176.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1176 (by kernel_check_true)

def state8133_1177 : PriceSearch.SearchPosition := ⟨6,11,[(1,2,1),(6,0,10)],[0,2,3,4,5,7],336125952⟩

theorem verified8133_1177 : state8133_1177.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1177 (by kernel_check_true)

def state8133_1178 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,1),(6,0,4)],[0,2,3,4,5,7],338644992⟩

theorem verified8133_1178 : state8133_1178.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1178 (by kernel_check_true)

def state8133_1179 : PriceSearch.SearchPosition := ⟨5,10,[(1,3,1),(6,0,6),(2,0,2)],[0,3,4,5,7],617766912⟩

theorem verified8133_1179 : state8133_1179.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1179 (by kernel_check_true)

def state8133_1180 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,1),(6,0,6)],[0,2,3,4,5,7],383311872⟩

private def saved8133_1180 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1179 verified8133_1179 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1180 : state8133_1180.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1180 state8133_1180 (by kernel_check_true)

def state8133_1181 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,1),(6,0,2)],[0,2,3,4,5,7],338583552⟩

theorem verified8133_1181 : state8133_1181.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1181 (by kernel_check_true)

def state8133_1182 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,1),(6,0,5)],[0,2,3,4,5,7],338644992⟩

theorem verified8133_1182 : state8133_1182.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1182 (by kernel_check_true)

def state8133_1183 : PriceSearch.SearchPosition := ⟨6,11,[(1,3,1),(6,0,10)],[0,2,3,4,5,7],336125952⟩

theorem verified8133_1183 : state8133_1183.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1183 (by kernel_check_true)

def state8133_1184 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,1),(6,0,8)],[0,2,3,4,5,7],336863232⟩

theorem verified8133_1184 : state8133_1184.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1184 (by kernel_check_true)

def state8133_1185 : PriceSearch.SearchPosition := ⟨5,10,[(1,4,1),(6,0,6),(2,0,2)],[0,3,4,5,7],609288192⟩

theorem verified8133_1185 : state8133_1185.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1185 (by kernel_check_true)

def state8133_1186 : PriceSearch.SearchPosition := ⟨6,10,[(1,4,1),(6,0,6)],[0,2,3,4,5,7],383311872⟩

private def saved8133_1186 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1185 verified8133_1185 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1186 : state8133_1186.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1186 state8133_1186 (by kernel_check_true)

def state8133_1187 : PriceSearch.SearchPosition := ⟨6,11,[(1,4,1),(6,0,10)],[0,2,3,4,5,7],336125952⟩

theorem verified8133_1187 : state8133_1187.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1187 (by kernel_check_true)

def state8133_1188 : PriceSearch.SearchPosition := ⟨6,10,[(1,4,1),(6,0,5)],[0,2,3,4,5,7],338583552⟩

theorem verified8133_1188 : state8133_1188.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1188 (by kernel_check_true)

def state8133_1189 : PriceSearch.SearchPosition := ⟨6,10,[(1,4,1),(6,0,2)],[0,2,3,4,5,7],338644992⟩

theorem verified8133_1189 : state8133_1189.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1189 (by kernel_check_true)

def state8133_1190 : PriceSearch.SearchPosition := ⟨5,10,[(1,5,1),(6,0,6),(2,0,2)],[0,3,4,5,7],609964032⟩

theorem verified8133_1190 : state8133_1190.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1190 (by kernel_check_true)

def state8133_1191 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,1),(6,0,6)],[0,2,3,4,5,7],383311872⟩

private def saved8133_1191 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1190 verified8133_1190 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1191 : state8133_1191.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1191 state8133_1191 (by kernel_check_true)

def state8133_1192 : PriceSearch.SearchPosition := ⟨6,11,[(1,5,1),(6,0,10)],[0,2,3,4,5,7],336125952⟩

theorem verified8133_1192 : state8133_1192.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1192 (by kernel_check_true)

def state8133_1193 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,1),(6,0,4)],[0,2,3,4,5,7],338583552⟩

theorem verified8133_1193 : state8133_1193.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1193 (by kernel_check_true)

def state8133_1194 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,1),(6,0,3)],[0,2,3,4,5,7],338644992⟩

theorem verified8133_1194 : state8133_1194.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1194 (by kernel_check_true)

def state8133_1195 : PriceSearch.SearchPosition := ⟨5,10,[(1,6,1),(6,0,6),(2,0,2)],[0,3,4,5,7],614879232⟩

theorem verified8133_1195 : state8133_1195.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1195 (by kernel_check_true)

def state8133_1196 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,1),(6,0,6)],[0,2,3,4,5,7],387612672⟩

private def saved8133_1196 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1195 verified8133_1195 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_1196 : state8133_1196.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1196 state8133_1196 (by kernel_check_true)

def state8133_1197 : PriceSearch.SearchPosition := ⟨6,11,[(1,6,1),(6,0,10)],[0,2,3,4,5,7],339965952⟩

theorem verified8133_1197 : state8133_1197.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1197 (by kernel_check_true)

def state8133_1198 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,1),(6,0,7)],[0,2,3,4,5,7],335695872⟩

theorem verified8133_1198 : state8133_1198.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1198 (by kernel_check_true)

def state8133_1199 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,1),(6,0,3)],[0,2,3,4,5,7],337231872⟩

theorem verified8133_1199 : state8133_1199.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1199 (by kernel_check_true)

def state8133_1200 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,1),(6,0,5)],[0,2,3,4,5,7],337231872⟩

theorem verified8133_1200 : state8133_1200.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1200 (by kernel_check_true)

def state8133_1201 : PriceSearch.SearchPosition := ⟨6,10,[(1,8,1),(6,0,6)],[0,2,3,4,5,7],375693312⟩

theorem verified8133_1201 : state8133_1201.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1201 (by kernel_check_true)

def state8133_1202 : PriceSearch.SearchPosition := ⟨6,11,[(1,8,1),(6,0,10)],[0,2,3,4,5,7],334497792⟩

theorem verified8133_1202 : state8133_1202.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1202 (by kernel_check_true)

def state8133_1203 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,4)],[0,2,3,4,5,6,7],222216192⟩

private def saved8133_1203 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0873 verified8133_0873 (
    PriceSearch.Saved.insert state8133_0874 verified8133_0874 (
    PriceSearch.Saved.insert state8133_0875 verified8133_0875 (
    PriceSearch.Saved.insert state8133_0876 verified8133_0876 (
    PriceSearch.Saved.insert state8133_0877 verified8133_0877 (
    PriceSearch.Saved.insert state8133_0878 verified8133_0878 (
    PriceSearch.Saved.insert state8133_0879 verified8133_0879 (
    PriceSearch.Saved.insert state8133_0880 verified8133_0880 (
    PriceSearch.Saved.insert state8133_0881 verified8133_0881 (
    PriceSearch.Saved.insert state8133_0882 verified8133_0882 (
    PriceSearch.Saved.insert state8133_0883 verified8133_0883 (
    PriceSearch.Saved.insert state8133_0884 verified8133_0884 (
    PriceSearch.Saved.insert state8133_0885 verified8133_0885 (
    PriceSearch.Saved.insert state8133_0886 verified8133_0886 (
    PriceSearch.Saved.insert state8133_0887 verified8133_0887 (
    PriceSearch.Saved.insert state8133_0888 verified8133_0888 (
    PriceSearch.Saved.insert state8133_0889 verified8133_0889 (
    PriceSearch.Saved.insert state8133_0890 verified8133_0890 (
    PriceSearch.Saved.insert state8133_0891 verified8133_0891 (
    PriceSearch.Saved.insert state8133_0892 verified8133_0892 (
    PriceSearch.Saved.insert state8133_0893 verified8133_0893 (
    PriceSearch.Saved.insert state8133_0894 verified8133_0894 (
    PriceSearch.Saved.insert state8133_0895 verified8133_0895 (
    PriceSearch.Saved.insert state8133_0896 verified8133_0896 (
    PriceSearch.Saved.insert state8133_0897 verified8133_0897 (
    PriceSearch.Saved.insert state8133_0898 verified8133_0898 (
    PriceSearch.Saved.insert state8133_0899 verified8133_0899 (
    PriceSearch.Saved.insert state8133_0900 verified8133_0900 (
    PriceSearch.Saved.insert state8133_0901 verified8133_0901 (
    PriceSearch.Saved.insert state8133_0902 verified8133_0902 (
    PriceSearch.Saved.insert state8133_0903 verified8133_0903 (
    PriceSearch.Saved.insert state8133_0904 verified8133_0904 (
    PriceSearch.Saved.insert state8133_0905 verified8133_0905 (
    PriceSearch.Saved.insert state8133_0906 verified8133_0906 (
    PriceSearch.Saved.insert state8133_0907 verified8133_0907 (
    PriceSearch.Saved.insert state8133_0908 verified8133_0908 (
    PriceSearch.Saved.insert state8133_0909 verified8133_0909 (
    PriceSearch.Saved.insert state8133_0910 verified8133_0910 (
    PriceSearch.Saved.insert state8133_0911 verified8133_0911 (
    PriceSearch.Saved.insert state8133_0912 verified8133_0912 (
    PriceSearch.Saved.insert state8133_0913 verified8133_0913 (
    PriceSearch.Saved.insert state8133_0914 verified8133_0914 (
    PriceSearch.Saved.insert state8133_0915 verified8133_0915 (
    PriceSearch.Saved.insert state8133_0916 verified8133_0916 (
    PriceSearch.Saved.insert state8133_0917 verified8133_0917 (
    PriceSearch.Saved.insert state8133_0918 verified8133_0918 (
    PriceSearch.Saved.insert state8133_0919 verified8133_0919 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1203 : state8133_1203.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1203 state8133_1203 (by kernel_check_true)

def state8133_1204 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,5)],[0,2,3,4,5,6,7],222216192⟩

private def saved8133_1204 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0974 verified8133_0974 (
    PriceSearch.Saved.insert state8133_0975 verified8133_0975 (
    PriceSearch.Saved.insert state8133_0976 verified8133_0976 (
    PriceSearch.Saved.insert state8133_0977 verified8133_0977 (
    PriceSearch.Saved.insert state8133_0978 verified8133_0978 (
    PriceSearch.Saved.insert state8133_0979 verified8133_0979 (
    PriceSearch.Saved.insert state8133_0980 verified8133_0980 (
    PriceSearch.Saved.insert state8133_0981 verified8133_0981 (
    PriceSearch.Saved.insert state8133_0982 verified8133_0982 (
    PriceSearch.Saved.insert state8133_0983 verified8133_0983 (
    PriceSearch.Saved.insert state8133_0984 verified8133_0984 (
    PriceSearch.Saved.insert state8133_0985 verified8133_0985 (
    PriceSearch.Saved.insert state8133_0986 verified8133_0986 (
    PriceSearch.Saved.insert state8133_0987 verified8133_0987 (
    PriceSearch.Saved.insert state8133_0988 verified8133_0988 (
    PriceSearch.Saved.insert state8133_0989 verified8133_0989 (
    PriceSearch.Saved.insert state8133_0990 verified8133_0990 (
    PriceSearch.Saved.insert state8133_0991 verified8133_0991 (
    PriceSearch.Saved.insert state8133_0992 verified8133_0992 (
    PriceSearch.Saved.insert state8133_0993 verified8133_0993 (
    PriceSearch.Saved.insert state8133_0994 verified8133_0994 (
    PriceSearch.Saved.insert state8133_0995 verified8133_0995 (
    PriceSearch.Saved.insert state8133_0996 verified8133_0996 (
    PriceSearch.Saved.insert state8133_0997 verified8133_0997 (
    PriceSearch.Saved.insert state8133_0998 verified8133_0998 (
    PriceSearch.Saved.insert state8133_0999 verified8133_0999 (
    PriceSearch.Saved.insert state8133_1000 verified8133_1000 (
    PriceSearch.Saved.insert state8133_1001 verified8133_1001 (
    PriceSearch.Saved.insert state8133_1002 verified8133_1002 (
    PriceSearch.Saved.insert state8133_1003 verified8133_1003 (
    PriceSearch.Saved.insert state8133_1004 verified8133_1004 (
    PriceSearch.Saved.insert state8133_1005 verified8133_1005 (
    PriceSearch.Saved.insert state8133_1006 verified8133_1006 (
    PriceSearch.Saved.insert state8133_1007 verified8133_1007 (
    PriceSearch.Saved.insert state8133_1008 verified8133_1008 (
    PriceSearch.Saved.insert state8133_1009 verified8133_1009 (
    PriceSearch.Saved.insert state8133_1010 verified8133_1010 (
    PriceSearch.Saved.insert state8133_1011 verified8133_1011 (
    PriceSearch.Saved.insert state8133_1012 verified8133_1012 (
    PriceSearch.Saved.insert state8133_1013 verified8133_1013 (
    PriceSearch.Saved.insert state8133_1014 verified8133_1014 (
    PriceSearch.Saved.insert state8133_1015 verified8133_1015 (
    PriceSearch.Saved.insert state8133_1016 verified8133_1016 (
    PriceSearch.Saved.insert state8133_1017 verified8133_1017 (
    PriceSearch.Saved.insert state8133_1018 verified8133_1018 (
    PriceSearch.Saved.insert state8133_1019 verified8133_1019 (
    PriceSearch.Saved.insert state8133_1020 verified8133_1020 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1204 : state8133_1204.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1204 state8133_1204 (by kernel_check_true)

def state8133_1205 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,6)],[0,2,3,4,5,6,7],216686592⟩

private def saved8133_1205 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1043 verified8133_1043 (
    PriceSearch.Saved.insert state8133_1044 verified8133_1044 (
    PriceSearch.Saved.insert state8133_1045 verified8133_1045 (
    PriceSearch.Saved.insert state8133_1046 verified8133_1046 (
    PriceSearch.Saved.insert state8133_1047 verified8133_1047 (
    PriceSearch.Saved.insert state8133_1048 verified8133_1048 (
    PriceSearch.Saved.insert state8133_1049 verified8133_1049 (
    PriceSearch.Saved.insert state8133_1050 verified8133_1050 (
    PriceSearch.Saved.insert state8133_1051 verified8133_1051 (
    PriceSearch.Saved.insert state8133_1052 verified8133_1052 (
    PriceSearch.Saved.insert state8133_1053 verified8133_1053 (
    PriceSearch.Saved.insert state8133_1054 verified8133_1054 (
    PriceSearch.Saved.insert state8133_1055 verified8133_1055 (
    PriceSearch.Saved.insert state8133_1056 verified8133_1056 (
    PriceSearch.Saved.insert state8133_1057 verified8133_1057 (
    PriceSearch.Saved.insert state8133_1058 verified8133_1058 (
    PriceSearch.Saved.insert state8133_1059 verified8133_1059 (
    PriceSearch.Saved.insert state8133_1060 verified8133_1060 (
    PriceSearch.Saved.insert state8133_1061 verified8133_1061 (
    PriceSearch.Saved.insert state8133_1062 verified8133_1062 (
    PriceSearch.Saved.insert state8133_1063 verified8133_1063 (
    PriceSearch.Saved.insert state8133_1064 verified8133_1064 (
    PriceSearch.Saved.insert state8133_1065 verified8133_1065 (
    PriceSearch.Saved.insert state8133_1066 verified8133_1066 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))))))))))))))))

theorem verified8133_1205 : state8133_1205.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1205 state8133_1205 (by kernel_check_true)

def state8133_1206 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,8)],[0,2,3,4,5,6,7],228360192⟩

private def saved8133_1206 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0427 verified8133_0427 (
    PriceSearch.Saved.insert state8133_0428 verified8133_0428 (
    PriceSearch.Saved.insert state8133_0429 verified8133_0429 (
    PriceSearch.Saved.insert state8133_0430 verified8133_0430 (
    PriceSearch.Saved.insert state8133_0431 verified8133_0431 (
    PriceSearch.Saved.insert state8133_0432 verified8133_0432 (
    PriceSearch.Saved.insert state8133_0433 verified8133_0433 (
    PriceSearch.Saved.insert state8133_0434 verified8133_0434 (
    PriceSearch.Saved.insert state8133_0435 verified8133_0435 (
    PriceSearch.Saved.insert state8133_0436 verified8133_0436 (
    PriceSearch.Saved.insert state8133_0437 verified8133_0437 (
    PriceSearch.Saved.insert state8133_0438 verified8133_0438 (
    PriceSearch.Saved.insert state8133_0439 verified8133_0439 (
    PriceSearch.Saved.insert state8133_0440 verified8133_0440 (
    PriceSearch.Saved.insert state8133_0441 verified8133_0441 (
    PriceSearch.Saved.insert state8133_0442 verified8133_0442 (
    PriceSearch.Saved.insert state8133_0443 verified8133_0443 (
    PriceSearch.Saved.insert state8133_0444 verified8133_0444 (
    PriceSearch.Saved.insert state8133_0445 verified8133_0445 (
    PriceSearch.Saved.insert state8133_0446 verified8133_0446 (
    PriceSearch.Saved.insert state8133_0447 verified8133_0447 (
    PriceSearch.Saved.insert state8133_0448 verified8133_0448 (
    PriceSearch.Saved.insert state8133_0449 verified8133_0449 (
    PriceSearch.Saved.insert state8133_0450 verified8133_0450 (
    PriceSearch.Saved.insert state8133_0451 verified8133_0451 (
    PriceSearch.Saved.insert state8133_0452 verified8133_0452 (
    PriceSearch.Saved.insert state8133_0453 verified8133_0453 (
    PriceSearch.Saved.insert state8133_0454 verified8133_0454 (
    PriceSearch.Saved.insert state8133_0455 verified8133_0455 (
    PriceSearch.Saved.insert state8133_0456 verified8133_0456 (
    PriceSearch.Saved.insert state8133_0457 verified8133_0457 (
    PriceSearch.Saved.insert state8133_0458 verified8133_0458 (
    PriceSearch.Saved.insert state8133_0459 verified8133_0459 (
    PriceSearch.Saved.insert state8133_0460 verified8133_0460 (
    PriceSearch.Saved.insert state8133_0461 verified8133_0461 (
    PriceSearch.Saved.insert state8133_0462 verified8133_0462 (
    PriceSearch.Saved.insert state8133_0463 verified8133_0463 (
    PriceSearch.Saved.insert state8133_0464 verified8133_0464 (
    PriceSearch.Saved.insert state8133_0465 verified8133_0465 (
    PriceSearch.Saved.insert state8133_0466 verified8133_0466 (
    PriceSearch.Saved.insert state8133_0467 verified8133_0467 (
    PriceSearch.Saved.insert state8133_0468 verified8133_0468 (
    PriceSearch.Saved.insert state8133_0469 verified8133_0469 (
    PriceSearch.Saved.insert state8133_0470 verified8133_0470 (
    PriceSearch.Saved.insert state8133_0471 verified8133_0471 (
    PriceSearch.Saved.insert state8133_0472 verified8133_0472 (
    PriceSearch.Saved.insert state8133_0473 verified8133_0473 (
    PriceSearch.Saved.insert state8133_0474 verified8133_0474 (
    PriceSearch.Saved.insert state8133_0475 verified8133_0475 (
    PriceSearch.Saved.insert state8133_0476 verified8133_0476 (
    PriceSearch.Saved.insert state8133_0477 verified8133_0477 (
    PriceSearch.Saved.insert state8133_0478 verified8133_0478 (
    PriceSearch.Saved.insert state8133_0479 verified8133_0479 (
    PriceSearch.Saved.insert state8133_0480 verified8133_0480 (
    PriceSearch.Saved.insert state8133_0481 verified8133_0481 (
    PriceSearch.Saved.insert state8133_0482 verified8133_0482 (
    PriceSearch.Saved.insert state8133_0483 verified8133_0483 (
    PriceSearch.Saved.insert state8133_0484 verified8133_0484 (
    PriceSearch.Saved.insert state8133_0485 verified8133_0485 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1206 : state8133_1206.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1206 state8133_1206 (by kernel_check_true)

def state8133_1207 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],225411072⟩

private def saved8133_1207 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0576 verified8133_0576 (
    PriceSearch.Saved.insert state8133_0577 verified8133_0577 (
    PriceSearch.Saved.insert state8133_0578 verified8133_0578 (
    PriceSearch.Saved.insert state8133_0579 verified8133_0579 (
    PriceSearch.Saved.insert state8133_0580 verified8133_0580 (
    PriceSearch.Saved.insert state8133_0581 verified8133_0581 (
    PriceSearch.Saved.insert state8133_0582 verified8133_0582 (
    PriceSearch.Saved.insert state8133_0583 verified8133_0583 (
    PriceSearch.Saved.insert state8133_0584 verified8133_0584 (
    PriceSearch.Saved.insert state8133_0585 verified8133_0585 (
    PriceSearch.Saved.insert state8133_0586 verified8133_0586 (
    PriceSearch.Saved.insert state8133_0587 verified8133_0587 (
    PriceSearch.Saved.insert state8133_0588 verified8133_0588 (
    PriceSearch.Saved.insert state8133_0589 verified8133_0589 (
    PriceSearch.Saved.insert state8133_0590 verified8133_0590 (
    PriceSearch.Saved.insert state8133_0591 verified8133_0591 (
    PriceSearch.Saved.insert state8133_0592 verified8133_0592 (
    PriceSearch.Saved.insert state8133_0593 verified8133_0593 (
    PriceSearch.Saved.insert state8133_0594 verified8133_0594 (
    PriceSearch.Saved.insert state8133_0595 verified8133_0595 (
    PriceSearch.Saved.insert state8133_0596 verified8133_0596 (
    PriceSearch.Saved.insert state8133_0597 verified8133_0597 (
    PriceSearch.Saved.insert state8133_0598 verified8133_0598 (
    PriceSearch.Saved.insert state8133_0599 verified8133_0599 (
    PriceSearch.Saved.insert state8133_0600 verified8133_0600 (
    PriceSearch.Saved.insert state8133_0601 verified8133_0601 (
    PriceSearch.Saved.insert state8133_0602 verified8133_0602 (
    PriceSearch.Saved.insert state8133_0603 verified8133_0603 (
    PriceSearch.Saved.insert state8133_0604 verified8133_0604 (
    PriceSearch.Saved.insert state8133_0605 verified8133_0605 (
    PriceSearch.Saved.insert state8133_0606 verified8133_0606 (
    PriceSearch.Saved.insert state8133_0607 verified8133_0607 (
    PriceSearch.Saved.insert state8133_0608 verified8133_0608 (
    PriceSearch.Saved.insert state8133_0609 verified8133_0609 (
    PriceSearch.Saved.insert state8133_0610 verified8133_0610 (
    PriceSearch.Saved.insert state8133_0611 verified8133_0611 (
    PriceSearch.Saved.insert state8133_0612 verified8133_0612 (
    PriceSearch.Saved.insert state8133_0613 verified8133_0613 (
    PriceSearch.Saved.insert state8133_0614 verified8133_0614 (
    PriceSearch.Saved.insert state8133_0615 verified8133_0615 (
    PriceSearch.Saved.insert state8133_0616 verified8133_0616 (
    PriceSearch.Saved.insert state8133_0617 verified8133_0617 (
    PriceSearch.Saved.insert state8133_0618 verified8133_0618 (
    PriceSearch.Saved.insert state8133_0619 verified8133_0619 (
    PriceSearch.Saved.insert state8133_0620 verified8133_0620 (
    PriceSearch.Saved.insert state8133_0621 verified8133_0621 (
    PriceSearch.Saved.insert state8133_0622 verified8133_0622 (
    PriceSearch.Saved.insert state8133_0623 verified8133_0623 (
    PriceSearch.Saved.insert state8133_0624 verified8133_0624 (
    PriceSearch.Saved.insert state8133_0625 verified8133_0625 (
    PriceSearch.Saved.insert state8133_0626 verified8133_0626 (
    PriceSearch.Saved.insert state8133_0627 verified8133_0627 (
    PriceSearch.Saved.insert state8133_0628 verified8133_0628 (
    PriceSearch.Saved.insert state8133_0629 verified8133_0629 (
    PriceSearch.Saved.insert state8133_0630 verified8133_0630 (
    PriceSearch.Saved.insert state8133_0631 verified8133_0631 (
    PriceSearch.Saved.insert state8133_0632 verified8133_0632 (
    PriceSearch.Saved.insert state8133_0633 verified8133_0633 (
    PriceSearch.Saved.insert state8133_0634 verified8133_0634 (
    PriceSearch.Saved.insert state8133_0635 verified8133_0635 (
    PriceSearch.Saved.insert state8133_0636 verified8133_0636 (
    PriceSearch.Saved.insert state8133_0637 verified8133_0637 (
    PriceSearch.Saved.insert state8133_0638 verified8133_0638 (
    PriceSearch.Saved.insert state8133_0639 verified8133_0639 (
    PriceSearch.Saved.insert state8133_0640 verified8133_0640 (
    PriceSearch.Saved.insert state8133_0641 verified8133_0641 (
    PriceSearch.Saved.insert state8133_0642 verified8133_0642 (
    PriceSearch.Saved.insert state8133_0643 verified8133_0643 (
    PriceSearch.Saved.insert state8133_0644 verified8133_0644 (
    PriceSearch.Saved.insert state8133_0645 verified8133_0645 (
    PriceSearch.Saved.insert state8133_0646 verified8133_0646 (
    PriceSearch.Saved.insert state8133_0647 verified8133_0647 (
    PriceSearch.Saved.insert state8133_0648 verified8133_0648 (
    PriceSearch.Saved.insert state8133_0649 verified8133_0649 (
    PriceSearch.Saved.insert state8133_0650 verified8133_0650 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1207 : state8133_1207.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1207 state8133_1207 (by kernel_check_true)

def state8133_1208 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,2)],[0,2,3,4,5,6,7],222216192⟩

private def saved8133_1208 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0693 verified8133_0693 (
    PriceSearch.Saved.insert state8133_0694 verified8133_0694 (
    PriceSearch.Saved.insert state8133_0695 verified8133_0695 (
    PriceSearch.Saved.insert state8133_0696 verified8133_0696 (
    PriceSearch.Saved.insert state8133_0697 verified8133_0697 (
    PriceSearch.Saved.insert state8133_0698 verified8133_0698 (
    PriceSearch.Saved.insert state8133_0699 verified8133_0699 (
    PriceSearch.Saved.insert state8133_0700 verified8133_0700 (
    PriceSearch.Saved.insert state8133_0701 verified8133_0701 (
    PriceSearch.Saved.insert state8133_0702 verified8133_0702 (
    PriceSearch.Saved.insert state8133_0703 verified8133_0703 (
    PriceSearch.Saved.insert state8133_0704 verified8133_0704 (
    PriceSearch.Saved.insert state8133_0705 verified8133_0705 (
    PriceSearch.Saved.insert state8133_0706 verified8133_0706 (
    PriceSearch.Saved.insert state8133_0707 verified8133_0707 (
    PriceSearch.Saved.insert state8133_0708 verified8133_0708 (
    PriceSearch.Saved.insert state8133_0709 verified8133_0709 (
    PriceSearch.Saved.insert state8133_0710 verified8133_0710 (
    PriceSearch.Saved.insert state8133_0711 verified8133_0711 (
    PriceSearch.Saved.insert state8133_0712 verified8133_0712 (
    PriceSearch.Saved.insert state8133_0713 verified8133_0713 (
    PriceSearch.Saved.insert state8133_0714 verified8133_0714 (
    PriceSearch.Saved.insert state8133_0715 verified8133_0715 (
    PriceSearch.Saved.insert state8133_0716 verified8133_0716 (
    PriceSearch.Saved.insert state8133_0717 verified8133_0717 (
    PriceSearch.Saved.insert state8133_0718 verified8133_0718 (
    PriceSearch.Saved.insert state8133_0719 verified8133_0719 (
    PriceSearch.Saved.insert state8133_0720 verified8133_0720 (
    PriceSearch.Saved.insert state8133_0721 verified8133_0721 (
    PriceSearch.Saved.insert state8133_0722 verified8133_0722 (
    PriceSearch.Saved.insert state8133_0723 verified8133_0723 (
    PriceSearch.Saved.insert state8133_0724 verified8133_0724 (
    PriceSearch.Saved.insert state8133_0725 verified8133_0725 (
    PriceSearch.Saved.insert state8133_0726 verified8133_0726 (
    PriceSearch.Saved.insert state8133_0727 verified8133_0727 (
    PriceSearch.Saved.insert state8133_0728 verified8133_0728 (
    PriceSearch.Saved.insert state8133_0729 verified8133_0729 (
    PriceSearch.Saved.insert state8133_0730 verified8133_0730 (
    PriceSearch.Saved.insert state8133_0731 verified8133_0731 (
    PriceSearch.Saved.insert state8133_0732 verified8133_0732 (
    PriceSearch.Saved.insert state8133_0733 verified8133_0733 (
    PriceSearch.Saved.insert state8133_0734 verified8133_0734 (
    PriceSearch.Saved.insert state8133_0735 verified8133_0735 (
    PriceSearch.Saved.insert state8133_0736 verified8133_0736 (
    PriceSearch.Saved.insert state8133_0737 verified8133_0737 (
    PriceSearch.Saved.insert state8133_0738 verified8133_0738 (
    PriceSearch.Saved.insert state8133_0739 verified8133_0739 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1208 : state8133_1208.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1208 state8133_1208 (by kernel_check_true)

def state8133_1209 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],213860352⟩

private def saved8133_1209 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1106 verified8133_1106 (
    PriceSearch.Saved.insert state8133_1107 verified8133_1107 (
    PriceSearch.Saved.insert state8133_1108 verified8133_1108 (
    PriceSearch.Saved.insert state8133_1109 verified8133_1109 (
    PriceSearch.Saved.insert state8133_1110 verified8133_1110 (
    PriceSearch.Saved.insert state8133_1111 verified8133_1111 (
    PriceSearch.Saved.insert state8133_1112 verified8133_1112 (
    PriceSearch.Saved.insert state8133_1113 verified8133_1113 (
    PriceSearch.Saved.insert state8133_1114 verified8133_1114 (
    PriceSearch.Saved.insert state8133_1115 verified8133_1115 (
    PriceSearch.Saved.insert state8133_1116 verified8133_1116 (
    PriceSearch.Saved.insert state8133_1117 verified8133_1117 (
    PriceSearch.Saved.insert state8133_1118 verified8133_1118 (
    PriceSearch.Saved.insert state8133_1119 verified8133_1119 (
    PriceSearch.Saved.insert state8133_1120 verified8133_1120 (
    PriceSearch.Saved.insert state8133_1121 verified8133_1121 (
    PriceSearch.Saved.insert state8133_1122 verified8133_1122 (
    PriceSearch.Saved.insert state8133_1123 verified8133_1123 (
    PriceSearch.Saved.insert state8133_1124 verified8133_1124 (
    PriceSearch.Saved.insert state8133_1125 verified8133_1125 (
    PriceSearch.Saved.insert state8133_1126 verified8133_1126 (
    PriceSearch.Saved.insert state8133_1127 verified8133_1127 (
    PriceSearch.Saved.insert state8133_1128 verified8133_1128 (
    PriceSearch.Saved.insert state8133_1129 verified8133_1129 (
    PriceSearch.Saved.insert state8133_1130 verified8133_1130 (
    PriceSearch.Saved.insert state8133_1131 verified8133_1131 (
    PriceSearch.Saved.insert state8133_1132 verified8133_1132 (
    PriceSearch.Saved.insert state8133_1133 verified8133_1133 (
    PriceSearch.Saved.insert state8133_1134 verified8133_1134 (
    PriceSearch.Saved.insert state8133_1135 verified8133_1135 (
    PriceSearch.Saved.insert state8133_1136 verified8133_1136 (
    PriceSearch.Saved.insert state8133_1137 verified8133_1137 (
    PriceSearch.Saved.insert state8133_1138 verified8133_1138 (
    PriceSearch.Saved.insert state8133_1139 verified8133_1139 (
    PriceSearch.Saved.insert state8133_1140 verified8133_1140 (
    PriceSearch.Saved.insert state8133_1141 verified8133_1141 (
    PriceSearch.Saved.insert state8133_1142 verified8133_1142 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))

theorem verified8133_1209 : state8133_1209.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1209 state8133_1209 (by kernel_check_true)

def state8133_1210 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,7)],[0,2,3,4,5,6,7],229711872⟩

private def saved8133_1210 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0340 verified8133_0340 (
    PriceSearch.Saved.insert state8133_0341 verified8133_0341 (
    PriceSearch.Saved.insert state8133_0342 verified8133_0342 (
    PriceSearch.Saved.insert state8133_0343 verified8133_0343 (
    PriceSearch.Saved.insert state8133_0344 verified8133_0344 (
    PriceSearch.Saved.insert state8133_0345 verified8133_0345 (
    PriceSearch.Saved.insert state8133_0346 verified8133_0346 (
    PriceSearch.Saved.insert state8133_0347 verified8133_0347 (
    PriceSearch.Saved.insert state8133_0348 verified8133_0348 (
    PriceSearch.Saved.insert state8133_0349 verified8133_0349 (
    PriceSearch.Saved.insert state8133_0350 verified8133_0350 (
    PriceSearch.Saved.insert state8133_0351 verified8133_0351 (
    PriceSearch.Saved.insert state8133_0352 verified8133_0352 (
    PriceSearch.Saved.insert state8133_0353 verified8133_0353 (
    PriceSearch.Saved.insert state8133_0354 verified8133_0354 (
    PriceSearch.Saved.insert state8133_0355 verified8133_0355 (
    PriceSearch.Saved.insert state8133_0356 verified8133_0356 (
    PriceSearch.Saved.insert state8133_0357 verified8133_0357 (
    PriceSearch.Saved.insert state8133_0358 verified8133_0358 (
    PriceSearch.Saved.insert state8133_0359 verified8133_0359 (
    PriceSearch.Saved.insert state8133_0360 verified8133_0360 (
    PriceSearch.Saved.insert state8133_0361 verified8133_0361 (
    PriceSearch.Saved.insert state8133_0362 verified8133_0362 (
    PriceSearch.Saved.insert state8133_0363 verified8133_0363 (
    PriceSearch.Saved.insert state8133_0364 verified8133_0364 (
    PriceSearch.Saved.insert state8133_0365 verified8133_0365 (
    PriceSearch.Saved.insert state8133_0366 verified8133_0366 (
    PriceSearch.Saved.insert state8133_0367 verified8133_0367 (
    PriceSearch.Saved.insert state8133_0368 verified8133_0368 (
    PriceSearch.Saved.insert state8133_0369 verified8133_0369 (
    PriceSearch.Saved.insert state8133_0370 verified8133_0370 (
    PriceSearch.Saved.insert state8133_0371 verified8133_0371 (
    PriceSearch.Saved.insert state8133_0372 verified8133_0372 (
    PriceSearch.Saved.insert state8133_0373 verified8133_0373 (
    PriceSearch.Saved.insert state8133_0374 verified8133_0374 (
    PriceSearch.Saved.insert state8133_0375 verified8133_0375 (
    PriceSearch.Saved.insert state8133_0376 verified8133_0376 (
    PriceSearch.Saved.insert state8133_0377 verified8133_0377 (
    PriceSearch.Saved.insert state8133_0378 verified8133_0378 (
    PriceSearch.Saved.insert state8133_0379 verified8133_0379 (
    PriceSearch.Saved.insert state8133_0380 verified8133_0380 (
    PriceSearch.Saved.insert state8133_0381 verified8133_0381 (
    PriceSearch.Saved.insert state8133_0382 verified8133_0382 (
    PriceSearch.Saved.insert state8133_0383 verified8133_0383 (
    PriceSearch.Saved.insert state8133_0384 verified8133_0384 (
    PriceSearch.Saved.insert state8133_0385 verified8133_0385 (
    PriceSearch.Saved.insert state8133_0386 verified8133_0386 (
    PriceSearch.Saved.insert state8133_0387 verified8133_0387 (
    PriceSearch.Saved.insert state8133_0388 verified8133_0388 (
    PriceSearch.Saved.insert state8133_0389 verified8133_0389 (
    PriceSearch.Saved.insert state8133_0390 verified8133_0390 (
    PriceSearch.Saved.insert state8133_0391 verified8133_0391 (
    PriceSearch.Saved.insert state8133_0392 verified8133_0392 (
    PriceSearch.Saved.insert state8133_0393 verified8133_0393 (
    PriceSearch.Saved.insert state8133_0394 verified8133_0394 (
    PriceSearch.Saved.insert state8133_0395 verified8133_0395 (
    PriceSearch.Saved.insert state8133_0396 verified8133_0396 (
    PriceSearch.Saved.insert state8133_0397 verified8133_0397 (
    PriceSearch.Saved.insert state8133_0398 verified8133_0398 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1210 : state8133_1210.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1210 state8133_1210 (by kernel_check_true)

def state8133_1211 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,3)],[0,2,3,4,5,6,7],222216192⟩

private def saved8133_1211 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0774 verified8133_0774 (
    PriceSearch.Saved.insert state8133_0775 verified8133_0775 (
    PriceSearch.Saved.insert state8133_0776 verified8133_0776 (
    PriceSearch.Saved.insert state8133_0777 verified8133_0777 (
    PriceSearch.Saved.insert state8133_0778 verified8133_0778 (
    PriceSearch.Saved.insert state8133_0779 verified8133_0779 (
    PriceSearch.Saved.insert state8133_0780 verified8133_0780 (
    PriceSearch.Saved.insert state8133_0781 verified8133_0781 (
    PriceSearch.Saved.insert state8133_0782 verified8133_0782 (
    PriceSearch.Saved.insert state8133_0783 verified8133_0783 (
    PriceSearch.Saved.insert state8133_0784 verified8133_0784 (
    PriceSearch.Saved.insert state8133_0785 verified8133_0785 (
    PriceSearch.Saved.insert state8133_0786 verified8133_0786 (
    PriceSearch.Saved.insert state8133_0787 verified8133_0787 (
    PriceSearch.Saved.insert state8133_0788 verified8133_0788 (
    PriceSearch.Saved.insert state8133_0789 verified8133_0789 (
    PriceSearch.Saved.insert state8133_0790 verified8133_0790 (
    PriceSearch.Saved.insert state8133_0791 verified8133_0791 (
    PriceSearch.Saved.insert state8133_0792 verified8133_0792 (
    PriceSearch.Saved.insert state8133_0793 verified8133_0793 (
    PriceSearch.Saved.insert state8133_0794 verified8133_0794 (
    PriceSearch.Saved.insert state8133_0795 verified8133_0795 (
    PriceSearch.Saved.insert state8133_0796 verified8133_0796 (
    PriceSearch.Saved.insert state8133_0797 verified8133_0797 (
    PriceSearch.Saved.insert state8133_0798 verified8133_0798 (
    PriceSearch.Saved.insert state8133_0799 verified8133_0799 (
    PriceSearch.Saved.insert state8133_0800 verified8133_0800 (
    PriceSearch.Saved.insert state8133_0801 verified8133_0801 (
    PriceSearch.Saved.insert state8133_0802 verified8133_0802 (
    PriceSearch.Saved.insert state8133_0803 verified8133_0803 (
    PriceSearch.Saved.insert state8133_0804 verified8133_0804 (
    PriceSearch.Saved.insert state8133_0805 verified8133_0805 (
    PriceSearch.Saved.insert state8133_0806 verified8133_0806 (
    PriceSearch.Saved.insert state8133_0807 verified8133_0807 (
    PriceSearch.Saved.insert state8133_0808 verified8133_0808 (
    PriceSearch.Saved.insert state8133_0809 verified8133_0809 (
    PriceSearch.Saved.insert state8133_0810 verified8133_0810 (
    PriceSearch.Saved.insert state8133_0811 verified8133_0811 (
    PriceSearch.Saved.insert state8133_0812 verified8133_0812 (
    PriceSearch.Saved.insert state8133_0813 verified8133_0813 (
    PriceSearch.Saved.insert state8133_0814 verified8133_0814 (
    PriceSearch.Saved.insert state8133_0815 verified8133_0815 (
    PriceSearch.Saved.insert state8133_0816 verified8133_0816 (
    PriceSearch.Saved.insert state8133_0817 verified8133_0817 (
    PriceSearch.Saved.insert state8133_0818 verified8133_0818 (
    PriceSearch.Saved.insert state8133_0819 verified8133_0819 (
    PriceSearch.Saved.insert state8133_0820 verified8133_0820 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1211 : state8133_1211.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1211 state8133_1211 (by kernel_check_true)

def state8133_1212 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],268050432⟩

private def saved8133_1212 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0253 verified8133_0253 (
    PriceSearch.Saved.insert state8133_0254 verified8133_0254 (
    PriceSearch.Saved.insert state8133_0255 verified8133_0255 (
    PriceSearch.Saved.insert state8133_0256 verified8133_0256 (
    PriceSearch.Saved.insert state8133_0257 verified8133_0257 (
    PriceSearch.Saved.insert state8133_0258 verified8133_0258 (
    PriceSearch.Saved.insert state8133_0259 verified8133_0259 (
    PriceSearch.Saved.insert state8133_0260 verified8133_0260 (
    PriceSearch.Saved.insert state8133_0261 verified8133_0261 (
    PriceSearch.Saved.insert state8133_0262 verified8133_0262 (
    PriceSearch.Saved.insert state8133_0263 verified8133_0263 (
    PriceSearch.Saved.insert state8133_0264 verified8133_0264 (
    PriceSearch.Saved.insert state8133_0265 verified8133_0265 (
    PriceSearch.Saved.insert state8133_0266 verified8133_0266 (
    PriceSearch.Saved.insert state8133_0267 verified8133_0267 (
    PriceSearch.Saved.insert state8133_0268 verified8133_0268 (
    PriceSearch.Saved.insert state8133_0269 verified8133_0269 (
    PriceSearch.Saved.insert state8133_0270 verified8133_0270 (
    PriceSearch.Saved.insert state8133_0271 verified8133_0271 (
    PriceSearch.Saved.insert state8133_0272 verified8133_0272 (
    PriceSearch.Saved.insert state8133_0273 verified8133_0273 (
    PriceSearch.Saved.insert state8133_0274 verified8133_0274 (
    PriceSearch.Saved.insert state8133_0275 verified8133_0275 (
    PriceSearch.Saved.insert state8133_0276 verified8133_0276 (
    PriceSearch.Saved.insert state8133_0277 verified8133_0277 (
    PriceSearch.Saved.insert state8133_0278 verified8133_0278 (
    PriceSearch.Saved.insert state8133_0279 verified8133_0279 (
    PriceSearch.Saved.insert state8133_0280 verified8133_0280 (
    PriceSearch.Saved.insert state8133_0281 verified8133_0281 (
    PriceSearch.Saved.insert state8133_0282 verified8133_0282 (
    PriceSearch.Saved.insert state8133_0283 verified8133_0283 (
    PriceSearch.Saved.insert state8133_0284 verified8133_0284 (
    PriceSearch.Saved.insert state8133_0285 verified8133_0285 (
    PriceSearch.Saved.insert state8133_0286 verified8133_0286 (
    PriceSearch.Saved.insert state8133_0287 verified8133_0287 (
    PriceSearch.Saved.insert state8133_0288 verified8133_0288 (
    PriceSearch.Saved.insert state8133_0289 verified8133_0289 (
    PriceSearch.Saved.insert state8133_0290 verified8133_0290 (
    PriceSearch.Saved.insert state8133_0291 verified8133_0291 (
    PriceSearch.Saved.insert state8133_0292 verified8133_0292 (
    PriceSearch.Saved.insert state8133_0293 verified8133_0293 (
    PriceSearch.Saved.insert state8133_0294 verified8133_0294 (
    PriceSearch.Saved.insert state8133_0295 verified8133_0295 (
    PriceSearch.Saved.insert state8133_0296 verified8133_0296 (
    PriceSearch.Saved.insert state8133_0297 verified8133_0297 (
    PriceSearch.Saved.insert state8133_0298 verified8133_0298 (
    PriceSearch.Saved.insert state8133_0299 verified8133_0299 (
    PriceSearch.Saved.insert state8133_0300 verified8133_0300 (
    PriceSearch.Saved.insert state8133_0301 verified8133_0301 (
    PriceSearch.Saved.insert state8133_0302 verified8133_0302 (
    PriceSearch.Saved.insert state8133_0303 verified8133_0303 (
    PriceSearch.Saved.insert state8133_0304 verified8133_0304 (
    PriceSearch.Saved.insert state8133_0305 verified8133_0305 (
    PriceSearch.Saved.insert state8133_0306 verified8133_0306 (
    PriceSearch.Saved.insert state8133_0307 verified8133_0307 (
    PriceSearch.Saved.insert state8133_0308 verified8133_0308 (
    PriceSearch.Saved.insert state8133_0309 verified8133_0309 (
    PriceSearch.Saved.insert state8133_0310 verified8133_0310 (
    PriceSearch.Saved.insert state8133_0311 verified8133_0311 (
    PriceSearch.Saved.insert state8133_0312 verified8133_0312 (
    PriceSearch.Saved.insert state8133_0313 verified8133_0313 (
    PriceSearch.Saved.insert state8133_0314 verified8133_0314 (
    PriceSearch.Saved.insert state8133_0315 verified8133_0315 (
    PriceSearch.Saved.insert state8133_0316 verified8133_0316 (
    PriceSearch.Saved.insert state8133_0317 verified8133_0317 (
    PriceSearch.Saved.insert state8133_0318 verified8133_0318 (
    PriceSearch.Saved.insert state8133_0319 verified8133_0319 (
    PriceSearch.Saved.insert state8133_0320 verified8133_0320 (
    PriceSearch.Saved.insert state8133_0321 verified8133_0321 (
    PriceSearch.Saved.insert state8133_0322 verified8133_0322 (
    PriceSearch.Saved.insert state8133_0323 verified8133_0323 (
    PriceSearch.Saved.insert state8133_0324 verified8133_0324 (
    PriceSearch.Saved.insert state8133_0325 verified8133_0325 (
    PriceSearch.Saved.insert state8133_0326 verified8133_0326 (
    PriceSearch.Saved.insert state8133_0327 verified8133_0327 (
    PriceSearch.Saved.insert state8133_0328 verified8133_0328 (
    PriceSearch.Saved.insert state8133_0329 verified8133_0329 (
    PriceSearch.Saved.insert state8133_0330 verified8133_0330 (
    PriceSearch.Saved.insert state8133_0331 verified8133_0331 (
    PriceSearch.Saved.insert state8133_0332 verified8133_0332 (
    PriceSearch.Saved.insert state8133_0333 verified8133_0333 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1212 : state8133_1212.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1212 state8133_1212 (by kernel_check_true)

def state8133_1213 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,1)],[0,2,3,4,5,6,7],160223232⟩

private def saved8133_1213 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1196 verified8133_1196 (
    PriceSearch.Saved.insert state8133_1197 verified8133_1197 (
    PriceSearch.Saved.insert state8133_1198 verified8133_1198 (
    PriceSearch.Saved.insert state8133_1199 verified8133_1199 (
    PriceSearch.Saved.insert state8133_1200 verified8133_1200 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_1213 : state8133_1213.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1213 state8133_1213 (by kernel_check_true)

def state8133_1214 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,1)],[0,2,3,4,5,6,7],154324992⟩

private def saved8133_1214 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1201 verified8133_1201 (
    PriceSearch.Saved.insert state8133_1202 verified8133_1202 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_1214 : state8133_1214.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1214 state8133_1214 (by kernel_check_true)

def state8133_1215 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,1)],[0,2,3,4,5,6,7],160899072⟩

private def saved8133_1215 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1175 verified8133_1175 (
    PriceSearch.Saved.insert state8133_1176 verified8133_1176 (
    PriceSearch.Saved.insert state8133_1177 verified8133_1177 (
    PriceSearch.Saved.insert state8133_1178 verified8133_1178 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_1215 : state8133_1215.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1215 state8133_1215 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_1216 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,1)],[0,2,3,4,5,6,7],160899072⟩

private def saved8133_1216 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1180 verified8133_1180 (
    PriceSearch.Saved.insert state8133_1181 verified8133_1181 (
    PriceSearch.Saved.insert state8133_1182 verified8133_1182 (
    PriceSearch.Saved.insert state8133_1183 verified8133_1183 (
    PriceSearch.Saved.insert state8133_1184 verified8133_1184 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_1216 : state8133_1216.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1216 state8133_1216 (by kernel_check_true)

def state8133_1217 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,1)],[0,2,3,4,5,6,7],167503872⟩

private def saved8133_1217 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1148 verified8133_1148 (
    PriceSearch.Saved.insert state8133_1149 verified8133_1149 (
    PriceSearch.Saved.insert state8133_1150 verified8133_1150 (
    PriceSearch.Saved.insert state8133_1151 verified8133_1151 (
    PriceSearch.Saved.insert state8133_1152 verified8133_1152 (
    PriceSearch.Saved.insert state8133_1153 verified8133_1153 (
    PriceSearch.Saved.insert state8133_1154 verified8133_1154 (
    PriceSearch.Saved.insert state8133_1155 verified8133_1155 (
    PriceSearch.Saved.insert state8133_1156 verified8133_1156 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))

theorem verified8133_1217 : state8133_1217.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1217 state8133_1217 (by kernel_check_true)

def state8133_1218 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,1)],[0,2,3,4,5,6,7],162004992⟩

private def saved8133_1218 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1167 verified8133_1167 (
    PriceSearch.Saved.insert state8133_1168 verified8133_1168 (
    PriceSearch.Saved.insert state8133_1169 verified8133_1169 (
    PriceSearch.Saved.insert state8133_1170 verified8133_1170 (
    PriceSearch.Saved.insert state8133_1171 verified8133_1171 (
    PriceSearch.Saved.insert state8133_1172 verified8133_1172 (
    PriceSearch.Saved.insert state8133_1173 verified8133_1173 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))

theorem verified8133_1218 : state8133_1218.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1218 state8133_1218 (by kernel_check_true)

def state8133_1219 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,1)],[0,2,3,4,5,6,7],160899072⟩

private def saved8133_1219 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1191 verified8133_1191 (
    PriceSearch.Saved.insert state8133_1192 verified8133_1192 (
    PriceSearch.Saved.insert state8133_1193 verified8133_1193 (
    PriceSearch.Saved.insert state8133_1194 verified8133_1194 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_1219 : state8133_1219.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1219 state8133_1219 (by kernel_check_true)

def state8133_1220 : PriceSearch.SearchPosition := ⟨7,11,[(1,6,10)],[0,2,3,4,5,6,7],118106112⟩

theorem verified8133_1220 : state8133_1220.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1220 (by kernel_check_true)

def state8133_1221 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,1)],[0,2,3,4,5,6,7],160899072⟩

private def saved8133_1221 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1186 verified8133_1186 (
    PriceSearch.Saved.insert state8133_1187 verified8133_1187 (
    PriceSearch.Saved.insert state8133_1188 verified8133_1188 (
    PriceSearch.Saved.insert state8133_1189 verified8133_1189 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_1221 : state8133_1221.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1221 state8133_1221 (by kernel_check_true)

def state8133_1222 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],166060032⟩

private def saved8133_1222 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1158 verified8133_1158 (
    PriceSearch.Saved.insert state8133_1159 verified8133_1159 (
    PriceSearch.Saved.insert state8133_1160 verified8133_1160 (
    PriceSearch.Saved.insert state8133_1161 verified8133_1161 (
    PriceSearch.Saved.insert state8133_1162 verified8133_1162 (
    PriceSearch.Saved.insert state8133_1163 verified8133_1163 (
    PriceSearch.Saved.insert state8133_1164 verified8133_1164 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))

theorem verified8133_1222 : state8133_1222.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1222 state8133_1222 (by kernel_check_true)

def state8133_1223 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,7)],[0,2,3,4,5,6,7],119918592⟩

theorem verified8133_1223 : state8133_1223.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1223 (by kernel_check_true)

def state8133_1224 : PriceSearch.SearchPosition := ⟨7,11,[(1,7,10)],[0,2,3,4,5,6,7],113190912⟩

theorem verified8133_1224 : state8133_1224.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1224 (by kernel_check_true)

def state8133_1225 : PriceSearch.SearchPosition := ⟨7,11,[(1,3,10)],[0,2,3,4,5,6,7],113958912⟩

theorem verified8133_1225 : state8133_1225.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1225 (by kernel_check_true)

def state8133_1226 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,9)],[0,2,3,4,5,6,7],115249152⟩

theorem verified8133_1226 : state8133_1226.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1226 (by kernel_check_true)

def state8133_1227 : PriceSearch.SearchPosition := ⟨7,11,[(1,9,10)],[0,2,3,4,5,6,7],116600832⟩

theorem verified8133_1227 : state8133_1227.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1227 (by kernel_check_true)

def state8133_1228 : PriceSearch.SearchPosition := ⟨7,11,[(1,8,10)],[0,2,3,4,5,6,7],114204672⟩

theorem verified8133_1228 : state8133_1228.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1228 (by kernel_check_true)

def state8133_1229 : PriceSearch.SearchPosition := ⟨7,11,[(1,5,10)],[0,2,3,4,5,6,7],113958912⟩

theorem verified8133_1229 : state8133_1229.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1229 (by kernel_check_true)

def state8133_1230 : PriceSearch.SearchPosition := ⟨7,11,[(1,2,10)],[0,2,3,4,5,6,7],113958912⟩

theorem verified8133_1230 : state8133_1230.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1230 (by kernel_check_true)

def state8133_1231 : PriceSearch.SearchPosition := ⟨7,11,[(1,4,10)],[0,2,3,4,5,6,7],113958912⟩

theorem verified8133_1231 : state8133_1231.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1231 (by kernel_check_true)

def state8133_1232 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,2)],[0,2,3,4,5,6,7],114081792⟩

theorem verified8133_1232 : state8133_1232.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1232 (by kernel_check_true)

def state8133_1233 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,4)],[0,2,3,4,5,6,7],111009792⟩

theorem verified8133_1233 : state8133_1233.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1233 (by kernel_check_true)

def state8133_1234 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,5)],[0,2,3,4,5,6,7],111009792⟩

theorem verified8133_1234 : state8133_1234.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1234 (by kernel_check_true)

def state8133_1235 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,2)],[0,2,3,4,5,6,7],111009792⟩

theorem verified8133_1235 : state8133_1235.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1235 (by kernel_check_true)

def state8133_1236 : PriceSearch.SearchPosition := ⟨7,12,[(1,10,11)],[0,2,3,4,5,6,7],113359872⟩

theorem verified8133_1236 : state8133_1236.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1236 (by kernel_check_true)

def state8133_1237 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,8)],[0,2,3,4,5,6,7],103698432⟩

theorem verified8133_1237 : state8133_1237.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1237 (by kernel_check_true)

def state8133_1238 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,5)],[0,2,3,4,5,6,7],114081792⟩

theorem verified8133_1238 : state8133_1238.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1238 (by kernel_check_true)

def state8133_1239 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,3)],[0,2,3,4,5,6,7],111009792⟩

theorem verified8133_1239 : state8133_1239.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1239 (by kernel_check_true)

def state8133_1240 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,4)],[0,2,3,4,5,6,7],114081792⟩

theorem verified8133_1240 : state8133_1240.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1240 (by kernel_check_true)

def state8133_1241 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,6)],[0,2,3,4,5,6,7],110088192⟩

theorem verified8133_1241 : state8133_1241.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1241 (by kernel_check_true)

def state8133_1242 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,2)],[0,2,3,4,5,6,7],112760832⟩

theorem verified8133_1242 : state8133_1242.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1242 (by kernel_check_true)

def state8133_1243 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,4)],[0,2,3,4,5,6,7],112760832⟩

theorem verified8133_1243 : state8133_1243.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1243 (by kernel_check_true)

def state8133_1244 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,5)],[0,2,3,4,5,6,7],112760832⟩

theorem verified8133_1244 : state8133_1244.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1244 (by kernel_check_true)

def state8133_1245 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,4)],[0,2,3,4,5,6,7],112730112⟩

theorem verified8133_1245 : state8133_1245.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1245 (by kernel_check_true)

def state8133_1246 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,5)],[0,2,3,4,5,6,7],112730112⟩

theorem verified8133_1246 : state8133_1246.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1246 (by kernel_check_true)

def state8133_1247 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,2)],[0,2,3,4,5,6,7],112730112⟩

theorem verified8133_1247 : state8133_1247.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1247 (by kernel_check_true)

def state8133_1248 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,3)],[0,2,3,4,5,6,7],112760832⟩

theorem verified8133_1248 : state8133_1248.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1248 (by kernel_check_true)

def state8133_1249 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,7)],[0,2,3,4,5,6,7],119697408⟩

theorem verified8133_1249 : state8133_1249.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1249 (by kernel_check_true)

def state8133_1250 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,3)],[0,2,3,4,5,6,7],114081792⟩

theorem verified8133_1250 : state8133_1250.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1250 (by kernel_check_true)

def state8133_1251 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,9)],[0,2,3,4,5,6,7],116723712⟩

theorem verified8133_1251 : state8133_1251.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1251 (by kernel_check_true)

def state8133_1252 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,3)],[0,2,3,4,5,6,7],112730112⟩

theorem verified8133_1252 : state8133_1252.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1252 (by kernel_check_true)

def state8133_1253 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,9)],[0,2,3,4,5,6,7],110118912⟩

theorem verified8133_1253 : state8133_1253.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1253 (by kernel_check_true)

def state8133_1254 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,4)],[0,2,3,4,5,6,7],113344512⟩

theorem verified8133_1254 : state8133_1254.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1254 (by kernel_check_true)

def state8133_1255 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,5)],[0,2,3,4,5,6,7],113344512⟩

theorem verified8133_1255 : state8133_1255.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1255 (by kernel_check_true)

def state8133_1256 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,6)],[0,2,3,4,5,6,7],108613632⟩

theorem verified8133_1256 : state8133_1256.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1256 (by kernel_check_true)

def state8133_1257 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,6)],[0,2,3,4,5,6,7],112238592⟩

theorem verified8133_1257 : state8133_1257.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1257 (by kernel_check_true)

def state8133_1258 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,8)],[0,2,3,4,5,6,7],112515072⟩

theorem verified8133_1258 : state8133_1258.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1258 (by kernel_check_true)

def state8133_1259 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,2)],[0,2,3,4,5,6,7],113344512⟩

theorem verified8133_1259 : state8133_1259.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1259 (by kernel_check_true)

def state8133_1260 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,4)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8133_1260 : state8133_1260.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1260 (by kernel_check_true)

def state8133_1261 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,2)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8133_1261 : state8133_1261.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1261 (by kernel_check_true)

def state8133_1262 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,8)],[0,2,3,4,5,6,7],106094592⟩

theorem verified8133_1262 : state8133_1262.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1262 (by kernel_check_true)

def state8133_1263 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,3)],[0,2,3,4,5,6,7],113344512⟩

theorem verified8133_1263 : state8133_1263.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1263 (by kernel_check_true)

def state8133_1264 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,5)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8133_1264 : state8133_1264.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1264 (by kernel_check_true)

def state8133_1265 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,8)],[0,2,3,4,5,6,7],113467392⟩

theorem verified8133_1265 : state8133_1265.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1265 (by kernel_check_true)

def state8133_1266 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,5)],[0,2,3,4,5,6,7],109965312⟩

theorem verified8133_1266 : state8133_1266.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1266 (by kernel_check_true)

def state8133_1267 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,9)],[0,2,3,4,5,6,7],108060672⟩

theorem verified8133_1267 : state8133_1267.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1267 (by kernel_check_true)

def state8133_1268 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,4)],[0,2,3,4,5,6,7],109965312⟩

theorem verified8133_1268 : state8133_1268.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1268 (by kernel_check_true)

def state8133_1269 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,2)],[0,2,3,4,5,6,7],109965312⟩

theorem verified8133_1269 : state8133_1269.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1269 (by kernel_check_true)

def state8133_1270 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,9)],[0,2,3,4,5,6,7],108675072⟩

theorem verified8133_1270 : state8133_1270.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1270 (by kernel_check_true)

def state8133_1271 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,4)],[0,2,3,4,5,6,7],104312832⟩

theorem verified8133_1271 : state8133_1271.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1271 (by kernel_check_true)

def state8133_1272 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,2)],[0,2,3,4,5,6,7],104312832⟩

theorem verified8133_1272 : state8133_1272.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1272 (by kernel_check_true)

def state8133_1273 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,3)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8133_1273 : state8133_1273.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1273 (by kernel_check_true)

def state8133_1274 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,6)],[0,2,3,4,5,6,7],104435712⟩

theorem verified8133_1274 : state8133_1274.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1274 (by kernel_check_true)

def state8133_1275 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,5)],[0,2,3,4,5,6,7],104312832⟩

theorem verified8133_1275 : state8133_1275.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1275 (by kernel_check_true)

def state8133_1276 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,9)],[0,2,3,4,5,6,7],108060672⟩

theorem verified8133_1276 : state8133_1276.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1276 (by kernel_check_true)

def state8133_1277 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,9)],[0,2,3,4,5,6,7],108060672⟩

theorem verified8133_1277 : state8133_1277.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1277 (by kernel_check_true)

def state8133_1278 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,6)],[0,2,3,4,5,6,7],104435712⟩

theorem verified8133_1278 : state8133_1278.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1278 (by kernel_check_true)

def state8133_1279 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,9)],[0,2,3,4,5,6,7],108060672⟩

theorem verified8133_1279 : state8133_1279.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1279 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_1280 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,6)],[0,2,3,4,5,6,7],98291712⟩

theorem verified8133_1280 : state8133_1280.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1280 (by kernel_check_true)

def state8133_1281 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,3)],[0,2,3,4,5,6,7],109965312⟩

theorem verified8133_1281 : state8133_1281.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1281 (by kernel_check_true)

def state8133_1282 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,3)],[0,2,3,4,5,6,7],104312832⟩

theorem verified8133_1282 : state8133_1282.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1282 (by kernel_check_true)

def state8133_1283 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,6)],[0,2,3,4,5,6,7],104435712⟩

theorem verified8133_1283 : state8133_1283.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1283 (by kernel_check_true)

def state8133_1284 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,6)],[0,2,3,4,5,6,7],104435712⟩

theorem verified8133_1284 : state8133_1284.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1284 (by kernel_check_true)

def state8133_1285 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,8)],[0,2,3,4,5,6,7],103821312⟩

theorem verified8133_1285 : state8133_1285.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1285 (by kernel_check_true)

def state8133_1286 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,8)],[0,2,3,4,5,6,7],103821312⟩

theorem verified8133_1286 : state8133_1286.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1286 (by kernel_check_true)

def state8133_1287 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,8)],[0,2,3,4,5,6,7],103821312⟩

theorem verified8133_1287 : state8133_1287.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1287 (by kernel_check_true)

def state8133_1288 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,8)],[0,2,3,4,5,6,7],103821312⟩

theorem verified8133_1288 : state8133_1288.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1288 (by kernel_check_true)

def state8133_1289 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,7)],[0,2,3,4,5,6,7],113528832⟩

theorem verified8133_1289 : state8133_1289.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_1289 (by kernel_check_true)

def state8133_1290 : PriceSearch.SearchPosition := ledger8133.rootPosition

private def saved8133_1290 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_1203 verified8133_1203 (
    PriceSearch.Saved.insert state8133_1204 verified8133_1204 (
    PriceSearch.Saved.insert state8133_1205 verified8133_1205 (
    PriceSearch.Saved.insert state8133_1206 verified8133_1206 (
    PriceSearch.Saved.insert state8133_1207 verified8133_1207 (
    PriceSearch.Saved.insert state8133_1208 verified8133_1208 (
    PriceSearch.Saved.insert state8133_1209 verified8133_1209 (
    PriceSearch.Saved.insert state8133_1210 verified8133_1210 (
    PriceSearch.Saved.insert state8133_1211 verified8133_1211 (
    PriceSearch.Saved.insert state8133_1212 verified8133_1212 (
    PriceSearch.Saved.insert state8133_1213 verified8133_1213 (
    PriceSearch.Saved.insert state8133_1214 verified8133_1214 (
    PriceSearch.Saved.insert state8133_1215 verified8133_1215 (
    PriceSearch.Saved.insert state8133_1216 verified8133_1216 (
    PriceSearch.Saved.insert state8133_1217 verified8133_1217 (
    PriceSearch.Saved.insert state8133_1218 verified8133_1218 (
    PriceSearch.Saved.insert state8133_1219 verified8133_1219 (
    PriceSearch.Saved.insert state8133_1220 verified8133_1220 (
    PriceSearch.Saved.insert state8133_1221 verified8133_1221 (
    PriceSearch.Saved.insert state8133_1222 verified8133_1222 (
    PriceSearch.Saved.insert state8133_1223 verified8133_1223 (
    PriceSearch.Saved.insert state8133_1224 verified8133_1224 (
    PriceSearch.Saved.insert state8133_1225 verified8133_1225 (
    PriceSearch.Saved.insert state8133_1226 verified8133_1226 (
    PriceSearch.Saved.insert state8133_1227 verified8133_1227 (
    PriceSearch.Saved.insert state8133_1228 verified8133_1228 (
    PriceSearch.Saved.insert state8133_1229 verified8133_1229 (
    PriceSearch.Saved.insert state8133_1230 verified8133_1230 (
    PriceSearch.Saved.insert state8133_1231 verified8133_1231 (
    PriceSearch.Saved.insert state8133_1232 verified8133_1232 (
    PriceSearch.Saved.insert state8133_1233 verified8133_1233 (
    PriceSearch.Saved.insert state8133_1234 verified8133_1234 (
    PriceSearch.Saved.insert state8133_1235 verified8133_1235 (
    PriceSearch.Saved.insert state8133_1236 verified8133_1236 (
    PriceSearch.Saved.insert state8133_1237 verified8133_1237 (
    PriceSearch.Saved.insert state8133_1238 verified8133_1238 (
    PriceSearch.Saved.insert state8133_1239 verified8133_1239 (
    PriceSearch.Saved.insert state8133_1240 verified8133_1240 (
    PriceSearch.Saved.insert state8133_1241 verified8133_1241 (
    PriceSearch.Saved.insert state8133_1242 verified8133_1242 (
    PriceSearch.Saved.insert state8133_1243 verified8133_1243 (
    PriceSearch.Saved.insert state8133_1244 verified8133_1244 (
    PriceSearch.Saved.insert state8133_1245 verified8133_1245 (
    PriceSearch.Saved.insert state8133_1246 verified8133_1246 (
    PriceSearch.Saved.insert state8133_1247 verified8133_1247 (
    PriceSearch.Saved.insert state8133_1248 verified8133_1248 (
    PriceSearch.Saved.insert state8133_1249 verified8133_1249 (
    PriceSearch.Saved.insert state8133_1250 verified8133_1250 (
    PriceSearch.Saved.insert state8133_1251 verified8133_1251 (
    PriceSearch.Saved.insert state8133_1252 verified8133_1252 (
    PriceSearch.Saved.insert state8133_1253 verified8133_1253 (
    PriceSearch.Saved.insert state8133_1254 verified8133_1254 (
    PriceSearch.Saved.insert state8133_1255 verified8133_1255 (
    PriceSearch.Saved.insert state8133_1256 verified8133_1256 (
    PriceSearch.Saved.insert state8133_1257 verified8133_1257 (
    PriceSearch.Saved.insert state8133_1258 verified8133_1258 (
    PriceSearch.Saved.insert state8133_1259 verified8133_1259 (
    PriceSearch.Saved.insert state8133_1260 verified8133_1260 (
    PriceSearch.Saved.insert state8133_1261 verified8133_1261 (
    PriceSearch.Saved.insert state8133_1262 verified8133_1262 (
    PriceSearch.Saved.insert state8133_1263 verified8133_1263 (
    PriceSearch.Saved.insert state8133_1264 verified8133_1264 (
    PriceSearch.Saved.insert state8133_1265 verified8133_1265 (
    PriceSearch.Saved.insert state8133_1266 verified8133_1266 (
    PriceSearch.Saved.insert state8133_1267 verified8133_1267 (
    PriceSearch.Saved.insert state8133_1268 verified8133_1268 (
    PriceSearch.Saved.insert state8133_1269 verified8133_1269 (
    PriceSearch.Saved.insert state8133_1270 verified8133_1270 (
    PriceSearch.Saved.insert state8133_1271 verified8133_1271 (
    PriceSearch.Saved.insert state8133_1272 verified8133_1272 (
    PriceSearch.Saved.insert state8133_1273 verified8133_1273 (
    PriceSearch.Saved.insert state8133_1274 verified8133_1274 (
    PriceSearch.Saved.insert state8133_1275 verified8133_1275 (
    PriceSearch.Saved.insert state8133_1276 verified8133_1276 (
    PriceSearch.Saved.insert state8133_1277 verified8133_1277 (
    PriceSearch.Saved.insert state8133_1278 verified8133_1278 (
    PriceSearch.Saved.insert state8133_1279 verified8133_1279 (
    PriceSearch.Saved.insert state8133_1280 verified8133_1280 (
    PriceSearch.Saved.insert state8133_1281 verified8133_1281 (
    PriceSearch.Saved.insert state8133_1282 verified8133_1282 (
    PriceSearch.Saved.insert state8133_1283 verified8133_1283 (
    PriceSearch.Saved.insert state8133_1284 verified8133_1284 (
    PriceSearch.Saved.insert state8133_1285 verified8133_1285 (
    PriceSearch.Saved.insert state8133_1286 verified8133_1286 (
    PriceSearch.Saved.insert state8133_1287 verified8133_1287 (
    PriceSearch.Saved.insert state8133_1288 verified8133_1288 (
    PriceSearch.Saved.insert state8133_1289 verified8133_1289 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_1290 : state8133_1290.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_1290 state8133_1290 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
