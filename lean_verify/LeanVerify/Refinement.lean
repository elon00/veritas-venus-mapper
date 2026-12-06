import LeanVerify.Correctness
namespace LeanVerify
def veritas_venus_mapperInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veritas_venus_mapperMint veritas_venus_mapperInit 2 (2 * veritas_venus_mapperUnitCostWei)).isSome = true := by decide
example : veritas_venus_mapperMint { veritas_venus_mapperInit with locked := 2 } 1 veritas_venus_mapperUnitCostWei = none := by decide
example : veritas_venus_mapperAcceptOwner veritas_venus_mapperInit 0 = none := by decide
end LeanVerify
