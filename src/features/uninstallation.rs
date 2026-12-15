//! **uninstallation** is a module that contains the functions needed to uninstall a mod
//!
//! This includes:
//! * **locating**: Finding the mod by name in the data file
//! * **deleting**: Removing every file that belongs to the mod from disk
//! * **updating the saved data**: Removing the mod entry from the data file
//!
//! API function: [`uninstall_mod`]

use crate::data::mods::{Mods, DataInteractionError, Mod};

use std::fs::remove_file;
use std::path::PathBuf;

use thiserror::Error;



/// Removes a mod's files from disk and deletes its entry from the data file
///
/// # Arguments
/// * `config` - Mutable reference to the current [`Data`] state
/// * `mod_name` - Name of the mod to uninstall
///
/// # Returns
/// * [`Ok`] -> A clone of the [`Mod`] that was uninstalled
/// * [`Err`] -> The type of error that occurred
///
/// # Errors
/// * [`UninstallationError::DataSaving`] if no mod with `mod_name` exists, or the data file could not be updated
/// * [`UninstallationError::FileDeletion`] if one of the mod's files could not be removed from disk
pub fn uninstall(mod_names: &[&str], mods: &mut Mods) -> Result<Vec<Mod>, UninstallationError> {
    let mut uninstall = Vec::with_capacity(mod_names.len());

    for name in mod_names {
        let mod_to_uninstall = mods.get_mod_by_name(name)?;
    
        remove_mod_files(&mod_to_uninstall.1.files)?;
    
        mods
            .remove_mod(mod_to_uninstall.0)
            .map_err(UninstallationError::DataSaving)?;

        uninstall.push(mod_to_uninstall.1);
    }

    Ok(uninstall)
}

/// Errors that could occur while uninstalling a mod
#[derive(Error, Debug)]
pub enum UninstallationError {
    /// A specific file could not be removed from the game directory
    #[error("Couldn't remove {0} from the game's directory. {1}")]
    FileDeletion(PathBuf, std::io::Error),

    /// The data file could not be updated after the mod files were deleted
    #[error("Couldn't update data file (data.json found inside data dir of OS). {0}")]
    DataSaving(#[from] DataInteractionError),
}

/// Deletes every file in `mod_files` from disk
///
/// Stops at the first failure and returns an error; files deleted before the
/// failure are not restored.
///
/// # Arguments
/// * `mod_files` - Slice of absolute paths to the files to delete
///
/// # Returns
/// * [`Ok`] -> `()` if all files were deleted successfully
/// * [`Err`] -> The type of error that occurred
///
/// # Errors
/// * [`UninstallationError::FileDeletion`] if any file could not be removed
pub fn remove_mod_files(mod_files: &[PathBuf]) -> Result<(), UninstallationError> {
    for file in mod_files {
        remove_file(&file).map_err(|er| UninstallationError::FileDeletion(file.clone(), er))?;
    }

    Ok(())
}