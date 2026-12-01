# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/game/layer/resources/BasicGameResources :as BasicGameResources)
(defn- GameGraphicsResourceUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/game/layer/resources/GameGraphicsResourceUtil" "jm_getInstance" args))
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- GraphicsFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))

# Java class GeologicalGameResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_append nil)
(var jm_getString nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeologicalGameResources"} jproto))
    (JR/superInit this (BasicGameResources/jnew_0))
        (var _ROOT "/resource")
        (var _SMALL "_20_by_20.png")
        (var _MEDIUM _SMALL)
        (var _SIZE_FOUR _SMALL)
        (var _SIZE_FIVE _SMALL)
        (var _SIZE_SIX _SMALL)
        (var _SIZE @[_SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX])
        ((get BasicGameResources/jproto :jm_init) this _ROOT _SIZE)
    this))
    
(set jm_append (fn jm_append [this _ROOT _sizeString]
        ((get BasicGameResources/jproto :jm_append) this _ROOT _sizeString)))
    
(set jm_getString (fn jm_getString [this]
    (label jreturn
        (if (AndroidUtil/jm_isAndroid)
            (do
            (return jreturn (:jm_getStringForFeature (GameGraphicsResourceUtil/jm_getInstance) ((GraphicsFeatureFactory/jm_getInstance) :f_SPRITE_QUARTER_ROTATION_GRAPHICS))))
            (do
            (return jreturn ((get BasicGameResources/jproto :jm_getString) this)))))))

(set jproto (table/setproto @{:jm_append jm_append :jm_getString jm_getString} BasicGameResources/jproto))


