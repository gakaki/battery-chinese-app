package com.bun.miitmdid.p004b;

import android.content.Context;
import android.os.AsyncTask;
import java.net.HttpURLConnection;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.bun.miitmdid.b.b */
/* JADX INFO: loaded from: classes.dex */
public class C1201b {

    /* JADX INFO: renamed from: h */
    private static boolean f4464h;

    /* JADX INFO: renamed from: a */
    private String f4465a = null;

    /* JADX INFO: renamed from: b */
    private b f4466b = null;

    /* JADX INFO: renamed from: c */
    private Object f4467c = null;

    /* JADX INFO: renamed from: d */
    private Map<String, String> f4468d = new HashMap();

    /* JADX INFO: renamed from: e */
    private Map<String, String> f4469e = new HashMap();

    /* JADX INFO: renamed from: f */
    private Map<String, String> f4470f = new HashMap();

    /* JADX INFO: renamed from: g */
    private String f4471g = "GET";

    /* JADX INFO: renamed from: com.bun.miitmdid.b.b$a */
    class a extends AsyncTask<Void, Void, c> {

        /* JADX INFO: renamed from: a */
        C1201b f4472a;

        a() {
            this.f4472a = C1201b.this;
        }

        /* JADX INFO: renamed from: a */
        protected native c m4824a(Void... voidArr);

        /* JADX INFO: renamed from: a */
        protected native void m4825a(c cVar);

        @Override // android.os.AsyncTask
        protected native /* bridge */ /* synthetic */ c doInBackground(Void[] voidArr);

        @Override // android.os.AsyncTask
        protected native /* bridge */ /* synthetic */ void onPostExecute(c cVar);
    }

    /* JADX INFO: renamed from: com.bun.miitmdid.b.b$b */
    public interface b {
        /* JADX INFO: renamed from: a */
        void mo4826a(Exception exc, int i, String str);
    }

    /* JADX INFO: renamed from: com.bun.miitmdid.b.b$c */
    private class c {

        /* JADX INFO: renamed from: a */
        private String f4474a;

        /* JADX INFO: renamed from: b */
        private int f4475b;

        /* JADX INFO: renamed from: c */
        private Exception f4476c;

        public c(C1201b c1201b, String str, Exception exc, int i) {
            this.f4474a = str;
            this.f4476c = exc;
            this.f4475b = i;
        }

        /* JADX INFO: renamed from: a */
        static native /* synthetic */ Exception m4827a(c cVar);

        /* JADX INFO: renamed from: b */
        static native /* synthetic */ int m4828b(c cVar);

        /* JADX INFO: renamed from: c */
        static native /* synthetic */ String m4829c(c cVar);
    }

    private C1201b(Context context) {
    }

    /* JADX INFO: renamed from: a */
    public static native C1201b m4808a(Context context);

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ String m4809a(C1201b c1201b);

    /* JADX INFO: renamed from: a */
    private native void m4810a(HttpURLConnection httpURLConnection);

    /* JADX INFO: renamed from: b */
    private native c m4811b();

    /* JADX INFO: renamed from: b */
    static native /* synthetic */ c m4812b(C1201b c1201b);

    /* JADX INFO: renamed from: b */
    private static native void m4813b(String str);

    /* JADX INFO: renamed from: c */
    private native c m4814c();

    /* JADX INFO: renamed from: c */
    static native /* synthetic */ c m4815c(C1201b c1201b);

    /* JADX INFO: renamed from: d */
    static native /* synthetic */ b m4816d(C1201b c1201b);

    /* JADX INFO: renamed from: d */
    private native String m4817d();

    /* JADX INFO: renamed from: a */
    public native C1201b m4818a();

    /* JADX INFO: renamed from: a */
    public native C1201b m4819a(b bVar);

    /* JADX INFO: renamed from: a */
    public native C1201b m4820a(Object obj);

    /* JADX INFO: renamed from: a */
    public native C1201b m4821a(String str);

    /* JADX INFO: renamed from: a */
    public native C1201b m4822a(String str, String str2);

    /* JADX INFO: renamed from: a */
    public native C1201b m4823a(Map<String, String> map);
}
