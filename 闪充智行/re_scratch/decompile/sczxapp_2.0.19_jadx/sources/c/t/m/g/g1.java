package c.t.m.g;

import android.content.Context;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import c.t.m.g.d1;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class g1 {
    public Context a;

    public g1(Context context) {
        this.a = context;
    }

    public boolean a() {
        try {
            PackageManager packageManager = this.a.getPackageManager();
            if (packageManager != null) {
                if (packageManager.resolveContentProvider("com.meizu.flyme.openidsdk", 0) != null) {
                    return true;
                }
            }
        } catch (Exception e) {
            u4.a("MeizuDeviceIDHelper", "isMeizuSupport", e);
        }
        return false;
    }

    public void a(d1.b bVar) {
        try {
            this.a.getPackageManager().getPackageInfo("com.meizu.flyme.openidsdk", 0);
        } catch (Exception e) {
            u4.a("MeizuDeviceIDHelper", "getID", e);
        }
        try {
            Cursor cursorQuery = this.a.getContentResolver().query(Uri.parse("content://com.meizu.flyme.openidsdk/"), null, null, new String[]{"oaid"}, null);
            String strA = a(cursorQuery);
            boolean zA = a();
            if (bVar != null) {
                bVar.a(strA, zA);
            }
            cursorQuery.close();
        } catch (Throwable th) {
            u4.a("MeizuDeviceIDHelper", "getID", th);
        }
    }

    public final String a(Cursor cursor) {
        if (cursor != null && !cursor.isClosed()) {
            cursor.moveToFirst();
            int columnIndex = cursor.getColumnIndex("value");
            String string = columnIndex > 0 ? cursor.getString(columnIndex) : null;
            int columnIndex2 = cursor.getColumnIndex("code");
            if (columnIndex2 > 0) {
                cursor.getInt(columnIndex2);
            }
            int columnIndex3 = cursor.getColumnIndex("expired");
            if (columnIndex3 > 0) {
                cursor.getLong(columnIndex3);
            }
            return string;
        }
        u4.a("MEIZU :", "oaid null");
        return null;
    }
}
