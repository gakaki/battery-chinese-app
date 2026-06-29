package com.getui.gtc.a.a;

import android.os.Process;
import android.text.TextUtils;
import android.util.Base64;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.util.Md5Utils;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.PublicKey;
import java.security.SecureRandom;
import java.security.spec.X509EncodedKeySpec;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Runnable {
    public f a;
    private HttpURLConnection b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f469c = false;
    private SecretKeySpec d;

    public b(f fVar) {
        this.a = fVar;
        byte[] bArr = new byte[16];
        new SecureRandom().nextBytes(bArr);
        this.d = new SecretKeySpec(bArr, "AES/CFB/NoPadding");
    }

    private void a() {
        HttpURLConnection httpURLConnection = this.b;
        if (httpURLConnection != null) {
            try {
                httpURLConnection.disconnect();
                this.b = null;
            } catch (Throwable th) {
                com.getui.gtc.i.c.a.c(th);
            }
        }
    }

    private byte[] a(HttpURLConnection httpURLConnection, byte[] bArr) {
        try {
            if (!this.a.d) {
                return this.a.g ? p.b(c.a(bArr)) : bArr;
            }
            String headerField = httpURLConnection.getHeaderField("GT_ERR");
            if (headerField != null && WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(headerField)) {
                String headerField2 = httpURLConnection.getHeaderField("GT_T");
                if (headerField2 == null) {
                    throw new SecurityException("sdk config response error, GT_T header not found");
                }
                byte[] bytes = headerField2.getBytes();
                MessageDigest messageDigest = MessageDigest.getInstance(Md5Utils.ALGORITHM);
                messageDigest.update(bytes);
                IvParameterSpec ivParameterSpec = new IvParameterSpec(messageDigest.digest());
                String headerField3 = httpURLConnection.getHeaderField("GT_C_S");
                if (headerField3 == null) {
                    throw new SecurityException("sdk config response error, GT_C_S header not found");
                }
                byte[] bArrDecode = Base64.decode(headerField3, 2);
                Cipher cipher = Cipher.getInstance("AES/CFB/NoPadding");
                cipher.init(2, this.d, ivParameterSpec);
                byte[] bArrDoFinal = cipher.doFinal(bArr);
                byte[] bArr2 = new byte[bArrDoFinal.length + bytes.length];
                System.arraycopy(bytes, 0, bArr2, 0, bytes.length);
                System.arraycopy(bArrDoFinal, 0, bArr2, bytes.length, bArrDoFinal.length);
                MessageDigest messageDigest2 = MessageDigest.getInstance("SHA1");
                messageDigest2.update(bArr2);
                if (Arrays.equals(messageDigest2.digest(), bArrDecode)) {
                    return bArrDoFinal;
                }
                throw new SecurityException("sdk config response error, response body sign check failed");
            }
            if (headerField != null) {
                throw new SecurityException("sdk config response error, error code is ".concat(String.valueOf(headerField)));
            }
            throw new SecurityException("sdk config response error, GT_ERR header not found");
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
            return null;
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(10:16|114|17|(11:19|(1:21)|22|132|23|24|123|25|(5:26|(1:28)(1:143)|127|90|91)|29|(8:31|130|32|(2:140|37)|115|41|45|46))(3:51|(1:53)|54)|125|55|(2:136|60)|(2:65|127)|90|91) */
    /* JADX WARN: Code restructure failed: missing block: B:57:0x0130, code lost:
    
        r2 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:58:0x0131, code lost:
    
        com.getui.gtc.i.c.a.c(r2);
     */
    /* JADX WARN: Removed duplicated region for block: B:110:0x015d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:119:0x0167 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:73:0x0151 A[Catch: all -> 0x017d, TryCatch #14 {all -> 0x017d, blocks: (B:71:0x014d, B:73:0x0151, B:74:0x0154), top: B:138:0x014d }] */
    /* JADX WARN: Removed duplicated region for block: B:86:0x0171 A[Catch: all -> 0x0175, TRY_ENTER, TRY_LEAVE, TryCatch #9 {all -> 0x0175, blocks: (B:65:0x0140, B:86:0x0171), top: B:128:0x0001 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private byte[] a(java.util.Map<java.lang.String, java.util.List<java.lang.String>> r9) {
        /*
            Method dump skipped, instruction units count: 416
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.a.a.b.a(java.util.Map):byte[]");
    }

    private byte[] a(byte[] bArr) {
        try {
            byte[] bArrA = g.a(bArr);
            byte[] bArr2 = new byte[0];
            if (bArrA == null) {
                bArrA = bArr2;
            }
            String strValueOf = String.valueOf(System.currentTimeMillis());
            byte[] bArr3 = new byte[16];
            new SecureRandom().nextBytes(bArr3);
            PublicKey publicKeyGeneratePublic = KeyFactory.getInstance(com.alipay.sdk.m.p.d.a).generatePublic(new X509EncodedKeySpec(Base64.decode("MHwwDQYJKoZIhvcNAQEBBQADawAwaAJhAJp1rROuvBF7sBSnvLaesj2iFhMcY8aXyLvpnNLKs2wjL3JmEnyr++SlVa35liUlzi83tnAFkn3A9GB7pHBNzawyUkBh8WUhq5bnFIkk2RaDa6+5MpG84DEv52p7RR+aWwIDAQAB", 0)));
            Cipher cipher = Cipher.getInstance("RSA/NONE/OAEPWithSHA1AndMGF1Padding");
            cipher.init(1, publicKeyGeneratePublic);
            byte[] bArrDoFinal = cipher.doFinal(this.d.getEncoded());
            byte[] bArr4 = new byte[bArrDoFinal.length + 16];
            System.arraycopy(bArr3, 0, bArr4, 0, 16);
            System.arraycopy(bArrDoFinal, 0, bArr4, 16, bArrDoFinal.length);
            String strEncodeToString = Base64.encodeToString(bArr4, 2);
            byte[] bytes = strValueOf.getBytes();
            byte[] bArr5 = new byte[bytes.length + bArrA.length];
            System.arraycopy(bytes, 0, bArr5, 0, bytes.length);
            System.arraycopy(bArrA, 0, bArr5, bytes.length, bArrA.length);
            MessageDigest messageDigest = MessageDigest.getInstance("SHA1");
            messageDigest.update(bArr5);
            String strEncodeToString2 = Base64.encodeToString(messageDigest.digest(), 2);
            MessageDigest messageDigest2 = MessageDigest.getInstance(Md5Utils.ALGORITHM);
            messageDigest2.update(strEncodeToString2.getBytes());
            IvParameterSpec ivParameterSpec = new IvParameterSpec(messageDigest2.digest());
            Cipher cipher2 = Cipher.getInstance("AES/CFB/NoPadding");
            cipher2.init(1, this.d, ivParameterSpec);
            byte[] bArrDoFinal2 = cipher2.doFinal(bArrA);
            this.b.addRequestProperty("GT_T", strValueOf);
            this.b.addRequestProperty("GT_C_T", "1");
            this.b.addRequestProperty("GT_C_K", "69d747c4b9f641baf4004be4297e9f3b");
            this.b.addRequestProperty("GT_C_V", strEncodeToString);
            this.b.addRequestProperty("GT_C_S", strEncodeToString2);
            return bArrDoFinal2;
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
            return null;
        }
    }

    private byte[] b(Map<String, List<String>> map) {
        InputStream inputStream;
        ByteArrayOutputStream byteArrayOutputStream;
        HttpURLConnection httpURLConnection;
        try {
            URL url = new URL(this.a.a);
            this.b = (HttpURLConnection) (this.a.f471c == null ? url.openConnection() : this.a.f471c.openConnection(url));
            this.b.setConnectTimeout(this.a.h);
            this.b.setReadTimeout(this.a.i);
            this.b.setDoInput(this.a.k);
            this.b.setRequestMethod("GET");
            this.b.setUseCaches(this.a.l);
            this.b.setInstanceFollowRedirects(this.a.m);
            for (String str : this.a.n.keySet()) {
                this.b.setRequestProperty(str, this.a.n.get(str));
            }
            if (this.a.d && (httpURLConnection = this.b) != null) {
                try {
                    httpURLConnection.addRequestProperty("GT_C_T", "1");
                    httpURLConnection.addRequestProperty("GT_C_K", "69d747c4b9f641baf4004be4297e9f3b");
                    byte[] bArr = new byte[16];
                    new SecureRandom().nextBytes(bArr);
                    PublicKey publicKeyGeneratePublic = KeyFactory.getInstance(com.alipay.sdk.m.p.d.a).generatePublic(new X509EncodedKeySpec(Base64.decode("MHwwDQYJKoZIhvcNAQEBBQADawAwaAJhAJp1rROuvBF7sBSnvLaesj2iFhMcY8aXyLvpnNLKs2wjL3JmEnyr++SlVa35liUlzi83tnAFkn3A9GB7pHBNzawyUkBh8WUhq5bnFIkk2RaDa6+5MpG84DEv52p7RR+aWwIDAQAB", 0)));
                    Cipher cipher = Cipher.getInstance("RSA/NONE/OAEPWithSHA1AndMGF1Padding");
                    cipher.init(1, publicKeyGeneratePublic);
                    byte[] bArrDoFinal = cipher.doFinal(this.d.getEncoded());
                    byte[] bArr2 = new byte[bArrDoFinal.length + 16];
                    System.arraycopy(bArr, 0, bArr2, 0, 16);
                    System.arraycopy(bArrDoFinal, 0, bArr2, 16, bArrDoFinal.length);
                    httpURLConnection.addRequestProperty("GT_C_V", Base64.encodeToString(bArr2, 2));
                    String strValueOf = String.valueOf(System.currentTimeMillis());
                    httpURLConnection.addRequestProperty("GT_T", strValueOf);
                    byte[] bytes = strValueOf.getBytes();
                    byte[] bArr3 = new byte[bytes.length];
                    System.arraycopy(bytes, 0, bArr3, 0, bytes.length);
                    System.arraycopy(new byte[0], 0, bArr3, bytes.length, 0);
                    MessageDigest messageDigest = MessageDigest.getInstance("SHA1");
                    messageDigest.update(bArr3);
                    httpURLConnection.addRequestProperty("GT_C_S", Base64.encodeToString(messageDigest.digest(), 2));
                } catch (Throwable th) {
                    com.getui.gtc.i.c.a.c(th);
                }
            }
            inputStream = this.b.getInputStream();
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    if (this.b.getResponseCode() == 200) {
                        if (this.b.getHeaderFields() != null) {
                            map.putAll(this.b.getHeaderFields());
                        }
                        byte[] bArr4 = new byte[1024];
                        while (true) {
                            int i = inputStream.read(bArr4);
                            if (i == -1) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr4, 0, i);
                        }
                        if (byteArrayOutputStream.toByteArray() != null) {
                            byte[] bArrA = a(this.b, byteArrayOutputStream.toByteArray());
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (Throwable th2) {
                                    com.getui.gtc.i.c.a.c(th2);
                                }
                            }
                            try {
                                byteArrayOutputStream.close();
                            } catch (Throwable th3) {
                                com.getui.gtc.i.c.a.c(th3);
                            }
                            a();
                            return bArrA;
                        }
                    } else {
                        f fVar = this.a;
                        if (fVar != null) {
                            fVar.a(this.b.getResponseCode());
                        }
                    }
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th4) {
                            com.getui.gtc.i.c.a.c(th4);
                        }
                    }
                } catch (Throwable th5) {
                    th = th5;
                    try {
                        f fVar2 = this.a;
                        if (fVar2 != null) {
                            fVar2.a();
                        }
                        com.getui.gtc.i.c.a.c(th);
                        return null;
                    } finally {
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (Throwable th6) {
                                com.getui.gtc.i.c.a.c(th6);
                            }
                        }
                        if (byteArrayOutputStream != null) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (Throwable th7) {
                                com.getui.gtc.i.c.a.c(th7);
                            }
                        }
                        a();
                    }
                }
            } catch (Throwable th8) {
                th = th8;
                byteArrayOutputStream = null;
            }
        } catch (Throwable th9) {
            th = th9;
            inputStream = null;
            byteArrayOutputStream = null;
        }
        return null;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            Process.setThreadPriority(10);
            if (this.f469c) {
                return;
            }
            this.f469c = false;
            f fVar = this.a;
            if (fVar != null && !TextUtils.isEmpty(fVar.a)) {
                HashMap map = new HashMap();
                byte[] bArrB = this.a.b == null ? b(map) : a(map);
                if (bArrB != null) {
                    this.a.a(map, bArrB);
                }
            }
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
        }
    }
}
