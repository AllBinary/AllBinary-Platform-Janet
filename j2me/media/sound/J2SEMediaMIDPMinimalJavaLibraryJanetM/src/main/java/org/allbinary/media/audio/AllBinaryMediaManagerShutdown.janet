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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- AllBinaryMediaManager/jm_shutdown [& args] (JR/call jfile "./AllBinaryMediaManager" "jm_shutdown" args))

# Java class AllBinaryMediaManagerShutdown
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_shutdown nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinaryMediaManagerShutdown" :jname "org.allbinary.media.audio.AllBinaryMediaManagerShutdown"} jproto))
    this))

    
(set jm_shutdown (fn jm_shutdown [_soundsFactoryInterface]
        (var _logUtil (LogUtil/jm_getInstance))
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/invoke _logUtil :jm_putF (_commonStrings :f_START) (jstatic_instance) "shutdown")
        (AllBinaryMediaManager/jm_shutdown _soundsFactoryInterface)))

(set jproto @{:java-type "AllBinaryMediaManagerShutdown" :java-interfaces [] })


