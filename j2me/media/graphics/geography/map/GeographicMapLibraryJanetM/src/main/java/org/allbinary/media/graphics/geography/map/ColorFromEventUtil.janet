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
# package org.allbinary.media.graphics.geography.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))

# Java class ColorFromEventUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getForegroundColor nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "ColorFromEventUtil" :f_YELLOW nil :f_COLOR_INT 0} jproto))
    (put this :f_YELLOW ((BasicColorFactory/jm_getInstance) :f_YELLOW))
    (put this :f_COLOR_INT (:jm_intValue (this :f_YELLOW)))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_getForegroundColor (fn jm_getForegroundColor [this _gameCanvasInterface]
    (label jreturn
        (var _color (this :f_YELLOW))
        (var _geographicMapCompositeInterface (:jm_getLayerManager _gameCanvasInterface))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (if (not (nil? _geographicMapInterface))
            (do
            (var _foregroundBasicColor (:jm_getForegroundBasicColor _geographicMapInterface))
            (set _color _foregroundBasicColor)))
        (return jreturn _color))))

(set jproto @{:jm_getForegroundColor jm_getForegroundColor})


