# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
(defn- GameAdStateFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/business/advertisement/GameAdStateFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- CurrentDisplayableFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(import ./DemoGameBehavior :as DemoGameBehavior)

# Java class BaseGameBehavior
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_pause nil)
(var jm_unPause nil)
(var jm_updateTouch nil)
(var jm_updateScreenButtonPaintable nil)
(var jm_setGameState nil)
(var jm_removeAllGameKeyInputListeners nil)
(var jm_updateEndGameProcessor nil)
(var jm_buildGame nil)
(var jm_run nil)
(var jm_setHighScore nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BaseGameBehavior" :jname "org.allbinary.game.displayable.canvas.BaseGameBehavior"} jproto))
    (JR/initReceiver this DemoGameBehavior/jproto DemoGameBehavior/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instanceC)))
    
(set jm_init (fn jm_init [this]
        (var _gameAdState (JR/invoke (GameAdStateFactory/jm_getInstance) :jm_getCurrentInstance))
        (JR/invoke _gameAdState :jm_playingAdState)))
    
(set jm_pause (fn jm_pause [this _allBinaryGameCanvas]
        (var _features (Features/jm_getInstance))
        (if (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL_AS_GAME_THREAD))
            (do
            (var _currentDisplayableFactory (CurrentDisplayableFactory/jm_getInstance))
            (JR/invoke _currentDisplayableFactory :jm_setRunnable (_allBinaryGameCanvas :f_gamePauseRunnable))))))
    
(set jm_unPause (fn jm_unPause [this _allBinaryGameCanvas]
        (if (JR/invoke (Features/jm_getInstance) :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL_AS_GAME_THREAD))
            (do
            (var _currentDisplayableFactory (CurrentDisplayableFactory/jm_getInstance))
            (JR/invoke _currentDisplayableFactory :jm_setRunnable (_allBinaryGameCanvas :f_gameRunnable))
            (JR/invoke _currentDisplayableFactory :jm_setDisplayable _allBinaryGameCanvas)))))
    
(set jm_updateTouch (fn jm_updateTouch [this _allBinaryGameCanvas]
        (JR/invoke _allBinaryGameCanvas :jm_updateTouch2)))
    
(set jm_updateScreenButtonPaintable (fn jm_updateScreenButtonPaintable [this _allBinaryGameCanvas]
        (JR/invoke _allBinaryGameCanvas :jm_updateScreenButtonPaintable2)))
    
(set jm_setGameState (fn jm_setGameState [this _allBinaryGameCanvas]
        (JR/invoke _allBinaryGameCanvas :jm_updateGameState)))
    
(set jm_removeAllGameKeyInputListeners (fn jm_removeAllGameKeyInputListeners [this _allBinaryGameCanvas]
        (JR/invoke _allBinaryGameCanvas :jm_removeAllGameKeyInputListeners2)))
    
(set jm_updateEndGameProcessor (fn jm_updateEndGameProcessor [this _allBinaryGameCanvas]
        (JR/invoke _allBinaryGameCanvas :jm_updateEndGameProcessor2)))
    
(set jm_buildGame (fn jm_buildGame [this _allBinaryGameCanvas]
        (JR/invoke _allBinaryGameCanvas :jm_buildGame2)))
    
(set jm_run (fn jm_run [this _allBinaryGameCanvas]
        (JR/invoke _allBinaryGameCanvas :jm_run2)))
    
(set jm_setHighScore (fn jm_setHighScore [this _abeClientInformation _allBinaryGameCanvas _name _score _autoSubmit _isLast]
        (JR/invoke _allBinaryGameCanvas :jm_setHighScore2 _abeClientInformation _name _score _autoSubmit _isLast)))

(set jproto (table/setproto @{:java-type "BaseGameBehavior" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_pause jm_pause :types_jm_pause_1 ["Any" "AllBinaryGameCanvas" ]  :jm_pause_1 jm_pause :jm_unPause jm_unPause :types_jm_unPause_1 ["Any" "AllBinaryGameCanvas" ]  :jm_unPause_1 jm_unPause :jm_updateTouch jm_updateTouch :types_jm_updateTouch_1 ["Any" "AllBinaryGameCanvas" ]  :jm_updateTouch_1 jm_updateTouch :jm_updateScreenButtonPaintable jm_updateScreenButtonPaintable :types_jm_updateScreenButtonPaintable_1 ["Any" "AllBinaryGameCanvas" ]  :jm_updateScreenButtonPaintable_1 jm_updateScreenButtonPaintable :jm_setGameState jm_setGameState :types_jm_setGameState_1 ["Any" "AllBinaryGameCanvas" ]  :jm_setGameState_1 jm_setGameState :jm_removeAllGameKeyInputListeners jm_removeAllGameKeyInputListeners :types_jm_removeAllGameKeyInputListeners_1 ["Any" "AllBinaryGameCanvas" ]  :jm_removeAllGameKeyInputListeners_1 jm_removeAllGameKeyInputListeners :jm_updateEndGameProcessor jm_updateEndGameProcessor :types_jm_updateEndGameProcessor_1 ["Any" "AllBinaryGameCanvas" ]  :jm_updateEndGameProcessor_1 jm_updateEndGameProcessor :jm_buildGame jm_buildGame :types_jm_buildGame_1 ["Any" "AllBinaryGameCanvas" ]  :jm_buildGame_1 jm_buildGame :jm_run jm_run :types_jm_run_1 ["Any" "AllBinaryGameCanvas" ]  :jm_run_1 jm_run :jm_setHighScore jm_setHighScore :types_jm_setHighScore_6 ["Any" "AbeClientInformationInterface" "AllBinaryGameCanvas" "String" "LONG" "BOOLEAN" "BOOLEAN" ]  :jm_setHighScore_6 jm_setHighScore} DemoGameBehavior/jproto))


