package com.getui.gtc.base.log.b;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import com.alipay.sdk.m.p.d;
import com.getui.gtc.base.crypt.CryptTools;
import com.getui.gtc.base.log.ILogDestination;
import com.getui.gtc.base.util.CommonUtil;
import com.taobao.weex.el.parse.Operators;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.channels.FileLock;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import javax.crypto.SecretKey;
import javax.crypto.spec.IvParameterSpec;

/* JADX INFO: loaded from: classes.dex */
public class a implements ILogDestination {
    private static final Map<File, HandlerC0060a> a = new ConcurrentHashMap();
    private final Context b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private File f486c;

    /* JADX INFO: renamed from: com.getui.gtc.base.log.b.a$a, reason: collision with other inner class name */
    static class HandlerC0060a extends Handler {
        final SecretKey a;
        final IvParameterSpec b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final File f487c;

        HandlerC0060a(Looper looper, File file, SecretKey secretKey, IvParameterSpec ivParameterSpec) {
            super(looper);
            this.f487c = file;
            this.a = secretKey;
            this.b = ivParameterSpec;
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            RandomAccessFile randomAccessFile;
            FileLock fileLockLock;
            FileLock fileLockLock2;
            RandomAccessFile randomAccessFile2;
            int i = message.what;
            DataOutputStream dataOutputStream = null;
            if (i == 1) {
                File file = this.f487c;
                try {
                    randomAccessFile = new RandomAccessFile(file, "rw");
                    try {
                        fileLockLock = randomAccessFile.getChannel().lock();
                        if (fileLockLock != null) {
                            try {
                                if (fileLockLock.isValid()) {
                                    DataOutputStream dataOutputStream2 = new DataOutputStream(new FileOutputStream(file, true));
                                    try {
                                        byte[] bArrEncrypt = CryptTools.encrypt("RSA/ECB/OAEPWithSHA1AndMGF1Padding", CryptTools.parsePublicKey(d.a, "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCzbMQ22qV6umuPXYWXEOGdlpJR\nBWMP68/ArS7XG8+7GmRbWMW1HOMLOOdwuIfPFp9QiwOshG0mYXlm1ecQ/fCXhRMW\nfh+OMCoBdl7vnCpoDYPmjYQBkm9fRW6oej33UhZtlnTZjECAsyC2Eybha7jg3Lft\ngYVnwaPShTmv5+Z9SQIDAQAB"), this.a.getEncoded());
                                        int length = bArrEncrypt.length;
                                        dataOutputStream2.write(0);
                                        dataOutputStream2.write(this.b.getIV());
                                        dataOutputStream2.writeInt(length);
                                        dataOutputStream2.write(bArrEncrypt);
                                        dataOutputStream = dataOutputStream2;
                                    } catch (Throwable th) {
                                        th = th;
                                        dataOutputStream = dataOutputStream2;
                                        try {
                                            System.out.println("gtc-base fileLog writeKeyBlock failed: " + th.getMessage());
                                            th.printStackTrace();
                                            if (dataOutputStream != null) {
                                                try {
                                                    dataOutputStream.flush();
                                                    dataOutputStream.close();
                                                } catch (IOException unused) {
                                                }
                                            }
                                            if (fileLockLock2 != null && fileLockLock2.isValid()) {
                                                try {
                                                    fileLockLock2.release();
                                                } catch (IOException unused2) {
                                                }
                                            }
                                            if (randomAccessFile2 != null) {
                                                try {
                                                    randomAccessFile2.close();
                                                    return;
                                                } catch (IOException unused3) {
                                                    return;
                                                }
                                            }
                                            return;
                                        } finally {
                                        }
                                    }
                                }
                            } catch (Throwable th2) {
                                th = th2;
                            }
                        }
                        if (dataOutputStream != null) {
                            try {
                                dataOutputStream.flush();
                                dataOutputStream.close();
                            } catch (IOException unused4) {
                            }
                        }
                        if (fileLockLock != null && fileLockLock.isValid()) {
                            try {
                                fileLockLock.release();
                            } catch (IOException unused5) {
                            }
                        }
                        try {
                            randomAccessFile.close();
                        } catch (IOException unused6) {
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        fileLockLock = null;
                    }
                } catch (Throwable th4) {
                    th = th4;
                    randomAccessFile = null;
                    fileLockLock = null;
                }
            } else {
                if (i != 2) {
                    return;
                }
                String str = (String) message.obj;
                File file2 = this.f487c;
                try {
                    randomAccessFile2 = new RandomAccessFile(file2, "rw");
                    try {
                        fileLockLock2 = randomAccessFile2.getChannel().lock();
                        if (fileLockLock2 != null) {
                            try {
                                if (fileLockLock2.isValid()) {
                                    DataOutputStream dataOutputStream3 = new DataOutputStream(new FileOutputStream(file2, true));
                                    try {
                                        byte[] bArrDigest = CryptTools.digest("SHA1", this.a.getEncoded());
                                        byte[] bArrEncrypt2 = CryptTools.encrypt("AES/CBC/PKCS5Padding", this.a, this.b, str.getBytes());
                                        int length2 = bArrEncrypt2.length;
                                        dataOutputStream3.write(112);
                                        dataOutputStream3.write(bArrDigest);
                                        dataOutputStream3.writeInt(length2);
                                        dataOutputStream3.write(bArrEncrypt2);
                                        dataOutputStream = dataOutputStream3;
                                    } catch (Throwable th5) {
                                        th = th5;
                                        dataOutputStream = dataOutputStream3;
                                        try {
                                            System.out.println("gtc-base fileLog writeMessageBlock failed: ".concat(String.valueOf(str)));
                                            th.printStackTrace();
                                            if (dataOutputStream != null) {
                                                try {
                                                    dataOutputStream.flush();
                                                    dataOutputStream.close();
                                                } catch (IOException unused7) {
                                                }
                                            }
                                            if (fileLockLock2 != null && fileLockLock2.isValid()) {
                                                try {
                                                    fileLockLock2.release();
                                                } catch (IOException unused8) {
                                                }
                                            }
                                            if (randomAccessFile2 != null) {
                                                try {
                                                    randomAccessFile2.close();
                                                    return;
                                                } catch (IOException unused9) {
                                                    return;
                                                }
                                            }
                                            return;
                                        } finally {
                                        }
                                    }
                                }
                            } catch (Throwable th6) {
                                th = th6;
                            }
                        }
                        if (dataOutputStream != null) {
                            try {
                                dataOutputStream.flush();
                                dataOutputStream.close();
                            } catch (IOException unused10) {
                            }
                        }
                        if (fileLockLock2 != null && fileLockLock2.isValid()) {
                            try {
                                fileLockLock2.release();
                            } catch (IOException unused11) {
                            }
                        }
                        try {
                            randomAccessFile2.close();
                        } catch (IOException unused12) {
                        }
                    } catch (Throwable th7) {
                        th = th7;
                        fileLockLock2 = null;
                    }
                } catch (Throwable th8) {
                    th = th8;
                    fileLockLock2 = null;
                    randomAccessFile2 = null;
                }
            }
        }
    }

    public a(Context context) {
        this.b = context;
        a(null);
    }

    public final void a(String str) {
        StringBuilder sb = new StringBuilder();
        sb.append(this.b.getPackageName());
        String str2 = Operators.SUB;
        if (str != null) {
            str2 = Operators.SUB + str + Operators.SUB;
        }
        sb.append(str2);
        sb.append(new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault()).format(new Date()));
        sb.append(".log");
        this.f486c = new File(CommonUtil.getExternalFilesDir(this.b), sb.toString());
    }

    @Override // com.getui.gtc.base.log.ILogDestination
    public void log(int i, String str, String str2) {
        HandlerC0060a handlerC0060a = a.get(this.f486c);
        if (!this.f486c.exists()) {
            try {
                this.f486c.getParentFile().mkdirs();
                this.f486c.createNewFile();
            } catch (Throwable unused) {
            }
            if (handlerC0060a != null) {
                handlerC0060a.obtainMessage(1).sendToTarget();
            }
        }
        if (handlerC0060a == null) {
            synchronized (a.class) {
                Map<File, HandlerC0060a> map = a;
                HandlerC0060a handlerC0060a2 = map.get(this.f486c);
                if (handlerC0060a2 == null) {
                    try {
                        SecretKey secretKeyGenerateKey = CryptTools.generateKey("AES", 128);
                        HandlerThread handlerThread = new HandlerThread("File-Log-Thread");
                        handlerThread.start();
                        byte[] bArrGenerateSeed = new SecureRandom().generateSeed(16);
                        File file = this.f486c;
                        HandlerC0060a handlerC0060a3 = new HandlerC0060a(handlerThread.getLooper(), this.f486c, secretKeyGenerateKey, new IvParameterSpec(bArrGenerateSeed));
                        map.put(file, handlerC0060a3);
                        handlerC0060a = handlerC0060a3;
                    } catch (NoSuchAlgorithmException e) {
                        e.printStackTrace();
                        return;
                    }
                } else {
                    handlerC0060a = handlerC0060a2;
                }
            }
            handlerC0060a.obtainMessage(1).sendToTarget();
        }
        handlerC0060a.obtainMessage(2, str2).sendToTarget();
    }
}
