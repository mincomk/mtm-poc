{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE TemplateHaskell #-}

module App.Types where

import Control.Monad.Reader
import Control.Monad.State
import Data.Map (Map)
import Data.Yaml (FromJSON, ToJSON)
import GHC.Generics (Generic)
import Lens.Micro.TH (makeLenses)

newtype Config = Config
    { storeFile :: FilePath
    }
    deriving (Show)

data AppState = AppState
    { _dir :: FilePath
    , _versions :: Map String Integer
    }
    deriving (Show, Generic)

makeLenses ''AppState

instance FromJSON AppState
instance ToJSON AppState

newtype App a = App
    { unApp :: ReaderT Config (StateT AppState IO) a
    }
    deriving (Functor, Applicative, Monad, MonadIO, MonadReader Config, MonadState AppState)
