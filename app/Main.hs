
module Main where

import App.Types
import App.Run
import CLI.Parser
import Feature.Counter
import Control.Monad.State

main :: IO ()
main = do
  opts <- getOptions
  let cfg = Config { cfgFile = optFile opts }

  ((), stFinal) <- runApp cfg (CounterState 0) $ do
    st <- loadState
    put st
    case optCommand opts of
      CmdInc -> incCounter
      CmdDec -> decCounter
    saveState

  putStrLn $ "New counter value: " ++ show (count stFinal)

