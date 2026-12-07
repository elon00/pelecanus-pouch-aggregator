import LeanVerify.Correctness
namespace LeanVerify
def pelecanus_pouch_aggregatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pelecanus_pouch_aggregatorMint pelecanus_pouch_aggregatorInit 2 (2 * pelecanus_pouch_aggregatorUnitCostWei)).isSome = true := by decide
example : pelecanus_pouch_aggregatorMint { pelecanus_pouch_aggregatorInit with locked := 2 } 1 pelecanus_pouch_aggregatorUnitCostWei = none := by decide
example : pelecanus_pouch_aggregatorAcceptOwner pelecanus_pouch_aggregatorInit 0 = none := by decide
end LeanVerify
