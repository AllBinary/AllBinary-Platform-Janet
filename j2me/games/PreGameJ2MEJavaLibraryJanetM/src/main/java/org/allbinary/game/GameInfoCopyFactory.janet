#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameInfo/jnew_5 [& args] (JR/call jfile "./GameInfo" "jnew_5" args))

# Java class GameInfoCopyFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstanceMaxLevel nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameInfoCopyFactory" :jname "org.allbinary.game.GameInfoCopyFactory"} jproto))
    this))

    
(set jm_getInstanceMaxLevel (fn jm_getInstanceMaxLevel [_gameInfo _maxLevel]
        (GameInfo/jnew_5 (JR/invoke _gameInfo :jm_getGameType) (JR/invoke _gameInfo :jm_getGameMode) (JR/invoke _gameInfo :jm_getPlayerType) _maxLevel (JR/invoke _gameInfo :jm_getCurrentLevel))))
    
(set jm_getInstance (fn jm_getInstance [_gameInfo]
        (GameInfo/jnew_5 (JR/invoke _gameInfo :jm_getGameType) (JR/invoke _gameInfo :jm_getGameMode) (JR/invoke _gameInfo :jm_getPlayerType) (JR/invoke _gameInfo :jm_getHighestLevel) (JR/invoke _gameInfo :jm_getCurrentLevel))))

(set jproto @{:java-type "GameInfoCopyFactory" :java-interfaces [] })


