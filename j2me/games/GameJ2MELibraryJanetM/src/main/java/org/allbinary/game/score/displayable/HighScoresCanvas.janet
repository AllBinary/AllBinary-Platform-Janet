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
# package org.allbinary.game.score.displayable

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/displayable/canvas/GameCommandCanvas :as GameCommandCanvas)
(defn- ColorFillPaintableFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/paint/ColorFillPaintableFactory" "jm_getInstance" args))
(defn- HighScoreCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/score/HighScoreCommandsFactory" "jm_getInstance" args))
(defn- HighScoresHelperBase/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/score/HighScoresHelperBase" "jnew_0" args))
(defn- NoHighScoresFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/score/NoHighScoresFactory" "jm_getInstance" args))
(defn- NullHighScoresSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/score/NullHighScoresSingletonFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- SimpleTextPaintable/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/SimpleTextPaintable" "jnew_2" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- SecondaryThreadPool/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/thread/SecondaryThreadPool" "jm_getInstance" args))
(defn- HighScoreRunnable/jnew_1 [& args] (JR/call jfile "./HighScoreRunnable" "jnew_1" args))

# Java class HighScoresCanvas
(var jproto nil)
(var jcell_NAME :jnone)
(var jstatic_NAME nil)
(var jsetstatic_NAME nil)
(var jnew_6 nil)
(var jm_initCommands nil)
(var jm_open nil)
(var jm_close nil)
(var jm_paint nil)
(var jm_executeUpdate nil)
(var jm_getHighScoresPaintable nil)
(var jm_setHighScoresArray nil)
(var jm_updateCommand nil)
(var jm_getGameInfo nil)
(var jm_setPaintable nil)

(set jstatic_NAME (fn jstatic_NAME []
  (when (= jcell_NAME :jnone) (set jcell_NAME "HighScoresCanvas"))
  jcell_NAME))
(set jsetstatic_NAME (fn jsetstatic_NAME [value] (set jcell_NAME value)))

    
(set jnew_6 (fn jnew_6 [_commandListener _allBinaryGameLayerManager _gameInfo _paintable _highScoresFactoryInterface _highScoresCanvasInputProcessorFactoryInterface]
    (var this (JR/constructorTable @{:jclass "HighScoresCanvas" :jname "org.allbinary.game.score.displayable.HighScoresCanvas" :f_paintable nil :f_highScoreCommandsFactory nil :f_waitPaintable nil :f_highScoresPaintable nil :f_highScoresFactoryInterface nil :f_colorFillPaintable nil :f_highScoresHelper nil :f_gameInfo nil :f_highScoresCanvasInputProcessor nil :f_currentCommand nil :f_hasPainted false} jproto))
        (JR/initReceiver this GameCommandCanvas/jproto GameCommandCanvas/jnew_4 _commandListener (jstatic_NAME) (JR/invoke _allBinaryGameLayerManager :jm_getBackgroundBasicColor) (JR/invoke _allBinaryGameLayerManager :jm_getForegroundBasicColor))
    (put this :f_paintable (NullPaintable/jm_getInstance))
    (put this :f_highScoreCommandsFactory (HighScoreCommandsFactory/jm_getInstance))
    (put this :f_waitPaintable (SimpleTextPaintable/jnew_2 ((this :f_commonStrings) :f_PLEASE_WAIT_FOR_SERVER) ((BasicColorFactory/jm_getInstance) :f_WHITE)))
    
    
    
    (put this :f_highScoresHelper (HighScoresHelperBase/jnew_0))
    
    
    (put this :f_currentCommand (((this :f_highScoreCommandsFactory) :f_HIGH_SCORE_COMMANDS) 0))
    (put this :f_hasPainted false)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (set (this :f_highScoresPaintable) _paintable)
        (set (this :f_highScoresFactoryInterface) _highScoresFactoryInterface)
        (set (this :f_highScoresCanvasInputProcessor) (JR/invoke _highScoresCanvasInputProcessorFactoryInterface :jm_getInstance this))
        (set (this :f_gameInfo) _gameInfo)
        (JR/invoke (this :f_waitPaintable) :jm_setBasicColorP (JR/invoke _allBinaryGameLayerManager :jm_getForegroundBasicColor))
        (JR/invoke (JR/invoke this :jm_getHighScoresPaintable) :jm_setBasicColorP (JR/invoke _allBinaryGameLayerManager :jm_getForegroundBasicColor))
        (set (this :f_colorFillPaintable) (JR/invoke (ColorFillPaintableFactory/jm_getInstance) :jm_getInstance (JR/invoke _allBinaryGameLayerManager :jm_getBackgroundBasicColor) false))
        (if (= (length (JR/invoke (this :f_highScoresHelper) :jm_getHighScoresArray)) (length ((NoHighScoresFactory/jm_getInstance) :f_NO_HIGH_SCORES)))
            (do
            (JR/invoke this :jm_setPaintable (this :f_waitPaintable)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "Show HighScores that are already loaded" this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (JR/invoke this :jm_updateCommand (this :f_currentCommand))
            (JR/invoke this :jm_setPaintable (JR/invoke this :jm_getHighScoresPaintable))))
        (JR/invoke (SecondaryThreadPool/jm_getInstance) :jm_runTask (HighScoreRunnable/jnew_1 this))
    this))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
        (JR/invoke this :jm_removeAllCommands)
        (JR/invoke this :jm_addCommand ((GameCommandsFactory/jm_getInstance) :f_CLOSE_AND_SHOW_GAME_CANVAS))
        (JR/invoke this :jm_setCommandListener _cmdListener)))
    
(set jm_open (fn jm_open [this]
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_open)
        (JR/invoke (this :f_highScoresCanvasInputProcessor) :jm_open)))
    
(set jm_close (fn jm_close [this]
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_close)
        (JR/invoke (this :f_highScoresCanvasInputProcessor) :jm_close)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_colorFillPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_paintable) :jm_paint _graphics)
        (if (not= (this :f_waitPaintable) (this :f_paintable))
            (do
            (JR/invoke (this :f_highScoresCanvasInputProcessor) :jm_paint _graphics)))
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_paint _graphics)
        (set (this :f_hasPainted) true)))
    
(set jm_executeUpdate (fn jm_executeUpdate [this]
        (try
            (do
            (JR/invoke (this :f_highScoresFactoryInterface) :jm_fetchHighScores (JR/invoke this :jm_getGameInfo) this))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_UPDATE) _e))))))
    
(set jm_getHighScoresPaintable (fn jm_getHighScoresPaintable [this]
        (this :f_highScoresPaintable)))
    
(set jm_setHighScoresArray (fn jm_setHighScoresArray [this _highScoresArray]
        (try
            (do
            (if (not (nil? _highScoresArray))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_START)) :jm_appendint (length _highScoresArray)) :jm_toString) this "setHighScoresArray"))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "setHighScoresArray")))
            (JR/invoke (this :f_highScoresHelper) :jm_setHighScoresArray _highScoresArray)
            (JR/invoke this :jm_updateCommand (this :f_currentCommand))
            (JR/invoke this :jm_setPaintable (JR/invoke this :jm_getHighScoresPaintable)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_UPDATE) _e))))))
    
(set jm_updateCommand (fn jm_updateCommand [this _command]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_START)) :jm_append (JR/toString (this :f_stringUtil))) :jm_toString) this ((this :f_commonStrings) :f_UPDATE))
        (var _gameCommandsFactory (GameCommandsFactory/jm_getInstance))
        (if (JR/invoke (this :f_highScoreCommandsFactory) :jm_isHighScoreCommand _command)
            (do
            (var _index (JR/invoke (this :f_highScoreCommandsFactory) :jm_getIndex _command))
            (var _nextIndex (JR/i32 (+ _index 1)))
            (var _highScoresArray (JR/invoke (this :f_highScoresHelper) :jm_getHighScoresArray))
            (if (>= _nextIndex (length _highScoresArray))
                (do
                (set _nextIndex 0)))
            (if (> (length _highScoresArray) 0)
                (do
                (JR/invoke (JR/invoke this :jm_getHighScoresPaintable) :jm_setHighScores (_highScoresArray _index)))
                (do
                (JR/invoke (JR/invoke this :jm_getHighScoresPaintable) :jm_setHighScores (NullHighScoresSingletonFactory/jm_getInstance))))
            (if (not= _index _nextIndex)
                (do
                (JR/invoke this :jm_removeAllCommands)
                (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_CLOSE_AND_SHOW_GAME_CANVAS))
                (JR/invoke this :jm_addCommand (((this :f_highScoreCommandsFactory) :f_HIGH_SCORE_COMMANDS) _nextIndex))))))
        (set (this :f_currentCommand) _command)
        (JR/invoke this :jm_close)
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_initMenu)
        (JR/invoke this :jm_open)
        (JR/invoke (this :f_repaintBehavior) :jm_onChangeRepaint this)))
    
(set jm_getGameInfo (fn jm_getGameInfo [this]
        (this :f_gameInfo)))
    
(set jm_setPaintable (fn jm_setPaintable [this _paintable]
        (set (this :f_paintable) _paintable)
        (JR/invoke (this :f_repaintBehavior) :jm_onChangeRepaint this)))

(set jproto (table/setproto @{:java-type "HighScoresCanvas" :java-interfaces ["HighScoresResultsListener" ] :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_executeUpdate jm_executeUpdate :jm_executeUpdate_0 jm_executeUpdate :jm_getHighScoresPaintable jm_getHighScoresPaintable :jm_getHighScoresPaintable_0 jm_getHighScoresPaintable :jm_setHighScoresArray jm_setHighScoresArray :jm_setHighScoresArray_1 jm_setHighScoresArray :jm_updateCommand jm_updateCommand :types_jm_updateCommand_1 ["Any" "Command" ]  :jm_updateCommand_1 jm_updateCommand :jm_getGameInfo jm_getGameInfo :jm_getGameInfo_0 jm_getGameInfo :jm_setPaintable jm_setPaintable :types_jm_setPaintable_1 ["Any" "Paintable" ]  :jm_setPaintable_1 jm_setPaintable} GameCommandCanvas/jproto))


