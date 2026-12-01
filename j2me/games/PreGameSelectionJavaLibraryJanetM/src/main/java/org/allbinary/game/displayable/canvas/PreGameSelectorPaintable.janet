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
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- CanvasDrawLineString/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/draw/CanvasDrawLineString" "jnew_2" args))
(import ../../../../../org/allbinary/graphics/paint/InitUpdatePaintable :as InitUpdatePaintable)

# Java class PreGameSelectorPaintable
(var jproto nil)
(var jnew_2 nil)
(var jm_update nil)
(var jm_paint nil)
(var jm_getPreGameSelectionForm nil)

    
(set jnew_2 (fn jnew_2 [_title _preGameScrollSelectionForm]
    (var this (table/setproto @{:jclass "PreGameSelectorPaintable" :f_title nil :f_canvasDrawLineString nil :f_preGameScrollSelectionForm nil} jproto))
    
    
    
    (JR/superInit this (InitUpdatePaintable/jnew_0))
        (set (this :f_title) _title)
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (set (this :f_canvasDrawLineString) (CanvasDrawLineString/jnew_2 (:jm_getLastHalfWidth _displayInfo) 0))
        (set (this :f_preGameScrollSelectionForm) _preGameScrollSelectionForm)
    this))
    
(set jm_update (fn jm_update [this]
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (set (this :f_canvasDrawLineString) (CanvasDrawLineString/jnew_2 (:jm_getLastHalfWidth _displayInfo) 0))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_setColor _graphics (JR/className ((BasicColorFactory/jm_getInstance) :f_WHITE)))
        (:jm_paint (this :f_canvasDrawLineString) _graphics (this :f_title) 0)
        (:jm_paint (:jm_getPreGameSelectionForm this) _graphics)))
    
(set jm_getPreGameSelectionForm (fn jm_getPreGameSelectionForm [this]
    (label jreturn
        (return jreturn (this :f_preGameScrollSelectionForm)))))

(set jproto (table/setproto @{:jm_update jm_update :jm_paint jm_paint :jm_getPreGameSelectionForm jm_getPreGameSelectionForm} InitUpdatePaintable/jproto))


