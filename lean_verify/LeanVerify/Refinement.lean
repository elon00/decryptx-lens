import LeanVerify.Correctness
namespace LeanVerify
def decryptx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (decryptx_lensMint decryptx_lensInit 2 (2 * decryptx_lensUnitCostWei)).isSome = true := by decide
example : decryptx_lensMint { decryptx_lensInit with locked := 2 } 1 decryptx_lensUnitCostWei = none := by decide
example : decryptx_lensAcceptOwner decryptx_lensInit 0 = none := by decide
end LeanVerify
