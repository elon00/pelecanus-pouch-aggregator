import LeanVerify.Security
namespace LeanVerify
theorem pelecanus_pouch_aggregator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pelecanus_pouch_aggregatorMint st amt val = some st') :
    st'.totalSupply <= pelecanus_pouch_aggregatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pelecanus_pouch_aggregatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pelecanus_pouch_aggregator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pelecanus_pouch_aggregatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pelecanus_pouch_aggregatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
