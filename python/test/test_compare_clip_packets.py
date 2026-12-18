"""Independent byte-pattern controls for the Python clipping comparator."""

import struct
import unittest

from compare_clip_packets import compare_packets


class TestCompareClipPackets(unittest.TestCase):
    """Exercise raw-bit, value and invalid-packet partitions."""

    def test_same_values_with_different_signed_zero_words(self) -> None:
        """A sign bit on zero can change bytes without changing the matrix value."""
        left = b"\x01\x01\x01" + struct.pack("<dd", 1.0, 0.0)
        right = b"\x01\x01\x01" + struct.pack("<dd", 1.0, -0.0)
        self.assertEqual(
            compare_packets(left=left, right=right),
            "status=signed_zero_only n=1 bit_mismatches=1 value_mismatches=0",
        )

    def test_one_changed_value_and_one_changed_zero_encoding(self) -> None:
        """Changing two words can change just one finite component value."""
        left = b"\x01\x01\x01" + struct.pack("<dd", 1.0, 0.0)
        right = b"\x01\x01\x01" + struct.pack("<dd", -1.0, -0.0)
        self.assertEqual(
            compare_packets(left=left, right=right),
            "status=different_values n=1 bit_mismatches=2 value_mismatches=1",
        )

    def test_invalid_data_do_not_compare_equal(self) -> None:
        """An identical NaN packet still fails finite-value validation."""
        bad = b"\x01\x01\x01" + struct.pack("<QQ", 0x7FF8_0000_0000_0000, 0)
        self.assertEqual(
            compare_packets(left=bad, right=bad), "status=invalid side=left reason=nonfinite"
        )

    def test_two_valid_different_shapes_do_not_compare(self) -> None:
        """The empty matrix and a one-by-one zero matrix are not comparable."""
        self.assertEqual(
            compare_packets(left=b"\x01\x00\x00", right=b"\x01\x01\x01" + bytes(16)),
            "status=different_shape left_n=0 right_n=1",
        )
