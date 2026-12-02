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

# Java class FormPaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paint nil)
(var jm_getForm nil)

    
(set jnew_1 (fn jnew_1 [_form]
    (var this (JR/constructorTable @{:jclass "FormPaintable" :jname "org.allbinary.graphics.form.FormPaintable" :f_form nil} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    
        (set (this :f_form) _form)
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_form) :jm_paint _graphics)))
    
(set jm_getForm (fn jm_getForm [this]
        (this :f_form)))

(set jproto (table/setproto @{:java-type "FormPaintable" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_getForm jm_getForm :jm_getForm_0 jm_getForm} Paintable/jproto))


