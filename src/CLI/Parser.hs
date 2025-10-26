module CLI.Parser where

import Options.Applicative

data Command
  = CmdInc
  | CmdDec
  deriving (Show, Eq)

data Options = Options
  { optFile    :: FilePath
  , optCommand :: Command
  } deriving (Show)

parseOptions :: Parser Options
parseOptions =
  Options
    <$> strOption
          ( long "file"
         <> short 'f'
         <> metavar "FILE"
         <> help "YAML file to store counter"
         <> value "counter.yaml"
         <> showDefault )
    <*> hsubparser
          ( command "inc" (info (pure CmdInc) (progDesc "Increment counter"))
         <> command "dec" (info (pure CmdDec) (progDesc "Decrement counter")) )

getOptions :: IO Options
getOptions = execParser opts
  where
    opts = info (parseOptions <**> helper)
      ( fullDesc
     <> progDesc "Simple counter CLI with YAML persistence"
     <> header "myapp - modular YAML counter" )



