package com.alibaba.sdk.android.feedback.xblink.g;

import android.text.TextUtils;
import com.alibaba.sdk.android.feedback.xblink.i.g;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateExpiredException;
import java.security.cert.CertificateNotYetValidException;
import java.security.cert.X509Certificate;
import java.util.Calendar;
import java.util.Date;
import javax.net.ssl.TrustManager;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;

/* JADX INFO: loaded from: classes.dex */
public class a implements X509TrustManager {
    X509TrustManager a;

    public a() throws NoSuchAlgorithmException, KeyStoreException {
        TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        trustManagerFactory.init((KeyStore) null);
        TrustManager[] trustManagers = trustManagerFactory.getTrustManagers();
        for (int i = 0; i < trustManagers.length; i++) {
            if (trustManagers[i] instanceof X509TrustManager) {
                this.a = (X509TrustManager) trustManagers[i];
                return;
            }
        }
    }

    @Override // javax.net.ssl.X509TrustManager
    public void checkClientTrusted(X509Certificate[] x509CertificateArr, String str) {
    }

    @Override // javax.net.ssl.X509TrustManager
    public void checkServerTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
        long j;
        Calendar calendar = Calendar.getInstance();
        if (TextUtils.isEmpty(null)) {
            j = 0;
        } else {
            try {
                j = Long.parseLong(null);
            } catch (NumberFormatException unused) {
                g.b("ANetX509TrustManager", "[getTimeOffset] parse t_offset failed");
                j = 0;
            }
        }
        calendar.add(13, (int) j);
        Date time = calendar.getTime();
        for (X509Certificate x509Certificate : x509CertificateArr) {
            x509Certificate.checkValidity(time);
        }
        try {
            this.a.checkServerTrusted(x509CertificateArr, str);
        } catch (CertificateException e) {
            g.b("ANetX509TrustManager", "CertificateException", e);
            Throwable cause = e;
            while (cause.getCause() != null) {
                cause = cause.getCause();
                if ((cause instanceof CertificateExpiredException) || (cause instanceof CertificateNotYetValidException)) {
                    return;
                }
            }
            throw e;
        }
    }

    @Override // javax.net.ssl.X509TrustManager
    public X509Certificate[] getAcceptedIssuers() {
        return this.a.getAcceptedIssuers();
    }
}
