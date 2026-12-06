import LeanVerify.Transitions
namespace LeanVerify
def dingo_gossip_streamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dingo_gossip_streamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
