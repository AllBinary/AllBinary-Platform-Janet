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
# package org.allbinary.business.user.role

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicUserRoleFactory/jm_getInstance [& args] (JR/call jfile "./BasicUserRoleFactory" "jm_getInstance" args))

# Java class AdminRoleFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getProductManagementRoles nil)
(var jm_getAdminRoles nil)
(var jm_getStoreAdminRoles nil)
(var jm_getStoreManagementRoles nil)
(var jm_getReviewManagementRoles nil)
(var jm_getCustomerManagementRoles nil)
(var jm_getWorkflowManagementRoles nil)
(var jm_getWebManagementRoles nil)
(var jm_getShippingManagementRoles nil)
(var jm_getAdjusterManagementRoles nil)
(var jm_getOrderManagementRoles nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AdminRoleFactory" :jname "org.allbinary.business.user.role.AdminRoleFactory" :f_adminRoles nil :f_storeAdminRoles nil :f_storeManagementRoles nil :f_productManagementRoles nil :f_reviewManagementRoles nil :f_customerManagementRoles nil :f_workflowManagementRoles nil :f_orderManagementRoles nil :f_adjusterManagementRoles nil :f_shippingManagementRoles nil :f_webManagementRoles nil} jproto))
    (put this :f_adminRoles (BasicArrayListD/jnew_0))
    (put this :f_storeAdminRoles (BasicArrayListD/jnew_0))
    (put this :f_storeManagementRoles (BasicArrayListD/jnew_0))
    (put this :f_productManagementRoles (BasicArrayListD/jnew_0))
    (put this :f_reviewManagementRoles (BasicArrayListD/jnew_0))
    (put this :f_customerManagementRoles (BasicArrayListD/jnew_0))
    (put this :f_workflowManagementRoles (BasicArrayListD/jnew_0))
    (put this :f_orderManagementRoles (BasicArrayListD/jnew_0))
    (put this :f_adjusterManagementRoles (BasicArrayListD/jnew_0))
    (put this :f_shippingManagementRoles (BasicArrayListD/jnew_0))
    (put this :f_webManagementRoles (BasicArrayListD/jnew_0))
        (var _basicUserRoleFactory (BasicUserRoleFactory/jm_getInstance))
        (JR/invoke (this :f_adminRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_storeAdminRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_storeAdminRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_storeManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_storeManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_storeManagementRoles) :jm_add (_basicUserRoleFactory :f_CUSTOMERMANAGER))
        (JR/invoke (this :f_storeManagementRoles) :jm_add (_basicUserRoleFactory :f_ADJUSTER))
        (JR/invoke (this :f_storeManagementRoles) :jm_add (_basicUserRoleFactory :f_PRODUCTMANAGER))
        (JR/invoke (this :f_storeManagementRoles) :jm_add (_basicUserRoleFactory :f_REVIEWER))
        (JR/invoke (this :f_storeManagementRoles) :jm_add (_basicUserRoleFactory :f_SHIPPING))
        (JR/invoke (this :f_productManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_productManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_productManagementRoles) :jm_add (_basicUserRoleFactory :f_PRODUCTMANAGER))
        (JR/invoke (this :f_reviewManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_reviewManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_reviewManagementRoles) :jm_add (_basicUserRoleFactory :f_REVIEWER))
        (JR/invoke (this :f_customerManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_customerManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_customerManagementRoles) :jm_add (_basicUserRoleFactory :f_CUSTOMERMANAGER))
        (JR/invoke (this :f_workflowManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_workflowManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_workflowManagementRoles) :jm_add (_basicUserRoleFactory :f_WORKFLOWEDITOR))
        (JR/invoke (this :f_orderManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_orderManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_adjusterManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_adjusterManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_adjusterManagementRoles) :jm_add (_basicUserRoleFactory :f_ADJUSTER))
        (JR/invoke (this :f_shippingManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_shippingManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_shippingManagementRoles) :jm_add (_basicUserRoleFactory :f_SHIPPING))
        (JR/invoke (this :f_webManagementRoles) :jm_add (_basicUserRoleFactory :f_ADMINISTRATOR))
        (JR/invoke (this :f_webManagementRoles) :jm_add (_basicUserRoleFactory :f_STOREMANAGER))
        (JR/invoke (this :f_webManagementRoles) :jm_add (_basicUserRoleFactory :f_WEBMANAGER))
        (JR/invoke (this :f_webManagementRoles) :jm_add (_basicUserRoleFactory :f_WORKFLOWEDITOR))
        (JR/invoke (this :f_webManagementRoles) :jm_add (_basicUserRoleFactory :f_VIEWEDITOR))
    this))
    
(set jm_getProductManagementRoles (fn jm_getProductManagementRoles [this]
        (this :f_productManagementRoles)))
    
(set jm_getAdminRoles (fn jm_getAdminRoles [this]
        (this :f_adminRoles)))
    
(set jm_getStoreAdminRoles (fn jm_getStoreAdminRoles [this]
        (this :f_storeAdminRoles)))
    
(set jm_getStoreManagementRoles (fn jm_getStoreManagementRoles [this]
        (this :f_storeManagementRoles)))
    
(set jm_getReviewManagementRoles (fn jm_getReviewManagementRoles [this]
        (this :f_reviewManagementRoles)))
    
(set jm_getCustomerManagementRoles (fn jm_getCustomerManagementRoles [this]
        (this :f_customerManagementRoles)))
    
(set jm_getWorkflowManagementRoles (fn jm_getWorkflowManagementRoles [this]
        (this :f_workflowManagementRoles)))
    
(set jm_getWebManagementRoles (fn jm_getWebManagementRoles [this]
        (this :f_webManagementRoles)))
    
(set jm_getShippingManagementRoles (fn jm_getShippingManagementRoles [this]
        (this :f_shippingManagementRoles)))
    
(set jm_getAdjusterManagementRoles (fn jm_getAdjusterManagementRoles [this]
        (this :f_adjusterManagementRoles)))
    
(set jm_getOrderManagementRoles (fn jm_getOrderManagementRoles [this]
        (this :f_orderManagementRoles)))

(set jproto @{:java-type "AdminRoleFactory" :java-interfaces [] :jm_getProductManagementRoles jm_getProductManagementRoles :jm_getProductManagementRoles_0 jm_getProductManagementRoles :jm_getAdminRoles jm_getAdminRoles :jm_getAdminRoles_0 jm_getAdminRoles :jm_getStoreAdminRoles jm_getStoreAdminRoles :jm_getStoreAdminRoles_0 jm_getStoreAdminRoles :jm_getStoreManagementRoles jm_getStoreManagementRoles :jm_getStoreManagementRoles_0 jm_getStoreManagementRoles :jm_getReviewManagementRoles jm_getReviewManagementRoles :jm_getReviewManagementRoles_0 jm_getReviewManagementRoles :jm_getCustomerManagementRoles jm_getCustomerManagementRoles :jm_getCustomerManagementRoles_0 jm_getCustomerManagementRoles :jm_getWorkflowManagementRoles jm_getWorkflowManagementRoles :jm_getWorkflowManagementRoles_0 jm_getWorkflowManagementRoles :jm_getWebManagementRoles jm_getWebManagementRoles :jm_getWebManagementRoles_0 jm_getWebManagementRoles :jm_getShippingManagementRoles jm_getShippingManagementRoles :jm_getShippingManagementRoles_0 jm_getShippingManagementRoles :jm_getAdjusterManagementRoles jm_getAdjusterManagementRoles :jm_getAdjusterManagementRoles_0 jm_getAdjusterManagementRoles :jm_getOrderManagementRoles jm_getOrderManagementRoles :jm_getOrderManagementRoles_0 jm_getOrderManagementRoles})


