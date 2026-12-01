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
(import ../../../../../org/allbinary/game/layer/resources/BasicGameResources :as BasicGameResources)
(defn- GameGraphicsResourceUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/resources/GameGraphicsResourceUtil" "jm_getInstance" args))
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- GraphicsFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class UnitGameResources
(var jproto nil)
(var jcell_ICON :jnone)
(var jstatic_ICON nil)
(var jsetstatic_ICON nil)
(var jcell_BUILD :jnone)
(var jstatic_BUILD nil)
(var jsetstatic_BUILD nil)
(var jcell_DESTROY :jnone)
(var jstatic_DESTROY nil)
(var jsetstatic_DESTROY nil)
(var jcell_ICON_BUILD :jnone)
(var jstatic_ICON_BUILD nil)
(var jsetstatic_ICON_BUILD nil)
(var jnew_0 nil)
(var jm_append nil)
(var jm_getString nil)

(set jstatic_ICON (fn jstatic_ICON []
  (when (= jcell_ICON :jnone) (set jcell_ICON "_icon"))
  jcell_ICON))
(set jsetstatic_ICON (fn jsetstatic_ICON [value] (set jcell_ICON value)))

(set jstatic_BUILD (fn jstatic_BUILD []
  (when (= jcell_BUILD :jnone) (set jcell_BUILD "_build"))
  jcell_BUILD))
(set jsetstatic_BUILD (fn jsetstatic_BUILD [value] (set jcell_BUILD value)))

(set jstatic_DESTROY (fn jstatic_DESTROY []
  (when (= jcell_DESTROY :jnone) (set jcell_DESTROY "_destroy"))
  jcell_DESTROY))
(set jsetstatic_DESTROY (fn jsetstatic_DESTROY [value] (set jcell_DESTROY value)))

(set jstatic_ICON_BUILD (fn jstatic_ICON_BUILD []
  (when (= jcell_ICON_BUILD :jnone) (set jcell_ICON_BUILD (string "_icon" (JR/str (jstatic_BUILD)))))
  jcell_ICON_BUILD))
(set jsetstatic_ICON_BUILD (fn jsetstatic_ICON_BUILD [value] (set jcell_ICON_BUILD value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "UnitGameResources" :f_NAME nil :f_RESOURCE_ICON_ANIMATION nil :f_RESOURCE_ICON_BUILD nil :f_RESOURCE_ICON nil :f_ICON_SIZE nil} jproto))
    (put this :f_NAME ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_RESOURCE_ICON_ANIMATION ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_RESOURCE_ICON_BUILD ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_RESOURCE_ICON ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_ICON_SIZE "_64_by_64.png")
    (JR/superInit this (BasicGameResources/jnew_0))
    this))
    
(set jm_append (fn jm_append [this _ROOT _sizeString]
        ((get BasicGameResources/jproto :jm_append) this _ROOT _sizeString)
        (var _string (:jm_getName (GameGraphicsResourceUtil/jm_getInstance)))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (set (this :f_RESOURCE_DESTROY) (JR/toString (BasicGameResources/jstatic_stringBuffer)))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (set (this :f_RESOURCE_ICON_ANIMATION) (JR/toString (BasicGameResources/jstatic_stringBuffer)))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (set (this :f_RESOURCE_ICON) (JR/toString (BasicGameResources/jstatic_stringBuffer)))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (JR/className (BasicGameResources/jstatic_stringBuffer))
        (set (this :f_RESOURCE_ICON_BUILD) (JR/toString (BasicGameResources/jstatic_stringBuffer)))))
    
(set jm_getString (fn jm_getString [this]
    (label jreturn
        (if (AndroidUtil/jm_isAndroid)
            (do
            (return jreturn (:jm_getStringForFeature (GameGraphicsResourceUtil/jm_getInstance) ((GraphicsFeatureFactory/jm_getInstance) :f_SPRITE_QUARTER_ROTATION_GRAPHICS))))
            (do
            (return jreturn ((get BasicGameResources/jproto :jm_getString) this)))))))

(set jproto (table/setproto @{:jm_append jm_append :jm_getString jm_getString} BasicGameResources/jproto))


