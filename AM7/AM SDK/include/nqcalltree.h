//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef nqcalltree_H_INCLUDED
#define nqcalltree_H_INCLUDED

#ifndef AM_SDK_CALL
#define AM_SDK_CALL
#endif

#if defined(__cplusplus)
extern "C" {
#endif

//-------------------------------------------------------------------------------
//
// These functions are called from calltree.c and do what their counterparts
// in calltree.c do.  It was just a little cleaner to add this code to a new
// file, plus it made it easier to use C++ objects within these functions
// than it would have been in calltree.c.
//
//-------------------------------------------------------------------------------

void nqcalltree_process_init();

void nqcalltree_process_init_ex(
    unsigned long maxNumThreads,
    void *        debugUtilsHandle);

void nqcalltree_process_finish();

void nqcalltree_thread_init();

void nqcalltree_thread_cleanup();

calltree_descriptor nqcalltree_get_calltree_for_thread();

calltree_descriptor nqcalltree_create_calltree_for_thread();

#if defined(__cplusplus)
}
#endif

#endif /* nqcalltree_H_INCLUDED */
