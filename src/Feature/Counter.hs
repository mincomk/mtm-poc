module Feature.Counter
  ( loadState
  , saveState
  , incCounter
  , decCounter
  ) where

import App.Types
import Control.Monad.IO.Class (liftIO)
import Data.Yaml (decodeFileEither, encodeFile)
import System.IO.Error (isDoesNotExistError, tryIOError)
import Control.Monad.State
import Control.Monad.Reader

loadState :: App CounterState
loadState = do
  file <- asks cfgFile
  result <- liftIO $ tryIOError (decodeFileEither file)
  case result of
    Left e | isDoesNotExistError e -> pure (CounterState 0)
    Left _ -> error "Failed to read YAML file"
    Right (Left _) -> pure (CounterState 0)
    Right (Right st) -> pure st

saveState :: App ()
saveState = do
  file <- asks cfgFile
  st <- get
  liftIO $ encodeFile file st

incCounter :: App ()
incCounter = modify (\s -> s { count = count s + 1 })

decCounter :: App ()
decCounter = modify (\s -> s { count = count s - 1 })
