package com.taobao.tao.log.task;

import android.content.Context;
import android.os.Build;
import android.util.Log;
import anet.channel.strategy.dispatch.DispatchConstants;
import com.heytap.mcssdk.constant.a;
import com.taobao.android.tlog.protocol.OpCode;
import com.taobao.android.tlog.protocol.model.RequestResult;
import com.taobao.android.tlog.protocol.model.reply.base.UploadTokenInfo;
import com.taobao.android.tlog.protocol.model.request.StartupRequest;
import com.taobao.tao.log.TLogConstant;
import com.taobao.tao.log.TLogInitializer;
import com.taobao.tao.log.message.SendMessage;
import com.taobao.tao.log.monitor.TLogStage;
import com.taobao.tao.log.upload.UploaderInfo;
import com.xiaomi.mipush.sdk.Constants;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.util.Enumeration;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes2.dex */
public class StartUpRequestTask {
    private static String TAG = "TLOG.StartUpRequestTask";
    private static String dirName = "logStartUp";
    private static String fileName = "adapter.config";
    private static Integer min = 0;
    private static Integer max = 10000;
    private static Long lastWriteTimestamp = null;
    private static Long lastReadTimestamp = null;
    private static String readContentCache = null;
    private static Long internal = Long.valueOf(a.d);
    private static Long oneDay = 86400000L;
    private static OutputStream mOutputStream = null;
    private static Integer localSampling = 10000;

    public static void execute() {
        try {
            final Long lValueOf = Long.valueOf(System.currentTimeMillis());
            if (!isSendStartUp(TLogInitializer.getInstance().getContext(), TLogInitializer.getInstance().getAppVersion()).booleanValue()) {
                TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_PULL, TAG, "启动事件：不发送启动事件");
            } else {
                new Timer().schedule(new TimerTask() { // from class: com.taobao.tao.log.task.StartUpRequestTask.1
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_PULL, StartUpRequestTask.TAG, "启动事件：发送启动事件");
                        UploaderInfo uploadInfo = TLogInitializer.getInstance().getLogUploader().getUploadInfo();
                        StartupRequest startupRequest = new StartupRequest();
                        startupRequest.user = TLogInitializer.getInstance().getUserNick();
                        startupRequest.appVersion = TLogInitializer.getInstance().getAppVersion();
                        startupRequest.appKey = TLogInitializer.getInstance().getAppkey();
                        startupRequest.appId = TLogInitializer.getInstance().getAppId();
                        startupRequest.utdid = TLogInitializer.getUTDID();
                        startupRequest.opCode = OpCode.STARTUP;
                        UploadTokenInfo uploadTokenInfo = new UploadTokenInfo();
                        startupRequest.tokenType = uploadInfo.type;
                        if (uploadInfo.type.equals("oss") || uploadInfo.type.equals(TLogConstant.TOKEN_TYPE_ARUP) || uploadInfo.type.equals(TLogConstant.TOKEN_TYPE_CEPH)) {
                            uploadTokenInfo.put(TLogConstant.TOKEN_OSS_BUCKET_NAME_KEY, TLogInitializer.getInstance().ossBucketName);
                        }
                        startupRequest.tokenInfo = uploadTokenInfo;
                        startupRequest.osPlatform = DispatchConstants.ANDROID;
                        startupRequest.osVersion = Build.VERSION.RELEASE;
                        startupRequest.brand = Build.BRAND;
                        startupRequest.deviceModel = Build.MODEL;
                        startupRequest.ip = StartUpRequestTask.getLocalIpAddress();
                        startupRequest.clientTime = lValueOf;
                        try {
                            RequestResult requestResultBuild = startupRequest.build();
                            if (requestResultBuild != null) {
                                SendMessage.send(TLogInitializer.getInstance().getContext(), requestResultBuild, true);
                            }
                        } catch (Exception e) {
                            Log.e(StartUpRequestTask.TAG, "start up request build error", e);
                            TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_HANDLE, StartUpRequestTask.TAG, e);
                        }
                    }
                }, a.r);
            }
        } catch (Exception e) {
            Log.e(TAG, "send startUpRequest error", e);
            TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_HANDLE, TAG, e);
        }
    }

    public static void updateSample(Integer num) {
        if (num == null) {
            return;
        }
        localSampling = num;
        TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_PULL, TAG, "启动事件：收到服务端采样配置,更新采样：" + num);
        updateConfig(TLogInitializer.getInstance().getAppVersion(), TLogInitializer.getInstance().getContext(), serverConfig(num));
    }

    private static Boolean isSendStartUp(Context context, String str) throws Throwable {
        String localConfig = getLocalConfig(context);
        if (localConfig == null) {
            TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_PULL, TAG, "启动事件：文件内容不存在，执行随机采样");
            return updateConfig(str, context, defaultConfig());
        }
        TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_PULL, TAG, "启动事件：采样内容存在：" + localConfig);
        String[] strArrSplit = localConfig.split("\\^");
        if (strArrSplit.length <= 1) {
            return false;
        }
        String str2 = strArrSplit[0];
        try {
            Boolean boolValueOf = Boolean.valueOf(strArrSplit[1]);
            if (str2.equals(str)) {
                return boolValueOf;
            }
            TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_PULL, TAG, "启动事件：版本号变更了，更新采样：" + localConfig);
            return updateConfig(str, context, defaultConfig());
        } catch (Exception unused) {
            return false;
        }
    }

    private static synchronized Boolean updateConfig(String str, Context context, Boolean bool) {
        writeToLocalConfig(context, str + "^" + bool);
        return bool;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String getLocalIpAddress() {
        try {
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            while (networkInterfaces.hasMoreElements()) {
                Enumeration<InetAddress> inetAddresses = networkInterfaces.nextElement().getInetAddresses();
                while (inetAddresses.hasMoreElements()) {
                    InetAddress inetAddressNextElement = inetAddresses.nextElement();
                    if (!inetAddressNextElement.isLoopbackAddress()) {
                        return inetAddressNextElement.getHostAddress().toString();
                    }
                }
            }
            return Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        } catch (SocketException e) {
            Log.e(TAG, "WifiPreference IpAddress", e);
            return Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        }
    }

    private static Boolean serverConfig(Integer num) {
        Integer random = getRandom();
        if (num != null) {
            if (num.equals(0)) {
                return false;
            }
            if (random.intValue() > 0 && random.intValue() <= num.intValue()) {
                return true;
            }
            return false;
        }
        return defaultConfig();
    }

    private static Boolean defaultConfig() {
        int iIntValue = getRandom().intValue();
        if (iIntValue > 0 && iIntValue <= localSampling.intValue()) {
            return true;
        }
        return false;
    }

    private static Integer getRandom() {
        return Integer.valueOf((new Random().nextInt(max.intValue()) % ((max.intValue() - min.intValue()) + 1)) + min.intValue());
    }

    private static String getStorePath(Context context) {
        String str = context.getDir("tombstone", 0).getAbsolutePath() + File.separator + dirName;
        File file = new File(str);
        if (!file.exists()) {
            file.mkdir();
        }
        return str;
    }

    private static void writeToLocalConfig(Context context, String str) {
        String str2 = getStorePath(context) + File.separator + fileName;
        if (lastWriteTimestamp == null) {
            write(str2, str);
            lastWriteTimestamp = Long.valueOf(System.currentTimeMillis());
        } else if (System.currentTimeMillis() - lastWriteTimestamp.longValue() > internal.longValue()) {
            write(str2, str);
            lastWriteTimestamp = Long.valueOf(System.currentTimeMillis());
        }
    }

    private static String getLocalConfig(Context context) throws Throwable {
        if (lastReadTimestamp != null && System.currentTimeMillis() - lastReadTimestamp.longValue() < internal.longValue()) {
            return readContentCache;
        }
        String str = read(getStorePath(context) + File.separator + fileName);
        if (str == null || str.length() <= 0) {
            return null;
        }
        lastReadTimestamp = Long.valueOf(System.currentTimeMillis());
        readContentCache = str;
        return str;
    }

    private static void write(String str, String str2) {
        OutputStream outputStream;
        if (mOutputStream == null) {
            try {
                mOutputStream = new FileOutputStream(str);
            } catch (FileNotFoundException e) {
                e.printStackTrace();
            }
        }
        try {
            try {
                mOutputStream.write(str2.getBytes("UTF-8"));
                mOutputStream.flush();
                outputStream = mOutputStream;
                if (outputStream == null) {
                    return;
                }
            } catch (Exception e2) {
                e2.printStackTrace();
                outputStream = mOutputStream;
                if (outputStream == null) {
                    return;
                }
            }
            try {
                outputStream.close();
            } catch (Exception unused) {
            }
        } catch (Throwable th) {
            OutputStream outputStream2 = mOutputStream;
            if (outputStream2 != null) {
                try {
                    outputStream2.close();
                } catch (Exception unused2) {
                }
            }
            throw th;
        }
    }

    /* JADX WARN: Not initialized variable reg: 2, insn: 0x0045: MOVE (r1 I:??[OBJECT, ARRAY]) = (r2 I:??[OBJECT, ARRAY]), block:B:23:0x0045 */
    private static String read(String str) throws Throwable {
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2;
        File file = new File(str);
        BufferedReader bufferedReader3 = null;
        try {
            if (!file.exists()) {
                return null;
            }
            try {
                StringBuilder sb = new StringBuilder();
                bufferedReader2 = new BufferedReader(new InputStreamReader(new FileInputStream(file), "utf-8"));
                while (true) {
                    try {
                        String line = bufferedReader2.readLine();
                        if (line == null) {
                            break;
                        }
                        sb.append(line);
                    } catch (Exception e) {
                        e = e;
                        e.printStackTrace();
                        if (bufferedReader2 != null) {
                            try {
                                bufferedReader2.close();
                            } catch (Exception unused) {
                            }
                        }
                        return null;
                    }
                }
                String string = sb.toString();
                try {
                    bufferedReader2.close();
                } catch (Exception unused2) {
                }
                return string;
            } catch (Exception e2) {
                e = e2;
                bufferedReader2 = null;
            } catch (Throwable th) {
                th = th;
                if (bufferedReader3 != null) {
                    try {
                        bufferedReader3.close();
                    } catch (Exception unused3) {
                    }
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            bufferedReader3 = bufferedReader;
        }
    }
}
