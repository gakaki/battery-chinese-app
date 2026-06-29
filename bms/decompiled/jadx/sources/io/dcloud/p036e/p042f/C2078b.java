package io.dcloud.p036e.p042f;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import android.util.Base64;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.util.Md5Utils;
import io.dcloud.p036e.p042f.C2077a;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: renamed from: io.dcloud.e.f.b */
/* JADX INFO: loaded from: classes.dex */
public class C2078b {

    /* JADX INFO: renamed from: a */
    private static C2078b f5573a;

    /* JADX INFO: renamed from: b */
    Context f5574b;

    /* JADX INFO: renamed from: c */
    private C2077a.c f5575c;

    /* JADX INFO: renamed from: d */
    String f5576d;

    private C2078b(Context context, String str) {
        this.f5574b = context;
        this.f5576d = str;
        if (this.f5575c == null) {
            try {
                String strM5847a = m5847a(context);
                SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(context, str);
                String string = orCreateBundle.getString(strM5847a, null);
                if (string == null) {
                    this.f5575c = C2077a.m5827c();
                    orCreateBundle.edit().putString(strM5847a, this.f5575c.toString()).commit();
                } else {
                    this.f5575c = C2077a.m5816a(string);
                }
            } catch (GeneralSecurityException unused) {
            }
        }
    }

    /* JADX INFO: renamed from: c */
    private String m5849c(String str) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        try {
            return C2077a.m5813a(str, this.f5575c).toString();
        } catch (UnsupportedEncodingException | GeneralSecurityException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: d */
    public static String m5850d(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            byte[] bytes = str.getBytes(StandardCharsets.UTF_8);
            messageDigest.update(bytes, 0, bytes.length);
            return Base64.encodeToString(messageDigest.digest(), 2);
        } catch (NoSuchAlgorithmException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public void m5853b(String str, String str2) {
        try {
            File dir = this.f5574b.getDir(Md5Utils.md5(this.f5576d), 0);
            if (!dir.exists()) {
                dir.mkdirs();
            }
            File file = new File(dir, Md5Utils.md5(str));
            if (!file.exists()) {
                try {
                    dir.createNewFile();
                } catch (IOException unused) {
                }
            }
            try {
                FileWriter fileWriter = new FileWriter(file);
                BufferedWriter bufferedWriter = new BufferedWriter(fileWriter);
                bufferedWriter.write(m5849c(str2));
                bufferedWriter.flush();
                bufferedWriter.close();
                fileWriter.flush();
                fileWriter.close();
            } catch (IOException unused2) {
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public static C2078b m5846a(Context context, String str) {
        if (f5573a == null) {
            synchronized (C2078b.class) {
                if (f5573a == null) {
                    f5573a = new C2078b(context, str);
                }
            }
        }
        return f5573a;
    }

    /* JADX INFO: renamed from: a */
    private String m5847a(Context context) throws GeneralSecurityException {
        return m5850d(C2077a.m5817a(context.getPackageName(), context.getPackageName().getBytes(), 1000).toString());
    }

    /* JADX INFO: renamed from: a */
    public boolean m5852a(String str) {
        return new File(this.f5574b.getDir(Md5Utils.md5(this.f5576d), 0), Md5Utils.md5(str)).exists();
    }

    /* JADX INFO: renamed from: a */
    public String m5851a(String str, String str2) {
        File file = new File(this.f5574b.getDir(Md5Utils.md5(this.f5576d), 0).getAbsolutePath() + "/" + Md5Utils.md5(str));
        if (file.exists()) {
            try {
                return m5848b(new String(DHFile.readAll(file)));
            } catch (Exception unused) {
            }
        }
        return str2;
    }

    /* JADX INFO: renamed from: b */
    private String m5848b(String str) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        try {
            return C2077a.m5825b(new C2077a.a(str), this.f5575c);
        } catch (UnsupportedEncodingException | GeneralSecurityException unused) {
            return null;
        }
    }
}
