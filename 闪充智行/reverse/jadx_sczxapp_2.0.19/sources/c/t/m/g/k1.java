package c.t.m.g;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class k1 {
    public Context a;

    public k1(Context context) {
        this.a = context;
    }

    public String a() {
        try {
            Cursor cursorQuery = this.a.getContentResolver().query(Uri.parse("content://com.vivo.vms.IdProvider/IdentifierId/OAID"), null, null, null, null);
            if (cursorQuery != null) {
                string = cursorQuery.moveToNext() ? cursorQuery.getString(cursorQuery.getColumnIndex("value")) : null;
                cursorQuery.close();
            }
        } catch (Exception unused) {
        }
        return string;
    }
}
