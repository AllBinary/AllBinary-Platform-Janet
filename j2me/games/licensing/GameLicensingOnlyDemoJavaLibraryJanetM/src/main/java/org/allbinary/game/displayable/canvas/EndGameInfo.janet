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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class EndGameInfo
(var jproto nil)
(var jnew_0 nil)
(var jm_update nil)
(var jm_getGameOverStr nil)
(var jm_setGameOverStr nil)
(var jm_getWinStr nil)
(var jm_setWinStr nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "EndGameInfo" :jname "org.allbinary.game.displayable.canvas.EndGameInfo" :f_NORMAL_GAME_OVER_WIN nil :f_TEASER_DEMO_GAME_END_LAST_LEVEL nil :f_TEASER_DEMO_GAME_END nil :f_gameOverStr nil :f_winStr nil} jproto))
    (put this :f_NORMAL_GAME_OVER_WIN "You Won")
    (put this :f_TEASER_DEMO_GAME_END_LAST_LEVEL "End of Demo.")
    (put this :f_TEASER_DEMO_GAME_END "Demo Game Over.")
    (put this :f_gameOverStr ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_winStr (this :f_gameOverStr))
    this))

    
(set jm_update (fn jm_update [this _gameInfo _myCanvas]
        (if (JR/invoke _gameInfo :jm_isLastLevel)
            (do
            (JR/invoke this :jm_setWinStr (this :f_TEASER_DEMO_GAME_END_LAST_LEVEL))
            (JR/invoke this :jm_setGameOverStr (this :f_TEASER_DEMO_GAME_END_LAST_LEVEL)))
            (do
            (JR/invoke this :jm_setWinStr (this :f_NORMAL_GAME_OVER_WIN))
            (JR/invoke this :jm_setGameOverStr (this :f_TEASER_DEMO_GAME_END))))))
    
(set jm_getGameOverStr (fn jm_getGameOverStr [this]
        (this :f_gameOverStr)))
    
(set jm_setGameOverStr (fn jm_setGameOverStr [this _gameOverStr]
        (set (this :f_gameOverStr) _gameOverStr)))
    
(set jm_getWinStr (fn jm_getWinStr [this]
        (this :f_winStr)))
    
(set jm_setWinStr (fn jm_setWinStr [this _winStr]
        (set (this :f_winStr) _winStr)))

(set jproto @{:java-type "EndGameInfo" :java-interfaces [] :jm_update jm_update :types_jm_update_2 ["Any" "GameInfo" "MyCanvas" ]  :jm_update_2 jm_update :jm_getGameOverStr jm_getGameOverStr :jm_getGameOverStr_0 jm_getGameOverStr :jm_setGameOverStr jm_setGameOverStr :types_jm_setGameOverStr_1 ["Any" "String" ]  :jm_setGameOverStr_1 jm_setGameOverStr :jm_getWinStr jm_getWinStr :jm_getWinStr_0 jm_getWinStr :jm_setWinStr jm_setWinStr :types_jm_setWinStr_1 ["Any" "String" ]  :jm_setWinStr_1 jm_setWinStr})


