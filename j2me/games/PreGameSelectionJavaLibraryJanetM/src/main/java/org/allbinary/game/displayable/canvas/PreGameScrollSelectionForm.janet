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
(defn- FormTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/FormTypeFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/graphics/form/ScrollCurrentSelectionForm :as ScrollCurrentSelectionForm)

# Java class PreGameScrollSelectionForm
(var jproto nil)
(var jnew_5 nil)
(var jm_init nil)

    
(set jnew_5 (fn jnew_5 [_title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor]
    (var this (table/setproto @{:jclass "PreGameScrollSelectionForm"} jproto))
        (JR/superInit this (ScrollCurrentSelectionForm/jnew_8 _title _items _formPaintableFactory 0 3 false _backgroundBasicColor _foregroundBasicColor))
    this))
    
(set jm_init (fn jm_init [this _rectangle]
        ((get ScrollCurrentSelectionForm/jproto :jm_init) this _rectangle ((FormTypeFactory/jm_getInstance) :f_TEMP_HORIZONTAL_FORM))))

(set jproto (table/setproto @{:jm_init jm_init} ScrollCurrentSelectionForm/jproto))


