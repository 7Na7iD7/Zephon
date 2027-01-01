//! They are on `PATH`, where the system looks itself.

use std::ffi::OsStr;
use std::path::PathBuf;

#[expect(clippy::unnecessary_wraps, reason = "elsewhere there may be none")]
pub(crate) fn find(program: &OsStr) -> Option<PathBuf> {
    Some(program.into())
}

/// The Python there is: what somebody made under `~/.local/lib/zephon`, else the system's.
pub fn python() -> PathBuf {
    let own = std::env::home_dir().map(|home| home.join(".local/lib/zephon/runtime/bin/python"));
    own.filter(|python| python.exists())
        .unwrap_or_else(|| "python3".into())
}
