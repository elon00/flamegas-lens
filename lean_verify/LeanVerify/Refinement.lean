import LeanVerify.Correctness
namespace LeanVerify
def flamegas_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flamegas_lensMint flamegas_lensInit 2 (2 * flamegas_lensUnitCostWei)).isSome = true := by decide
example : flamegas_lensMint { flamegas_lensInit with locked := 2 } 1 flamegas_lensUnitCostWei = none := by decide
example : flamegas_lensAcceptOwner flamegas_lensInit 0 = none := by decide
end LeanVerify
