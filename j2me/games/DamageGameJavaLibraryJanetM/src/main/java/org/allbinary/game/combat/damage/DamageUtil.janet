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
# package org.allbinary.game.combat.damage

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))

# Java class DamageUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_process nil)
(var jm_debugDamage nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DamageUtil" :jname "org.allbinary.game.combat.damage.DamageUtil" :f_logUtil nil :f_COLLIDE nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_COLLIDE "collide")
    this))
    
(set jm_process (fn jm_process [this _damageableInterface _damageableInterface2]
        (JR/invoke _damageableInterface :jm_damage (JR/invoke _damageableInterface2 :jm_getDamage 0) 0)))
    
(set jm_debugDamage (fn jm_debugDamage [this _collidableInterfaceCompositeInterface1 _collidableInterfaceCompositeInterface]
        (var _collidableDestroyableDamageableLayer _collidableInterfaceCompositeInterface)
        (var _damage (JR/invoke _collidableDestroyableDamageableLayer :jm_getDamage 0))
        (if (> _damage 20000)
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append "Collision ")
            (JR/invoke _stringBuffer :jm_append (JR/invoke _collidableInterfaceCompositeInterface1 :jm_toString))
            (JR/invoke _stringBuffer :jm_append " with: ")
            (JR/invoke _stringBuffer :jm_append (JR/invoke _collidableInterfaceCompositeInterface :jm_toString))
            (JR/invoke _stringBuffer :jm_append " damage: ")
            (JR/invoke _stringBuffer :jm_appendint _damage)
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) _collidableInterfaceCompositeInterface1 (this :f_COLLIDE))))))

(set jproto @{:java-type "DamageUtil" :java-interfaces [] :jm_process jm_process :types_jm_process_2 ["Any" "DamageableInterface" "DamageableInterface" ]  :jm_process_2 jm_process :jm_debugDamage jm_debugDamage :types_jm_debugDamage_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_debugDamage_2 jm_debugDamage})


