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
# package org.allbinary.media.audio

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- NoSound/jm_getInstance [& args] (JR/call jfile "./NoSound" "jm_getInstance" args))

# Java class PlayerQueue
(var jproto nil)
(var jcell_TOTAL :jnone)
(var jstatic_TOTAL nil)
(var jsetstatic_TOTAL nil)
(var jnew_1 nil)
(var jm_add nil)
(var jm_process nil)
(var jm_clear nil)
(var jm_toString nil)

(set jstatic_TOTAL (fn jstatic_TOTAL []
  (when (= jcell_TOTAL :jnone) (set jcell_TOTAL "Sounds In Queue: "))
  jcell_TOTAL))
(set jsetstatic_TOTAL (fn jsetstatic_TOTAL [value] (set jcell_TOTAL value)))

    
(set jnew_1 (fn jnew_1 [_max]
    (var this (JR/constructorTable @{:jclass "PlayerQueue" :jname "org.allbinary.media.audio.PlayerQueue" :f_commonStrings nil :f_list nil :f_max 0} jproto))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_list (BasicArrayListD/jnew_0))
    
        (set (this :f_max) _max)
    this))
    
(set jm_add (fn jm_add [this _sound]
        (try
            (do
            (if (not (JR/invoke (this :f_list) :jm_contains _sound))
                (do
                (JR/invoke (this :f_list) :jm_add _sound))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (PreLogUtil/jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_ADD)))))))
    
(set jm_process (fn jm_process [this]
    (label jreturn
        (var _sound (NoSound/jm_getInstance))
        (try
            (do
            (var _played false)
            (if (> (JR/invoke (this :f_list) :jm_size) 0)
                (do
                (set _sound (JR/invoke (this :f_list) :jm_removeAt 0))
                (if (not (nil? _sound))
                    (do
                    (JR/invoke (JR/invoke _sound :jm_getPlayerP) :jm_start)))
                (do
                    (while (> (JR/invoke (this :f_list) :jm_size) (this :f_max))
                        (do
                    (JR/invoke (this :f_list) :jm_removeAt 0))))
                (set _played true)))
            (return jreturn _played))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _resource ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
            (if (not (nil? _sound))
                (do
                (set _resource (JR/invoke _sound :jm_getResource))))
            (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_EXCEPTION_LABEL)) :jm_append _resource) :jm_toString) this ((this :f_commonStrings) :f_PROCESS))
            (return jreturn false)))))))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_list) :jm_clear)))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (jstatic_TOTAL)) :jm_appendint (JR/invoke (this :f_list) :jm_size)) :jm_toString)))

(set jproto @{:java-type "PlayerQueue" :java-interfaces [] :jm_add jm_add :types_jm_add_1 ["Any" "Sound" ]  :jm_add_1 jm_add :jm_process jm_process :jm_process_0 jm_process :jm_clear jm_clear :jm_clear_0 jm_clear :jm_toString jm_toString :jm_toString_0 jm_toString})


