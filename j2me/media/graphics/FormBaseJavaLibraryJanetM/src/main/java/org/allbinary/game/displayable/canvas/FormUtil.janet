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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))

# Java class FormUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createFormRectangle nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "FormUtil" :jname "org.allbinary.game.displayable.canvas.FormUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_createFormRectangle (fn jm_createFormRectangle [this]
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _rectangle (Rectangle/jnew_3 (JR/invoke _pointFactory :jm_createXY 30 10) (JR/i32 (- (JR/invoke _displayInfo :jm_getLastWidth) 30)) (JR/i32 (- (JR/invoke _displayInfo :jm_getLastHeight) 35))))
        _rectangle))

(set jproto @{:java-type "FormUtil" :java-interfaces [] :jm_createFormRectangle jm_createFormRectangle :jm_createFormRectangle_0 jm_createFormRectangle})


