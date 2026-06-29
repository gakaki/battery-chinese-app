package io.dcloud.feature.gallery.imageedit;

import android.content.ContentUris;
import android.content.ContentValues;
import android.content.DialogInterface;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.view.View;
import androidx.core.app.ActivityOptionsCompat;
import com.facebook.common.util.UriUtil;
import com.taobao.weex.common.Constants;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.gallery.imageedit.p046c.C2125d;
import io.dcloud.feature.gallery.imageedit.p046c.EnumC2123b;
import io.dcloud.feature.gallery.imageedit.p046c.p049h.AbstractC2131b;
import io.dcloud.feature.gallery.imageedit.p046c.p049h.C2130a;
import io.dcloud.feature.gallery.imageedit.p046c.p049h.C2132c;
import io.dcloud.feature.gallery.imageedit.p046c.p052k.C2140a;
import io.dcloud.feature.gallery.imageedit.p046c.p052k.C2141b;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.regex.Pattern;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class IMGEditActivity extends AbstractActivityC2120a {

    /* JADX INFO: renamed from: j */
    private boolean f5621j = false;

    /* JADX INFO: renamed from: k */
    private int f5622k = 0;

    /* JADX INFO: renamed from: l */
    private int f5623l = 0;

    /* JADX INFO: renamed from: m */
    private int f5624m = 80;

    /* JADX INFO: renamed from: n */
    private boolean f5625n = true;

    /* JADX INFO: renamed from: o */
    private boolean f5626o = false;

    /* JADX INFO: renamed from: p */
    private String f5627p;

    /* JADX INFO: renamed from: q */
    int f5628q;

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a, io.dcloud.feature.gallery.imageedit.p046c.C2122a.b
    /* JADX INFO: renamed from: a */
    public /* bridge */ /* synthetic */ void mo5897a() {
        super.mo5897a();
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a, io.dcloud.feature.gallery.imageedit.p046c.C2122a.b
    /* JADX INFO: renamed from: b */
    public /* bridge */ /* synthetic */ void mo5901b() {
        super.mo5901b();
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: c */
    public /* bridge */ /* synthetic */ void mo5904c(int i) {
        super.mo5904c(i);
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: e */
    public void mo5905e() {
        finish();
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: g */
    public void mo5907g() {
        JSONObject jSONObject;
        int i;
        String stringExtra = getIntent().getStringExtra("IMAGE_CROP");
        this.f5628q = getIntent().getIntExtra("IMAGE_MEDIA_ID", 0);
        if (TextUtils.isEmpty(stringExtra)) {
            jSONObject = null;
        } else {
            try {
                jSONObject = new JSONObject(stringExtra);
            } catch (JSONException unused) {
                jSONObject = null;
            }
        }
        if (jSONObject != null && jSONObject.length() > 1) {
            Pattern patternCompile = Pattern.compile("[^0-9]");
            try {
                this.f5622k = Integer.parseInt(patternCompile.matcher(jSONObject.optString("width")).replaceAll(""));
                this.f5623l = Integer.parseInt(patternCompile.matcher(jSONObject.optString("height")).replaceAll(""));
            } catch (Exception unused2) {
            }
            this.f5624m = jSONObject.optInt(Constants.Name.QUALITY, 80);
            this.f5625n = jSONObject.optBoolean("resize", true);
            int i2 = this.f5622k;
            if (i2 > 0 && (i = this.f5623l) > 0) {
                this.f5629a.m6092b(i2, i);
            }
            if (jSONObject.has("saveToAlbum")) {
                this.f5626o = jSONObject.optBoolean("saveToAlbum", false);
            }
            mo5899a(EnumC2123b.CLIP);
            this.f5621j = true;
        }
        this.f5627p = getIntent().getStringExtra("IMAGE_SOURCE");
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: h */
    public void mo5908h() {
        Bitmap bitmapM6098i;
        Uri uriInsert;
        int i;
        String stringExtra = getIntent().getStringExtra("IMAGE_SAVE_PATH");
        String str = System.currentTimeMillis() + ".jpg";
        if (TextUtils.isEmpty(stringExtra)) {
            if (Build.VERSION.SDK_INT >= 29) {
                stringExtra = getExternalFilesDir(Environment.DIRECTORY_PICTURES).getAbsolutePath() + "/DImage/" + str;
            } else {
                stringExtra = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DCIM).getAbsolutePath() + "/DImage/" + str;
            }
        }
        String str2 = stringExtra;
        if (TextUtils.isEmpty(str2) || (bitmapM6098i = this.f5629a.m6098i()) == null) {
            setResult(0);
            finish();
            return;
        }
        if (this.f5628q == -1001) {
            File file = new File(str2);
            if (!file.exists()) {
                finish();
            }
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                Bitmap bitmapM5895a = m5895a(bitmapM6098i);
                Bitmap.CompressFormat compressFormat = Bitmap.CompressFormat.JPEG;
                int i2 = this.f5624m;
                bitmapM5895a.compress(compressFormat, i2 > 100 ? 100 : i2 < 0 ? 80 : i2, fileOutputStream);
            } catch (FileNotFoundException e) {
                e.printStackTrace();
            }
            setResult(-1, new Intent());
            finish();
            return;
        }
        if (this.f5621j && !this.f5626o) {
            String str3 = getExternalCacheDir().getPath() + "/DImage/" + str;
            File file2 = new File(str3);
            try {
                if (!file2.getParentFile().exists()) {
                    file2.getParentFile().mkdirs();
                }
                if (!file2.exists()) {
                    file2.createNewFile();
                }
                FileOutputStream fileOutputStream2 = new FileOutputStream(file2);
                Bitmap bitmapM5895a2 = m5895a(bitmapM6098i);
                Bitmap.CompressFormat compressFormat2 = Bitmap.CompressFormat.JPEG;
                int i3 = this.f5624m;
                bitmapM5895a2.compress(compressFormat2, i3 > 100 ? 100 : i3 < 0 ? 80 : i3, fileOutputStream2);
            } catch (IOException unused) {
                setResult(0);
                finish();
            }
            Intent intent = new Intent();
            intent.putExtra("_id", Integer.MAX_VALUE);
            intent.putExtra("IMAGE_INDEX", getIntent().getIntExtra("IMAGE_INDEX", -1));
            intent.putExtra("PATH", str3);
            setResult(-1, intent);
            finish();
            return;
        }
        if (Build.VERSION.SDK_INT >= 29) {
            ContentValues contentValues = new ContentValues();
            contentValues.put("datetaken", Long.valueOf(System.currentTimeMillis()));
            contentValues.put("mime_type", "image/jpeg");
            contentValues.put("is_pending", (Integer) 0);
            contentValues.put("_display_name", str);
            contentValues.put("relative_path", Environment.DIRECTORY_PICTURES + "/DImage");
            uriInsert = getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, contentValues);
            try {
                OutputStream outputStreamOpenOutputStream = getContentResolver().openOutputStream(uriInsert);
                if (this.f5621j) {
                    Bitmap bitmapM5895a3 = m5895a(bitmapM6098i);
                    Bitmap.CompressFormat compressFormat3 = Bitmap.CompressFormat.JPEG;
                    int i4 = this.f5624m;
                    if (i4 > 100) {
                        i4 = 100;
                    } else if (i4 < 0) {
                        i4 = 80;
                    }
                    bitmapM5895a3.compress(compressFormat3, i4, outputStreamOpenOutputStream);
                } else {
                    bitmapM6098i.compress(Bitmap.CompressFormat.JPEG, 100, outputStreamOpenOutputStream);
                }
            } catch (FileNotFoundException unused2) {
            }
        } else {
            File file3 = new File(str2);
            if (!file3.exists()) {
                try {
                    File parentFile = file3.getParentFile();
                    if (parentFile != null && !parentFile.exists()) {
                        parentFile.mkdirs();
                    }
                    file3.createNewFile();
                } catch (IOException unused3) {
                }
            }
            try {
                FileOutputStream fileOutputStream3 = new FileOutputStream(file3);
                if (this.f5621j) {
                    Bitmap bitmapM5895a4 = m5895a(bitmapM6098i);
                    Bitmap.CompressFormat compressFormat4 = Bitmap.CompressFormat.JPEG;
                    int i5 = this.f5624m;
                    if (i5 > 100) {
                        i5 = 100;
                    } else if (i5 < 0) {
                        i5 = 80;
                    }
                    bitmapM5895a4.compress(compressFormat4, i5, fileOutputStream3);
                } else {
                    bitmapM6098i.compress(Bitmap.CompressFormat.JPEG, 100, fileOutputStream3);
                }
            } catch (FileNotFoundException e2) {
                e2.printStackTrace();
            }
            ContentValues contentValues2 = new ContentValues();
            contentValues2.put("_data", str2);
            contentValues2.put("datetaken", Long.valueOf(System.currentTimeMillis()));
            contentValues2.put("mime_type", "image/jpeg");
            uriInsert = getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, contentValues2);
        }
        Uri uri = uriInsert;
        Intent intent2 = new Intent();
        Cursor cursorQuery = getContentResolver().query(uri, new String[]{"_display_name", "date_added", "mime_type", "_size", "_data", "_id"}, null, null, null);
        if (cursorQuery != null) {
            cursorQuery.moveToNext();
            String string = cursorQuery.getString(cursorQuery.getColumnIndex("_display_name"));
            long j = cursorQuery.getLong(cursorQuery.getColumnIndex("date_added"));
            int i6 = cursorQuery.getInt(cursorQuery.getColumnIndex("mime_type"));
            long j2 = cursorQuery.getLong(cursorQuery.getColumnIndex("_size"));
            int i7 = cursorQuery.getInt(cursorQuery.getColumnIndex("_id"));
            String string2 = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("_data"));
            String strM5896a = m5896a(string2);
            cursorQuery.close();
            intent2.putExtra("_display_name", string);
            intent2.putExtra("date_added", j);
            intent2.putExtra("mime_type", i6);
            intent2.putExtra("_size", j2);
            intent2.putExtra("_id", i7);
            intent2.putExtra("PARENTPATH", strM5896a);
            i = -1;
            intent2.putExtra("IMAGE_INDEX", getIntent().getIntExtra("IMAGE_INDEX", -1));
            intent2.putExtra("PATH", string2);
        } else {
            i = -1;
        }
        setResult(i, intent2);
        finish();
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: i */
    public void mo5909i() {
        this.f5629a.m6091b();
        if (this.f5621j) {
            mo5908h();
        } else {
            mo5902b(this.f5629a.getMode() == EnumC2123b.CLIP ? 1 : 0);
        }
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: j */
    public void mo5910j() {
        this.f5629a.m6097h();
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: k */
    public void mo5911k() {
        this.f5629a.m6093c();
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: l */
    public /* bridge */ /* synthetic */ void mo5912l() {
        super.mo5912l();
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: m */
    public void mo5913m() {
        EnumC2123b mode = this.f5629a.getMode();
        if (mode == EnumC2123b.DOODLE) {
            this.f5629a.m6099k();
        } else if (mode == EnumC2123b.MOSAIC) {
            this.f5629a.m6100l();
        }
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: n */
    public /* bridge */ /* synthetic */ void mo5914n() {
        super.mo5914n();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a, android.app.Activity
    public /* bridge */ /* synthetic */ void onBackPressed() {
        super.onBackPressed();
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a, android.view.View.OnClickListener
    public /* bridge */ /* synthetic */ void onClick(View view) {
        super.onClick(view);
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a, android.content.DialogInterface.OnDismissListener
    public /* bridge */ /* synthetic */ void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a, android.content.DialogInterface.OnShowListener
    public /* bridge */ /* synthetic */ void onShow(DialogInterface dialogInterface) {
        super.onShow(dialogInterface);
    }

    @Override // io.dcloud.feature.gallery.imageedit.DialogC2121b.a
    /* JADX INFO: renamed from: a */
    public void mo5900a(C2125d c2125d) {
        this.f5629a.m6089a(c2125d);
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: b */
    public /* bridge */ /* synthetic */ void mo5902b(int i) {
        super.mo5902b(i);
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x0041  */
    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: c */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Bitmap mo5903c() {
        Uri uri;
        AbstractC2131b c2130a;
        FileInputStream fileInputStream;
        InputStream inputStreamOpenInputStream;
        Intent intent = getIntent();
        if (intent == null || (uri = (Uri) intent.getParcelableExtra("IMAGE_URI")) == null) {
            return null;
        }
        if (!TextUtils.isEmpty(uri.getPath())) {
            String scheme = uri.getScheme();
            scheme.hashCode();
            c2130a = !scheme.equals("file") ? !scheme.equals(UriUtil.LOCAL_ASSET_SCHEME) ? null : new C2130a(this, uri) : new C2132c(uri);
        }
        if (c2130a == null) {
            return null;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inSampleSize = 1;
        options.inJustDecodeBounds = true;
        c2130a.mo6031a(options);
        int i = options.outWidth;
        if (i > 1024) {
            options.inSampleSize = C2141b.m6055a(Math.round((i * 1.0f) / 1024.0f));
        }
        int i2 = options.outHeight;
        if (i2 > 1024) {
            options.inSampleSize = Math.max(options.inSampleSize, C2141b.m6055a(Math.round((i2 * 1.0f) / 1024.0f)));
        }
        options.inJustDecodeBounds = false;
        Bitmap bitmapMo6031a = c2130a.mo6031a(options);
        if (bitmapMo6031a != null) {
            return bitmapMo6031a;
        }
        int intExtra = getIntent().getIntExtra("IMAGE_MEDIA_ID", -1);
        if (intExtra == -1) {
            return null;
        }
        if (intExtra == -1001) {
            try {
                fileInputStream = new FileInputStream(new File(uri.getPath()));
            } catch (FileNotFoundException unused) {
                fileInputStream = null;
            }
            if (fileInputStream == null) {
                return null;
            }
            return BitmapFactory.decodeStream(fileInputStream, null, options);
        }
        try {
            inputStreamOpenInputStream = getContentResolver().openInputStream(ContentUris.withAppendedId(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, intExtra));
        } catch (FileNotFoundException unused2) {
            inputStreamOpenInputStream = null;
        }
        if (inputStreamOpenInputStream == null) {
            return null;
        }
        return C2140a.m6052a(inputStreamOpenInputStream, options);
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: f */
    public void mo5906f() {
        if (!this.f5621j) {
            this.f5629a.m6087a();
            mo5902b(this.f5629a.getMode() == EnumC2123b.CLIP ? 1 : 0);
        } else if (PdrUtil.isEmpty(this.f5627p) || !this.f5627p.equals("camera")) {
            finish();
        } else {
            startActivityForResult(new Intent("android.media.action.IMAGE_CAPTURE"), 0, ActivityOptionsCompat.makeCustomAnimation(this, 0, 0).toBundle());
        }
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: a */
    public void mo5899a(EnumC2123b enumC2123b) {
        if (this.f5629a.getMode() == enumC2123b) {
            enumC2123b = EnumC2123b.NONE;
        }
        this.f5629a.setMode(enumC2123b);
        mo5914n();
        if (enumC2123b == EnumC2123b.CLIP) {
            mo5902b(1);
        }
    }

    /* JADX INFO: renamed from: a */
    private Bitmap m5895a(Bitmap bitmap) {
        if (!this.f5625n || this.f5623l <= 0 || this.f5622k <= 0) {
            return bitmap;
        }
        Matrix matrix = new Matrix();
        matrix.postScale(this.f5622k / bitmap.getWidth(), this.f5623l / bitmap.getHeight());
        return Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight(), matrix, false);
    }

    @Override // io.dcloud.feature.gallery.imageedit.AbstractActivityC2120a
    /* JADX INFO: renamed from: a */
    public void mo5898a(int i) {
        this.f5629a.setPenColor(i);
    }

    /* JADX INFO: renamed from: a */
    public String m5896a(String str) {
        return str.split("/")[r2.length - 2];
    }
}
