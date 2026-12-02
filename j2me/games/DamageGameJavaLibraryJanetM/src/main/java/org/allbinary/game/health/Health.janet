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
# package org.allbinary.game.health

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- NullHealthListener/jstatic_NULL_HEALTH_LISTENER [& args] (JR/call jfile "./NullHealthListener" "jstatic_NULL_HEALTH_LISTENER" args))

# Java class Health
(var jproto nil)
(var jcell_NULL_HEALTH :jnone)
(var jstatic_NULL_HEALTH nil)
(var jsetstatic_NULL_HEALTH nil)
(var jcell_NAME :jnone)
(var jstatic_NAME nil)
(var jsetstatic_NAME nil)
(var jcell_HEALTH_LABEL :jnone)
(var jstatic_HEALTH_LABEL nil)
(var jsetstatic_HEALTH_LABEL nil)
(var jcell_MAX_HEALTH_LABEL :jnone)
(var jstatic_MAX_HEALTH_LABEL nil)
(var jsetstatic_MAX_HEALTH_LABEL nil)
(var jnew_1 nil)
(var jm_heal nil)
(var jm_healMax nil)
(var jm_isDamaged nil)
(var jm_damage nil)
(var jm_isAlive nil)
(var jm_getMaxHealth nil)
(var jm_setMaxHealth nil)
(var jm_setHealth nil)
(var jm_getHealth nil)
(var jm_addListener nil)
(var jm_toString nil)

(set jstatic_NULL_HEALTH (fn jstatic_NULL_HEALTH []
  (when (= jcell_NULL_HEALTH :jnone) (set jcell_NULL_HEALTH (jnew_1 0)))
  jcell_NULL_HEALTH))
(set jsetstatic_NULL_HEALTH (fn jsetstatic_NULL_HEALTH [value] (set jcell_NULL_HEALTH value)))

(set jstatic_NAME (fn jstatic_NAME []
  (when (= jcell_NAME :jnone) (set jcell_NAME "Health Resource"))
  jcell_NAME))
(set jsetstatic_NAME (fn jsetstatic_NAME [value] (set jcell_NAME value)))

(set jstatic_HEALTH_LABEL (fn jstatic_HEALTH_LABEL []
  (when (= jcell_HEALTH_LABEL :jnone) (set jcell_HEALTH_LABEL "Health: "))
  jcell_HEALTH_LABEL))
(set jsetstatic_HEALTH_LABEL (fn jsetstatic_HEALTH_LABEL [value] (set jcell_HEALTH_LABEL value)))

(set jstatic_MAX_HEALTH_LABEL (fn jstatic_MAX_HEALTH_LABEL []
  (when (= jcell_MAX_HEALTH_LABEL :jnone) (set jcell_MAX_HEALTH_LABEL " Max: "))
  jcell_MAX_HEALTH_LABEL))
(set jsetstatic_MAX_HEALTH_LABEL (fn jsetstatic_MAX_HEALTH_LABEL [value] (set jcell_MAX_HEALTH_LABEL value)))

    
(set jnew_1 (fn jnew_1 [_maxHealth]
    (var this (JR/constructorTable @{:jclass "Health" :jname "org.allbinary.game.health.Health" :f_health 0 :f_maxHealth 0 :f_healthListenerInterface nil} jproto))
    
    
    (put this :f_healthListenerInterface (NullHealthListener/jstatic_NULL_HEALTH_LISTENER))
        (JR/invoke this :jm_setMaxHealth _maxHealth)
        (JR/invoke this :jm_setHealth _maxHealth)
    this))
    
(set jm_heal (fn jm_heal [this _ahealth]
        (var _newHealth (JR/i32 (+ (JR/invoke this :jm_getHealth) _ahealth)))
        (if (> _newHealth (JR/invoke this :jm_getMaxHealth))
            (do
            (JR/invoke this :jm_setHealth (JR/invoke this :jm_getMaxHealth)))
            (do
            (JR/invoke this :jm_setHealth _newHealth)))))
    
(set jm_healMax (fn jm_healMax [this]
        (JR/invoke this :jm_setHealth (JR/invoke this :jm_getMaxHealth))))
    
(set jm_isDamaged (fn jm_isDamaged [this]
        (if (not= (JR/invoke this :jm_getHealth) (JR/invoke this :jm_getMaxHealth))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_damage (fn jm_damage [this _ahealth]
        (if (< _ahealth 0)
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append "******* Trying to heal when damaging. Damage: ")
            (JR/invoke _stringBuffer :jm_appendint _ahealth)
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
            (JR/invoke _stringBuffer :jm_append (JR/invoke this :jm_toString))
            (ForcedLogUtil/jm_log (JR/invoke _stringBuffer :jm_toString) this)
            (break)))
        (var _health (JR/i32 (- (JR/invoke this :jm_getHealth) _ahealth)))
        (JR/invoke this :jm_setHealth _health)))
    
(set jm_isAlive (fn jm_isAlive [this]
        (if (<= (JR/invoke this :jm_getHealth) 0)
            (do
            (break false))
            (do
            (break true)))))
    
(set jm_getMaxHealth (fn jm_getMaxHealth [this]
        (this :f_maxHealth)))
    
(set jm_setMaxHealth (fn jm_setMaxHealth [this _maxHealth]
        (set (this :f_maxHealth) _maxHealth)))
    
(set jm_setHealth (fn jm_setHealth [this _health]
        (if (> _health (JR/invoke this :jm_getMaxHealth))
            (do
            (set (this :f_health) (JR/invoke this :jm_getMaxHealth)))
            (if (< _health 0)
            (do
            (set (this :f_health) 0))
            (do
            (set (this :f_health) _health))))
        (if (not (nil? (this :f_healthListenerInterface)))
            (do
            (JR/invoke (this :f_healthListenerInterface) :jm_onHealthChange)))))
    
(set jm_getHealth (fn jm_getHealth [this]
        (this :f_health)))
    
(set jm_addListener (fn jm_addListener [this _healthGraphic]
        (set (this :f_healthListenerInterface) _healthGraphic)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (jstatic_HEALTH_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (this :f_health))
        (JR/invoke _stringBuffer :jm_append (jstatic_MAX_HEALTH_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (this :f_maxHealth))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "Health" :java-interfaces ["HealthInterface" ] :jm_heal jm_heal :jm_heal_1 jm_heal :jm_healMax jm_healMax :jm_healMax_0 jm_healMax :jm_isDamaged jm_isDamaged :jm_isDamaged_0 jm_isDamaged :jm_damage jm_damage :jm_damage_1 jm_damage :jm_isAlive jm_isAlive :jm_isAlive_0 jm_isAlive :jm_getMaxHealth jm_getMaxHealth :jm_getMaxHealth_0 jm_getMaxHealth :jm_setMaxHealth jm_setMaxHealth :jm_setMaxHealth_1 jm_setMaxHealth :jm_setHealth jm_setHealth :jm_setHealth_1 jm_setHealth :jm_getHealth jm_getHealth :jm_getHealth_0 jm_getHealth :jm_addListener jm_addListener :types_jm_addListener_1 ["Any" "HealthListenerInterface" ]  :jm_addListener_1 jm_addListener :jm_toString jm_toString :jm_toString_0 jm_toString})


