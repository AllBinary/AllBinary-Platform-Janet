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
# package org.allbinary.graphics.form

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/graphics/paint/Paintable :as Paintable)

# Java class MultipleScrollSelectionFormRectPaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paint nil)

    
(set jnew_1 (fn jnew_1 [_multipleScrollSelectionForm]
    (var this (JR/constructorTable @{:jclass "MultipleScrollSelectionFormRectPaintable" :jname "org.allbinary.graphics.form.MultipleScrollSelectionFormRectPaintable" :f_multipleScrollSelectionForm nil} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    
        (set (this :f_multipleScrollSelectionForm) _multipleScrollSelectionForm)
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_multipleScrollSelectionForm) :jm_fillRect _graphics)))

(set jproto (table/setproto @{:java-type "MultipleScrollSelectionFormRectPaintable" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} Paintable/jproto))


