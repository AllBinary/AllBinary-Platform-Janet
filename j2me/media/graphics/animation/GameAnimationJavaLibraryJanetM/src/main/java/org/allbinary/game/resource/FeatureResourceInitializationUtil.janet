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
# package org.allbinary.game.resource

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- FeaturedResourceRelativeRelationshipFactory/jm_getInstance [& args] (JR/call jfile "./FeaturedResourceRelativeRelationshipFactory" "jm_getInstance" args))

# Java class FeatureResourceInitializationUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "FeatureResourceInitializationUtil" :jname "org.allbinary.game.resource.FeatureResourceInitializationUtil" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_init (fn jm_init [this _level]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF (_commonStrings :f_START) this (_commonStrings :f_INIT))
        (var _featuredResourceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance))
        (JR/invoke _featuredResourceFactory :jm_init _level)
        (JR/invoke (FeaturedResourceRelativeRelationshipFactory/jm_getInstance) :jm_init _level)))

(set jproto @{:java-type "FeatureResourceInitializationUtil" :java-interfaces [] :jm_init jm_init :jm_init_1 jm_init})


