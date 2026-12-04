import LeanVerify.Correctness
namespace LeanVerify
def antenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (antenMint antenInit 2 (2 * antenUnitCostWei)).isSome = true := by decide
example : antenMint { antenInit with locked := 2 } 1 antenUnitCostWei = none := by decide
example : antenAcceptOwner antenInit 0 = none := by decide
end LeanVerify
