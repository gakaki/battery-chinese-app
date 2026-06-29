package c.t.m.g;

import com.taobao.weex.ui.component.WXComponent;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.HashMap;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class l8 {
    public static HashMap<String, String> a() {
        HashMap<String, String> map = new HashMap<>();
        map.put("https", AbsoluteConst.TRUE);
        map.put("up_apps", AbsoluteConst.TRUE);
        map.put("start_daemon", AbsoluteConst.FALSE);
        map.put("up_daemon_delay", "300000");
        map.put("gps_kalman", AbsoluteConst.FALSE);
        map.put("callback_wifis", AbsoluteConst.FALSE);
        map.put("min_wifi_scan_interval", "30000");
        map.put("collect_bles", AbsoluteConst.TRUE);
        map.put("start_event_track", AbsoluteConst.TRUE);
        map.put("f_coll_item", "2");
        map.put("f_coll_up_net", WXComponent.PROP_FS_WRAP_CONTENT);
        map.put("enable_wifi_native_sort", AbsoluteConst.TRUE);
        map.put("enable_invoke_map", AbsoluteConst.FALSE);
        map.put("deny_secret_info", AbsoluteConst.FALSE);
        map.put("enable_gnss_reflow", AbsoluteConst.FALSE);
        map.put("add_ble_start_bound", "39.554398,116.709114,39.575540,116.731348;");
        map.put("enable_gnss_upload_adcode", "1,2,3,4,5,6,7,8");
        map.put("start_core_log", String.valueOf(false));
        map.put("start_statistics_percentage", String.valueOf(1));
        map.put("start_gps_for_navi", String.valueOf(false));
        map.put("enable_rtk", String.valueOf(true));
        map.put("enable_user_track_reflow", String.valueOf(true));
        map.put("enable_reflow_gnss_track", String.valueOf(false));
        map.put("enable_beidou_valid_time_ms", Long.toString(2663856000000L));
        return map;
    }
}
