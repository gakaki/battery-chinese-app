package io.dcloud.js.camera;

import android.hardware.Camera;
import com.taobao.weex.common.Constants;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
class a {
    protected static int e = 501;
    protected static int f = 502;
    protected static int g = 5011;
    List a = null;
    List b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    List f711c = null;
    int d;

    /* JADX INFO: renamed from: io.dcloud.js.camera.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    static class C0132a {
        String a;
        String b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        String f712c;
        int d;
        boolean e = true;
        int f = 0;
        JSONObject g = null;
        boolean h = false;

        C0132a() {
        }

        public String a() {
            return this.a;
        }

        public int b() {
            return this.f;
        }
    }

    a(int i) {
        this.d = i;
    }

    private String[] d() {
        List list = this.b;
        String[] strArrA = list != null ? a(list) : null;
        return strArrA == null ? new String[]{"['jpg']", "['mp4']"} : strArrA;
    }

    protected String a() {
        String[] strArrD = d();
        return StringUtil.format("(function(){return{supportedImageResolutions : %s,supportedVideoResolutions : %s,supportedImageFormats : %s,supportedVideoFormats : %s};})();", c(), e(), strArrD[0], strArrD[1]);
    }

    public void b() {
        Camera cameraOpen;
        try {
            if (this.d != 2 || DeviceInfo.sDeviceSdkVer < 9) {
                cameraOpen = null;
            } else {
                for (int i = 0; i < Camera.getNumberOfCameras(); i++) {
                    Camera.CameraInfo cameraInfo = new Camera.CameraInfo();
                    Camera.getCameraInfo(i, cameraInfo);
                    if (cameraInfo.facing == 1) {
                        cameraOpen = Camera.open(i);
                        break;
                    }
                }
                cameraOpen = null;
            }
            if (cameraOpen == null) {
                cameraOpen = Camera.open();
            }
            if (DeviceInfo.sDeviceSdkVer >= 11) {
                this.a = cameraOpen.getParameters().getSupportedVideoSizes();
            }
            this.f711c = cameraOpen.getParameters().getSupportedPictureSizes();
            if (DeviceInfo.sDeviceSdkVer >= 8) {
                this.b = cameraOpen.getParameters().getSupportedPictureFormats();
            }
            cameraOpen.release();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private String c() {
        List list = this.f711c;
        return list != null ? b(list) : "[]";
    }

    private String e() {
        List list = this.a;
        return (list == null || DeviceInfo.sDeviceSdkVer < 11) ? "[]" : b(list);
    }

    private String[] a(List list) {
        return new String[]{"['jpg']", "['mp4']"};
    }

    static C0132a a(String str, boolean z) {
        JSONObject jSONObject;
        C0132a c0132a = new C0132a();
        if (str != null) {
            try {
                jSONObject = new JSONObject(str);
            } catch (JSONException unused) {
                jSONObject = null;
            }
            c0132a.b = JSONUtil.getString(jSONObject, "resolution");
            String string = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_FILENAME);
            JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_FORMAT);
            String str2 = z ? "jpg" : "mp4";
            c0132a.f712c = str2;
            c0132a.a = PdrUtil.getDefaultPrivateDocPath(string, str2);
            c0132a.d = JSONUtil.getInt(jSONObject, "index");
            if (jSONObject != null && jSONObject.has("optimize")) {
                c0132a.e = JSONUtil.getBoolean(jSONObject, "optimize");
            }
            if (jSONObject != null && jSONObject.has("videoMaximumDuration")) {
                c0132a.f = JSONUtil.getInt(jSONObject, "videoMaximumDuration");
            }
            if (jSONObject != null && jSONObject.has("crop")) {
                c0132a.g = jSONObject.optJSONObject("crop");
            }
            if (!z) {
                if (jSONObject != null && jSONObject.has("videoCompress")) {
                    c0132a.h = jSONObject.optBoolean("videoCompress", false);
                }
            } else if (jSONObject != null && jSONObject.has("sizeType")) {
                String strOptString = jSONObject.optString("sizeType");
                if (strOptString.contains(Constants.Value.ORIGINAL) && strOptString.contains("compressed")) {
                    c0132a.h = true;
                } else {
                    c0132a.h = !strOptString.contains(Constants.Value.ORIGINAL);
                }
            }
        }
        return c0132a;
    }

    private String b(List list) {
        int size = list.size();
        if (size <= 1) {
            return "[]";
        }
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        for (int i = 0; i < size; i++) {
            stringBuffer.append("'" + ((Camera.Size) list.get(i)).width + "*" + ((Camera.Size) list.get(i)).height + "'");
            if (i != size - 1) {
                stringBuffer.append(",");
            }
        }
        stringBuffer.append(Operators.ARRAY_END_STR);
        return stringBuffer.toString();
    }
}
