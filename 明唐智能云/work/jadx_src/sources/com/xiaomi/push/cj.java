package com.xiaomi.push;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import java.io.File;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Random;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public class cj {
    private static volatile cj a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f623a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ci f624a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final HashMap<String, ch> f626a = new HashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ThreadPoolExecutor f627a = new ThreadPoolExecutor(1, 1, 15, TimeUnit.SECONDS, new LinkedBlockingQueue());

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final ArrayList<a> f625a = new ArrayList<>();

    public static abstract class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private a f629a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f630a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private WeakReference<Context> f631a;
        protected String b;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        protected ch f628a = null;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private Random f632a = new Random();
        private int a = 0;

        public a(String str) {
            this.f630a = str;
        }

        public SQLiteDatabase a() {
            return this.f628a.getWritableDatabase();
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public Object mo386a() {
            return null;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m387a() {
            return this.f630a;
        }

        void a(Context context) {
            a aVar = this.f629a;
            if (aVar != null) {
                aVar.a(context, mo386a());
            }
            b(context);
        }

        public abstract void a(Context context, SQLiteDatabase sQLiteDatabase);

        public void a(Context context, Object obj) {
            cj.a(context).a(this);
        }

        void a(ch chVar, Context context) {
            this.f628a = chVar;
            this.b = chVar.a();
            this.f631a = new WeakReference<>(context);
        }

        public void a(a aVar) {
            this.f629a = aVar;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m388a() {
            return this.f628a == null || TextUtils.isEmpty(this.b) || this.f631a == null;
        }

        public void b(Context context) {
        }

        @Override // java.lang.Runnable
        public final void run() {
            Context context;
            WeakReference<Context> weakReference = this.f631a;
            if (weakReference == null || (context = weakReference.get()) == null || context.getFilesDir() == null || this.f628a == null || TextUtils.isEmpty(this.f630a)) {
                return;
            }
            File file = new File(this.f630a);
            y.a(context, new File(file.getParentFile(), bo.b(file.getAbsolutePath())), new cl(this, context));
        }
    }

    public static abstract class b<T> extends a {
        private int a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f633a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private List<String> f634a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String[] f635a;
        private List<T> b;
        private String c;
        private String d;
        private String e;

        public b(String str, List<String> list, String str2, String[] strArr, String str3, String str4, String str5, int i) {
            super(str);
            this.b = new ArrayList();
            this.f634a = list;
            this.f633a = str2;
            this.f635a = strArr;
            this.c = str3;
            this.d = str4;
            this.e = str5;
            this.a = i;
        }

        @Override // com.xiaomi.push.cj.a
        public SQLiteDatabase a() {
            return this.f628a.getReadableDatabase();
        }

        public abstract T a(Context context, Cursor cursor);

        @Override // com.xiaomi.push.cj.a
        public void a(Context context, SQLiteDatabase sQLiteDatabase) {
            String[] strArr;
            this.b.clear();
            List<String> list = this.f634a;
            if (list == null || list.size() <= 0) {
                strArr = null;
            } else {
                String[] strArr2 = new String[this.f634a.size()];
                this.f634a.toArray(strArr2);
                strArr = strArr2;
            }
            int i = this.a;
            Cursor cursorQuery = sQLiteDatabase.query(this.b, strArr, this.f633a, this.f635a, this.c, this.d, this.e, i > 0 ? String.valueOf(i) : null);
            if (cursorQuery != null && cursorQuery.moveToFirst()) {
                do {
                    T tA = a(context, cursorQuery);
                    if (tA != null) {
                        this.b.add(tA);
                    }
                } while (cursorQuery.moveToNext());
                cursorQuery.close();
            }
            a(context, (List) this.b);
        }

        public abstract void a(Context context, List<T> list);
    }

    public static class c extends a {
        private ArrayList<a> a;

        public c(String str, ArrayList<a> arrayList) {
            super(str);
            ArrayList<a> arrayList2 = new ArrayList<>();
            this.a = arrayList2;
            arrayList2.addAll(arrayList);
        }

        @Override // com.xiaomi.push.cj.a
        public final void a(Context context) {
            super.a(context);
            for (a aVar : this.a) {
                if (aVar != null) {
                    aVar.a(context);
                }
            }
        }

        @Override // com.xiaomi.push.cj.a
        public void a(Context context, SQLiteDatabase sQLiteDatabase) {
            for (a aVar : this.a) {
                if (aVar != null) {
                    aVar.a(context, sQLiteDatabase);
                }
            }
        }
    }

    public static class d extends a {
        private String a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        protected String[] f636a;

        public d(String str, String str2, String[] strArr) {
            super(str);
            this.a = str2;
            this.f636a = strArr;
        }

        @Override // com.xiaomi.push.cj.a
        public void a(Context context, SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.delete(this.b, this.a, this.f636a);
        }
    }

    public static class e extends a {
        private ContentValues a;

        public e(String str, ContentValues contentValues) {
            super(str);
            this.a = contentValues;
        }

        @Override // com.xiaomi.push.cj.a
        public void a(Context context, SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.insert(this.b, null, this.a);
        }
    }

    private cj(Context context) {
        this.f623a = context;
    }

    private ch a(String str) {
        ch chVarA = this.f626a.get(str);
        if (chVarA == null) {
            synchronized (this.f626a) {
                if (chVarA == null) {
                    chVarA = this.f624a.a(this.f623a, str);
                    this.f626a.put(str, chVarA);
                }
            }
        }
        return chVarA;
    }

    public static cj a(Context context) {
        if (a == null) {
            synchronized (cj.class) {
                if (a == null) {
                    a = new cj(context);
                }
            }
        }
        return a;
    }

    private void a() {
        al.a(this.f623a).b(new ck(this), com.xiaomi.push.service.ba.a(this.f623a).a(ho.StatDataProcessFrequency.a(), 5));
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m385a(String str) {
        return a(str).a();
    }

    public void a(a aVar) {
        ch chVarA;
        if (aVar == null) {
            return;
        }
        if (this.f624a == null) {
            throw new IllegalStateException("should exec init method first!");
        }
        String strM387a = aVar.m387a();
        synchronized (this.f626a) {
            chVarA = this.f626a.get(strM387a);
            if (chVarA == null) {
                chVarA = this.f624a.a(this.f623a, strM387a);
                this.f626a.put(strM387a, chVarA);
            }
        }
        if (this.f627a.isShutdown()) {
            return;
        }
        aVar.a(chVarA, this.f623a);
        synchronized (this.f625a) {
            this.f625a.add(aVar);
            a();
        }
    }

    public void a(Runnable runnable) {
        if (this.f627a.isShutdown()) {
            return;
        }
        this.f627a.execute(runnable);
    }

    public void a(ArrayList<a> arrayList) {
        if (this.f624a == null) {
            throw new IllegalStateException("should exec setDbHelperFactory method first!");
        }
        HashMap map = new HashMap();
        if (this.f627a.isShutdown()) {
            return;
        }
        for (a aVar : arrayList) {
            if (aVar.m388a()) {
                aVar.a(a(aVar.m387a()), this.f623a);
            }
            ArrayList arrayList2 = (ArrayList) map.get(aVar.m387a());
            if (arrayList2 == null) {
                arrayList2 = new ArrayList();
                map.put(aVar.m387a(), arrayList2);
            }
            arrayList2.add(aVar);
        }
        for (String str : map.keySet()) {
            ArrayList arrayList3 = (ArrayList) map.get(str);
            if (arrayList3 != null && arrayList3.size() > 0) {
                c cVar = new c(str, arrayList3);
                cVar.a(((a) arrayList3.get(0)).f628a, this.f623a);
                this.f627a.execute(cVar);
            }
        }
    }

    public void b(a aVar) {
        ch chVarA;
        if (aVar == null) {
            return;
        }
        if (this.f624a == null) {
            throw new IllegalStateException("should exec init method first!");
        }
        String strM387a = aVar.m387a();
        synchronized (this.f626a) {
            chVarA = this.f626a.get(strM387a);
            if (chVarA == null) {
                chVarA = this.f624a.a(this.f623a, strM387a);
                this.f626a.put(strM387a, chVarA);
            }
        }
        if (this.f627a.isShutdown()) {
            return;
        }
        aVar.a(chVarA, this.f623a);
        a((Runnable) aVar);
    }
}
