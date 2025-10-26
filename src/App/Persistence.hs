module App.Persistence where

import App.Types
import Data.Yaml
import System.IO.Error

getStateFromFile :: Config -> IO AppState
getStateFromFile cfg = do
    let filePath = storeFile cfg
    result <- tryIOError (decodeFileEither filePath)

    case result of
        Left e | isDoesNotExistError e -> error "Store file does not exist"
        Left _ -> error "Failed to read YAML file"
        Right (Left _) -> error "YAML file is corrupted"
        Right (Right st) -> pure st

saveStateToFile :: Config -> AppState -> IO ()
saveStateToFile cfg st = do
    let filePath = storeFile cfg
    encodeFile filePath st
