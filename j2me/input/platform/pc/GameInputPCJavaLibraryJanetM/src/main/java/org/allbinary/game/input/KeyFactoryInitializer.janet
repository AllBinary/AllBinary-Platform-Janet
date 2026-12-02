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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/init/Init :as Init)
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))

# Java class KeyFactoryInitializer
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "KeyFactoryInitializer" :jname "org.allbinary.game.input.KeyFactoryInitializer" :f_logUtil nil} jproto))
    (JR/initReceiver this Init/jproto Init/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_init (fn jm_init [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_INIT))
        (JR/invoke (SmallIntegerSingletonFactory/jm_getInstance) :jm_initWithRange 0x2D0 6)))

(set jproto (table/setproto @{:java-type "KeyFactoryInitializer" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init} Init/jproto))


