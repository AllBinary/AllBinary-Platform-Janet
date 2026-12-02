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
(defn- GamePersistanceStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/GamePersistanceStrings" "jm_getInstance" args))
(import ../../../../org/allbinary/game/input/mapping/PersistentInputMapping :as PersistentInputMapping)
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "./GameKeyFactory" "jm_getInstance" args))

# Java class NormalJ2MEDefaultGameInputMapping
(var jproto nil)
(var jnew_0 nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NormalJ2MEDefaultGameInputMapping" :jname "org.allbinary.game.input.NormalJ2MEDefaultGameInputMapping"} jproto))
        (JR/initReceiver this PersistentInputMapping/jproto PersistentInputMapping/jnew_1 ((GamePersistanceStrings/jm_getInstance) :f_DEFAULT_INPUT_MAPPING_RECORD_ID))
        (var _inputToGameKeyMapping (JR/invoke this :jm_getInputMapping))
        (var _gameKeyFactory (GameKeyFactory/jm_getInstance))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_gameKeyFactory :f_KEY_NUM2))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_gameKeyFactory :f_KEY_NUM4))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_gameKeyFactory :f_KEY_NUM6))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_gameKeyFactory :f_KEY_NUM8))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM1) (_gameKeyFactory :f_GAME_A))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM3) (_gameKeyFactory :f_GAME_B))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM7) (_gameKeyFactory :f_GAME_C))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM9) (_gameKeyFactory :f_GAME_D))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEVEL_DOWN) (_gameKeyFactory :f_LEVEL_DOWN))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEVEL_UP) (_gameKeyFactory :f_LEVEL_UP))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_gameKeyFactory :f_UP))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_gameKeyFactory :f_DOWN))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_gameKeyFactory :f_LEFT))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_gameKeyFactory :f_RIGHT))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_POUND) (_gameKeyFactory :f_KEY_POUND))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_STAR) (_gameKeyFactory :f_KEY_STAR))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM1) (_gameKeyFactory :f_KEY_NUM1))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM3) (_gameKeyFactory :f_KEY_NUM3))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM5) (_gameKeyFactory :f_KEY_NUM5))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM7) (_gameKeyFactory :f_KEY_NUM7))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM9) (_gameKeyFactory :f_KEY_NUM9))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM0) (_gameKeyFactory :f_KEY_NUM0))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM1) (_gameKeyFactory :f_FIRE))
    this))

(set jproto (table/setproto @{:java-type "NormalJ2MEDefaultGameInputMapping" :java-interfaces [] } PersistentInputMapping/jproto))


