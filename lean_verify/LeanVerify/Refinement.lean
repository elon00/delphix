import LeanVerify.Correctness
namespace LeanVerify
def delphixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (delphixMint delphixInit 2 (2 * delphixUnitCostWei)).isSome = true := by decide
example : delphixMint { delphixInit with locked := 2 } 1 delphixUnitCostWei = none := by decide
example : delphixAcceptOwner delphixInit 0 = none := by decide
end LeanVerify
