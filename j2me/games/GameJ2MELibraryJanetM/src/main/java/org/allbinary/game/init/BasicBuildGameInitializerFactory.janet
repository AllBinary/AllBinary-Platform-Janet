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
(defn- BaseGameInitialization/jstatic_NULL_BASE_GAME_INITIALIZATION [& args] (JR/call jfile "./BaseGameInitialization" "jstatic_NULL_BASE_GAME_INITIALIZATION" args))

# Java class BasicBuildGameInitializerFactory
(var jproto nil)
(var jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY :jnone)
(var jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY nil)
(var jsetstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY (fn jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY []
  (when (= jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY :jnone) (set jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY (jnew_0)))
  jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY))
(set jsetstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY (fn jsetstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY [value] (set jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BasicBuildGameInitializerFactory" :jname "org.allbinary.game.init.BasicBuildGameInitializerFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this]
        (BaseGameInitialization/jstatic_NULL_BASE_GAME_INITIALIZATION)))

(set jproto @{:java-type "BasicBuildGameInitializerFactory" :java-interfaces ["GameInitializationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_0 jm_getInstance})


