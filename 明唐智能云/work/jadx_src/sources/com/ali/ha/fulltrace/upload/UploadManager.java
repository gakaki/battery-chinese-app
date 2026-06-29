package com.ali.ha.fulltrace.upload;

import android.app.Application;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.text.TextUtils;
import android.util.Base64;
import com.ali.ha.fulltrace.FTHeader;
import com.ali.ha.fulltrace.FileUtils;
import com.ali.ha.fulltrace.FulltraceGlobal;
import com.ali.ha.fulltrace.SendManager;
import com.ali.ha.fulltrace.dump.DumpManager;
import com.ali.ha.fulltrace.logger.Logger;
import com.heytap.mcssdk.constant.a;
import com.mtxny.ibms.constant.URLConstant;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileFilter;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.zip.GZIPOutputStream;

/* JADX INFO: loaded from: classes.dex */
public class UploadManager {
    public static final String HOTDATA = "hotdata";
    private static final long ONE_DAY = 86400000;
    private static final String TAG = "UploadManager";
    private static final String TRACE_END = ".trace";
    private long BG_TO_FG_CHECK_DELAY;
    private int BOOT_DELAY_CHECK;
    private long FG_TO_BG_CHECK_DELAY;
    private long MAX_CACHE_DAY;
    private long MAX_CACHE_SIZE;
    private long MAX_CHECK_INTERVAL;
    private long MAX_LOAD_FILE_SIZE;
    private long MAX_MOBILE_TRAFFIC;
    private long currentSize;
    private volatile boolean isFinished;
    private volatile boolean isForeground;
    private volatile boolean isUploading;
    private Application mApplication;
    private SharedPreferences sharedPreferences;

    public static class SP {
        public static final String KEY_DATE = "date";
        public static final String KEY_SIZE = "size";
        public static final String SP_NAME = "com.ali.fulltrace";
    }

    private UploadManager() {
        this.currentSize = 0L;
        this.isForeground = true;
        this.isFinished = false;
        this.isUploading = false;
        this.BOOT_DELAY_CHECK = 20000;
        this.MAX_MOBILE_TRAFFIC = 1048576L;
        this.MAX_CACHE_DAY = 604800000L;
        this.MAX_CHECK_INTERVAL = 300000L;
        this.BG_TO_FG_CHECK_DELAY = a.q;
        this.FG_TO_BG_CHECK_DELAY = 3000L;
        this.MAX_LOAD_FILE_SIZE = 256000L;
        this.MAX_CACHE_SIZE = 52428800L;
    }

    public static final UploadManager getInstance() {
        return SingleInstanceHolder.sInstance;
    }

    private static final class SingleInstanceHolder {
        private static final UploadManager sInstance = new UploadManager();

        private SingleInstanceHolder() {
        }
    }

    public void init(Application application) {
        this.mApplication = application;
        loadDefaultData();
        FulltraceGlobal.instance().uploadHandler().postDelayed(new Runnable() { // from class: com.ali.ha.fulltrace.upload.UploadManager.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    UploadManager.this.upload();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }, this.BOOT_DELAY_CHECK);
    }

    private void loadDefaultData() {
        SharedPreferences processSP = UploadSharedPreferences.instance().getProcessSP(this.mApplication, SP.SP_NAME);
        this.sharedPreferences = processSP;
        long j = processSP.getLong(SP.KEY_DATE, 0L);
        this.currentSize = this.sharedPreferences.getLong(SP.KEY_SIZE, 0L);
        long jCurrentTimeMillis = System.currentTimeMillis() / 86400000;
        if (jCurrentTimeMillis != j) {
            this.sharedPreferences.edit().putLong(SP.KEY_DATE, jCurrentTimeMillis).putLong(SP.KEY_SIZE, 0L).apply();
            this.currentSize = 0L;
        }
        this.BOOT_DELAY_CHECK = 30000;
        this.MAX_MOBILE_TRAFFIC = 1048576L;
        this.MAX_CACHE_DAY = 604800000L;
        this.MAX_CHECK_INTERVAL = 300000L;
        this.BG_TO_FG_CHECK_DELAY = a.q;
        this.FG_TO_BG_CHECK_DELAY = 3000L;
        this.MAX_LOAD_FILE_SIZE = 256000L;
        this.MAX_CACHE_SIZE = 52428800L;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void upload() {
        if (this.isUploading || this.isFinished) {
            return;
        }
        this.isUploading = true;
        trimAllFiles();
        List<File> uploadDir = getUploadDir();
        if (uploadDir != null && uploadDir.size() > 0) {
            clearInvalidLog(uploadDir, trimLogFile(uploadDir));
            Logger.d("start upload", new Object[0]);
            this.isFinished = uploadLogFiles(uploadDir);
            if (!this.isFinished && this.isForeground) {
                FulltraceGlobal.instance().uploadHandler().postDelayed(new Runnable() { // from class: com.ali.ha.fulltrace.upload.UploadManager.2
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            UploadManager.this.upload();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                }, this.MAX_CHECK_INTERVAL);
            }
            this.isUploading = false;
            Logger.d("finish upload", new Object[0]);
            return;
        }
        Logger.i(TAG, "upload dir is empty !");
        this.isFinished = true;
        this.isUploading = false;
    }

    private boolean uploadLogFiles(List<File> list) {
        for (File file : list) {
            if (file.isDirectory()) {
                File[] fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.ha.fulltrace.upload.UploadManager.3
                    @Override // java.io.FileFilter
                    public boolean accept(File file2) {
                        return file2.isFile() && UploadManager.this.getFileNameTime(file2, UploadManager.TRACE_END) > 0;
                    }
                });
                if (fileArrListFiles != null && fileArrListFiles.length > 0) {
                    List listAsList = Arrays.asList(fileArrListFiles);
                    if (listAsList.size() > 1) {
                        Collections.sort(listAsList, new Comparator<File>() { // from class: com.ali.ha.fulltrace.upload.UploadManager.4
                            @Override // java.util.Comparator
                            public int compare(File file2, File file3) {
                                long fileNameTime = UploadManager.this.getFileNameTime(file2, UploadManager.TRACE_END) - UploadManager.this.getFileNameTime(file3, UploadManager.TRACE_END);
                                if (fileNameTime == 0) {
                                    return 0;
                                }
                                return fileNameTime > 0 ? 1 : -1;
                            }
                        });
                    }
                    String string = Integer.toString((file.getAbsolutePath().substring(file.getAbsolutePath().lastIndexOf(URLConstant.sp) + 1) + FTHeader.utdid).hashCode());
                    int size = listAsList.size();
                    int i = 0;
                    boolean z = false;
                    while (true) {
                        if (i >= size) {
                            break;
                        }
                        File file2 = (File) listAsList.get(i);
                        StringBuilder sb = new StringBuilder();
                        sb.append(string);
                        sb.append("#");
                        i++;
                        sb.append(i);
                        sb.append("#");
                        sb.append(size);
                        boolean zUploadFile = uploadFile(file2, sb.toString());
                        Logger.i(TAG, "upload file=" + file2.getAbsolutePath() + " " + zUploadFile + " " + file2.length());
                        if (!zUploadFile) {
                            z = zUploadFile;
                            break;
                        }
                        file2.delete();
                        z = zUploadFile;
                    }
                    if (!z) {
                        return false;
                    }
                    FileUtils.deleteFile(file);
                } else {
                    Logger.i(TAG, "upload dir is empty=" + file.getAbsolutePath());
                    FileUtils.deleteFile(file);
                }
            }
        }
        return true;
    }

    private boolean uploadFile(File file, String str) {
        byte[] bArr;
        GZIPOutputStream gZIPOutputStream;
        ByteArrayOutputStream byteArrayOutputStream;
        byte[] byteArray;
        long length = 0;
        if (file.length() == 0) {
            return true;
        }
        try {
            boolean zIsMobileConnected = isMobileConnected();
            if (zIsMobileConnected) {
                length = this.currentSize + ((long) (file.length() * 0.4d));
                if (length >= this.MAX_MOBILE_TRAFFIC) {
                    Logger.w(TAG, "upload size larger than MAX_MOBILE_TRAFFIC! " + file.getAbsolutePath() + " " + file.length() + " " + length);
                    return false;
                }
            }
            byte[] fileToBytes = FileUtils.readFileToBytes(file);
            if (fileToBytes == null) {
                Logger.e(TAG, "read file failed! " + file.getAbsolutePath() + " " + file.length());
                return true;
            }
            ByteArrayOutputStream byteArrayOutputStream2 = null;
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
                    try {
                        gZIPOutputStream.write(fileToBytes);
                        gZIPOutputStream.flush();
                        gZIPOutputStream.close();
                        byteArray = byteArrayOutputStream.toByteArray();
                    } catch (Throwable unused) {
                        bArr = null;
                        byteArrayOutputStream2 = byteArrayOutputStream;
                    }
                } catch (Throwable unused2) {
                    gZIPOutputStream = null;
                    byteArrayOutputStream2 = byteArrayOutputStream;
                    bArr = null;
                }
            } catch (Throwable unused3) {
                bArr = null;
                gZIPOutputStream = null;
            }
            if (byteArray != null && byteArray.length != 0) {
                byte[] bArrEncode = Base64.encode(byteArray, 2);
                if (bArrEncode != null) {
                    try {
                    } catch (Throwable unused4) {
                        gZIPOutputStream = null;
                        byteArrayOutputStream2 = byteArrayOutputStream;
                        bArr = bArrEncode;
                        try {
                            Logger.e(TAG, "gzip and base64 error!");
                            if (byteArrayOutputStream2 != null) {
                                try {
                                    byteArrayOutputStream2.close();
                                } catch (IOException e) {
                                    Logger.e("baOS close failed", e);
                                }
                            }
                            if (gZIPOutputStream != null) {
                                try {
                                    gZIPOutputStream.close();
                                } catch (IOException e2) {
                                    Logger.e("gzipOS close failed", e2);
                                }
                            }
                            bArrEncode = bArr;
                        } finally {
                        }
                    }
                    if (bArrEncode.length != 0) {
                        try {
                            byteArrayOutputStream.close();
                        } catch (IOException e3) {
                            Logger.e("baOS close failed", e3);
                        }
                        boolean zSend = SendManager.send(str, new String(bArrEncode));
                        if (zSend && zIsMobileConnected) {
                            this.currentSize = length;
                            this.sharedPreferences.edit().putLong(SP.KEY_SIZE, this.currentSize).apply();
                        }
                        return zSend;
                    }
                }
                Logger.e(TAG, "base64 failed!");
                try {
                    byteArrayOutputStream.close();
                } catch (IOException e4) {
                    Logger.e("baOS close failed", e4);
                }
                return true;
            }
            Logger.e(TAG, "gzip failed!");
            try {
                byteArrayOutputStream.close();
            } catch (IOException e5) {
                Logger.e("baOS close failed", e5);
            }
            return true;
        } catch (OutOfMemoryError unused5) {
            file.delete();
            Logger.e(TAG, "read file oom! " + file.getAbsolutePath() + " " + file.length());
            return false;
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    private void clearInvalidLog(List<File> list, long j) {
        File[] fileArrListFiles;
        long j2 = j;
        int size = list.size();
        long length = j2 - this.MAX_CACHE_SIZE;
        long jCurrentTimeMillis = System.currentTimeMillis();
        int i = 1;
        int i2 = size - 1;
        while (i2 > -1) {
            File file = list.get(i2);
            if (file.isDirectory() && (fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.ha.fulltrace.upload.UploadManager.5
                @Override // java.io.FileFilter
                public boolean accept(File file2) {
                    return file2.getName().endsWith(UploadManager.TRACE_END);
                }
            })) != null) {
                int length2 = fileArrListFiles.length;
                int i3 = 0;
                while (i3 < length2) {
                    File file2 = fileArrListFiles[i3];
                    if (file2.isFile()) {
                        if (length > 0) {
                            Object[] objArr = new Object[i];
                            objArr[0] = "total size large than MAX_CACHE_SIZE! " + j2 + " remove=" + file2.getAbsolutePath() + "  " + file2.length() + " outSize=" + length;
                            Logger.i(TAG, objArr);
                            length -= file2.length();
                            file2.delete();
                        } else if (file2.length() >= this.MAX_LOAD_FILE_SIZE) {
                            Logger.e(TAG, "file size is to large! " + file2.getAbsolutePath() + " " + file2.length());
                            file2.delete();
                        } else {
                            long fileNameTime = getFileNameTime(file2, TRACE_END);
                            if (fileNameTime > 0 && jCurrentTimeMillis - fileNameTime > this.MAX_CACHE_DAY) {
                                Logger.i(TAG, "file date is expired! " + file2.getAbsolutePath());
                                file2.delete();
                            }
                        }
                    }
                    i3++;
                    j2 = j;
                    i = 1;
                }
            }
            i2--;
            j2 = j;
            i = 1;
        }
    }

    private long trimLogFile(List<File> list) {
        File[] fileArrListFiles;
        long length = 0;
        for (File file : list) {
            if (file.isDirectory() && (fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.ha.fulltrace.upload.UploadManager.6
                @Override // java.io.FileFilter
                public boolean accept(File file2) {
                    return file2.getName().endsWith(UploadManager.TRACE_END);
                }
            })) != null) {
                for (File file2 : fileArrListFiles) {
                    if (file2.isFile()) {
                        length += file2.length();
                    }
                }
            }
        }
        return length;
    }

    private List<File> getUploadDir() {
        File[] fileArrListFiles;
        File file = new File(DumpManager.getPathPrefix(this.mApplication));
        if (!file.exists() || (fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.ha.fulltrace.upload.UploadManager.7
            @Override // java.io.FileFilter
            public boolean accept(File file2) {
                return file2.isDirectory() && UploadManager.this.getLongValue(file2.getName()) > 0;
            }
        })) == null || fileArrListFiles.length <= 1) {
            return null;
        }
        List listAsList = Arrays.asList(fileArrListFiles);
        if (listAsList.size() > 1) {
            Collections.sort(listAsList, new Comparator<File>() { // from class: com.ali.ha.fulltrace.upload.UploadManager.8
                @Override // java.util.Comparator
                public int compare(File file2, File file3) {
                    long longValue = UploadManager.this.getLongValue(file3.getName()) - UploadManager.this.getLongValue(file2.getName());
                    if (longValue == 0) {
                        return 0;
                    }
                    return longValue > 0 ? 1 : -1;
                }
            });
        }
        ArrayList arrayList = new ArrayList(listAsList);
        arrayList.remove(0);
        return arrayList;
    }

    private void trimAllFiles() {
        File[] fileArrListFiles;
        String pathCachPrefix = DumpManager.getPathCachPrefix(this.mApplication);
        String pathPrefix = DumpManager.getPathPrefix(this.mApplication);
        File file = new File(pathCachPrefix);
        if (!file.exists() || (fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.ha.fulltrace.upload.UploadManager.9
            @Override // java.io.FileFilter
            public boolean accept(File file2) {
                return file2.isDirectory() && UploadManager.this.getLongValue(file2.getName()) > 0 && !file2.getName().equals(String.valueOf(DumpManager.session));
            }
        })) == null || fileArrListFiles.length <= 0) {
            return;
        }
        for (File file2 : fileArrListFiles) {
            String str = file2.getAbsolutePath() + File.separator + HOTDATA;
            String str2 = pathPrefix + File.separator + file2.getName();
            if (new File(str).exists()) {
                DumpManager.getInstance().trimHotdataBeforeUpload(file2.getAbsolutePath(), str2);
            }
            FileUtils.deleteFile(file2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long getFileNameTime(File file, String str) {
        String name = file.getName();
        if (TextUtils.isEmpty(str)) {
            return getLongValue(name);
        }
        int iIndexOf = name.indexOf(str);
        if (iIndexOf > 0) {
            return getLongValue(name.substring(0, iIndexOf));
        }
        return -1L;
    }

    public boolean isMobileConnected() {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.mApplication.getSystemService("connectivity")).getActiveNetworkInfo();
            if (activeNetworkInfo == null || activeNetworkInfo.getType() != 0) {
                return false;
            }
            return activeNetworkInfo.isAvailable();
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long getLongValue(String str) {
        try {
            return Long.parseLong(str);
        } catch (Throwable th) {
            th.printStackTrace();
            return -1L;
        }
    }
}
