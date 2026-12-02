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
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ResourceLoadingLevelFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- AngleFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/AngleFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ./BaseGameInitialization :as BaseGameInitialization)

# Java class CommonGameInitialization
(var jproto nil)
(var jnew_2 nil)
(var jm_init nil)
(var jm_initGame nil)

    
(set jnew_2 (fn jnew_2 [_resourceInitializationArray _portion]
    (var this (JR/constructorTable @{:jclass "CommonGameInitialization" :jname "org.allbinary.game.init.CommonGameInitialization" :f_commonStrings nil} jproto))
        (JR/initReceiver this BaseGameInitialization/jproto BaseGameInitialization/jnew_2 _resourceInitializationArray _portion)
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    this))
    
(set jm_init (fn jm_init [this _abeClientInformation _commandListener _level]
        (JR/invokeFrom BaseGameInitialization/jproto this :jm_init _abeClientInformation _commandListener _level)
        (var _resourceLoadingLevelFactory (ResourceLoadingLevelFactory/jm_getInstance))
        (if (and (not (JR/invoke this :jm_isGameInitialized)) (= _level (JR/invoke (_resourceLoadingLevelFactory :f_LOAD_ALL) :jm_getLevel)))
            (do
            (JR/invoke this :jm_setGameInitialized true)
            (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
            (JR/invoke (SmallIntegerSingletonFactory/jm_getInstance) :jm_init)
            (JR/invoke _progressCanvas :jm_addNormalPortion 50 "Integers")
            (JR/invoke (PointFactory/jm_getInstance) :jm_init)
            (JR/invoke _progressCanvas :jm_addNormalPortion 50 "Points")
            (AngleFactory/jm_getInstance)
            (JR/invoke _progressCanvas :jm_addNormalPortion 50 "Angles")
            (JR/invoke this :jm_initGame)
            (JR/invoke ((this :f_resourceInitializationArray) (this :f_GAME_RESOURCES)) :jm_init)))
        (JR/invokeFrom BaseGameInitialization/jproto this :jm_resourceInitialization _level)))
    
(set jm_initGame (fn jm_initGame [this]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))

(set jproto (table/setproto @{:java-type "CommonGameInitialization" :java-interfaces [] :jm_init jm_init :types_jm_init_3 ["Any" "AbeClientInformationInterface" "CommandListener" "INT" ]  :jm_init_3 jm_init :jm_initGame jm_initGame :jm_initGame_0 jm_initGame} BaseGameInitialization/jproto))


