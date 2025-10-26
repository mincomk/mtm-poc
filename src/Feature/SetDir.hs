module Feature.SetDir (SetDirParams (..)) where

import App.Types
import Lens.Micro.Mtl

newtype SetDirParams = SetDirParams
    { sdPath :: FilePath
    }
    deriving (Show, Eq)

setDir :: SetDirParams -> App ()
setDir (SetDirParams path) = dir .= path
