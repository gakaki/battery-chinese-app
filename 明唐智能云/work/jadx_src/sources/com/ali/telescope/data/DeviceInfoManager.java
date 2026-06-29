package com.ali.telescope.data;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.Context;
import android.opengl.GLSurfaceView;
import android.os.Build;
import android.os.Environment;
import android.os.StatFs;
import android.support.v4.media.session.PlaybackStateCompat;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.ViewGroup;
import com.ali.telescope.util.c;
import com.ali.telescope.util.d;
import com.xiaomi.mipush.sdk.Constants;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStreamReader;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes.dex */
public class DeviceInfoManager {
    static final String TAG = "DeviceInfoManager";
    Integer apiLevel;
    float[] cpuFreqArray;
    Float cpuMaxFreq;
    Float cpuMinFreq;
    Long gpuMaxFreq;
    volatile Context mApplicationContext;
    volatile Context mContext;
    String mGpuInfoFilePath;
    boolean mIsGpuFileExist;
    TeleGLSurfaceView mTeleGLSurfaceView;
    ViewGroup mViewGroup;
    public String mobileBrand;
    public String mobileModel;
    Float screenDensity;
    Integer screenHeight;
    Integer screenWidth;
    Integer storeTotalSize;
    Boolean isRooted = null;
    Boolean isEmulator = null;
    Long deviceTotalMemory = 0L;
    Integer memoryThreshold = 0;
    String cpuModel = null;
    String cpuBrand = null;
    String cpuArch = null;
    Integer cpuProcessCount = 0;

    public void initGpuBranchAndModelAsyc(Activity activity) {
    }

    public DeviceInfoManager() {
        Float fValueOf = Float.valueOf(0.0f);
        this.cpuMaxFreq = fValueOf;
        this.cpuMinFreq = fValueOf;
        this.cpuFreqArray = null;
        this.gpuMaxFreq = 0L;
        this.screenWidth = 0;
        this.screenHeight = 0;
        this.screenDensity = fValueOf;
        this.mobileModel = Build.MODEL;
        this.mobileBrand = Build.BRAND;
        this.apiLevel = Integer.valueOf(Build.VERSION.SDK_INT);
        this.storeTotalSize = null;
    }

    private static final class InstanceHolder {
        public static final DeviceInfoManager INSTANCE = new DeviceInfoManager();

        private InstanceHolder() {
        }
    }

    public static DeviceInfoManager instance() {
        return InstanceHolder.INSTANCE;
    }

    public void init(Context context) throws Throwable {
        this.mContext = context;
        this.mGpuInfoFilePath = c.a(context, "") + File.separator + "gpu_cpu.info";
        initMemeryInfo();
        initScreenInfo();
        initEmulator();
        initRooted();
        initStorageInfo();
        initGpuAndCpuInfo();
    }

    private void initGpuAndCpuInfo() throws Throwable {
        readCpuAndGpuInfo();
        if (this.cpuArch == null) {
            initCpuArch();
        }
        if (this.cpuModel == null || this.cpuBrand == null) {
            initCpuBranchAndModel();
        }
        if (this.cpuProcessCount.intValue() == 0) {
            initCpuProcessCount();
        }
        if (this.cpuFreqArray == null || this.cpuMaxFreq.floatValue() == 0.0f || this.cpuMinFreq.floatValue() == 0.0f) {
            initCpuFreq();
        }
        if (this.gpuMaxFreq == null) {
            initGpuMaxFreq();
        }
    }

    public boolean getIsRooted() {
        if (this.isRooted == null) {
            initRooted();
        }
        return this.isRooted.booleanValue();
    }

    public boolean isEmulator() {
        if (this.isEmulator == null) {
            initEmulator();
        }
        return this.isEmulator.booleanValue();
    }

    public long getDeviceTotalMemory() {
        Long l = this.deviceTotalMemory;
        if (l == null || l.longValue() <= 0) {
            initMemeryInfo();
        }
        return this.deviceTotalMemory.longValue();
    }

    public long getMemoryThreshold() {
        Integer num = this.memoryThreshold;
        if (num == null || num.intValue() <= 0) {
            initMemeryInfo();
        }
        return this.memoryThreshold.intValue();
    }

    public String getCpuBrand() {
        if (this.cpuBrand == null) {
            initCpuBranchAndModel();
        }
        return this.cpuBrand;
    }

    public String getCpuModel() {
        if (this.cpuModel == null) {
            initCpuBranchAndModel();
        }
        return this.cpuModel;
    }

    public String getCpuArch() throws Throwable {
        if (this.cpuArch == null) {
            initCpuArch();
        }
        return this.cpuArch;
    }

    public int getCpuProcessCount() {
        Integer num = this.cpuProcessCount;
        if (num == null || num.intValue() <= 0) {
            initCpuProcessCount();
        }
        return this.cpuProcessCount.intValue();
    }

    public float getCpuMaxFreq() {
        Float f = this.cpuMaxFreq;
        if (f == null || f.floatValue() <= 0.0f) {
            initCpuFreq();
        }
        return this.cpuMaxFreq.floatValue();
    }

    public float getCpuMinFreq() {
        Float f = this.cpuMinFreq;
        if (f == null || f.floatValue() <= 0.0f) {
            initCpuFreq();
        }
        return this.cpuMinFreq.floatValue();
    }

    public float[] getCpuFreqArray() {
        float[] fArr = this.cpuFreqArray;
        if (fArr == null || fArr.length == 0) {
            initCpuFreq();
        }
        return this.cpuFreqArray;
    }

    public long getGpuMaxFreq() {
        Long l = this.gpuMaxFreq;
        if (l == null || l.longValue() <= 0) {
            initGpuMaxFreq();
        }
        return this.gpuMaxFreq.longValue();
    }

    public int getScreenWidth() {
        Integer num = this.screenWidth;
        if (num == null || num.intValue() <= 0) {
            initScreenInfo();
        }
        return this.screenWidth.intValue();
    }

    public int getScreenHeight() {
        Integer num = this.screenHeight;
        if (num == null || num.intValue() <= 0) {
            initScreenInfo();
        }
        return this.screenHeight.intValue();
    }

    public float getScreenDensity() {
        Float f = this.screenDensity;
        if (f == null || f.floatValue() <= 0.0f) {
            initScreenInfo();
        }
        return this.screenDensity.floatValue();
    }

    public String getMobileModel() {
        return this.mobileModel;
    }

    public String getMobileBrand() {
        return this.mobileBrand;
    }

    public int getApiLevel() {
        return this.apiLevel.intValue();
    }

    public int getStoreTotalSize() {
        Integer num = this.storeTotalSize;
        if (num == null || num.intValue() <= 0) {
            initStorageInfo();
        }
        return this.storeTotalSize.intValue();
    }

    void initRooted() {
        this.isRooted = false;
        String[] strArr = {"/system/bin/su", "/system/xbin/su", "/system/sbin/su", "/sbin/su", "/vendor/bin/su"};
        for (int i = 0; i < 5; i++) {
            try {
                if (new File(strArr[i]).exists()) {
                    this.isRooted = true;
                    return;
                }
            } catch (Exception unused) {
                return;
            }
        }
    }

    void initEmulator() {
        try {
            this.isEmulator = Boolean.valueOf("1".equals(Class.forName("android.os.SystemProperties").getMethod("get", String.class).invoke(null, "ro.kernel.qemu").toString()));
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        } catch (IllegalAccessException e2) {
            e2.printStackTrace();
        } catch (NoSuchMethodException e3) {
            e3.printStackTrace();
        } catch (InvocationTargetException e4) {
            e4.printStackTrace();
        }
    }

    void initMemeryInfo() {
        long totalMemFromFile;
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ((ActivityManager) this.mContext.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME)).getMemoryInfo(memoryInfo);
        if (this.apiLevel.intValue() >= 16) {
            try {
                totalMemFromFile = (memoryInfo.totalMem / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID) / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID;
            } catch (Throwable th) {
                th.printStackTrace();
                totalMemFromFile = 0;
            }
        } else {
            totalMemFromFile = 0;
        }
        if (totalMemFromFile == 0) {
            totalMemFromFile = getTotalMemFromFile();
        }
        if (totalMemFromFile >= 256) {
            if (totalMemFromFile >= 512) {
                int i = 1;
                while (true) {
                    if (i > 20) {
                        break;
                    }
                    long j = i * 1024;
                    if (totalMemFromFile < j) {
                        totalMemFromFile = j;
                        break;
                    }
                    i++;
                }
            } else {
                totalMemFromFile = 512;
            }
        } else {
            totalMemFromFile = 256;
        }
        this.deviceTotalMemory = Long.valueOf(totalMemFromFile);
        try {
            this.memoryThreshold = Integer.valueOf((((int) memoryInfo.threshold) / 1024) / 1024);
        } catch (Throwable unused) {
            this.memoryThreshold = 64;
        }
    }

    void initCpuBranchAndModel() {
        if (TextUtils.isEmpty(this.cpuModel) || TextUtils.isEmpty(this.cpuBrand)) {
            String upperCase = null;
            String upperCase2 = Build.HARDWARE.toUpperCase();
            if (TextUtils.isEmpty(upperCase2)) {
                return;
            }
            if (upperCase2.contains("EXYNOS")) {
                upperCase = upperCase2.replace("samsung", "");
            } else {
                try {
                    Method declaredMethod = Class.forName("android.os.Build").getDeclaredMethod("getString", String.class);
                    declaredMethod.setAccessible(true);
                    String str = (String) declaredMethod.invoke(Build.class, "ro.board.platform");
                    if (str != null) {
                        try {
                            if (str.equals("mtk")) {
                                str = upperCase2;
                            }
                        } catch (Exception unused) {
                        }
                    }
                    upperCase = str;
                } catch (Exception unused2) {
                }
                if (upperCase2 != null && upperCase2.length() >= 4 && (TextUtils.isEmpty(upperCase) || upperCase.equals("unknown") || upperCase.contains("samsungexynos") || upperCase.contains("mrvl"))) {
                    upperCase = upperCase2;
                }
            }
            if (upperCase != null) {
                upperCase = upperCase.toUpperCase();
            }
            if (upperCase == null) {
                return;
            }
            if (upperCase.contains("EXYNOS") || upperCase.contains("SMDK") || upperCase.contains("UNIVERSAL")) {
                this.cpuBrand = "三星";
            } else if (upperCase.contains("MSM") || upperCase.contains("APQ") || upperCase.contains("QSD")) {
                this.cpuBrand = "高通";
            } else if (upperCase.contains("REDHOOKBAY") || upperCase.contains("MOOREFIELD") || upperCase.contains("MERRIFIELD")) {
                this.cpuBrand = "英特尔";
            } else if (upperCase.contains("MT")) {
                this.cpuBrand = "联发科";
            } else if (upperCase.contains("OMAP")) {
                this.cpuBrand = "德州仪器";
            } else if (upperCase.contains("PXA")) {
                this.cpuBrand = "Marvell";
            } else if (upperCase.contains("HI") || upperCase.contains("K3")) {
                this.cpuBrand = "华为海思";
            } else if (upperCase.contains("SP") || upperCase.contains("SC")) {
                this.cpuBrand = "展讯";
            } else if (upperCase.contains("TEGRA") || upperCase.contains("NVIDIA")) {
                this.cpuBrand = "NVIDIA";
            } else if (upperCase.startsWith("LC")) {
                this.cpuBrand = "联芯科技";
            } else {
                this.cpuBrand = upperCase2;
            }
            this.cpuModel = upperCase;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:26:0x0064, code lost:
    
        r1 = r1.substring(0, r2);
        r5.cpuArch = r1;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    void initCpuArch() throws java.lang.Throwable {
        /*
            r5 = this;
            java.lang.String r0 = "UnKnown"
            r5.cpuArch = r0
            r1 = 0
            java.io.FileReader r2 = new java.io.FileReader     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r3 = "/proc/cpuinfo"
            r2.<init>(r3)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.io.BufferedReader r3 = new java.io.BufferedReader     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r3.<init>(r2)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r1 = r3.readLine()     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
        L15:
            if (r1 == 0) goto L6b
            java.lang.String r2 = "AArch"
            boolean r2 = r1.contains(r2)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            java.lang.String r4 = "Intel(R)"
            if (r2 != 0) goto L3d
            java.lang.String r2 = "ARM"
            boolean r2 = r1.contains(r2)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            if (r2 != 0) goto L3d
            boolean r2 = r1.contains(r4)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            if (r2 != 0) goto L3d
            java.lang.String r2 = "model name"
            boolean r2 = r1.contains(r2)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            if (r2 == 0) goto L38
            goto L3d
        L38:
            java.lang.String r1 = r3.readLine()     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            goto L15
        L3d:
            java.lang.String r2 = ": "
            int r2 = r1.indexOf(r2)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            if (r2 >= 0) goto L46
            goto L15
        L46:
            int r2 = r2 + 2
            java.lang.String r1 = r1.substring(r2)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            boolean r2 = r1.contains(r4)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            if (r2 != 0) goto L59
            r2 = 32
            int r2 = r1.indexOf(r2)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            goto L61
        L59:
            r2 = 41
            int r2 = r1.lastIndexOf(r2)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            int r2 = r2 + 1
        L61:
            if (r2 > 0) goto L64
            goto L15
        L64:
            r4 = 0
            java.lang.String r1 = r1.substring(r4, r2)     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
            r5.cpuArch = r1     // Catch: java.lang.Throwable -> L6f java.lang.Exception -> L72
        L6b:
            com.ali.telescope.util.d.closeQuietly(r3)
            goto L7b
        L6f:
            r0 = move-exception
            r1 = r3
            goto L7c
        L72:
            r1 = r3
            goto L76
        L74:
            r0 = move-exception
            goto L7c
        L76:
            r5.cpuArch = r0     // Catch: java.lang.Throwable -> L74
            com.ali.telescope.util.d.closeQuietly(r1)
        L7b:
            return
        L7c:
            com.ali.telescope.util.d.closeQuietly(r1)
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ali.telescope.data.DeviceInfoManager.initCpuArch():void");
    }

    void initCpuProcessCount() {
        this.cpuProcessCount = Integer.valueOf(Runtime.getRuntime().availableProcessors());
    }

    void initCpuFreq() {
        if (this.cpuFreqArray == null) {
            this.cpuFreqArray = new float[getCpuProcessCount()];
        }
        for (int i = 0; i < getCpuProcessCount(); i++) {
            try {
                File file = new File("/sys/devices/system/cpu/cpu" + i + "/cpufreq/cpuinfo_max_freq");
                if (file.exists()) {
                    FileReader fileReader = new FileReader(file);
                    String line = new BufferedReader(fileReader).readLine();
                    fileReader.close();
                    if (line != null) {
                        float f = Long.parseLong(line) / 1000000.0f;
                        this.cpuFreqArray[i] = f;
                        if (this.cpuMaxFreq.floatValue() < f) {
                            this.cpuMaxFreq = Float.valueOf(f);
                        }
                        if (this.cpuMinFreq.floatValue() <= 0.0f) {
                            this.cpuMinFreq = Float.valueOf(f);
                        } else if (this.cpuMinFreq.floatValue() > f) {
                            this.cpuMinFreq = Float.valueOf(f);
                        }
                    }
                }
            } catch (Exception unused) {
            }
        }
        if (this.cpuMinFreq.floatValue() <= 0.0f) {
            this.cpuMinFreq = this.cpuMaxFreq;
        }
        if (this.mIsGpuFileExist) {
            this.mIsGpuFileExist = false;
            saveCpuAndGpuInfo();
        }
    }

    void initScreenInfo() {
        DisplayMetrics displayMetrics = this.mContext.getResources().getDisplayMetrics();
        if (displayMetrics != null) {
            this.screenDensity = Float.valueOf(displayMetrics.density);
            this.screenWidth = Integer.valueOf(displayMetrics.widthPixels);
            this.screenHeight = Integer.valueOf(displayMetrics.heightPixels);
        }
    }

    void initStorageInfo() {
        long blockSize;
        try {
            StatFs statFs = new StatFs(Environment.getDataDirectory().getPath());
            long blockCountLong = 0;
            if (Build.VERSION.SDK_INT >= 18) {
                blockSize = statFs.getBlockSizeLong();
            } else {
                blockSize = statFs.getBlockSize();
            }
            if (Build.VERSION.SDK_INT >= 18) {
                blockCountLong = statFs.getBlockCountLong();
            } else {
                blockSize = statFs.getBlockCount();
            }
            this.storeTotalSize = Integer.valueOf((int) (((blockSize * blockCountLong) / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID) / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID));
        } catch (Exception unused) {
        }
    }

    void initGpuMaxFreq() {
        this.gpuMaxFreq = Long.valueOf(getGpuFreq());
    }

    static int getTotalMemFromFile() {
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader("/proc/meminfo"));
            String line = bufferedReader.readLine();
            bufferedReader.close();
            return (line != null ? Integer.parseInt(line.replace("MemTotal:", "").replace("kB", "").replace(" ", "")) : 0) / 1024;
        } catch (Exception unused) {
            return 1024;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x0071, code lost:
    
        r8 = new java.io.File(r2[r3].getAbsolutePath() + "/max_freq");
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0091, code lost:
    
        if (r8.exists() != false) goto L34;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0093, code lost:
    
        r8 = new java.io.File(r2[r3].getAbsolutePath() + "/max_gpuclk");
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x00b3, code lost:
    
        if (r8.exists() == false) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x00b5, code lost:
    
        r2 = new java.io.FileReader(r8);
        r3 = new java.io.BufferedReader(r2).readLine();
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00c3, code lost:
    
        if (r3 == null) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x00c5, code lost:
    
        r6 = java.lang.Long.parseLong(r3);
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00cb, code lost:
    
        if (r6 <= 0) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x00cd, code lost:
    
        r6 = (r6 / 1000) / 1000;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00d1, code lost:
    
        r2.close();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    long getGpuFreq() {
        /*
            Method dump skipped, instruction units count: 230
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ali.telescope.data.DeviceInfoManager.getGpuFreq():long");
    }

    long getKgslFreq(String str) {
        long kgslFreq;
        long j = 0;
        try {
            File file = new File(str);
            if (file.exists() && file.isDirectory()) {
                File[] fileArrListFiles = file.listFiles();
                if (fileArrListFiles == null) {
                    return 0L;
                }
                kgslFreq = 0;
                for (File file2 : fileArrListFiles) {
                    try {
                        if (file2 != null && file2.getName().contains("kgsl") && file2.isDirectory()) {
                            kgslFreq = getKgslFreq(file2.getAbsolutePath());
                            if (kgslFreq > 0) {
                                return kgslFreq;
                            }
                        }
                    } catch (Exception unused) {
                        j = kgslFreq;
                    }
                }
            } else {
                kgslFreq = 0;
            }
            File file3 = new File(str + "/max_freq");
            if (!file3.exists()) {
                file3 = new File(str + "/max_gpuclk");
            }
            if (!file3.exists()) {
                return kgslFreq;
            }
            FileReader fileReader = new FileReader(file3);
            String line = new BufferedReader(fileReader).readLine();
            if (line != null) {
                long j2 = Long.parseLong(line);
                if (j2 > 0) {
                    try {
                        kgslFreq = (j2 / 1000) / 1000;
                        j = kgslFreq;
                        fileReader.close();
                    } catch (Exception unused2) {
                        j = j2;
                    }
                } else {
                    j = j2;
                    fileReader.close();
                }
            } else {
                j = kgslFreq;
                fileReader.close();
            }
        } catch (Exception unused3) {
        }
        return j;
    }

    void destroy() {
        this.mTeleGLSurfaceView = null;
        this.mViewGroup = null;
    }

    void readCpuAndGpuInfo() throws Throwable {
        Throwable th;
        BufferedReader bufferedReader;
        Exception e;
        File file = new File(this.mGpuInfoFilePath);
        if (file.exists()) {
            this.mIsGpuFileExist = true;
            try {
                bufferedReader = new BufferedReader(new FileReader(file));
                try {
                    try {
                        this.cpuBrand = bufferedReader.readLine();
                        this.cpuModel = bufferedReader.readLine();
                        this.cpuArch = bufferedReader.readLine();
                        String line = bufferedReader.readLine();
                        if (line != null) {
                            this.cpuProcessCount = Integer.valueOf(Integer.parseInt(line));
                        }
                        String line2 = bufferedReader.readLine();
                        if (line2 != null) {
                            this.cpuMaxFreq = Float.valueOf(Float.parseFloat(line2));
                        }
                        String line3 = bufferedReader.readLine();
                        if (line3 != null) {
                            this.gpuMaxFreq = Long.valueOf(Long.parseLong(line3));
                        }
                        String line4 = bufferedReader.readLine();
                        if (line4 != null) {
                            Float fValueOf = Float.valueOf(Float.parseFloat(line4));
                            this.cpuMinFreq = fValueOf;
                            if (fValueOf.floatValue() <= 0.0f) {
                                this.cpuMinFreq = this.cpuMaxFreq;
                            }
                        }
                        String line5 = bufferedReader.readLine();
                        if (this.cpuFreqArray == null) {
                            this.cpuFreqArray = new float[getCpuProcessCount()];
                        }
                        if (line5 != null) {
                            try {
                                String[] strArrSplit = line5.split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                                if (strArrSplit != null && strArrSplit.length > 0) {
                                    for (int i = 0; i < strArrSplit.length; i++) {
                                        this.cpuFreqArray[i] = Float.parseFloat(strArrSplit[i]);
                                    }
                                }
                            } catch (Exception e2) {
                                e2.printStackTrace();
                            }
                        }
                    } catch (Exception e3) {
                        e = e3;
                        e.printStackTrace();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    d.closeQuietly(bufferedReader);
                    throw th;
                }
            } catch (Exception e4) {
                e = e4;
                bufferedReader = null;
            } catch (Throwable th3) {
                th = th3;
                bufferedReader = null;
                d.closeQuietly(bufferedReader);
                throw th;
            }
            d.closeQuietly(bufferedReader);
        }
    }

    synchronized void saveCpuAndGpuInfo() {
        BufferedWriter bufferedWriter;
        if (this.mIsGpuFileExist) {
            return;
        }
        this.mIsGpuFileExist = true;
        BufferedWriter bufferedWriter2 = null;
        File file = new File(this.mGpuInfoFilePath);
        if (file.exists()) {
            file.delete();
        }
        try {
            try {
                bufferedWriter = new BufferedWriter(new FileWriter(file));
            } catch (Exception e) {
                e = e;
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
            bufferedWriter.write(this.cpuBrand);
            bufferedWriter.newLine();
            bufferedWriter.write(this.cpuModel);
            bufferedWriter.newLine();
            bufferedWriter.write(this.cpuArch);
            bufferedWriter.newLine();
            bufferedWriter.write(String.valueOf(this.cpuProcessCount));
            bufferedWriter.newLine();
            bufferedWriter.write(String.valueOf(this.cpuMaxFreq));
            bufferedWriter.newLine();
            bufferedWriter.write(String.valueOf(this.gpuMaxFreq));
            bufferedWriter.newLine();
            bufferedWriter.write(String.valueOf(this.cpuMinFreq));
            bufferedWriter.newLine();
            StringBuilder sb = new StringBuilder(50);
            if (this.cpuFreqArray != null && this.cpuFreqArray.length > 0) {
                for (int i = 0; i < this.cpuFreqArray.length; i++) {
                    sb.append(this.cpuFreqArray[i]);
                    if (i < this.cpuFreqArray.length - 1) {
                        sb.append(',');
                    }
                }
            }
            bufferedWriter.write(sb.toString());
            bufferedWriter.flush();
            d.closeQuietly(bufferedWriter);
        } catch (Exception e2) {
            e = e2;
            bufferedWriter2 = bufferedWriter;
            e.printStackTrace();
            this.mIsGpuFileExist = false;
            d.closeQuietly(bufferedWriter2);
        } catch (Throwable th2) {
            th = th2;
            bufferedWriter2 = bufferedWriter;
            d.closeQuietly(bufferedWriter2);
            throw th;
        }
    }

    private String getSystemPropertyFromShell(String str) throws Throwable {
        String strTrim;
        BufferedReader bufferedReader;
        Throwable th;
        strTrim = "";
        if (str != null && !str.trim().equals("")) {
            try {
                Process processStart = new ProcessBuilder("/system/bin/getprop", str).start();
                try {
                    bufferedReader = new BufferedReader(new InputStreamReader(processStart.getInputStream()));
                    try {
                        String line = bufferedReader.readLine();
                        strTrim = line != null ? line.trim() : "";
                        processStart.destroy();
                        d.closeQuietly(bufferedReader);
                    } catch (Throwable th2) {
                        th = th2;
                        processStart.destroy();
                        d.closeQuietly(bufferedReader);
                        throw th;
                    }
                } catch (Throwable th3) {
                    bufferedReader = null;
                    th = th3;
                }
            } catch (IOException unused) {
                Log.e(TAG, "Couldn't find the property value for '" + str + "'");
            }
        }
        return strTrim;
    }

    class TeleGLSurfaceView extends GLSurfaceView {
        TeleRenderer mRenderer;

        public TeleGLSurfaceView(Context context) {
            super(context);
            setEGLConfigChooser(8, 8, 8, 8, 0, 0);
            TeleRenderer teleRenderer = DeviceInfoManager.this.new TeleRenderer();
            this.mRenderer = teleRenderer;
            setRenderer(teleRenderer);
        }
    }

    class TeleRenderer implements GLSurfaceView.Renderer {
        @Override // android.opengl.GLSurfaceView.Renderer
        public void onDrawFrame(GL10 gl10) {
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public void onSurfaceChanged(GL10 gl10, int i, int i2) {
        }

        TeleRenderer() {
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public void onSurfaceCreated(GL10 gl10, EGLConfig eGLConfig) {
            try {
                DeviceInfoManager.this.destroy();
                DeviceInfoManager.this.saveCpuAndGpuInfo();
            } catch (Throwable unused) {
            }
        }
    }
}
