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
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameKeyFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/input/PlayerGameInput :as PlayerGameInput)
(defn- GameKeyEvent/jstatic_NONE [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/GameKeyEvent" "jstatic_NONE" args))
(defn- GameKeyEventUtil/jm_getKey [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/GameKeyEventUtil" "jm_getKey" args))
(defn- SpecialGameInputFactory/jstatic_NO_SPECIAL_GAME_INPUT [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/SpecialGameInputFactory" "jstatic_NO_SPECIAL_GAME_INPUT" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class CheatGameInputProcessor
(var jproto nil)
(var jcell_inputProcessor :jnone)
(var jstatic_inputProcessor nil)
(var jsetstatic_inputProcessor nil)
(var jnew_1 nil)
(var jm_update nil)

(set jstatic_inputProcessor (fn jstatic_inputProcessor []
  (when (= jcell_inputProcessor :jnone) (set jcell_inputProcessor (SpecialGameInputFactory/jstatic_NO_SPECIAL_GAME_INPUT)))
  jcell_inputProcessor))
(set jsetstatic_inputProcessor (fn jsetstatic_inputProcessor [value] (set jcell_inputProcessor value)))

    
(set jnew_1 (fn jnew_1 [_gameCanvas]
    (var this (JR/constructorTable @{:jclass "CheatGameInputProcessor" :jname "org.allbinary.game.displayable.canvas.CheatGameInputProcessor" :f_PROCESS_GAME nil :f_gameCanvas nil :f_gameKeyFactory nil} jproto))
        (JR/initReceiver this PlayerGameInput/jproto PlayerGameInput/jnew_3 (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (JR/i32 (- 1)))
    (put this :f_PROCESS_GAME "processGame")
    
    (put this :f_gameKeyFactory (GameKeyFactory/jm_getInstance))
        (set (this :f_gameCanvas) _gameCanvas)
    this))
    
(set jm_update (fn jm_update [this]
        (try
            (do
            (var _gameLayerManager (JR/invoke (this :f_gameCanvas) :jm_getLayerManager))
            (var _list (JR/invoke this :jm_getGameKeyEventList))
            (var _size (JR/invoke _list :jm_size))
            (do
                (var _index 0)
                (var jbreak false)
                (while (and (not jbreak) (< _index _size))
                    (label jcontinue
                (var _anyType ((_list :f_objectArray) _index))
                (var _key (GameKeyEventUtil/jm_getKey _anyType))
                (if (= _key (JR/invoke ((this :f_gameKeyFactory) :f_LEVEL_DOWN) :jm_getId))
                    (do
                    (JR/invoke (jstatic_inputProcessor) :jm_strafeLeft)
                    (do (set jbreak true) (return jcontinue)))
                    (if (= _key (JR/invoke ((this :f_gameKeyFactory) :f_LEVEL_UP) :jm_getId))
                    (do
                    (JR/invoke (jstatic_inputProcessor) :jm_strafeRight)
                    (do (set jbreak true) (return jcontinue)))))
                (if (= _key (JR/invoke ((this :f_gameKeyFactory) :f_LEFT) :jm_getId))
                    (do
                    (JR/invoke (jstatic_inputProcessor) :jm_left)
                    (do (set jbreak true) (return jcontinue)))
                    (if (= _key (JR/invoke ((this :f_gameKeyFactory) :f_RIGHT) :jm_getId))
                    (do
                    (JR/invoke (jstatic_inputProcessor) :jm_right)
                    (do (set jbreak true) (return jcontinue)))
                    (if (= _key (JR/invoke ((this :f_gameKeyFactory) :f_UP) :jm_getId))
                    (do
                    (JR/invoke (jstatic_inputProcessor) :jm_up)
                    (do (set jbreak true) (return jcontinue)))
                    (if (= _key (JR/invoke ((this :f_gameKeyFactory) :f_DOWN) :jm_getId))
                    (do
                    (JR/invoke (jstatic_inputProcessor) :jm_down)
                    (do (set jbreak true) (return jcontinue)))
                    (if (= _key (JR/invoke ((this :f_gameKeyFactory) :f_KEY_NUM1) :jm_getId))
                    (do
                    (JR/invoke (jstatic_inputProcessor) :jm_special1 _gameLayerManager (GameKeyEvent/jstatic_NONE))
                    (do (set jbreak true) (return jcontinue)))
                    (if (= _key (JR/invoke ((this :f_gameKeyFactory) :f_KEY_NUM3) :jm_getId))
                    (do
                    (JR/invoke (jstatic_inputProcessor) :jm_special2 _gameLayerManager (GameKeyEvent/jstatic_NONE))
                    (do (set jbreak true) (return jcontinue))))))))))
                    (unless jbreak (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke _list :jm_clear))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_UPDATE) _e))))))

(set jproto (table/setproto @{:java-type "CheatGameInputProcessor" :java-interfaces [] :jm_update jm_update :jm_update_0 jm_update} PlayerGameInput/jproto))


