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
(import ../../../../../org/allbinary/canvas/Processor :as Processor)
(defn- NullHighScoresSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/score/NullHighScoresSingletonFactory" "jm_getInstance" args))
(defn- GameStateFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/state/GameStateFactory" "jm_getInstance" args))
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))

# Java class EndGameProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_process nil)

    
(set jnew_1 (fn jnew_1 [_gameCanvas]
    (var this (JR/constructorTable @{:jclass "EndGameProcessor" :jname "org.allbinary.game.displayable.canvas.EndGameProcessor" :f_gameStateFactory nil :f_gameCanvas nil :f_WAIT 0} jproto))
    (JR/initReceiver this Processor/jproto Processor/jnew_0)
    (put this :f_gameStateFactory (GameStateFactory/jm_getInstance))
    
    (put this :f_WAIT 5000)
        (set (this :f_gameCanvas) _gameCanvas)
    this))
    
(set jm_process (fn jm_process [this]
        (if (JR/invoke (this :f_gameCanvas) :jm_isHighScoreSubmitted)
            (do
            (if (JR/invoke (JR/invoke (this :f_gameCanvas) :jm_getGameStateTimeHelper) :jm_isElapsedTNT (this :f_WAIT))
                (do
                (if (= (JR/invoke (this :f_gameCanvas) :jm_getGameState) ((this :f_gameStateFactory) :f_SHOW_END_RESULT_GAME_STATE))
                    (do
                    (var _highScoresBase ((this :f_gameCanvas) :f_highScoresHelper))
                    (var _highScores (JR/invoke _highScoresBase :jm_getSelectedHighScores))
                    (if (not= _highScores (NullHighScoresSingletonFactory/jm_getInstance))
                        (do
                        (JR/invoke _highScoresBase :jm_selectHighScores)
                        (JR/invoke (JR/invoke (this :f_gameCanvas) :jm_getRealHighScoresPaintable) :jm_setHighScores _highScores)
                        (JR/invoke (this :f_gameCanvas) :jm_setGameState ((this :f_gameStateFactory) :f_SHOW_HIGH_SCORE_GAME_STATE))
                        (JR/invoke (this :f_gameCanvas) :jm_setHighScoresPaintable (JR/invoke (this :f_gameCanvas) :jm_getRealHighScoresPaintable)))))
                    (if (= (JR/invoke (this :f_gameCanvas) :jm_getGameState) ((this :f_gameStateFactory) :f_SHOW_HIGH_SCORE_GAME_STATE))
                    (do
                    (JR/invoke (this :f_gameCanvas) :jm_setGameState ((this :f_gameStateFactory) :f_SHOW_END_RESULT_GAME_STATE))
                    (JR/invoke (this :f_gameCanvas) :jm_setHighScoresPaintable (NullPaintable/jm_getInstance)))))))))))

(set jproto (table/setproto @{:java-type "EndGameProcessor" :java-interfaces [] :jm_process jm_process :jm_process_0 jm_process} Processor/jproto))


