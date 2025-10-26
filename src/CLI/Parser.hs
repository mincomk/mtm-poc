module CLI.Parser where

import Feature.SetDir (SetDirParams (..))
import Feature.SetVersion (SetVersionParams (..))
import Options.Applicative

data Command
    = CmdInit
    | CmdSetDir SetDirParams
    | CmdSetVersion SetVersionParams
    deriving (Show, Eq)

data Options = Options
    { optFile :: FilePath
    , optCommand :: Command
    }
    deriving (Show)

parseOptions :: Parser Options
parseOptions =
    Options
        <$> strOption
            ( long "file"
                <> short 'c'
                <> metavar "FILE"
                <> help "YAML file to store counter"
                <> value "mtm-poc.yaml"
                <> showDefault
            )
        <*> hsubparser
            ( command "init" (info (pure CmdInit) (progDesc "Initiate a mtm-poc project"))
                <> command "set-dir" (info (CmdSetDir <$> parseSetDir) (progDesc "Set directory"))
                <> command "set-version" (info (CmdSetVersion <$> parseSetVersion) (progDesc "Set version"))
            )

parseSetDir :: Parser SetDirParams
parseSetDir =
    SetDirParams
        <$> argument auto (metavar "DIR" <> help "Directory")

parseSetVersion :: Parser SetVersionParams
parseSetVersion =
    SetVersionParams
        <$> argument str (metavar "NAME" <> help "Document name")
        <*> argument str (metavar "LANG" <> help "Language")
        <*> argument auto (metavar "VERSION" <> help "Version")

getOptions :: IO Options
getOptions = execParser opts
  where
    opts =
        info
            (parseOptions <**> helper)
            ( fullDesc
                <> progDesc "Simple markdown translation manager"
                <> header "zako"
            )
