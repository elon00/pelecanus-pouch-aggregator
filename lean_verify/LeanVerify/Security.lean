import LeanVerify.Invariants
namespace LeanVerify
theorem pelecanus_pouch_aggregator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pelecanus_pouch_aggregatorMint st amt val = none := by
  simp [pelecanus_pouch_aggregatorMint, hLock]

theorem pelecanus_pouch_aggregator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pelecanus_pouch_aggregatorUnitCostWei) : pelecanus_pouch_aggregatorMint st amt val = none := by
  unfold pelecanus_pouch_aggregatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem pelecanus_pouch_aggregator_zero_owner_rejected (st : ContractState) :
    pelecanus_pouch_aggregatorAcceptOwner st 0 = none := by
  simp [pelecanus_pouch_aggregatorAcceptOwner]
end LeanVerify
