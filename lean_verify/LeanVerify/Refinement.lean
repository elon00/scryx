import LeanVerify.Correctness
namespace LeanVerify
def scryxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (scryxMint scryxInit 2 (2 * scryxUnitCostWei)).isSome = true := by decide
example : scryxMint { scryxInit with locked := 2 } 1 scryxUnitCostWei = none := by decide
example : scryxAcceptOwner scryxInit 0 = none := by decide
end LeanVerify
