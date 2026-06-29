package com.ta.utdid2.b.a;

import android.content.Context;
import android.content.SharedPreferences;
import com.ta.a.c.f;

/* JADX INFO: loaded from: classes2.dex */
public class a {
    private SharedPreferences a;

    public a(Context context, String str, String str2) {
        this.a = null;
        if (context == null) {
            return;
        }
        this.a = context.getSharedPreferences(str2, 0);
    }

    public String k() {
        SharedPreferences sharedPreferences = this.a;
        String string = sharedPreferences != null ? sharedPreferences.getString("UTDID2", "") : "";
        f.m202a("PersistentConfiguration", "getUtdidFromSp utdid", string);
        return string;
    }

    public int a() {
        SharedPreferences sharedPreferences = this.a;
        int i = sharedPreferences != null ? sharedPreferences.getInt("type", 0) : 0;
        f.m202a("PersistentConfiguration", "getTypeFromSp type", Integer.valueOf(i));
        return i;
    }

    public void a(String str, int i) {
        if (this.a != null) {
            f.m202a("PersistentConfiguration", "writeUtdidToSp utdid", str);
            SharedPreferences.Editor editorEdit = this.a.edit();
            editorEdit.putString("UTDID2", str);
            editorEdit.putInt("type", i);
            if (this.a.getLong("t2", 0L) == 0) {
                editorEdit.putLong("t2", System.currentTimeMillis());
            }
            try {
                editorEdit.commit();
            } catch (Exception unused) {
            }
        }
    }
}
