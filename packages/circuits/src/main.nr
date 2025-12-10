use std::hash::poseidon::bn254::hash_1;
use std::hash::poseidon::bn254::hash_2;
////// Checkpoint 4 //////
use binary_merkle_root::binary_merkle_root;

fn main(
    // public inputs
    nullifier_hash: pub Field,
    // private inputs
    nullifier: Field,
    secret: Field,
    ////// Checkpoint 4 //////
    // public inputs
    root: pub Field,
    vote: pub bool,
    depth: pub u32,
    // private inputs
    index: Field,
    siblings: [Field; 16],
) {
    ////// Checkpoint 3 //////
    // Question 1
    assert(nullifier_hash == hash_1([nullifier]));
    // Question 2
    let commitment: Field = hash_2([nullifier, secret]);

    ////// Checkpoint 4 //////
    // Question 1
    let mut siblings_num = 0;
    for i in 0..siblings.len() {
        siblings_num += if siblings[i] != 0 { 1 } else { 0 };
    }
    // Question 2
    assert(depth <= siblings.len());
    // Question 3
    let index_bits: [u1; 16] = index.to_le_bits();
    // Question 4
    let recompute_root = binary_merkle_root(hash_2, commitment, siblings_num, index_bits, siblings);
    // Question 5
    assert(recompute_root == root);
    // Question 6
    let vote_field = vote as Field;
    // since vote is a boolean, it can only be 0 or 1
    assert((vote_field * vote_field) == vote_field);
}
