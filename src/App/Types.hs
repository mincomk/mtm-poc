{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}

module App.Types where

import Control.Monad.Reader
import Control.Monad.State
import Data.Text (Text)
import Data.Yaml (FromJSON, ToJSON)
import GHC.Generics (Generic)

data Config = Config
    { cfgFile :: FilePath
    }
    deriving (Show)

data CounterState = CounterState
    { count :: Int
    }
    deriving (Show, Generic)

instance FromJSON CounterState
instance ToJSON CounterState

newtype App a = App
    { unApp :: ReaderT Config (StateT CounterState IO) a
    }
    deriving (Functor, Applicative, Monad, MonadIO, MonadReader Config, MonadState CounterState)
