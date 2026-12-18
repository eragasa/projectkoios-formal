"""Compare finite tag-1 clipping packets without invoking Rust, Python or Lean."""

from std.sys import argv


def word(packet: List[UInt8], offset: Int) -> UInt64:
    var value: UInt64 = 0
    # Offset comes from a packet whose complete shape and extent have been checked.
    for power in range(8):
        value |= UInt64(packet[offset + power]) << UInt64(8 * power)
    return value


def invalid_reason(packet: List[UInt8]) -> String:
    if len(packet) < 3:
        return "extent"
    if packet[0] != 1:
        return "layout"
    if packet[1] != packet[2]:
        return "shape"
    # n is a single byte, so the extent and every offset fit in Int.
    var n = Int(packet[1])
    if len(packet) != 3 + 16 * n * n:
        return "extent"
    var exponent = UInt64(0x7FF0000000000000)
    for offset in range(3, len(packet), 8):
        if (word(packet, offset) & exponent) == exponent:
            return "nonfinite"
    return ""


def compare_packets(left: List[UInt8], right: List[UInt8]) -> String:
    """Report bit and exact finite-value differences without floating arithmetic."""
    var left_error = invalid_reason(left)
    if left_error != "":
        return String(t"status=invalid side=left reason={left_error}")
    var right_error = invalid_reason(right)
    if right_error != "":
        return String(t"status=invalid side=right reason={right_error}")
    var n = Int(left[1])
    var right_n = Int(right[1])
    if n != right_n:
        return String(t"status=different_shape left_n={n} right_n={right_n}")
    var bits = 0
    var values = 0
    var magnitude = UInt64(0x7FFFFFFFFFFFFFFF)
    for offset in range(3, len(left), 8):
        var x = word(left, offset)
        var y = word(right, offset)
        if x != y:
            bits += 1
            if ((x | y) & magnitude) != 0:
                values += 1
    var status = String("identical")
    if values != 0:
        status = "different_values"
    elif bits != 0:
        status = "signed_zero_only"
    return String(
        t"status={status} n={n} bit_mismatches={bits} value_mismatches={values}"
    )


def read_packet(path: String) raises -> List[UInt8]:
    # Retain at most the maximum permitted extent plus one byte to detect excess data.
    with open(path, "r") as stream:
        return stream.read_bytes(3 + 16 * 255 * 255 + 1)


def main() raises:
    var args = argv()
    if len(args) != 3:
        raise Error("usage: compare_clip_packets LEFT RIGHT")
    print(compare_packets(read_packet(args[1]), read_packet(args[2])))
