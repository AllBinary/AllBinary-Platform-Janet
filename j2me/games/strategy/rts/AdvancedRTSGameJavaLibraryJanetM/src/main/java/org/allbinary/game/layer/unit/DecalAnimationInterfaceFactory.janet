# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" "jm_getInstance" args))
(defn- NullRotationAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/NullRotationAnimationFactory" "jm_getFactoryInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))

# Java class DecalAnimationInterfaceFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getAnimationFactory nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "DecalAnimationInterfaceFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_getAnimationFactory (fn jm_getAnimationFactory [this _basicGameResources _basicColor]
    (label jreturn
        (var _animationInterfaceFactoryInterface nil)
        (if (= _basicColor ((BasicColorFactory/jm_getInstance) :f_RED))
            (do
            (set _animationInterfaceFactoryInterface (:jm_get (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) (_basicGameResources :f_RESOURCE))))
            (do
            (set _animationInterfaceFactoryInterface (NullRotationAnimationFactory/jm_getFactoryInstance))))
        (return jreturn _animationInterfaceFactoryInterface))))

(set jproto @{:jm_getAnimationFactory jm_getAnimationFactory})


