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
(defn- ChangedGameFeatureListener/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" "jm_getInstance" args))
(defn- GameInitializedEvent/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/GameInitializedEvent" "jnew_1" args))
(defn- GameInitializedEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/GameInitializedEventHandler" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- MainFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/MainFeatureFactory" "jm_getInstance" args))
(defn- ResourceLoadingLevelFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" "jm_getInstance" args))

# Java class GameInitializationUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_initDemo nil)
(var jm_initGame nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameInitializationUtil" :jname "org.allbinary.game.init.GameInitializationUtil" :f_EVENT nil} jproto))
    (put this :f_EVENT (GameInitializedEvent/jnew_1 this))
    this))

    
(set jm_initDemo (fn jm_initDemo [this _abeClientInformation _canvas _gameInitializationInterfaceFactoryInterface]
        (var _mainFeatureFactory (MainFeatureFactory/jm_getInstance))
        (if (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_isChangedFeature (_mainFeatureFactory :f_STATIC))
            (do
            (var _gameInitializationInterface (JR/invoke _gameInitializationInterfaceFactoryInterface :jm_getInstance))
            (var _features (Features/jm_getInstance))
            (if (JR/invoke _features :jm_isFeature (_mainFeatureFactory :f_LOAD_ALL))
                (do
                (JR/invoke this :jm_initGame _abeClientInformation _canvas _gameInitializationInterfaceFactoryInterface))
                (if (JR/invoke _features :jm_isFeature (_mainFeatureFactory :f_LOAD_ONDEMAND))
                (do
                (var _resourceLoadingLevelFactory (ResourceLoadingLevelFactory/jm_getInstance))
                (JR/invoke _gameInitializationInterface :jm_init _abeClientInformation (JR/invoke _canvas :jm_getCustomCommandListener) (JR/invoke (_resourceLoadingLevelFactory :f_LOAD_EARLY) :jm_getLevel))
                (JR/invoke (this :f_EVENT) :jm_setResourceLoadingLevel (_resourceLoadingLevelFactory :f_LOAD_EARLY)))
                (do
                (error (JR/newException "Exception" "No Loading Feature Available")))))
            (JR/invoke (GameInitializedEventHandler/jm_getInstance) :jm_fireEvent (this :f_EVENT))))))
    
(set jm_initGame (fn jm_initGame [this _abeClientInformation _canvas _gameInitializationInterfaceFactoryInterface]
        (if (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_isChangedFeature ((MainFeatureFactory/jm_getInstance) :f_STATIC))
            (do
            (var _gameInitializationInterface (JR/invoke _gameInitializationInterfaceFactoryInterface :jm_getInstance))
            (var _resourceLoadingLevelFactory (ResourceLoadingLevelFactory/jm_getInstance))
            (JR/invoke _gameInitializationInterface :jm_init _abeClientInformation (JR/invoke _canvas :jm_getCustomCommandListener) (JR/invoke (_resourceLoadingLevelFactory :f_LOAD_ALL) :jm_getLevel))
            (JR/invoke (this :f_EVENT) :jm_setResourceLoadingLevel (_resourceLoadingLevelFactory :f_LOAD_ALL))
            (JR/invoke (GameInitializedEventHandler/jm_getInstance) :jm_fireEvent (this :f_EVENT))
            (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_remove ((MainFeatureFactory/jm_getInstance) :f_STATIC))))))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))

(set jproto @{:java-type "GameInitializationUtil" :java-interfaces [] :jm_initDemo jm_initDemo :types_jm_initDemo_3 ["Any" "AbeClientInformationInterface" "MyCanvas" "BasicBuildGameInitializerFactory" ]  :jm_initDemo_3 jm_initDemo :jm_initGame jm_initGame :types_jm_initGame_3 ["Any" "AbeClientInformationInterface" "MyCanvas" "BasicBuildGameInitializerFactory" ]  :jm_initGame_3 jm_initGame})


