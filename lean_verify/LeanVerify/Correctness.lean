import LeanVerify.Security
namespace LeanVerify
theorem dingo_gossip_stream_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dingo_gossip_streamMint st amt val = some st') :
    st'.totalSupply <= dingo_gossip_streamMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dingo_gossip_streamMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dingo_gossip_stream_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dingo_gossip_streamMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dingo_gossip_streamMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
