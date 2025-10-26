module App.Run where

import App.Types
import Control.Monad.Reader
import Control.Monad.State

runApp :: Config -> CounterState -> App a -> IO (a, CounterState)
runApp cfg st app = runStateT (runReaderT (unApp app) cfg) st
