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
# package org.allbinary.game.layer.geological.resources

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../java/lang/Integer :as Integer)

# Java class GeologicalResource
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_add nil)
(var jm_remove nil)
(var jm_getTotal nil)
(var jm_setTotal nil)

    
(set jnew_1 (fn jnew_1 [_initTotal]
    (var this (table/setproto @{:jclass "GeologicalResource" :f_total 0 :f_initTotal 0} jproto))
    
    
        (set (this :f_initTotal) _initTotal)
        (:jm_init this)
    this))
    
(set jm_init (fn jm_init [this]
        (:jm_setTotal this (this :f_initTotal))))
    
(set jm_add (fn jm_add [this _value]
        (var _max (Integer/jstatic_MAX_VALUE))
        (if (> (JR/i32 (+ (:jm_getTotal this) _value)) _max)
            (do
            (:jm_setTotal this _max))
            (do
            (:jm_setTotal this (JR/i32 (+ (:jm_getTotal this) _value)))))))
    
(set jm_remove (fn jm_remove [this _value]
        (if (< (JR/i32 (- (:jm_getTotal this) _value)) 0)
            (do
            (:jm_setTotal this 0))
            (do
            (:jm_setTotal this (JR/i32 (- (:jm_getTotal this) _value)))))))
    
(set jm_getTotal (fn jm_getTotal [this]
    (label jreturn
        (return jreturn (this :f_total)))))
    
(set jm_setTotal (fn jm_setTotal [this _total]
        (set (this :f_total) _total)))

(set jproto @{:jm_init jm_init :jm_add jm_add :jm_remove jm_remove :jm_getTotal jm_getTotal :jm_setTotal jm_setTotal})


