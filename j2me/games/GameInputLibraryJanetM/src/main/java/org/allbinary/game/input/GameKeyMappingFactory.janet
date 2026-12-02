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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "./InputFactory" "jm_getInstance" args))
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "./GameKeyFactory" "jm_getInstance" args))

# Java class GameKeyMappingFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getGameKey nil)
(var jm_setGameKey nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameKeyMappingFactory" :jname "org.allbinary.game.input.GameKeyMappingFactory" :f_intKeyToGameKey nil} jproto))
    (put this :f_intKeyToGameKey (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
        (var _gameKeyFactory (GameKeyFactory/jm_getInstance))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_NONE))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_UP))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_DOWN))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_LEFT))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_RIGHT))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_POUND))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_STAR))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM0))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM1))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM2))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM3))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM4))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM5))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM6))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM7))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM8))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_KEY_NUM9))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_GAME_A))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_GAME_B))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_GAME_C))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_GAME_D))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_FIRE))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_LEVEL_DOWN))
        (JR/invoke this :jm_setGameKey (_gameKeyFactory :f_LEVEL_UP))
    this))
    
(set jm_getGameKey (fn jm_getGameKey [this _key]
        ((this :f_intKeyToGameKey) _key)))
    
(set jm_setGameKey (fn jm_setGameKey [this _gameKey]
        (set ((this :f_intKeyToGameKey) (JR/invoke _gameKey :jm_getId)) _gameKey)))

(set jproto @{:java-type "GameKeyMappingFactory" :java-interfaces [] :jm_getGameKey jm_getGameKey :jm_getGameKey_1 jm_getGameKey :jm_setGameKey jm_setGameKey :types_jm_setGameKey_1 ["Any" "GameKey" ]  :jm_setGameKey_1 jm_setGameKey})


