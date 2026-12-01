# Generated Code Do Not Modify
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class FixedPoint
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_toFixed_1 nil)
(var jm_toFixed_1 nil)
(var jm_mul nil)
(var jm_div nil)
(var jm_toInt nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "FixedPoint" :f_ONE 0} jproto))
    (put this :f_ONE (JR/i32 (blshift 1 16)))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_toFixed_1 (fn jm_toFixed_1 [this _val]
    (label jreturn
        (return jreturn (JR/d2i (* _val 65536.0))))))
    
(set jm_toFixed_1 (fn jm_toFixed_1 [this _val]
    (label jreturn
        (return jreturn (JR/d2i (* _val 65536.0))))))
    
(set jm_mul (fn jm_mul [this _a _b]
    (label jreturn
        (return jreturn (JR/i32 (brshift (* _a _b) 16))))))
    
(set jm_div (fn jm_div [this _a _b]
    (label jreturn
        (return jreturn (JR/i32 (JR/ldiv (blshift _a 16) _b))))))
    
(set jm_toInt (fn jm_toInt [this _fixed]
    (label jreturn
        (return jreturn (brshift _fixed 16)))))

(set jproto @{:jm_toFixed_1 jm_toFixed_1 :jm_toFixed_1 jm_toFixed_1 :jm_mul jm_mul :jm_div jm_div :jm_toInt jm_toInt})


