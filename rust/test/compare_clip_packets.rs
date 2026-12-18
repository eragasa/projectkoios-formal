#[path = "../src/compare_clip_packets.rs"]
mod comparator;

use comparator::compare_packets;

fn scalar_pair(real: u64, imaginary: u64) -> Vec<u8> {
    let mut bytes = vec![1, 1, 1];
    bytes.extend(real.to_le_bytes());
    bytes.extend(imaginary.to_le_bytes());
    bytes
}

#[test]
fn distinguishes_bit_and_value_equality() {
    let a = scalar_pair(1, 0); // The smallest nonzero subnormal must not count as zero.
    let b = scalar_pair(1, 1 << 63);
    let c = scalar_pair(0, 1 << 63);
    assert_eq!(
        compare_packets(&a, &a),
        "status=identical n=1 bit_mismatches=0 value_mismatches=0",
    );
    assert_eq!(
        compare_packets(&a, &b),
        "status=signed_zero_only n=1 bit_mismatches=1 value_mismatches=0",
    );
    assert_eq!(
        compare_packets(&a, &c),
        "status=different_values n=1 bit_mismatches=2 value_mismatches=1",
    );
}

#[test]
fn rejects_invalid_and_incomparable_packets() {
    let a = scalar_pair(0, 0);
    let b = scalar_pair(0, 0xfff0_0000_0000_0000);
    assert_eq!(
        compare_packets(&a, &b),
        "status=invalid side=right reason=nonfinite",
    );
    assert_eq!(
        compare_packets(&a, &a[..18]),
        "status=invalid side=right reason=extent",
    );
    assert_eq!(
        compare_packets(&[1, 0, 0], &a),
        "status=different_shape left_n=0 right_n=1",
    );
}
