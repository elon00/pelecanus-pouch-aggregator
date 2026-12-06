import LeanVerify.Transitions
namespace LeanVerify
def pelecanus_pouch_aggregatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pelecanus_pouch_aggregatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
