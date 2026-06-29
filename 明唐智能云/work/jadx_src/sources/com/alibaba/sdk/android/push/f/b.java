package com.alibaba.sdk.android.push.f;

import com.alibaba.sdk.android.ams.common.logger.AmsLogger;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.Condition;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes.dex */
public class b {
    public static final AmsLogger c = AmsLogger.getLogger("MPS:SyncTool");
    Lock a;
    Condition b;

    public b() {
        ReentrantLock reentrantLock = new ReentrantLock();
        this.a = reentrantLock;
        this.b = reentrantLock.newCondition();
    }

    public void a() {
        this.a.lock();
        try {
            this.b.signal();
        } finally {
            this.a.unlock();
        }
    }

    public void a(int i) {
        this.a.lock();
        try {
            try {
                this.b.await(i, TimeUnit.SECONDS);
            } catch (InterruptedException e) {
                c.e("await error:", e);
            }
        } finally {
            this.a.unlock();
        }
    }
}
