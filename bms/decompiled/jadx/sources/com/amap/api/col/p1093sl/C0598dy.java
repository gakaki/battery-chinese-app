package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import android.util.Pair;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.amap.api.col.p1093sl.C0728it;
import com.amap.api.maps.AMapUtils;
import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.model.BaseHoleOptions;
import com.amap.api.maps.model.CircleHoleOptions;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.LatLngBounds;
import com.amap.api.maps.model.PolygonHoleOptions;
import com.amap.api.maps.utils.SpatialRelationUtil;
import com.autonavi.amap.api.mapcore.IGLMapState;
import com.autonavi.amap.mapcore.AbstractCameraUpdateMessage;
import com.autonavi.amap.mapcore.DPoint;
import com.autonavi.amap.mapcore.IPoint;
import com.autonavi.amap.mapcore.VirtualEarthProjection;
import com.autonavi.amap.mapcore.interfaces.IMapConfig;
import com.autonavi.base.amap.mapcore.AeUtil;
import com.autonavi.base.amap.mapcore.FPoint;
import com.autonavi.base.amap.mapcore.FileUtil;
import com.taobao.weex.p024ui.component.WXComponent;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dy */
/* JADX INFO: compiled from: Util.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0598dy {

    /* JADX INFO: renamed from: a */
    private static FPoint[] f711a = {FPoint.obtain(), FPoint.obtain(), FPoint.obtain(), FPoint.obtain()};

    /* JADX INFO: renamed from: b */
    private static List<Float> f712b = new ArrayList(4);

    /* JADX INFO: renamed from: c */
    private static List<Float> f713c = new ArrayList(4);

    /* JADX INFO: renamed from: d */
    private static int f714d = 0;

    /* JADX INFO: renamed from: a */
    private static double m1511a(double d, double d2, double d3, double d4, double d5, double d6) {
        return ((d3 - d) * (d6 - d2)) - ((d5 - d) * (d4 - d2));
    }

    /* JADX INFO: renamed from: a */
    public static void m1538a(Bitmap bitmap) {
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1541a(double d, double d2, double d3, double d4, double d5, double d6, double d7) {
        double d8 = d3 - d;
        double d9 = d7 - d6;
        double d10 = d4 - d2;
        double d11 = 180.0d - d5;
        double d12 = (d8 * d9) - (d10 * d11);
        if (d12 != 0.0d) {
            double d13 = d2 - d6;
            double d14 = d - d5;
            double d15 = ((d11 * d13) - (d9 * d14)) / d12;
            double d16 = ((d13 * d8) - (d14 * d10)) / d12;
            if (d15 >= 0.0d && d15 <= 1.0d && d16 >= 0.0d && d16 <= 1.0d) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m1522a(Context context, String str) {
        try {
            InputStream inputStreamOpen = C0592ds.m1478a(context).open(str);
            Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen);
            inputStreamOpen.close();
            return bitmapDecodeStream;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "Util", "fromAsset");
            m1540a(th);
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1539a(Drawable drawable) {
        if (drawable != null) {
            drawable.setCallback(null);
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m1536a(String str, Object obj) {
        return str + "=" + String.valueOf(obj);
    }

    /* JADX INFO: renamed from: a */
    public static float m1519a(IMapConfig iMapConfig, float f, float f2) {
        boolean z;
        if (iMapConfig != null) {
            boolean zIsAbroadEnable = iMapConfig.isAbroadEnable();
            z = iMapConfig.getAbroadState() != 1;
            z = zIsAbroadEnable;
        } else {
            z = false;
        }
        float f3 = f >= 0.0f ? f : 0.0f;
        if (z && z) {
            if (f3 > 40.0f) {
                return 40.0f;
            }
            return f3;
        }
        if (iMapConfig != null && iMapConfig.isTerrainEnable()) {
            if (f3 > 80.0f) {
                return 80.0f;
            }
            return f3;
        }
        if (f <= 40.0f) {
            return f3;
        }
        float f4 = f2 <= 15.0f ? 40 : f2 <= 16.0f ? 56 : f2 <= 17.0f ? 66 : f2 <= 18.0f ? 74 : f2 <= 18.0f ? 78 : 80;
        return f3 > f4 ? f4 : f3;
    }

    /* JADX INFO: renamed from: a */
    public static float m1518a(IMapConfig iMapConfig, float f) {
        if (iMapConfig != null) {
            if (f > iMapConfig.getMaxZoomLevel()) {
                return iMapConfig.getMaxZoomLevel();
            }
            return f < iMapConfig.getMinZoomLevel() ? iMapConfig.getMinZoomLevel() : f;
        }
        if (f > 20.0f) {
            return 20.0f;
        }
        if (f < 3.0f) {
            return 3.0f;
        }
        return f;
    }

    /* JADX INFO: renamed from: a */
    public static String m1537a(String... strArr) {
        StringBuilder sb = new StringBuilder();
        int i = 0;
        for (String str : strArr) {
            sb.append(str);
            if (i != strArr.length - 1) {
                sb.append(",");
            }
            i++;
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: a */
    public static int m1521a(Object[] objArr) {
        return Arrays.hashCode(objArr);
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m1523a(Bitmap bitmap, float f) {
        if (bitmap == null) {
            return null;
        }
        return Bitmap.createScaledBitmap(bitmap, (int) (bitmap.getWidth() * f), (int) (bitmap.getHeight() * f), true);
    }

    /* JADX INFO: renamed from: a */
    public static String m1532a(Context context) {
        File file = new File(FileUtil.getMapBaseStorage(context), AeUtil.ROOT_DATA_PATH_NAME);
        if (!file.exists()) {
            file.mkdir();
        }
        File file2 = new File(file.toString() + File.separator);
        if (!file2.exists()) {
            file2.mkdir();
        }
        return file.toString() + File.separator;
    }

    /* JADX INFO: renamed from: b */
    public static String m1560b(Context context) {
        return FileUtil.getMapBaseStorage(context) + File.separator + "data" + File.separator;
    }

    /* JADX INFO: renamed from: c */
    public static String m1568c(Context context) {
        String strM1532a = m1532a(context);
        if (strM1532a == null) {
            return null;
        }
        File file = new File(strM1532a, "VMAP2");
        if (!file.exists()) {
            file.mkdir();
        }
        return file.toString() + File.separator;
    }

    /* JADX INFO: renamed from: a */
    public static String m1531a(int i) {
        if (i < 1000) {
            return i + WXComponent.PROP_FS_MATCH_PARENT;
        }
        return (i / 1000) + "km";
    }

    /* JADX INFO: renamed from: d */
    public static boolean m1570d(Context context) {
        ConnectivityManager connectivityManager;
        NetworkInfo activeNetworkInfo;
        NetworkInfo.State state;
        return (context == null || (connectivityManager = (ConnectivityManager) context.getSystemService("connectivity")) == null || (activeNetworkInfo = connectivityManager.getActiveNetworkInfo()) == null || (state = activeNetworkInfo.getState()) == null || state == NetworkInfo.State.DISCONNECTED || state == NetworkInfo.State.DISCONNECTING) ? false : true;
    }

    /* JADX INFO: renamed from: a */
    public static String m1534a(InputStream inputStream) {
        try {
            return new String(m1567b(inputStream), "utf-8");
        } catch (Throwable th) {
            C0759jx.m2895c(th, "Util", "decodeAssetResData");
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static byte[] m1567b(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[2048];
        while (true) {
            int i = inputStream.read(bArr, 0, 2048);
            if (i != -1) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:102:0x00dc  */
    /* JADX WARN: Removed duplicated region for block: B:103:0x00de A[Catch: IOException -> 0x00e2, TRY_ENTER, TRY_LEAVE, TryCatch #19 {IOException -> 0x00e2, blocks: (B:103:0x00de, B:94:0x00cd), top: B:118:0x00bf }] */
    /* JADX WARN: Removed duplicated region for block: B:130:0x00c1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0081 A[Catch: IOException -> 0x00b4, TRY_ENTER, TRY_LEAVE, TryCatch #9 {IOException -> 0x00b4, blocks: (B:10:0x0026, B:16:0x0031, B:56:0x0081, B:47:0x0070, B:78:0x00b0, B:69:0x009f, B:62:0x0093, B:9:0x0023, B:40:0x0064), top: B:119:0x0008, inners: #0, #12, #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:78:0x00b0 A[Catch: IOException -> 0x00b4, TRY_ENTER, TRY_LEAVE, TryCatch #9 {IOException -> 0x00b4, blocks: (B:10:0x0026, B:16:0x0031, B:56:0x0081, B:47:0x0070, B:78:0x00b0, B:69:0x009f, B:62:0x0093, B:9:0x0023, B:40:0x0064), top: B:119:0x0008, inners: #0, #12, #14 }] */
    /* JADX WARN: Type inference failed for: r7v1, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r7v11, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r7v13, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r7v15, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r7v18 */
    /* JADX WARN: Type inference failed for: r7v21 */
    /* JADX WARN: Type inference failed for: r7v23 */
    /* JADX WARN: Type inference failed for: r7v24, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r7v25 */
    /* JADX WARN: Type inference failed for: r7v26 */
    /* JADX WARN: Type inference failed for: r7v27 */
    /* JADX WARN: Type inference failed for: r7v28 */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v9 */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String m1533a(File file) throws Throwable {
        ?? r7;
        FileInputStream fileInputStream;
        IOException e;
        ?? bufferedReader;
        FileNotFoundException e2;
        StringBuffer stringBuffer = new StringBuffer();
        FileInputStream fileInputStream2 = null;
        try {
        } catch (Throwable th) {
            th = th;
        }
        try {
            try {
                fileInputStream = new FileInputStream(file);
            } catch (IOException e3) {
                e3.printStackTrace();
                bufferedReader = e3;
            }
        } catch (FileNotFoundException e4) {
            fileInputStream = null;
            e2 = e4;
            bufferedReader = 0;
        } catch (IOException e5) {
            fileInputStream = null;
            e = e5;
            bufferedReader = 0;
        } catch (Throwable th2) {
            th = th2;
            r7 = 0;
            try {
                try {
                    if (fileInputStream2 == null) {
                        try {
                            fileInputStream2.close();
                        } catch (IOException e6) {
                            e6.printStackTrace();
                            if (r7 != 0) {
                                r7.close();
                            }
                            throw th;
                        }
                        if (r7 != 0) {
                            r7.close();
                        }
                    } else if (r7 != 0) {
                    }
                } catch (Throwable th3) {
                    if (r7 != 0) {
                        try {
                            r7.close();
                        } catch (IOException e7) {
                            e7.printStackTrace();
                        }
                    }
                    throw th3;
                }
            } catch (IOException e8) {
                e8.printStackTrace();
            }
            throw th;
        }
        try {
            bufferedReader = new BufferedReader(new InputStreamReader(fileInputStream, "utf-8"));
        } catch (FileNotFoundException e9) {
            e2 = e9;
            bufferedReader = 0;
        } catch (IOException e10) {
            e = e10;
            bufferedReader = 0;
        } catch (Throwable th4) {
            th = th4;
            file = null;
            fileInputStream2 = fileInputStream;
            r7 = file;
            if (fileInputStream2 == null) {
            }
            throw th;
        }
        while (true) {
            try {
                String line = bufferedReader.readLine();
                try {
                    if (line != null) {
                        stringBuffer.append(line);
                    } else {
                        try {
                            break;
                        } catch (IOException e11) {
                            e11.printStackTrace();
                            bufferedReader.close();
                            bufferedReader = bufferedReader;
                        }
                    }
                } finally {
                    try {
                        bufferedReader.close();
                    } catch (IOException e12) {
                        e12.printStackTrace();
                    }
                }
            } catch (FileNotFoundException e13) {
                e2 = e13;
                C0759jx.m2895c(e2, "Util", "readFile fileNotFound");
                e2.printStackTrace();
                if (fileInputStream != null) {
                    try {
                        try {
                            fileInputStream.close();
                            if (bufferedReader != 0) {
                                bufferedReader.close();
                            }
                        } catch (IOException e14) {
                            e14.printStackTrace();
                            if (bufferedReader != 0) {
                                bufferedReader.close();
                            }
                        }
                    } finally {
                    }
                } else if (bufferedReader != 0) {
                }
            } catch (IOException e15) {
                e = e15;
                C0759jx.m2895c(e, "Util", "readFile io");
                e.printStackTrace();
                try {
                    if (fileInputStream != null) {
                        try {
                            fileInputStream.close();
                            if (bufferedReader != 0) {
                                bufferedReader.close();
                            }
                        } catch (IOException e16) {
                            e16.printStackTrace();
                            if (bufferedReader != 0) {
                                bufferedReader.close();
                            }
                        }
                    } else if (bufferedReader != 0) {
                    }
                } finally {
                }
            }
            return stringBuffer.toString();
        }
        fileInputStream.close();
        bufferedReader.close();
        bufferedReader = bufferedReader;
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1549a(LatLng latLng, List<LatLng> list) throws Throwable {
        boolean z;
        List<LatLng> list2 = list;
        if (latLng == null || list2 == null) {
            return false;
        }
        double d = latLng.longitude;
        double d2 = latLng.latitude;
        double d3 = latLng.latitude;
        if (list.size() < 3) {
            return false;
        }
        if (list2.get(0).equals(list2.get(list.size() - 1))) {
            z = false;
        } else {
            list2.add(list2.get(0));
            z = true;
        }
        int i = 0;
        int i2 = 0;
        while (i < list.size() - 1) {
            try {
                double d4 = list2.get(i).longitude;
                double d5 = list2.get(i).latitude;
                int i3 = i + 1;
                double d6 = list2.get(i3).longitude;
                try {
                    double d7 = list2.get(i3).latitude;
                    double d8 = d3;
                    double d9 = d2;
                    double d10 = d;
                    if (m1562b(d, d2, d4, d5, d6, d7)) {
                        if (z) {
                            list.remove(list.size() - 1);
                        }
                        return true;
                    }
                    list2 = list;
                    if (Math.abs(d7 - d5) >= 1.0E-9d) {
                        if (m1562b(d4, d5, d10, d9, 180.0d, d8)) {
                            if (d5 > d7) {
                                i2++;
                            }
                        } else if (m1562b(d6, d7, d10, d9, 180.0d, d8)) {
                            if (d7 > d5) {
                                i2++;
                            }
                        } else if (m1541a(d4, d5, d6, d7, d10, d9, d8)) {
                            i2++;
                        }
                    }
                    i = i3;
                    d3 = d8;
                    d2 = d9;
                    d = d10;
                } catch (Throwable th) {
                    th = th;
                    list2 = list;
                    if (z) {
                        list2.remove(list.size() - 1);
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        }
        boolean z2 = i2 % 2 != 0;
        if (z) {
            list2.remove(list.size() - 1);
        }
        return z2;
    }

    /* JADX INFO: renamed from: b */
    private static boolean m1562b(double d, double d2, double d3, double d4, double d5, double d6) {
        return Math.abs(m1511a(d, d2, d3, d4, d5, d6)) < 1.0E-9d && (d - d3) * (d - d5) <= 0.0d && (d2 - d4) * (d2 - d6) <= 0.0d;
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1547a(BaseHoleOptions baseHoleOptions, LatLng latLng) {
        if (baseHoleOptions instanceof CircleHoleOptions) {
            CircleHoleOptions circleHoleOptions = (CircleHoleOptions) baseHoleOptions;
            LatLng center = circleHoleOptions.getCenter();
            return center != null && ((double) AMapUtils.calculateLineDistance(center, latLng)) <= circleHoleOptions.getRadius();
        }
        List<LatLng> points = ((PolygonHoleOptions) baseHoleOptions).getPoints();
        if (points == null || points.size() == 0) {
            return false;
        }
        return m1549a(latLng, points);
    }

    /* JADX INFO: renamed from: a */
    public static C0728it m1529a() {
        try {
            if (C0883x.f2758e == null) {
                C0883x.f2758e = new C0728it.a("3dmap", "10.0.700", C0883x.f2756c).m2649a(new String[]{"com.amap.api.maps", "com.amap.api.mapcore", "com.autonavi.amap.mapcore", "com.autonavi.amap", "com.autonavi.ae", "com.autonavi.base", "com.autonavi.patch", "com.amap.api.3dmap.admic", "com.amap.api.trace", "com.amap.api.trace.core"}).m2647a("10.0.700").m2650a();
            }
            return C0883x.f2758e;
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: c */
    private static void m1569c(View view) {
        int i = 0;
        if (!(view instanceof ViewGroup)) {
            if (view instanceof TextView) {
                ((TextView) view).setHorizontallyScrolling(false);
            }
        } else {
            while (true) {
                ViewGroup viewGroup = (ViewGroup) view;
                if (i >= viewGroup.getChildCount()) {
                    return;
                }
                m1569c(viewGroup.getChildAt(i));
                i++;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m1524a(View view) {
        try {
            m1569c(view);
            view.destroyDrawingCache();
            view.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
            view.layout(0, 0, view.getMeasuredWidth(), view.getMeasuredHeight());
            Bitmap drawingCache = view.getDrawingCache();
            if (drawingCache != null) {
                return drawingCache.copy(Bitmap.Config.ARGB_8888, false);
            }
            return null;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "Utils", "getBitmapFromView");
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static DPoint m1530a(LatLng latLng) {
        double d = (latLng.longitude / 360.0d) + 0.5d;
        double dSin = Math.sin(Math.toRadians(latLng.latitude));
        return DPoint.obtain(d * 1.0d, (((Math.log((dSin + 1.0d) / (1.0d - dSin)) * 0.5d) / (-6.283185307179586d)) + 0.5d) * 1.0d);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1546a(Rect rect, int i, int i2) {
        return rect.contains(i, i2);
    }

    /* JADX INFO: renamed from: a */
    public static Pair<Float, IPoint> m1527a(AbstractCameraUpdateMessage abstractCameraUpdateMessage, IMapConfig iMapConfig) {
        return m1528a(iMapConfig, Math.max(abstractCameraUpdateMessage.paddingLeft, 1), Math.max(abstractCameraUpdateMessage.paddingRight, 1), Math.max(abstractCameraUpdateMessage.paddingTop, 1), Math.max(abstractCameraUpdateMessage.paddingBottom, 1), abstractCameraUpdateMessage.bounds, abstractCameraUpdateMessage.width, abstractCameraUpdateMessage.height);
    }

    /* JADX INFO: renamed from: a */
    public static Pair<Float, IPoint> m1528a(IMapConfig iMapConfig, int i, int i2, int i3, int i4, LatLngBounds latLngBounds, int i5, int i6) {
        int i7;
        float f;
        float f2;
        int i8;
        if (latLngBounds == null || latLngBounds.northeast == null || latLngBounds.southwest == null || iMapConfig == null) {
            return null;
        }
        Point pointLatLongToPixels = VirtualEarthProjection.latLongToPixels(latLngBounds.northeast.latitude, latLngBounds.northeast.longitude, 20);
        Point pointLatLongToPixels2 = VirtualEarthProjection.latLongToPixels(latLngBounds.southwest.latitude, latLngBounds.southwest.longitude, 20);
        int i9 = pointLatLongToPixels.x - pointLatLongToPixels2.x;
        int i10 = pointLatLongToPixels2.y - pointLatLongToPixels.y;
        int i11 = i5 - (i + i2);
        int i12 = i6 - (i3 + i4);
        if (i9 < 0 && i10 < 0) {
            return null;
        }
        int i13 = i9 <= 0 ? 1 : i9;
        int i14 = i10 <= 0 ? 1 : i10;
        Pair<Float, Boolean> pairM1559b = m1559b(iMapConfig, pointLatLongToPixels.x, pointLatLongToPixels.y, pointLatLongToPixels2.x, pointLatLongToPixels2.y, i11 <= 0 ? 1 : i11, i12 <= 0 ? 1 : i12);
        float fFloatValue = ((Float) pairM1559b.first).floatValue();
        boolean zBooleanValue = ((Boolean) pairM1559b.second).booleanValue();
        float fM1513a = m1513a(iMapConfig.getMapZoomScale(), fFloatValue, i13);
        float fM1513a2 = m1513a(iMapConfig.getMapZoomScale(), fFloatValue, i14);
        if (fFloatValue >= iMapConfig.getMaxZoomLevel()) {
            i7 = (int) (pointLatLongToPixels2.x + ((((i2 - i) + fM1513a) * i13) / (fM1513a * 2.0f)));
            i8 = pointLatLongToPixels.y;
        } else if (zBooleanValue) {
            i7 = (int) (pointLatLongToPixels2.x + ((((i5 / 2) - i) / fM1513a) * i13));
            i8 = pointLatLongToPixels.y;
        } else {
            i7 = (int) (pointLatLongToPixels2.x + ((((i2 - i) + fM1513a) * i13) / (fM1513a * 2.0f)));
            f = pointLatLongToPixels.y;
            f2 = (((i6 / 2) - i3) / fM1513a2) * i14;
            return new Pair<>(Float.valueOf(fFloatValue), IPoint.obtain((int) (i7 + m1514a(iMapConfig.getMapZoomScale(), fFloatValue, iMapConfig.getAnchorX() - (iMapConfig.getMapWidth() >> 1))), (int) (((int) (f + f2)) + m1514a(iMapConfig.getMapZoomScale(), fFloatValue, iMapConfig.getAnchorY() - (iMapConfig.getMapHeight() >> 1)))));
        }
        f = i8;
        f2 = (((i4 - i3) + fM1513a2) * i14) / (fM1513a2 * 2.0f);
        return new Pair<>(Float.valueOf(fFloatValue), IPoint.obtain((int) (i7 + m1514a(iMapConfig.getMapZoomScale(), fFloatValue, iMapConfig.getAnchorX() - (iMapConfig.getMapWidth() >> 1))), (int) (((int) (f + f2)) + m1514a(iMapConfig.getMapZoomScale(), fFloatValue, iMapConfig.getAnchorY() - (iMapConfig.getMapHeight() >> 1)))));
    }

    /* JADX INFO: renamed from: a */
    private static double m1512a(float f, double d, double d2) {
        double d3 = f;
        Double.isNaN(d3);
        return 20.0d - (Math.log(d2 / (d * d3)) / Math.log(2.0d));
    }

    /* JADX INFO: renamed from: a */
    private static float m1513a(float f, float f2, double d) {
        double dPow = Math.pow(2.0d, 20.0f - f2);
        double d2 = f;
        Double.isNaN(d2);
        return (float) (d / (dPow * d2));
    }

    /* JADX INFO: renamed from: a */
    private static float m1514a(float f, float f2, float f3) {
        double d = f3;
        double dPow = Math.pow(2.0d, 20.0f - f2);
        Double.isNaN(d);
        double d2 = f;
        Double.isNaN(d2);
        return (float) (d * dPow * d2);
    }

    /* JADX INFO: renamed from: b */
    private static Pair<Float, Boolean> m1559b(IMapConfig iMapConfig, int i, int i2, int i3, int i4, int i5, int i6) {
        float fMin;
        iMapConfig.getSZ();
        if (i == i3 && i2 == i4) {
            fMin = iMapConfig.getMaxZoomLevel();
        } else {
            float fM1512a = (float) m1512a(iMapConfig.getMapZoomScale(), i6, Math.abs(i4 - i2));
            float fM1512a2 = (float) m1512a(iMapConfig.getMapZoomScale(), i5, Math.abs(i3 - i));
            float fMin2 = Math.min(fM1512a2, fM1512a);
            z = fMin2 == fM1512a2;
            fMin = Math.min(iMapConfig.getMaxZoomLevel(), Math.max(iMapConfig.getMinZoomLevel(), fMin2));
        }
        return new Pair<>(Float.valueOf(fMin), Boolean.valueOf(z));
    }

    /* JADX INFO: renamed from: a */
    public static float m1520a(IMapConfig iMapConfig, int i, int i2, int i3, int i4, int i5, int i6) {
        float sz = iMapConfig.getSZ();
        if (i == i3 || i2 == i4) {
            return sz;
        }
        return Math.max((float) m1512a(iMapConfig.getMapZoomScale(), i5, Math.abs(i3 - i)), (float) m1512a(iMapConfig.getMapZoomScale(), i6, Math.abs(i4 - i2)));
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1545a(int i, int i2) {
        if (i > 0 && i2 > 0) {
            return true;
        }
        Log.w("3dmap", "the map must have a size");
        return false;
    }

    /* JADX INFO: renamed from: a */
    public static float m1515a(IGLMapState iGLMapState, int i, int i2, double d, double d2, int i3) {
        IPoint iPointObtain = IPoint.obtain();
        VirtualEarthProjection.latLongToPixels(d, d2, 20, iPointObtain);
        float fM1516a = m1516a(iGLMapState, i, i2, iPointObtain.x, iPointObtain.y, i3);
        iPointObtain.recycle();
        return fM1516a;
    }

    /* JADX INFO: renamed from: a */
    private static float m1516a(IGLMapState iGLMapState, int i, int i2, int i3, int i4, int i5) {
        if (iGLMapState != null) {
            return iGLMapState.calculateMapZoomer(i, i2, i3, i4, i5);
        }
        return 3.0f;
    }

    /* JADX INFO: renamed from: a */
    public static synchronized int[] m1557a(int i, int i2, int i3, int i4, IMapConfig iMapConfig, IGLMapState iGLMapState, int i5, int i6) {
        int mapWidth;
        int mapHeight;
        mapWidth = iMapConfig.getMapWidth();
        mapHeight = iMapConfig.getMapHeight();
        return new int[]{(int) Math.max(i3 + m1514a(iMapConfig.getMapZoomScale(), iGLMapState.getMapZoomer(), iMapConfig.getAnchorX()), Math.min(i5, i - m1514a(iMapConfig.getMapZoomScale(), iGLMapState.getMapZoomer(), mapWidth - r3))), (int) Math.max(i2 + m1514a(iMapConfig.getMapZoomScale(), iGLMapState.getMapZoomer(), iMapConfig.getAnchorY()), Math.min(i6, i4 - m1514a(iMapConfig.getMapZoomScale(), iGLMapState.getMapZoomer(), mapHeight - r4)))};
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m1555a(byte[] bArr, int i) {
        return m1556a(bArr, i, i, true);
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m1556a(byte[] bArr, int i, int i2, boolean z) {
        try {
            Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArr, 0, bArr.length);
            Bitmap bitmapCopy = bitmapDecodeByteArray.copy(bitmapDecodeByteArray.getConfig(), true);
            int width = bitmapDecodeByteArray.getWidth();
            int height = bitmapDecodeByteArray.getHeight();
            for (int i3 = 0; i3 < width; i3++) {
                for (int i4 = 0; i4 < height; i4++) {
                    if (i3 != 0 && i4 != 0) {
                        bitmapCopy.setPixel(i3, i4, i);
                    } else if (!z) {
                        bitmapCopy.setPixel(i3, i4, i2);
                    }
                }
            }
            byte[] bArrM1566b = m1566b(bitmapCopy);
            if (bArrM1566b == null) {
                bArrM1566b = bArr;
            }
            m1538a(bitmapCopy);
            m1538a(bitmapDecodeByteArray);
            return bArrM1566b;
        } catch (Throwable th) {
            th.printStackTrace();
            return bArr;
        }
    }

    /* JADX INFO: renamed from: b */
    private static byte[] m1566b(Bitmap bitmap) {
        ByteArrayOutputStream byteArrayOutputStream;
        try {
            byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                bitmap.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th) {
                    th.printStackTrace();
                }
                return byteArray;
            } catch (Throwable unused) {
                if (byteArrayOutputStream != null) {
                    try {
                        byteArrayOutputStream.close();
                    } catch (Throwable th2) {
                        th2.printStackTrace();
                    }
                }
                return null;
            }
        } catch (Throwable unused2) {
            byteArrayOutputStream = null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1551a(List<BaseHoleOptions> list, PolygonHoleOptions polygonHoleOptions) {
        boolean zM1563b = false;
        for (int i = 0; i < list.size(); i++) {
            BaseHoleOptions baseHoleOptions = list.get(i);
            if (baseHoleOptions instanceof PolygonHoleOptions) {
                zM1563b = m1552a(((PolygonHoleOptions) baseHoleOptions).getPoints(), polygonHoleOptions.getPoints());
                if (zM1563b) {
                    return true;
                }
            } else if (baseHoleOptions instanceof CircleHoleOptions) {
                zM1563b = m1563b(polygonHoleOptions.getPoints(), (CircleHoleOptions) baseHoleOptions);
                if (zM1563b) {
                    return true;
                }
            } else {
                continue;
            }
        }
        return zM1563b;
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1550a(List<BaseHoleOptions> list, CircleHoleOptions circleHoleOptions) {
        boolean zM1548a = false;
        for (int i = 0; i < list.size(); i++) {
            BaseHoleOptions baseHoleOptions = list.get(i);
            if (baseHoleOptions instanceof PolygonHoleOptions) {
                zM1548a = m1563b(((PolygonHoleOptions) baseHoleOptions).getPoints(), circleHoleOptions);
                if (zM1548a) {
                    return true;
                }
            } else if ((baseHoleOptions instanceof CircleHoleOptions) && (zM1548a = m1548a(circleHoleOptions, (CircleHoleOptions) baseHoleOptions))) {
                return true;
            }
        }
        return zM1548a;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1548a(CircleHoleOptions circleHoleOptions, CircleHoleOptions circleHoleOptions2) {
        try {
            return ((double) AMapUtils.calculateLineDistance(circleHoleOptions2.getCenter(), circleHoleOptions.getCenter())) < circleHoleOptions.getRadius() + circleHoleOptions2.getRadius();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "Util", "isPolygon2CircleIntersect");
            th.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: b */
    private static boolean m1563b(List<LatLng> list, CircleHoleOptions circleHoleOptions) {
        int i;
        try {
            ArrayList arrayList = new ArrayList();
            for (int i2 = 0; i2 < list.size(); i2++) {
                arrayList.add(list.get(i2));
            }
            arrayList.add(list.get(0));
            ArrayList arrayList2 = new ArrayList();
            int i3 = 0;
            while (i3 < arrayList.size() && (i = i3 + 1) < arrayList.size()) {
                if (circleHoleOptions.getRadius() < AMapUtils.calculateLineDistance(circleHoleOptions.getCenter(), (LatLng) arrayList.get(i3)) && circleHoleOptions.getRadius() < AMapUtils.calculateLineDistance(circleHoleOptions.getCenter(), (LatLng) arrayList.get(i))) {
                    arrayList2.clear();
                    arrayList2.add(arrayList.get(i3));
                    arrayList2.add(arrayList.get(i));
                    if (circleHoleOptions.getRadius() >= AMapUtils.calculateLineDistance(circleHoleOptions.getCenter(), (LatLng) SpatialRelationUtil.calShortestDistancePoint(arrayList2, circleHoleOptions.getCenter()).second)) {
                        return true;
                    }
                    i3 = i;
                }
                return true;
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "Util", "isPolygon2CircleIntersect");
            th.printStackTrace();
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1552a(List<LatLng> list, List<LatLng> list2) {
        for (int i = 0; i < list2.size(); i++) {
            try {
                if (m1549a(list2.get(i), list)) {
                    return true;
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "Util", "isPolygon2PolygonIntersect");
                th.printStackTrace();
                return false;
            }
        }
        for (int i2 = 0; i2 < list.size(); i2++) {
            if (m1549a(list.get(i2), list2)) {
                return true;
            }
        }
        return m1565b(list, list2);
    }

    /* JADX INFO: renamed from: b */
    private static boolean m1565b(List<LatLng> list, List<LatLng> list2) {
        int i;
        int i2;
        int i3 = 0;
        while (i3 < list.size() && (i = i3 + 1) < list.size()) {
            try {
                int i4 = 0;
                while (i4 < list2.size() && (i2 = i4 + 1) < list2.size()) {
                    boolean zM1480a = C0593dt.m1480a(list.get(i3), list.get(i), list2.get(i4), list2.get(i2));
                    if (zM1480a) {
                        return zM1480a;
                    }
                    i4 = i2;
                }
                i3 = i;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "Util", "isSegmentsIntersect");
                th.printStackTrace();
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: e */
    public static boolean m1571e(Context context) {
        File file = new File(m1560b(context));
        if (file.exists()) {
            return FileUtil.deleteFile(file);
        }
        return true;
    }

    /* JADX INFO: renamed from: a */
    public static float m1517a(DPoint dPoint, DPoint dPoint2) {
        if (dPoint == null || dPoint2 == null) {
            return 0.0f;
        }
        double d = dPoint.f3974x;
        double d2 = dPoint2.f3974x;
        return (float) ((Math.atan2(dPoint2.f3975y - dPoint.f3975y, d2 - d) / 3.141592653589793d) * 180.0d);
    }

    /* JADX INFO: renamed from: b */
    public static boolean m1564b(List<LatLng> list, PolygonHoleOptions polygonHoleOptions) {
        boolean z = false;
        if (list == null || polygonHoleOptions == null) {
            return false;
        }
        try {
            List<LatLng> points = polygonHoleOptions.getPoints();
            boolean zM1549a = false;
            for (int i = 0; i < points.size(); i++) {
                try {
                    zM1549a = m1549a(points.get(i), list);
                    if (!zM1549a) {
                        return zM1549a;
                    }
                } catch (Throwable th) {
                    th = th;
                    z = zM1549a;
                    C0759jx.m2895c(th, "PolygonDelegateImp", "isPolygonInPolygon");
                    th.printStackTrace();
                    return z;
                }
            }
            return zM1549a;
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1553a(List<LatLng> list, List<BaseHoleOptions> list2, CircleHoleOptions circleHoleOptions) {
        try {
            if (m1563b(list, circleHoleOptions)) {
                return false;
            }
            return m1554a(list, list2, circleHoleOptions.getCenter());
        } catch (Throwable th) {
            C0759jx.m2895c(th, "PolygonDelegateImp", "isCircleInPolygon");
            th.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1554a(List<LatLng> list, List<BaseHoleOptions> list2, LatLng latLng) throws RemoteException {
        if (latLng == null) {
            return false;
        }
        if (list2 != null) {
            try {
                if (list2.size() > 0) {
                    Iterator<BaseHoleOptions> it = list2.iterator();
                    while (it.hasNext()) {
                        if (m1547a(it.next(), latLng)) {
                            return false;
                        }
                    }
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "PolygonDelegateImp", "contains");
                th.printStackTrace();
                return false;
            }
        }
        return m1549a(latLng, list);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1544a(double d, LatLng latLng, List<BaseHoleOptions> list, PolygonHoleOptions polygonHoleOptions) {
        boolean zM1543a = true;
        try {
            List<LatLng> points = polygonHoleOptions.getPoints();
            for (int i = 0; i < points.size() && (zM1543a = m1543a(d, latLng, list, points.get(i))); i++) {
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "CircleDelegateImp", "isPolygonInCircle");
            th.printStackTrace();
        }
        return zM1543a;
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1542a(double d, LatLng latLng, CircleHoleOptions circleHoleOptions) {
        try {
            return ((double) AMapUtils.calculateLineDistance(circleHoleOptions.getCenter(), latLng)) <= d - circleHoleOptions.getRadius();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "CircleDelegateImp", "isCircleInCircle");
            th.printStackTrace();
            return true;
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1543a(double d, LatLng latLng, List<BaseHoleOptions> list, LatLng latLng2) throws RemoteException {
        if (list != null && list.size() > 0) {
            Iterator<BaseHoleOptions> it = list.iterator();
            while (it.hasNext()) {
                if (m1547a(it.next(), latLng2)) {
                    return false;
                }
            }
        }
        return d >= ((double) AMapUtils.calculateLineDistance(latLng, latLng2));
    }

    /* JADX INFO: renamed from: a */
    public static void m1540a(Throwable th) {
        try {
            if (MapsInitializer.getExceptionLogger() != null) {
                MapsInitializer.getExceptionLogger().onException(th);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m1535a(String str) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        try {
            Uri uri = Uri.parse(str);
            if (uri.getAuthority() != null && uri.getAuthority().startsWith("dualstack-")) {
                return str;
            }
            if (uri.getAuthority() != null && uri.getAuthority().startsWith("restsdk.amap.com")) {
                return uri.buildUpon().authority("dualstack-arestapi.amap.com").build().toString();
            }
            return uri.buildUpon().authority("dualstack-" + uri.getAuthority()).build().toString();
        } catch (Throwable unused) {
            return str;
        }
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m1525a(int[] iArr, int i, int i2) {
        return m1526a(iArr, i, i2, false);
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m1526a(int[] iArr, int i, int i2, boolean z) {
        try {
            int[] iArr2 = new int[iArr.length];
            for (int i3 = 0; i3 < i2; i3++) {
                for (int i4 = 0; i4 < i; i4++) {
                    int i5 = (i3 * i) + i4;
                    int i6 = iArr[i5];
                    int i7 = (i6 & (-16711936)) | ((i6 << 16) & 16711680) | ((i6 >> 16) & 255);
                    if (z) {
                        iArr2[(((i2 - i3) - 1) * i) + i4] = i7;
                    } else {
                        iArr2[i5] = i7;
                    }
                }
            }
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
            bitmapCreateBitmap.setPixels(iArr2, 0, i, 0, 0, i, i2);
            return bitmapCreateBitmap;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "Util", "rgbaToArgb");
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m1561b(View view) {
        StringBuilder sb = new StringBuilder();
        if (view != null) {
            try {
                if (view instanceof TextView) {
                    sb = new StringBuilder(((TextView) view).getText().toString());
                }
                if (view instanceof ViewGroup) {
                    int childCount = ((ViewGroup) view).getChildCount();
                    for (int i = 0; i < childCount; i++) {
                        String strM1561b = m1561b(((ViewGroup) view).getChildAt(i));
                        if (!TextUtils.isEmpty(strM1561b)) {
                            sb.append("--");
                            sb.append(strM1561b);
                        }
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: b */
    public static synchronized int m1558b() {
        int i = f714d + 1;
        f714d = i;
        if (i == Integer.MAX_VALUE) {
            f714d = 0;
        }
        return f714d;
    }
}
