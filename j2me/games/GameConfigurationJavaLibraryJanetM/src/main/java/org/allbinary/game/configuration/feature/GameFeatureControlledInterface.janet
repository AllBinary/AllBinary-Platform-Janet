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
# package org.allbinary.game.configuration.feature

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GameFeatureControlledInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_isFeature nil)
(var jm_isLoadingLevel nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameFeatureControlledInterface" :jname "org.allbinary.game.configuration.feature.GameFeatureControlledInterface"} jproto))
    this))

    
(set jm_init (fn jm_init [this _level]
    (error (JR/newException "AbstractMethodError" "init"))))
    
(set jm_isFeature (fn jm_isFeature [this]
    (error (JR/newException "AbstractMethodError" "isFeature"))))
    
(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
    (error (JR/newException "AbstractMethodError" "isLoadingLevel"))))

(set jproto @{:java-type "GameFeatureControlledInterface" :java-interfaces [] :jm_init jm_init :jm_init_1 jm_init :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel})


