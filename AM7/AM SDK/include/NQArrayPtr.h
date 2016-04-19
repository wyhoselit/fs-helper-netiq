//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQArrayPtr_H_INCLUDED
#define NQArrayPtr_H_INCLUDED

//-------------------------------------------------------------------------------
//
// An equivalent macro to std::auto_ptr for memory that is allocated with
// new [] rather than new (so that delete [] must be called instead of delete).
//
//-------------------------------------------------------------------------------

template<class T>
class NQArrayPtr
{
public:
    NQArrayPtr(T * ptr) :
        m_ptr(ptr)
    {
    };

    ~NQArrayPtr()
    {
        if (NULL != m_ptr) {
            delete [] m_ptr;
        }
    };

    T * get() const
    {
        return m_ptr;
    };

    void release()
    {
        m_ptr = NULL;
    };

private:
    T * m_ptr;
};

#endif /* NQArrayPtr_H_INCLUDED */

