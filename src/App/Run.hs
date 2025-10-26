module App.Run where

import App.Persistence
import App.Types
import Control.Monad.Reader
import Control.Monad.State

runApp :: Config -> AppState -> App a -> IO (a, AppState)
runApp cfg st app = runStateT (runReaderT (unApp app) cfg) st

runAppWithPersistence :: Config -> App () -> IO ()
runAppWithPersistence cfg app = do
    st <- getStateFromFile cfg
    (_, newState) <- runApp cfg st app
    saveStateToFile cfg newState
