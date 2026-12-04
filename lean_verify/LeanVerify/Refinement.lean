import LeanVerify.Correctness
namespace LeanVerify
def blobxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blobxMint blobxInit 2 (2 * blobxUnitCostWei)).isSome = true := by decide
example : blobxMint { blobxInit with locked := 2 } 1 blobxUnitCostWei = none := by decide
example : blobxAcceptOwner blobxInit 0 = none := by decide
end LeanVerify
