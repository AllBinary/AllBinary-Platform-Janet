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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(import ../../../java/lang/Integer :as Integer)
(defn- GameTypeFactory/jm_getInstance [& args] (JR/call jfile "./GameTypeFactory" "jm_getInstance" args))
(defn- GameMode/jstatic_NONE [& args] (JR/call jfile "./GameMode" "jstatic_NONE" args))
(defn- PlayerTypesFactory/jm_getInstance [& args] (JR/call jfile "./PlayerTypesFactory" "jm_getInstance" args))
(defn- GameInfoData/jm_getInstance [& args] (JR/call jfile "./GameInfoData" "jm_getInstance" args))

# Java class GameInfo
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jcell_LEVEL_NAME :jnone)
(var jstatic_LEVEL_NAME nil)
(var jsetstatic_LEVEL_NAME nil)
(var jnew_5 nil)
(var jm_getGameType nil)
(var jm_getGameMode nil)
(var jm_getPlayerType nil)
(var jm_getHighestLevel nil)
(var jm_setHighestLevel nil)
(var jm_getCurrentLevel nil)
(var jm_setCurrentLevel nil)
(var jm_nextGameLevel nil)
(var jm_previousGameLevel nil)
(var jm_isLastLevel nil)
(var jm_toHashtable nil)
(var jm_toString nil)

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (jnew_5 ((GameTypeFactory/jm_getInstance) :f_NONE) (GameMode/jstatic_NONE) ((PlayerTypesFactory/jm_getInstance) :f_PLAYER_TYPE_ONE) (JR/i32 (- 1)) (JR/i32 (- 1)))))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

(set jstatic_LEVEL_NAME (fn jstatic_LEVEL_NAME []
  (when (= jcell_LEVEL_NAME :jnone) (set jcell_LEVEL_NAME "LEVEL"))
  jcell_LEVEL_NAME))
(set jsetstatic_LEVEL_NAME (fn jsetstatic_LEVEL_NAME [value] (set jcell_LEVEL_NAME value)))

    
(set jnew_5 (fn jnew_5 [_gameType _gameMode _playerType _highestLevel _currentLevel]
    (var this (JR/constructorTable @{:jclass "GameInfo" :jname "org.allbinary.game.GameInfo" :f_logUtil nil :f_gameInfoData nil :f_gameType nil :f_gameMode nil :f_playerType nil :f_highestLevel 0 :f_currentLevel 0 :f_NEW_LEVEL nil :f_SET_CURRENT_LEVEL nil :f_NEXT_GAME_LEVEL nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_gameInfoData (GameInfoData/jm_getInstance))
    
    
    
    
    
    (put this :f_NEW_LEVEL "New Level: ")
    (put this :f_SET_CURRENT_LEVEL "setCurrentLevel")
    (put this :f_NEXT_GAME_LEVEL "nextGameLevel")
        (set (this :f_gameType) _gameType)
        (set (this :f_gameMode) _gameMode)
        (JR/invoke this :jm_setHighestLevel _highestLevel)
        (set (this :f_currentLevel) _currentLevel)
        (set (this :f_playerType) _playerType)
    this))
    
(set jm_getGameType (fn jm_getGameType [this]
        (this :f_gameType)))
    
(set jm_getGameMode (fn jm_getGameMode [this]
        (this :f_gameMode)))
    
(set jm_getPlayerType (fn jm_getPlayerType [this]
        (this :f_playerType)))
    
(set jm_getHighestLevel (fn jm_getHighestLevel [this]
        (this :f_highestLevel)))
    
(set jm_setHighestLevel (fn jm_setHighestLevel [this _highestLevel]
        (set (this :f_highestLevel) _highestLevel)))
    
(set jm_getCurrentLevel (fn jm_getCurrentLevel [this]
        (this :f_currentLevel)))
    
(set jm_setCurrentLevel (fn jm_setCurrentLevel [this _currentLevel]
        (set (this :f_currentLevel) _currentLevel)
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (this :f_NEW_LEVEL)) :jm_appendint (JR/invoke this :jm_getCurrentLevel)) :jm_toString) this (this :f_SET_CURRENT_LEVEL))))
    
(set jm_nextGameLevel (fn jm_nextGameLevel [this]
        (if (< (JR/invoke this :jm_getCurrentLevel) (JR/invoke this :jm_getHighestLevel))
            (do
            (set (this :f_currentLevel) (JR/i32 (+ (this :f_currentLevel) 1)))))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonLabels/jm_getInstance) :f_NEXT)) :jm_append ((CommonSeps/jm_getInstance) :f_SPACE)) :jm_append (this :f_NEW_LEVEL)) :jm_appendint (JR/invoke this :jm_getCurrentLevel)) :jm_toString) this (this :f_NEXT_GAME_LEVEL))))
    
(set jm_previousGameLevel (fn jm_previousGameLevel [this]
        (if (> (JR/invoke this :jm_getCurrentLevel) 1)
            (do
            (set (this :f_currentLevel) (JR/i32 (- (this :f_currentLevel) 1)))))))
    
(set jm_isLastLevel (fn jm_isLastLevel [this]
        (if (>= (JR/invoke this :jm_getCurrentLevel) (JR/invoke this :jm_getHighestLevel))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_toHashtable (fn jm_toHashtable [this]
        (var _hashtable (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
        (JR/invoke _hashtable :jm_put ((this :f_gameInfoData) :f_GAME_TYPE) (JR/invoke (JR/invoke this :jm_getGameType) :jm_toString))
        (JR/invoke _hashtable :jm_put ((this :f_gameInfoData) :f_GAME_MODE) (JR/invoke (this :f_gameMode) :jm_toString))
        (JR/invoke _hashtable :jm_put ((this :f_gameInfoData) :f_PLAYER_TYPE) (JR/invoke (this :f_playerType) :jm_toString))
        (JR/invoke _hashtable :jm_put ((this :f_gameInfoData) :f_HIGHEST_LEVEL) (JR/str (JR/invoke this :jm_getHighestLevel)))
        (JR/invoke _hashtable :jm_put ((this :f_gameInfoData) :f_CURRENT_LEVEL) (JR/str (this :f_currentLevel)))
        _hashtable))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _commonSeps (CommonSeps/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append ((this :f_gameInfoData) :f_GAME_TYPE))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_EQUALS))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (JR/invoke this :jm_getGameType) :jm_toString))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append ((this :f_gameInfoData) :f_GAME_MODE))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_EQUALS))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_gameMode) :jm_toString))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append ((this :f_gameInfoData) :f_PLAYER_TYPE))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_EQUALS))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (this :f_playerType)))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append ((this :f_gameInfoData) :f_HIGHEST_LEVEL))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getHighestLevel))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_COMMA_SEP))
        (JR/invoke _stringBuffer :jm_append ((this :f_gameInfoData) :f_CURRENT_LEVEL))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_EQUALS))
        (JR/invoke _stringBuffer :jm_appendint (this :f_currentLevel))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "GameInfo" :java-interfaces [] :jm_getGameType jm_getGameType :jm_getGameType_0 jm_getGameType :jm_getGameMode jm_getGameMode :jm_getGameMode_0 jm_getGameMode :jm_getPlayerType jm_getPlayerType :jm_getPlayerType_0 jm_getPlayerType :jm_getHighestLevel jm_getHighestLevel :jm_getHighestLevel_0 jm_getHighestLevel :jm_setHighestLevel jm_setHighestLevel :jm_setHighestLevel_1 jm_setHighestLevel :jm_getCurrentLevel jm_getCurrentLevel :jm_getCurrentLevel_0 jm_getCurrentLevel :jm_setCurrentLevel jm_setCurrentLevel :jm_setCurrentLevel_1 jm_setCurrentLevel :jm_nextGameLevel jm_nextGameLevel :jm_nextGameLevel_0 jm_nextGameLevel :jm_previousGameLevel jm_previousGameLevel :jm_previousGameLevel_0 jm_previousGameLevel :jm_isLastLevel jm_isLastLevel :jm_isLastLevel_0 jm_isLastLevel :jm_toHashtable jm_toHashtable :jm_toHashtable_0 jm_toHashtable :jm_toString jm_toString :jm_toString_0 jm_toString})


