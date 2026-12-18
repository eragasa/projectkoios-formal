//! Standalone comparator for tag-1 clipping packets. It does not certify PSD or an error bound.

const EXPONENT: u64 = 0x7ff0_0000_0000_0000;
const MAGNITUDE: u64 = 0x7fff_ffff_ffff_ffff;

fn decode(packet: &[u8]) -> Result<(usize, Vec<u64>), &'static str> {
    let [tag, row, col, rest @ ..] = packet else {
        return Err("extent");
    };
    if *tag != 1 {
        return Err("layout");
    }
    if row != col {
        return Err("shape");
    }
    let n = usize::from(*row);
    if rest.len() != 16 * n * n {
        return Err("extent");
    }
    let mut words = Vec::with_capacity(2 * n * n);
    for chunk in rest.chunks_exact(8) {
        let word = u64::from_le_bytes(chunk.try_into().expect("eight-byte chunk"));
        if word & EXPONENT == EXPONENT {
            return Err("nonfinite");
        }
        words.push(word);
    }
    Ok((n, words))
}

/// Render separate raw-bit and exact finite-value mismatch counts.
pub fn compare_packets(left: &[u8], right: &[u8]) -> String {
    let (left_n, left_words) = match decode(left) {
        Ok(value) => value,
        Err(reason) => return format!("status=invalid side=left reason={reason}"),
    };
    let (right_n, right_words) = match decode(right) {
        Ok(value) => value,
        Err(reason) => return format!("status=invalid side=right reason={reason}"),
    };
    if left_n != right_n {
        return format!("status=different_shape left_n={left_n} right_n={right_n}");
    }
    let (mut bits, mut values) = (0, 0);
    for (x, y) in left_words.into_iter().zip(right_words) {
        if x != y {
            bits += 1;
            values += usize::from(((x | y) & MAGNITUDE) != 0);
        }
    }
    let status = match (bits, values) {
        (0, _) => "identical",
        (_, 0) => "signed_zero_only",
        _ => "different_values",
    };
    format!("status={status} n={left_n} bit_mismatches={bits} value_mismatches={values}")
}

#[cfg(not(test))]
fn main() -> Result<(), Box<dyn std::error::Error>> {
    use std::fs::File;
    use std::io::Read;
    use std::path::Path;

    fn read_packet(path: &Path) -> std::io::Result<Vec<u8>> {
        const MAX_BYTES: u64 = 3 + 16 * 255 * 255;
        let mut bytes = Vec::new();
        File::open(path)?
            .take(MAX_BYTES + 1)
            .read_to_end(&mut bytes)?;
        Ok(bytes)
    }

    let args: Vec<_> = std::env::args_os().skip(1).collect();
    let [left, right] = args.as_slice() else {
        return Err("usage: compare_clip_packets LEFT RIGHT".into());
    };
    let left = read_packet(Path::new(left))?;
    let right = read_packet(Path::new(right))?;
    println!("{}", compare_packets(&left, &right));
    Ok(())
}
