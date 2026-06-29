package io.dcloud.p036e.p038c.p039h;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.text.TextUtils;
import androidx.core.text.HtmlCompat;
import com.alibaba.fastjson.asm.Opcodes;
import com.facebook.imagepipeline.transcoder.JpegTranscoderUtils;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.ThreadPool;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;
import org.json.JSONObject;
import org.mozilla.universalchardet.prober.CharsetProber;
import org.mozilla.universalchardet.prober.HebrewProber;

/* JADX INFO: renamed from: io.dcloud.e.c.h.e */
/* JADX INFO: loaded from: classes2.dex */
public class C2073e {

    /* JADX INFO: renamed from: a */
    private static boolean f5553a = false;

    /* JADX INFO: renamed from: b */
    private static boolean f5554b = false;

    /* JADX INFO: renamed from: a */
    public static void m5799a(final Context context) {
        ThreadPool.self().addThreadTask(new Runnable() { // from class: io.dcloud.e.c.h.e$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                C2073e.m5803c(context);
            }
        }, true);
    }

    /* JADX INFO: renamed from: b */
    private static String m5801b(Context context) {
        try {
            String[] list = context.getAssets().list("");
            ArrayList arrayList = new ArrayList();
            if (list != null) {
                for (String str : list) {
                    if (!str.startsWith(AbsoluteConst.XML_APPS) && !str.equals("data") && !str.startsWith("uni-js") && !str.startsWith("fonts") && !str.startsWith("dcloud") && !str.startsWith("supplierconfig") && !str.startsWith("amap_") && !str.startsWith("location_") && !str.startsWith("map_") && !str.endsWith(".png") && !str.endsWith(".xml")) {
                        arrayList.add(str);
                        if (!f5554b) {
                            f5554b = m5800a(str);
                        }
                    }
                }
            }
            return TextUtils.join(",", arrayList);
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public static /* synthetic */ void m5803c(Context context) {
        HashMap map = new HashMap();
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            String str = packageInfo.versionName;
            if (C1955SP.getBundleData(context, "pdr", "vc").equals(str)) {
                return;
            }
            ApplicationInfo applicationInfo = packageInfo.applicationInfo;
            map.put("man", applicationInfo.name);
            map.put("ran", applicationInfo.className);
            map.put("sofs", m5798a(applicationInfo));
            map.put("afs", m5801b(context));
            map.put("isjg", f5553a | f5554b ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            C1955SP.setBundleData(context, "pdr", "vc", str);
            C1955SP.setBundleData(context, "pdr", "packdata", new JSONObject(map).toString());
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m5798a(ApplicationInfo applicationInfo) {
        File file = new File(applicationInfo.nativeLibraryDir);
        if (!file.isDirectory()) {
            return "";
        }
        File[] fileArrListFiles = file.listFiles();
        ArrayList arrayList = new ArrayList();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                String name = file2.getName();
                if (!name.startsWith("libweex") && !name.startsWith("libc++_") && !name.startsWith("libimage") && !name.startsWith("libnative-imagetranscoder") && !name.startsWith("libbreakpad-core") && !name.startsWith("libneonui_shared") && !name.startsWith("libgifimage") && !name.startsWith("libpl_droidsonroids_gif") && !name.startsWith("libnative-filters") && !name.startsWith("libAMapSDK")) {
                    arrayList.add(name);
                    if (!f5553a) {
                        f5553a = m5802b(name);
                    }
                }
            }
        }
        return TextUtils.join(",", arrayList);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX INFO: renamed from: b */
    private static boolean m5802b(String str) {
        str.hashCode();
        str.hashCode();
        byte b = -1;
        switch (str.hashCode()) {
            case -2134158120:
                if (str.equals("libuusafe.so")) {
                    b = 0;
                }
                break;
            case -2018608874:
                if (str.equals("libijmDataEncryption.so")) {
                    b = 1;
                }
                break;
            case -1985752059:
                if (str.equals("libashield.so")) {
                    b = 2;
                }
                break;
            case -1984868023:
                if (str.equals("libkwscmm.so")) {
                    b = 3;
                }
                break;
            case -1865052775:
                if (str.equals("libkwscr.so")) {
                    b = 4;
                }
                break;
            case -1827573641:
                if (str.equals("libsecenh.so")) {
                    b = 5;
                }
                break;
            case -1818427804:
                if (str.equals("libsecexe.so")) {
                    b = 6;
                }
                break;
            case -1815798633:
                if (str.equals("libexecv3.so")) {
                    b = 7;
                }
                break;
            case -1755954320:
                if (str.equals("libapktoolplus_jiagu.so")) {
                    b = 8;
                }
                break;
            case -1673317148:
                if (str.equals("libxloader.so")) {
                    b = 9;
                }
                break;
            case -1645444250:
                if (str.equals("libdemolishdata.so")) {
                    b = 10;
                }
                break;
            case -1627800481:
                if (str.equals("libshell.so")) {
                    b = 11;
                }
                break;
            case -1580880316:
                if (str.equals("libgeiri-x86.so")) {
                    b = 12;
                }
                break;
            case -1530914335:
                if (str.equals("libkwslinker.so")) {
                    b = 13;
                }
                break;
            case -1496547210:
                if (str.equals("libzuma.so")) {
                    b = 14;
                }
                break;
            case -1461833317:
                if (str.equals("OPPOProtect.so")) {
                    b = 15;
                }
                break;
            case -1390166100:
                if (str.equals("libchaosvmp.so")) {
                    b = 16;
                }
                break;
            case -1322457268:
                if (str.equals("libSafeManageService.so")) {
                    b = 17;
                }
                break;
            case -1236264417:
                if (str.equals("libvdog.so")) {
                    b = 18;
                }
                break;
            case -1222315281:
                if (str.equals("libjiagu_ls.so")) {
                    b = 19;
                }
                break;
            case -1142792868:
                if (str.equals("libprotectClass.so")) {
                    b = 20;
                }
                break;
            case -1090990197:
                if (str.equals("libuusafe.jar.so")) {
                    b = 21;
                }
                break;
            case -1042237095:
                if (str.equals("libjgdtc.so")) {
                    b = 22;
                }
                break;
            case -1032518224:
                if (str.equals("libpreverify1.so")) {
                    b = 23;
                }
                break;
            case -1025535434:
                if (str.equals("libtosprotection.x86.so")) {
                    b = 24;
                }
                break;
            case -971296287:
                if (str.equals("librsprotect.so")) {
                    b = 25;
                }
                break;
            case -839517943:
                if (str.equals("kdpdata.so")) {
                    b = 26;
                }
                break;
            case -801661360:
                if (str.equals("libdemolish.so")) {
                    b = 27;
                }
                break;
            case -776414063:
                if (str.equals("libhdog.so")) {
                    b = 28;
                }
                break;
            case -716134127:
                if (str.equals("libbaiduprotect.so")) {
                    b = 29;
                }
                break;
            case -500661150:
                if (str.equals("libSecShell_art.so")) {
                    b = 30;
                }
                break;
            case -364172656:
                if (str.equals("libmogosec_dex.so")) {
                    b = 31;
                }
                break;
            case -355300191:
                if (str.equals("libSecShel1.so")) {
                    b = HebrewProber.SPACE;
                }
                break;
            case -353542522:
                if (str.equals("libSecShell.so")) {
                    b = 33;
                }
                break;
            case -341704342:
                if (str.equals("libDexHelper.so")) {
                    b = 34;
                }
                break;
            case -212159630:
                if (str.equals("libBugly-yaq.so")) {
                    b = 35;
                }
                break;
            case -139075217:
                if (str.equals("libshell-super.2019.so")) {
                    b = 36;
                }
                break;
            case -97837887:
                if (str.equals("libxgVipSecurity.so")) {
                    b = 37;
                }
                break;
            case -42102419:
                if (str.equals("libbaiduprotect_art.so")) {
                    b = 38;
                }
                break;
            case -31461491:
                if (str.equals("libddog.so")) {
                    b = 39;
                }
                break;
            case -23531543:
                if (str.equals("libreincp_x86.so")) {
                    b = 40;
                }
                break;
            case 26379962:
                if (str.equals("libshellx-super.2021.so")) {
                    b = 41;
                }
                break;
            case 45417304:
                if (str.equals("libapssec.so")) {
                    b = 42;
                }
                break;
            case 160098941:
                if (str.equals("libomesStdSco.so")) {
                    b = 43;
                }
                break;
            case 274614037:
                if (str.equals("libnesec.so")) {
                    b = 44;
                }
                break;
            case 284229221:
                if (str.equals("DexHelper.so")) {
                    b = 45;
                }
                break;
            case 287292665:
                if (str.equals("libnqshield.so")) {
                    b = 46;
                }
                break;
            case 488367136:
                if (str.equals("libashieldAdapter.so")) {
                    b = 47;
                }
                break;
            case 560956794:
                if (str.equals("libbaiduprotect_x86.so")) {
                    b = 48;
                }
                break;
            case 578150281:
                if (str.equals("libitsec.so")) {
                    b = 49;
                }
                break;
            case 584784501:
                if (str.equals("OPPOProtect2019.so")) {
                    b = 50;
                }
                break;
            case 594853830:
                if (str.equals("ibvirbox32.so")) {
                    b = 51;
                }
                break;
            case 597437074:
                if (str.equals("libAPKProtect.so")) {
                    b = 52;
                }
                break;
            case 611072698:
                if (str.equals("libtosprotection.armeabi-v7a.so")) {
                    b = 53;
                }
                break;
            case 635413279:
                if (str.equals("libjiagu.so")) {
                    b = 54;
                }
                break;
            case 685736589:
                if (str.equals("libgeiri.so")) {
                    b = 55;
                }
                break;
            case 705326479:
                if (str.equals("libuusafeempty.so")) {
                    b = 56;
                }
                break;
            case 737048669:
                if (str.equals("libenvid-ashield-sdk.so")) {
                    b = 57;
                }
                break;
            case 747858267:
                if (str.equals("libexecmain.so")) {
                    b = 58;
                }
                break;
            case 792950433:
                if (str.equals("libDexHelper-x86.so")) {
                    b = 59;
                }
                break;
            case 856042190:
                if (str.equals("libedog.so")) {
                    b = 60;
                }
                break;
            case 874097308:
                if (str.equals("libvenustech.so")) {
                    b = 61;
                }
                break;
            case 888370528:
                if (str.equals("libtup.so")) {
                    b = 62;
                }
                break;
            case 935811675:
                if (str.equals("libmogosecurity.so")) {
                    b = 63;
                }
                break;
            case 936746009:
                if (str.equals("libegis.so")) {
                    b = 64;
                }
                break;
            case 941666627:
                if (str.equals("libx3g.so")) {
                    b = 65;
                }
                break;
            case 1007652514:
                if (str.equals("libNSaferOnly.so")) {
                    b = 66;
                }
                break;
            case 1025443362:
                if (str.equals("libshel1x.so")) {
                    b = 67;
                }
                break;
            case 1049241474:
                if (str.equals("libzBugly-yaq.so")) {
                    b = 68;
                }
                break;
            case 1079931101:
                if (str.equals("libshellx.so")) {
                    b = 69;
                }
                break;
            case 1109914022:
                if (str.equals("libdSafeShell.so")) {
                    b = 70;
                }
                break;
            case 1182294592:
                if (str.equals("libcmvmp.so")) {
                    b = 71;
                }
                break;
            case 1245443399:
                if (str.equals("ibmogosecurity.so")) {
                    b = 72;
                }
                break;
            case 1257677568:
                if (str.equals("libreincp.so")) {
                    b = 73;
                }
                break;
            case 1275966198:
                if (str.equals("libmogosec_sodecrypt.so")) {
                    b = 74;
                }
                break;
            case 1324647711:
                if (str.equals("libfakejni.so")) {
                    b = 75;
                }
                break;
            case 1413289991:
                if (str.equals("libmobisec.so")) {
                    b = 76;
                }
                break;
            case 1419270836:
                if (str.equals("libexec.so")) {
                    b = 77;
                }
                break;
            case 1469742639:
                if (str.equals("libsgsecuritybody.so")) {
                    b = 78;
                }
                break;
            case 1580679069:
                if (str.equals("libbasec.so")) {
                    b = 79;
                }
                break;
            case 1615439237:
                if (str.equals("libsecmain.so")) {
                    b = 80;
                }
                break;
            case 1630403175:
                if (str.equals("libtprt.so")) {
                    b = 81;
                }
                break;
            case 1743545871:
                if (str.equals("libfdog.so")) {
                    b = 82;
                }
                break;
            case 1824193784:
                if (str.equals("libsgmain.so")) {
                    b = 83;
                }
                break;
            case 1831927323:
                if (str.equals("libvirbox64.so")) {
                    b = 84;
                }
                break;
            case 1938372896:
                if (str.equals("liblegudb.so")) {
                    b = 85;
                }
                break;
            case 1988818099:
                if (str.equals("libvenSec.so")) {
                    b = 86;
                }
                break;
            case 2084629453:
                if (str.equals("libtosprotection.armeabi.so")) {
                    b = 87;
                }
                break;
        }
        switch (b) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
            case 20:
            case 21:
            case 22:
            case 23:
            case 24:
            case 25:
            case 26:
            case 27:
            case 28:
            case 29:
            case 30:
            case 31:
            case 32:
            case 33:
            case 34:
            case 35:
            case 36:
            case 37:
            case 38:
            case 39:
            case 40:
            case 41:
            case 42:
            case 43:
            case 44:
            case 45:
            case 46:
            case 47:
            case 48:
            case 49:
            case 50:
            case 51:
            case 52:
            case 53:
            case 54:
            case Opcodes.LSTORE /* 55 */:
            case 56:
            case Opcodes.DSTORE /* 57 */:
            case 58:
            case 59:
            case 60:
            case LockFreeTaskQueueCore.CLOSED_SHIFT /* 61 */:
            case 62:
            case HtmlCompat.FROM_HTML_MODE_COMPACT /* 63 */:
            case 64:
            case CharsetProber.ASCII_A_CAPITAL /* 65 */:
            case 66:
            case 67:
            case 68:
            case 69:
            case IMgr.WindowEvent.WINDOW_ANIMATION_END /* 70 */:
            case IMgr.WindowEvent.ADD_ANIMATION_CALLBACK /* 71 */:
            case IMgr.WindowEvent.WINDOW_CRATE_TITLENVIEW /* 72 */:
            case IMgr.WindowEvent.WINDOW_APPEND_TITLENVIEW /* 73 */:
            case IMgr.WindowEvent.WINDOW_BACKGROUND_SET_WEBPARENT /* 74 */:
            case IMgr.WindowEvent.WINDOW_UPDATE_BACKGROUND /* 75 */:
            case IMgr.WindowEvent.CHECK_RESTART_TOP_WEBVIEW /* 76 */:
            case IMgr.WindowEvent.TITLE_BAR_MENU_ITEM_CLICK /* 77 */:
            case IMgr.WindowEvent.OBTAIN_MP_TOP_PAGE_URL /* 78 */:
            case 79:
            case 80:
            case IMgr.WindowEvent.OBTAIN_APP_TOP_PAGE_DIRECT /* 81 */:
            case 82:
            case 83:
            case 84:
            case JpegTranscoderUtils.DEFAULT_JPEG_QUALITY /* 85 */:
            case 86:
            case Opcodes.POP /* 87 */:
                return true;
            default:
                return false;
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m5800a(String str) {
        str.hashCode();
        str.hashCode();
        switch (str) {
            case "libuusafe.so":
            case "libijmDataEncryption.so":
            case "baiduprotect.jar":
            case "mogosec_data":
            case "ijiami3.ajm":
            case "mxsafe.data":
            case "libzuma.so":
            case "libuusafe.jar.so":
            case "mxsafe":
            case "libpreverify1.so":
            case "libtosprotection.x86.so":
            case "mogosec_classes":
            case "mxsafe.config":
            case "mxsafe.jar":
            case "ijiami.ajm":
            case "libreincp_x86.so":
            case "itse":
            case "libshellx-super.2021.so":
            case "mogosec_dexinfo":
            case "secData0.jar":
            case "sign.bin":
            case "libtosprotection.armeabi-v7a.so":
            case "jiagu_data.bin":
            case "libreincp.so":
            case "maindata/fake_classes.dex":
            case "mogosec_march":
            case "ijm_lib":
            case "baiduprotect1.jar":
            case "libtosprotection.armeabi.so":
            case "libzumadata.so":
                return true;
            default:
                return false;
        }
    }
}
