package io.dcloud.p036e.p042f;

import android.os.Build;
import android.os.Process;
import android.util.Base64;
import android.util.Log;
import com.facebook.imagepipeline.memory.BitmapCounterConfig;
import io.dcloud.common.util.AESUtil;
import io.dcloud.common.util.ExifInterface;
import io.dcloud.common.util.StringUtil;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.security.GeneralSecurityException;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.NoSuchAlgorithmException;
import java.security.Provider;
import java.security.SecureRandom;
import java.security.SecureRandomSpi;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.Mac;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.PBEKeySpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: renamed from: io.dcloud.e.f.a */
/* JADX INFO: loaded from: classes.dex */
class C2077a {

    /* JADX INFO: renamed from: a */
    static final AtomicBoolean f5561a = new AtomicBoolean(false);

    /* JADX INFO: renamed from: io.dcloud.e.f.a$a */
    public static class a {

        /* JADX INFO: renamed from: a */
        private final byte[] f5562a;

        /* JADX INFO: renamed from: b */
        private final byte[] f5563b;

        /* JADX INFO: renamed from: c */
        private final byte[] f5564c;

        public a(byte[] bArr, byte[] bArr2, byte[] bArr3) {
            byte[] bArr4 = new byte[bArr.length];
            this.f5562a = bArr4;
            System.arraycopy(bArr, 0, bArr4, 0, bArr.length);
            byte[] bArr5 = new byte[bArr2.length];
            this.f5563b = bArr5;
            System.arraycopy(bArr2, 0, bArr5, 0, bArr2.length);
            byte[] bArr6 = new byte[bArr3.length];
            this.f5564c = bArr6;
            System.arraycopy(bArr3, 0, bArr6, 0, bArr3.length);
        }

        /* JADX INFO: renamed from: a */
        public byte[] m5830a() {
            return this.f5562a;
        }

        /* JADX INFO: renamed from: b */
        public byte[] m5831b() {
            return this.f5563b;
        }

        /* JADX INFO: renamed from: c */
        public byte[] m5832c() {
            return this.f5564c;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || a.class != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return Arrays.equals(this.f5562a, aVar.f5562a) && Arrays.equals(this.f5563b, aVar.f5563b) && Arrays.equals(this.f5564c, aVar.f5564c);
        }

        public int hashCode() {
            return ((((Arrays.hashCode(this.f5562a) + 31) * 31) + Arrays.hashCode(this.f5563b)) * 31) + Arrays.hashCode(this.f5564c);
        }

        public String toString() {
            String strEncodeToString = Base64.encodeToString(this.f5563b, 2);
            String strEncodeToString2 = Base64.encodeToString(this.f5562a, 2);
            return StringUtil.format(strEncodeToString + ":" + Base64.encodeToString(this.f5564c, 2) + ":" + strEncodeToString2, new Object[0]);
        }

        /* JADX INFO: renamed from: a */
        public static byte[] m5829a(byte[] bArr, byte[] bArr2) {
            byte[] bArr3 = new byte[bArr.length + bArr2.length];
            System.arraycopy(bArr, 0, bArr3, 0, bArr.length);
            System.arraycopy(bArr2, 0, bArr3, bArr.length, bArr2.length);
            return bArr3;
        }

        public a(String str) {
            String[] strArrSplit = str.split(":");
            if (strArrSplit.length == 3) {
                this.f5563b = Base64.decode(strArrSplit[0], 2);
                this.f5564c = Base64.decode(strArrSplit[1], 2);
                this.f5562a = Base64.decode(strArrSplit[2], 2);
                return;
            }
            throw new IllegalArgumentException("Cannot parse iv:ciphertext:mac");
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.f.a$b */
    public static final class b {

        /* JADX INFO: renamed from: a */
        private static final byte[] f5565a = m5837e();

        /* JADX INFO: renamed from: io.dcloud.e.f.a$b$b, reason: collision with other inner class name */
        /* JADX INFO: loaded from: classes2.dex */
        private static class C3469b extends Provider {
            public C3469b() {
                super("LinuxPRNG", 1.0d, "A Linux-specific random number provider that uses /dev/urandom");
                put("SecureRandom.SHA1PRNG", a.class.getName());
                put("SecureRandom.SHA1PRNG ImplementedIn", ExifInterface.TAG_SOFTWARE);
            }
        }

        private b() {
        }

        /* JADX INFO: renamed from: b */
        public static void m5834b() {
            m5835c();
            m5839g();
        }

        /* JADX INFO: renamed from: c */
        private static void m5835c() throws SecurityException {
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: d */
        public static byte[] m5836d() {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
                dataOutputStream.writeLong(System.currentTimeMillis());
                dataOutputStream.writeLong(System.nanoTime());
                dataOutputStream.writeInt(Process.myPid());
                dataOutputStream.writeInt(Process.myUid());
                dataOutputStream.write(f5565a);
                dataOutputStream.close();
                return byteArrayOutputStream.toByteArray();
            } catch (IOException e) {
                throw new SecurityException("Failed to generate seed", e);
            }
        }

        /* JADX INFO: renamed from: e */
        private static byte[] m5837e() {
            StringBuilder sb = new StringBuilder();
            String str = Build.FINGERPRINT;
            if (str != null) {
                sb.append(str);
            }
            String strM5838f = m5838f();
            if (strM5838f != null) {
                sb.append(strM5838f);
            }
            try {
                return sb.toString().getBytes("UTF-8");
            } catch (UnsupportedEncodingException unused) {
                throw new RuntimeException("UTF-8 encoding not supported");
            }
        }

        /* JADX INFO: renamed from: f */
        private static String m5838f() {
            try {
                return (String) Build.class.getField("SERIAL").get(null);
            } catch (Exception unused) {
                return null;
            }
        }

        /* JADX INFO: renamed from: g */
        private static void m5839g() throws SecurityException {
        }

        /* JADX INFO: renamed from: io.dcloud.e.f.a$b$a */
        /* JADX INFO: loaded from: classes2.dex */
        public static class a extends SecureRandomSpi {

            /* JADX INFO: renamed from: a */
            private static final File f5566a = new File("/dev/urandom");

            /* JADX INFO: renamed from: b */
            private static final Object f5567b = new Object();

            /* JADX INFO: renamed from: c */
            private static DataInputStream f5568c;

            /* JADX INFO: renamed from: d */
            private static OutputStream f5569d;

            /* JADX INFO: renamed from: e */
            private boolean f5570e;

            /* JADX INFO: renamed from: a */
            private DataInputStream m5840a() {
                DataInputStream dataInputStream;
                synchronized (f5567b) {
                    if (f5568c == null) {
                        try {
                            f5568c = new DataInputStream(new FileInputStream(f5566a));
                        } catch (IOException e) {
                            throw new SecurityException("Failed to open " + f5566a + " for reading", e);
                        }
                    }
                    dataInputStream = f5568c;
                }
                return dataInputStream;
            }

            /* JADX INFO: renamed from: b */
            private OutputStream m5841b() throws IOException {
                OutputStream outputStream;
                synchronized (f5567b) {
                    if (f5569d == null) {
                        f5569d = new FileOutputStream(f5566a);
                    }
                    outputStream = f5569d;
                }
                return outputStream;
            }

            @Override // java.security.SecureRandomSpi
            protected byte[] engineGenerateSeed(int i) {
                byte[] bArr = new byte[i];
                engineNextBytes(bArr);
                return bArr;
            }

            @Override // java.security.SecureRandomSpi
            protected void engineSetSeed(byte[] bArr) {
                OutputStream outputStreamM5841b;
                try {
                    try {
                        synchronized (f5567b) {
                            outputStreamM5841b = m5841b();
                        }
                        outputStreamM5841b.write(bArr);
                        outputStreamM5841b.flush();
                    } catch (IOException unused) {
                        Log.w(b.class.getSimpleName(), "Failed to mix seed into " + f5566a);
                    }
                } finally {
                    this.f5570e = true;
                }
            }

            @Override // java.security.SecureRandomSpi
            protected void engineNextBytes(byte[] bArr) {
                DataInputStream dataInputStreamM5840a;
                if (!this.f5570e) {
                    engineSetSeed(b.m5836d());
                }
                try {
                    synchronized (f5567b) {
                        dataInputStreamM5840a = m5840a();
                    }
                    synchronized (dataInputStreamM5840a) {
                        dataInputStreamM5840a.readFully(bArr);
                    }
                } catch (IOException e) {
                    throw new SecurityException("Failed to read from " + f5566a, e);
                }
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.f.a$c */
    public static class c {

        /* JADX INFO: renamed from: a */
        private Key f5571a;

        /* JADX INFO: renamed from: b */
        private Key f5572b;

        public c(Key key, Key key2) {
            m5843a(key);
            m5845b(key2);
        }

        /* JADX INFO: renamed from: a */
        public Key m5842a() {
            return this.f5571a;
        }

        /* JADX INFO: renamed from: a */
        public void m5843a(Key key) {
            this.f5571a = key;
        }

        /* JADX INFO: renamed from: b */
        public Key m5844b() {
            return this.f5572b;
        }

        /* JADX INFO: renamed from: b */
        public void m5845b(Key key) {
            this.f5572b = key;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || c.class != obj.getClass()) {
                return false;
            }
            c cVar = (c) obj;
            return this.f5572b.equals(cVar.f5572b) && this.f5571a.equals(cVar.f5571a);
        }

        public int hashCode() {
            return ((this.f5571a.hashCode() + 31) * 31) + this.f5572b.hashCode();
        }

        public String toString() {
            return Base64.encodeToString(m5842a().getEncoded(), 2) + ":" + Base64.encodeToString(m5844b().getEncoded(), 2);
        }
    }

    /* JADX INFO: renamed from: a */
    public static c m5816a(String str) throws InvalidKeyException {
        String[] strArrSplit = str.split(":");
        if (strArrSplit.length != 2) {
            throw new IllegalArgumentException("Cannot parse aesKey:hmacKey");
        }
        byte[] bArrDecode = Base64.decode(strArrSplit[0], 2);
        if (bArrDecode.length != 16) {
            throw new InvalidKeyException("Base64 decoded key is not 128 bytes");
        }
        byte[] bArrDecode2 = Base64.decode(strArrSplit[1], 2);
        if (bArrDecode2.length == 32) {
            return new c(new SecretKeySpec(bArrDecode, 0, bArrDecode.length, "AES"), new SecretKeySpec(bArrDecode2, m5828d()));
        }
        throw new InvalidKeyException("Base64 decoded key is not 256 bytes");
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m5826b() throws GeneralSecurityException {
        return m5821a(16);
    }

    /* JADX INFO: renamed from: c */
    public static c m5827c() throws GeneralSecurityException {
        m5819a();
        KeyGenerator keyGenerator = KeyGenerator.getInstance("AES");
        keyGenerator.init(128);
        return new c(keyGenerator.generateKey(), new SecretKeySpec(m5821a(32), m5828d()));
    }

    /* JADX INFO: renamed from: d */
    private static String m5828d() {
        return io.dcloud.common.util.Base64.decodeString("##U1d4Z1lsSkpRRE0wTnc9PSo2YTNkODhmYS00YmEwLTQ3OWYtOTQyMi1lNWFhYmUxNTg5N2I2NQ==", true, 1);
    }

    /* JADX INFO: renamed from: b */
    public static String m5825b(a aVar, c cVar) throws GeneralSecurityException, UnsupportedEncodingException {
        return m5818a(aVar, cVar, "UTF-8");
    }

    /* JADX INFO: renamed from: a */
    public static c m5817a(String str, byte[] bArr, int i) throws GeneralSecurityException {
        m5819a();
        byte[] encoded = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA1").generateSecret(new PBEKeySpec(str.toCharArray(), bArr, i, BitmapCounterConfig.DEFAULT_MAX_BITMAP_COUNT)).getEncoded();
        return new c(new SecretKeySpec(m5823a(encoded, 0, 16), "AES"), new SecretKeySpec(m5823a(encoded, 16, 48), m5828d()));
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m5821a(int i) throws GeneralSecurityException {
        m5819a();
        byte[] bArr = new byte[i];
        new SecureRandom().nextBytes(bArr);
        return bArr;
    }

    /* JADX INFO: renamed from: a */
    public static a m5813a(String str, c cVar) throws GeneralSecurityException, UnsupportedEncodingException {
        return m5814a(str, cVar, "UTF-8");
    }

    /* JADX INFO: renamed from: a */
    public static a m5814a(String str, c cVar, String str2) throws GeneralSecurityException, UnsupportedEncodingException {
        return m5815a(str.getBytes(str2), cVar);
    }

    /* JADX INFO: renamed from: a */
    public static a m5815a(byte[] bArr, c cVar) throws GeneralSecurityException {
        byte[] bArrM5826b = m5826b();
        Cipher cipher = Cipher.getInstance(AESUtil.getDefaultTransformation());
        cipher.init(1, cVar.m5842a(), new IvParameterSpec(bArrM5826b));
        byte[] iv = cipher.getIV();
        byte[] bArrDoFinal = cipher.doFinal(bArr);
        return new a(bArrDoFinal, iv, m5824a(a.m5829a(iv, bArrDoFinal), cVar.m5844b()));
    }

    /* JADX INFO: renamed from: a */
    private static void m5819a() {
        AtomicBoolean atomicBoolean = f5561a;
        if (atomicBoolean.get()) {
            return;
        }
        synchronized (b.class) {
            if (!atomicBoolean.get()) {
                b.m5834b();
                atomicBoolean.set(true);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m5818a(a aVar, c cVar, String str) throws GeneralSecurityException, UnsupportedEncodingException {
        return new String(m5822a(aVar, cVar), str);
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m5822a(a aVar, c cVar) throws GeneralSecurityException {
        if (m5820a(m5824a(a.m5829a(aVar.m5831b(), aVar.m5830a()), cVar.m5844b()), aVar.m5832c())) {
            Cipher cipher = Cipher.getInstance(AESUtil.getDefaultTransformation());
            cipher.init(2, cVar.m5842a(), new IvParameterSpec(aVar.m5831b()));
            return cipher.doFinal(aVar.m5830a());
        }
        throw new GeneralSecurityException("MAC stored in civ does not match computed MAC.");
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m5824a(byte[] bArr, Key key) throws NoSuchAlgorithmException, InvalidKeyException {
        Mac mac = Mac.getInstance(m5828d());
        mac.init(key);
        return mac.doFinal(bArr);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m5820a(byte[] bArr, byte[] bArr2) {
        if (bArr.length != bArr2.length) {
            return false;
        }
        int i = 0;
        for (int i2 = 0; i2 < bArr.length; i2++) {
            i |= bArr[i2] ^ bArr2[i2];
        }
        return i == 0;
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m5823a(byte[] bArr, int i, int i2) {
        int i3 = i2 - i;
        byte[] bArr2 = new byte[i3];
        System.arraycopy(bArr, i, bArr2, 0, i3);
        return bArr2;
    }
}
