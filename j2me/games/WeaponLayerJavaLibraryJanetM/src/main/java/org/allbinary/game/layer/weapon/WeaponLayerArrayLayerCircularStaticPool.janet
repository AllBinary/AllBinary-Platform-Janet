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
# package org.allbinary.game.layer.weapon

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))

# Java class WeaponLayerArrayLayerCircularStaticPool
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getWeaponLayerArrays nil)
(var jm_getInstanceArray nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "WeaponLayerArrayLayerCircularStaticPool" :jname "org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool" :f_MAX 0 :f_circularIndexUtil nil :f_WEAPONLAYER_ARRAY nil :f_TWO_WEAPONLAYER_ARRAY nil :f_THREE_WEAPONLAYER_ARRAY nil} jproto))
    (put this :f_MAX 5)
    (put this :f_circularIndexUtil (CircularIndexUtil/jm_createInstance (this :f_MAX)))
    (put this :f_WEAPONLAYER_ARRAY (array/new-filled (JR/i32 (* (this :f_MAX) 2)) nil))
    (put this :f_TWO_WEAPONLAYER_ARRAY (array/new-filled (this :f_MAX) nil))
    (put this :f_THREE_WEAPONLAYER_ARRAY (array/new-filled (this :f_MAX) nil))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_init (fn jm_init [this]
        (do
            (var _index 0)
            (while (< _index (this :f_MAX))
                (do
            (set ((this :f_WEAPONLAYER_ARRAY) _index) (array/new-filled 1 nil))
            (set ((this :f_TWO_WEAPONLAYER_ARRAY) _index) (array/new-filled 2 nil))
            (set ((this :f_THREE_WEAPONLAYER_ARRAY) _index) (array/new-filled 3 nil)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_WEAPONLAYER_ARRAY) (this :f_WEAPONLAYER_ARRAY))
        (set (this :f_TWO_WEAPONLAYER_ARRAY) (this :f_TWO_WEAPONLAYER_ARRAY))
        (set (this :f_THREE_WEAPONLAYER_ARRAY) (this :f_THREE_WEAPONLAYER_ARRAY))))
    
(set jm_getWeaponLayerArrays (fn jm_getWeaponLayerArrays [this _size]
        (if (= _size 1)
            (do
            (break (this :f_WEAPONLAYER_ARRAY)))
            (if (= _size 2)
            (do
            (break (this :f_TWO_WEAPONLAYER_ARRAY)))
            (if (= _size 3)
            (do
            (break (this :f_THREE_WEAPONLAYER_ARRAY))))))
        (error (JR/newException "RuntimeException"))))
    
(set jm_getInstanceArray (fn jm_getInstanceArray [this _size]
        (var _weaponLayerArray ((JR/invoke this :jm_getWeaponLayerArrays _size) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)))
        (JR/invoke (this :f_circularIndexUtil) :jm_next)
        _weaponLayerArray))

(set jproto @{:java-type "WeaponLayerArrayLayerCircularStaticPool" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_getWeaponLayerArrays jm_getWeaponLayerArrays :jm_getWeaponLayerArrays_1 jm_getWeaponLayerArrays :jm_getInstanceArray jm_getInstanceArray :jm_getInstanceArray_1 jm_getInstanceArray})


