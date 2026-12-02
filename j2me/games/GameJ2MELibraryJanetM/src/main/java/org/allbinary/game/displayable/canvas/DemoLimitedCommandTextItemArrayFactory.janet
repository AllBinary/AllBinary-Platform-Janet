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
(defn- CommandTextItemArrayFactory/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/item/CommandTextItemArrayFactory" "jnew_1" args))
(defn- LimitCommandsVisitor/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/item/LimitCommandsVisitor" "jnew_0" args))

# Java class DemoLimitedCommandTextItemArrayFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getCommandTextItemArrayFactory nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DemoLimitedCommandTextItemArrayFactory" :jname "org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory" :f_commandTextItemArrayFactory nil} jproto))
    (put this :f_commandTextItemArrayFactory (CommandTextItemArrayFactory/jnew_1 (LimitCommandsVisitor/jnew_0)))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getCommandTextItemArrayFactory (fn jm_getCommandTextItemArrayFactory [this]
        (this :f_commandTextItemArrayFactory)))

(set jproto @{:java-type "DemoLimitedCommandTextItemArrayFactory" :java-interfaces [] :jm_getCommandTextItemArrayFactory jm_getCommandTextItemArrayFactory :jm_getCommandTextItemArrayFactory_0 jm_getCommandTextItemArrayFactory})


