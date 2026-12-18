from compare_clip_packets import compare_packets
from std.testing import assert_equal


def scalar_pair(real: UInt64, imaginary: UInt64) -> List[UInt8]:
    var result: List[UInt8] = [1, 1, 1]
    for k in range(8):
        result.append(UInt8(real >> UInt64(8 * k)))
    for k in range(8):
        result.append(UInt8(imaginary >> UInt64(8 * k)))
    return result^


def main() raises:
    var left = scalar_pair(1, 0)
    var negative_zero = scalar_pair(1, UInt64(0x8000000000000000))
    var changed = scalar_pair(0, UInt64(0x8000000000000000))
    var infinite = scalar_pair(0, UInt64(0x7FF0000000000000))
    assert_equal(
        compare_packets(left, left),
        String("status=identical n=1 bit_mismatches=0 value_mismatches=0"),
    )
    assert_equal(
        compare_packets(left, negative_zero),
        String(
            "status=signed_zero_only n=1 bit_mismatches=1 value_mismatches=0"
        ),
    )
    assert_equal(
        compare_packets(left, changed),
        String(
            "status=different_values n=1 bit_mismatches=2 value_mismatches=1"
        ),
    )
    assert_equal(
        compare_packets(left, infinite),
        String("status=invalid side=right reason=nonfinite"),
    )
    var empty: List[UInt8] = [1, 0, 0]
    assert_equal(
        compare_packets(empty, left),
        String("status=different_shape left_n=0 right_n=1"),
    )
    print("Mojo comparator controls passed")
