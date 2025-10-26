module Feature.SetVersion (SetVersionParams (..)) where

import App.Types (App, versions)
import Data.Map (insert)
import Lens.Micro.Mtl

data SetVersionParams
    = SetVersionParams
    { svName :: String
    , svLanguage :: String
    , svVersion :: Integer
    }
    deriving (Show, Eq)

setVersion :: SetVersionParams -> App ()
setVersion (SetVersionParams name language version) = do
    let key = name ++ "/" ++ language
    versions %= insert key version
