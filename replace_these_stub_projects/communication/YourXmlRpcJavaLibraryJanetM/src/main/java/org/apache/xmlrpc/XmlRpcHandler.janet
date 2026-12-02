# Generated Code Do Not Modify
# package org.apache.xmlrpc

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class XmlRpcHandler
(var jproto nil)
(var jnew_0 nil)
(var jm_execute nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "XmlRpcHandler" :jname "org.apache.xmlrpc.XmlRpcHandler"} jproto))
    this))

    
(set jm_execute (fn jm_execute [this _method _params]
    (error (JR/newException "AbstractMethodError" "execute"))))

(set jproto @{:java-type "XmlRpcHandler" :java-interfaces [] :jm_execute jm_execute :types_jm_execute_2 ["Any" "String" "BasicArrayList" ]  :jm_execute_2 jm_execute})


