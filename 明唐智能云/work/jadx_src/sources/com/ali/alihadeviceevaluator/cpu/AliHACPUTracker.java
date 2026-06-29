package com.ali.alihadeviceevaluator.cpu;

import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Process;
import android.util.Log;
import com.ali.alihadeviceevaluator.util.BigNumUtils;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.lang.reflect.Method;
import java.util.concurrent.locks.ReadWriteLock;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public class AliHACPUTracker implements Runnable {
    private static final boolean Debug = false;
    static final int PROCESS_STAT_MAJOR_FAULTS = 1;
    static final int PROCESS_STAT_MINOR_FAULTS = 0;
    static final int PROCESS_STAT_STIME = 3;
    static final int PROCESS_STAT_UTIME = 2;
    public static final int PROC_COMBINE = 256;
    public static final int PROC_OUT_FLOAT = 16384;
    public static final int PROC_OUT_LONG = 8192;
    public static final int PROC_OUT_STRING = 4096;
    public static final int PROC_PARENS = 512;
    public static final int PROC_QUOTES = 1024;
    public static final int PROC_SPACE_TERM = 32;
    public static final int PROC_TAB_TERM = 9;
    public static final int PROC_TERM_MASK = 255;
    public static final int PROC_ZERO_TERM = 0;
    private static final String TAG = "CpuTracker";
    private volatile boolean initCpu;
    private int lastRelIdleTime;
    private long mBaseIdleTime;
    private long mBaseIoWaitTime;
    private long mBaseIrqTime;
    private long mBaseSoftIrqTime;
    private long mBaseSystemTime;
    private long mBaseUserTime;
    private Handler mCPUHandler;
    private float mCpuPercent;
    private float mCurProcessCpuPercent;
    public long mDeltaDuration;
    private long mFirstDeltaDuration;
    private long mProcessBaseSystemTime;
    private long mProcessBaseUserTime;
    private volatile double o_cpu;
    private volatile double o_idle;
    private volatile boolean open;
    private ReadWriteLock peakCpuLock;
    private ReadWriteLock peakCurProCpuLock;
    private Method readProcFile;
    private String statFile;
    private final long[] statsData;
    private long[] sysCpu;
    private static final int[] PROCESS_STATS_FORMAT = {32, 544, 32, 32, 32, 32, 32, 32, 32, 8224, 32, 8224, 32, 8224, 8224};
    private static final int[] SYSTEM_CPU_FORMAT = {288, 8224, 8224, 8224, 8224, 8224, 8224, 8224};

    public AliHACPUTracker(int i, Handler handler) {
        this.statsData = new long[4];
        this.sysCpu = new long[7];
        this.mCpuPercent = -1.0f;
        this.mCurProcessCpuPercent = -1.0f;
        this.peakCpuLock = new ReentrantReadWriteLock();
        this.peakCurProCpuLock = new ReentrantReadWriteLock();
        this.mDeltaDuration = 7000L;
        this.mFirstDeltaDuration = 2000L;
        this.open = true;
        this.initCpu = true;
        this.o_cpu = 0.0d;
        this.o_idle = 0.0d;
        if (handler != null) {
            this.mCPUHandler = handler;
        } else {
            HandlerThread handlerThread = new HandlerThread(TAG);
            handlerThread.start();
            this.mCPUHandler = new Handler(handlerThread.getLooper());
        }
        init(i);
    }

    public AliHACPUTracker(int i) {
        this.statsData = new long[4];
        this.sysCpu = new long[7];
        this.mCpuPercent = -1.0f;
        this.mCurProcessCpuPercent = -1.0f;
        this.peakCpuLock = new ReentrantReadWriteLock();
        this.peakCurProCpuLock = new ReentrantReadWriteLock();
        this.mDeltaDuration = 7000L;
        this.mFirstDeltaDuration = 2000L;
        this.open = true;
        this.initCpu = true;
        this.o_cpu = 0.0d;
        this.o_idle = 0.0d;
        HandlerThread handlerThread = new HandlerThread(TAG);
        handlerThread.start();
        this.mCPUHandler = new Handler(handlerThread.getLooper());
        init(i);
    }

    private void init(int i) {
        try {
            this.statFile = "/proc/" + i + "/stat";
            Method method = Process.class.getMethod("readProcFile", String.class, int[].class, String[].class, long[].class, float[].class);
            this.readProcFile = method;
            method.setAccessible(true);
            if (Build.VERSION.SDK_INT < 26) {
                this.mCPUHandler.post(this);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            if (this.initCpu) {
                this.mCPUHandler.postDelayed(this, this.mFirstDeltaDuration);
            } else if (this.open) {
                this.mCPUHandler.postDelayed(this, this.mDeltaDuration);
            }
            updateCpuPercent();
            updateCurProcessCpuPercent();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public void reset(long j) {
        if (Build.VERSION.SDK_INT < 26) {
            this.mCPUHandler.removeCallbacks(this);
            if (j > 0) {
                this.mDeltaDuration = j;
                this.mCPUHandler.postDelayed(this, j);
                this.open = true;
                return;
            }
            this.open = false;
        }
    }

    public float peakCpuPercent() {
        this.peakCpuLock.readLock().lock();
        float f = this.mCpuPercent;
        this.peakCpuLock.readLock().unlock();
        return f;
    }

    public float peakCurProcessCpuPercent() {
        this.peakCurProCpuLock.readLock().lock();
        float f = this.mCurProcessCpuPercent;
        this.peakCurProCpuLock.readLock().unlock();
        return f;
    }

    public float updateCpuPercent() {
        float f;
        RandomAccessFile randomAccessFile;
        RandomAccessFile randomAccessFile2;
        double d;
        double d2;
        double d3;
        double d4;
        double d5;
        double d6;
        this.peakCpuLock.writeLock().lock();
        RandomAccessFile randomAccessFile3 = null;
        if (this.initCpu) {
            this.initCpu = false;
            try {
                RandomAccessFile randomAccessFile4 = new RandomAccessFile("/proc/stat", "r");
                try {
                    String[] strArrSplit = randomAccessFile4.readLine().split(" ");
                    this.o_idle = Double.parseDouble(strArrSplit[5]);
                    this.o_cpu = Double.parseDouble(strArrSplit[2]) + Double.parseDouble(strArrSplit[3]) + Double.parseDouble(strArrSplit[4]) + Double.parseDouble(strArrSplit[6]) + Double.parseDouble(strArrSplit[8]) + Double.parseDouble(strArrSplit[7]);
                    closeRandomAccessFile(randomAccessFile4);
                } catch (Throwable th) {
                    th = th;
                    randomAccessFile3 = randomAccessFile4;
                    try {
                        th.printStackTrace();
                        closeRandomAccessFile(randomAccessFile3);
                    } finally {
                    }
                }
            } catch (Throwable th2) {
                th = th2;
            }
            f = 0.0f;
        } else {
            try {
                randomAccessFile = new RandomAccessFile("/proc/stat", "r");
                try {
                    String[] strArrSplit2 = randomAccessFile.readLine().split(" ");
                    d = Double.parseDouble(strArrSplit2[5]);
                    d2 = Double.parseDouble(strArrSplit2[2]) + Double.parseDouble(strArrSplit2[3]) + Double.parseDouble(strArrSplit2[4]) + Double.parseDouble(strArrSplit2[6]) + Double.parseDouble(strArrSplit2[8]) + Double.parseDouble(strArrSplit2[7]);
                    d3 = d2 + d;
                    try {
                        d4 = 100.0d;
                    } catch (Throwable th3) {
                        th = th3;
                        randomAccessFile2 = randomAccessFile;
                        randomAccessFile3 = randomAccessFile2;
                        f = 0.0f;
                        try {
                            th.printStackTrace();
                            this.peakCpuLock.writeLock().unlock();
                            return f;
                        } finally {
                        }
                    }
                } catch (Throwable th4) {
                    th = th4;
                    randomAccessFile2 = randomAccessFile;
                }
            } catch (Throwable th5) {
                th = th5;
            }
            try {
                if (0.0d != d3 - (this.o_cpu + this.o_idle)) {
                    try {
                        d5 = d;
                        d6 = d2;
                        double dDiv = BigNumUtils.div((d2 - this.o_cpu) * 100.0d, d3 - (this.o_cpu + this.o_idle), 2);
                        if (dDiv >= 0.0d) {
                            if (dDiv <= 100.0d) {
                                d4 = dDiv;
                            }
                        }
                        this.o_cpu = d6;
                        this.o_idle = d5;
                        f = (float) d4;
                        this.mCpuPercent = f;
                        closeRandomAccessFile(randomAccessFile);
                    } catch (Throwable th6) {
                        th = th6;
                        randomAccessFile3 = randomAccessFile;
                        f = 0.0f;
                        th.printStackTrace();
                        this.peakCpuLock.writeLock().unlock();
                        return f;
                    }
                } else {
                    d5 = d;
                    d6 = d2;
                }
                this.mCpuPercent = f;
                closeRandomAccessFile(randomAccessFile);
            } catch (Throwable th7) {
                th = th7;
                randomAccessFile3 = randomAccessFile;
                th.printStackTrace();
            }
            d4 = 0.0d;
            this.o_cpu = d6;
            this.o_idle = d5;
            f = (float) d4;
        }
        this.peakCpuLock.writeLock().unlock();
        return f;
    }

    public float updateCurProcessCpuPercent() {
        float f;
        float f2;
        if (this.readProcFile == null || this.statFile == null) {
            Log.e(TAG, "readProcFile : " + this.readProcFile + ", statFile : " + this.statFile);
            return 0.0f;
        }
        this.peakCurProCpuLock.writeLock().lock();
        try {
            try {
                if (!(((Boolean) this.readProcFile.invoke(null, this.statFile, PROCESS_STATS_FORMAT, null, this.statsData, null)).booleanValue() && ((Boolean) this.readProcFile.invoke(null, "/proc/stat", SYSTEM_CPU_FORMAT, null, this.sysCpu, null)).booleanValue())) {
                    this.peakCurProCpuLock.writeLock().unlock();
                    return 0.0f;
                }
                int i = (int) (this.statsData[2] - this.mProcessBaseUserTime);
                int i2 = (int) (this.statsData[3] - this.mProcessBaseSystemTime);
                long j = this.sysCpu[0] + this.sysCpu[1];
                long j2 = this.sysCpu[2];
                long j3 = this.sysCpu[3];
                long j4 = this.sysCpu[4];
                long j5 = this.sysCpu[5];
                long j6 = this.sysCpu[6];
                int i3 = (int) (j - this.mBaseUserTime);
                int i4 = (int) (j2 - this.mBaseSystemTime);
                int i5 = (int) (j4 - this.mBaseIoWaitTime);
                int i6 = (int) (j5 - this.mBaseIrqTime);
                int i7 = (int) (j6 - this.mBaseSoftIrqTime);
                int i8 = (int) (j3 - this.mBaseIdleTime);
                if (i8 <= 1) {
                    i8 = this.lastRelIdleTime;
                }
                int i9 = i3 + i4 + i5 + i6 + i7 + i8;
                if (i9 > 1) {
                    float fDiv = BigNumUtils.div((i + i2) * 100, i9, 2);
                    try {
                        this.mCurProcessCpuPercent = fDiv;
                        f2 = fDiv;
                    } catch (Exception e) {
                        e = e;
                        f = fDiv;
                    }
                } else {
                    f2 = 0.0f;
                }
                try {
                    this.mProcessBaseUserTime = this.statsData[2];
                    this.mProcessBaseSystemTime = this.statsData[3];
                    this.mBaseUserTime = j;
                    this.mBaseSystemTime = j2;
                    this.mBaseIdleTime = j3;
                    this.mBaseIoWaitTime = j4;
                    this.mBaseIrqTime = j5;
                    this.mBaseSoftIrqTime = j6;
                    this.lastRelIdleTime = i8;
                    return f2;
                } catch (Exception e2) {
                    e = e2;
                    f = f2;
                }
            } finally {
                this.peakCurProCpuLock.writeLock().unlock();
            }
        } catch (Exception e3) {
            e = e3;
            f = 0.0f;
        }
        e.printStackTrace();
        return f;
    }

    private void closeRandomAccessFile(RandomAccessFile randomAccessFile) {
        if (randomAccessFile != null) {
            try {
                randomAccessFile.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }
}
