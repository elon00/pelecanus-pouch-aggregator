import LeanVerify.State
namespace LeanVerify
def pelecanus_pouch_aggregatorMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * pelecanus_pouch_aggregatorUnitCostWei then none
  else if st.totalSupply + amount > pelecanus_pouch_aggregatorMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def pelecanus_pouch_aggregatorAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
