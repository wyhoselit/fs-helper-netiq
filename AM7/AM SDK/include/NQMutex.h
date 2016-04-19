//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQMutex_H_INCLUDED
#define NQMutex_H_INCLUDED

//-------------------------------------------------------------------------------
//
// This file contains class definitions for named mutexes that work between
// the threads in a single process or between processes. Within a single class,
// a Mutex Tracker class provides for coordinated locking of a named mutex
// between multiple threads.
//
//-------------------------------------------------------------------------------


//-------------------------------------------------------------------------------
//
// This class provides a named mutex that serializes access between the threads
// in a process.
//
// The mutex is obtained as part of the constructor for this object.  When the
// object is deleted, the destructor releases the mutex.
//
// The recommended usage for this class is illustrated below:
//
//   {
//       NQIntraProcessMutex lock("my lock");
//
//       // do whatever requires the protection of the mutex
//   }
//
// Note that when the lock object goes out of scope, it is deleted.
//
//-------------------------------------------------------------------------------

class NQIntraProcessMutex
{
public:
    NQIntraProcessMutex(const char * name);
    ~NQIntraProcessMutex();

private:
    NQIntraProcessMutex & operator=(const NQIntraProcessMutex &);
    NQIntraProcessMutex(const NQIntraProcessMutex &);

    void * m_handle;
    bool   m_bMutexHeld;
    bool   m_bIsNamed;
};


//-------------------------------------------------------------------------------
//
// This class provides a named mutex that serializes access between processes.
//
// The mutex is obtained as part of the constructor for this object.  When the
// object is deleted, the destructor releases the mutex.
//
// The recommended usage for this class is illustrated below:
//
//   {
//       NQInterProcessMutex lock("my lock");
//
//       // do whatever requires the protection of the mutex
//   }
//
// Note that when the lock object goes out of scope, it is deleted.
//
//-------------------------------------------------------------------------------

class NQInterProcessMutex
{
public:
    NQInterProcessMutex(const char * name);
    ~NQInterProcessMutex();

private:
    NQInterProcessMutex & operator=(const NQInterProcessMutex &);
    NQInterProcessMutex(const NQInterProcessMutex &);

    void * m_handle;

#if ! defined(WIN32)
    NQIntraProcessMutex * m_intraProcessLock;
#endif // ! defined(WIN32)
};

//-------------------------------------------------------------------------------
//
// This class tracks usage of an IntraProcess mutex across multiple threads.
// It is meant for use when common code may have multiple entry points that
// want to lock the same mutex. It tracks which thread currently holds the mutex,
// so that a thread can avoid deadlockint itself trying to obtain the same mutex.
// It should normally be declared as a static object within a process.
//
// It is meant to be used in the form:
//
// static NQMutexTracker mutex;
//
// if (!mutex.threadHoldsMutex())
//     mutex.Lock();
// .....
// .....
// .....
// if (!mutex.threadHoldsMutex())
//     mutex.Unlock();
//
//-------------------------------------------------------------------------------
class NQMutexTracker 
{
public:
    //---------------------------------------------------------------------------
    //
    // Constructor
    //
    // Parameters:
    // - mutexName
    //     The name of the mutex to use.
    //
    //---------------------------------------------------------------------------

    NQMutexTracker(const STD_STRING  & mutexName);

    virtual ~NQMutexTracker();

    //---------------------------------------------------------------------------
    //
    // This function locks the mutex, if it is not already locked.
    //
    //---------------------------------------------------------------------------
    bool Lock();

    //---------------------------------------------------------------------------
    //
    // This function unlocks the mutex, if it is not already unlocked.
    //
    //---------------------------------------------------------------------------
    bool Unlock();

    //---------------------------------------------------------------------------
    //
    // This function return true if the current thread owns the mutex, false
    // if not.
    //
    //---------------------------------------------------------------------------
    bool threadHoldsMutex();

private:
    STD_STRING m_mutexName;
    NQIntraProcessMutex * m_mutex;
    unsigned long m_threadId;
};

#endif /* NQMutex_H_INCLUDED */
