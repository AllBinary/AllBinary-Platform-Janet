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
# package org.allbinary.canvas

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- Memory/jm_getInfo [& args] (JR/call jfile "../../../org/allbinary/system/Memory" "jm_getInfo" args))
(defn- GameStatisticsFactory/jm_getInstance [& args] (JR/call jfile "./GameStatisticsFactory" "jm_getInstance" args))

# Java class SpecialMessageUtil
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SpecialMessageUtil" :jname "org.allbinary.canvas.SpecialMessageUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jm_get (fn jm_get [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (Memory/jm_getInfo))
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (GameStatisticsFactory/jm_getInstance) :jm_toString))
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append " Option: ")
        (if (JR/invoke (Features/jm_getInstance) :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL_AUTO_SELECT))
            (do
            (JR/invoke _stringBuffer :jm_append (JR/invoke ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL_AUTO_SELECT) :jm_getName)))
            (do
            (JR/invoke _stringBuffer :jm_append (JR/invoke ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL_MINIMUM) :jm_getName))))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "SpecialMessageUtil" :java-interfaces [] :jm_get jm_get :jm_get_0 jm_get})


