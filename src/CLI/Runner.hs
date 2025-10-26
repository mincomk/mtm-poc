module CLI.Runner where

runCli :: IO ()
runCli = do
    options <- getOptions 
    let cfg = Config $ optFile options
