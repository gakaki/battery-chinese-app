package io.dcloud.p093js.map.amap.util;

import android.text.Html;
import android.text.Spanned;
import android.widget.EditText;
import com.amap.api.maps.model.LatLng;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.route.BusPath;
import com.amap.api.services.route.BusStep;
import com.amap.api.services.route.RouteBusLineItem;
import com.amap.api.services.route.RouteRailwayItem;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.p093js.map.amap.adapter.AMapR;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class AMapUtil {
    public static final String HtmlBlack = "#000000";
    public static final String HtmlGray = "#808080";

    public static String makeHtmlNewLine() {
        return "<br />";
    }

    public static String checkEditText(EditText editText) {
        return (editText == null || editText.getText() == null || editText.getText().toString().trim().equals("")) ? "" : editText.getText().toString().trim();
    }

    public static Spanned stringToSpan(String src) {
        if (src == null) {
            return null;
        }
        return Html.fromHtml(src.replace("\n", "<br />"));
    }

    public static String colorFont(String src, String color) {
        StringBuffer stringBuffer = new StringBuffer("<font color=");
        stringBuffer.append(color).append(Operators.f4649G).append(src).append("</font>");
        return stringBuffer.toString();
    }

    public static String makeHtmlSpace(int number) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < number; i++) {
            sb.append("&nbsp;");
        }
        return sb.toString();
    }

    public static String getFriendlyLength(int lenMeter) {
        if (lenMeter > 10000) {
            return (lenMeter / 1000) + ChString.Kilometer;
        }
        if (lenMeter > 1000) {
            return new DecimalFormat("##0.0").format(lenMeter / 1000.0f) + ChString.Kilometer;
        }
        if (lenMeter > 100) {
            return ((lenMeter / 50) * 50) + ChString.Meter;
        }
        int i = (lenMeter / 10) * 10;
        return (i != 0 ? i : 10) + ChString.Meter;
    }

    public static boolean IsEmptyOrNullString(String s) {
        return s == null || s.trim().length() == 0;
    }

    public static LatLonPoint convertToLatLonPoint(LatLng latlon) {
        return new LatLonPoint(latlon.latitude, latlon.longitude);
    }

    public static LatLng convertToLatLng(LatLonPoint latLonPoint) {
        return new LatLng(latLonPoint.getLatitude(), latLonPoint.getLongitude());
    }

    public static ArrayList<LatLng> convertArrList(List<LatLonPoint> shapes) {
        ArrayList<LatLng> arrayList = new ArrayList<>();
        Iterator<LatLonPoint> it = shapes.iterator();
        while (it.hasNext()) {
            arrayList.add(convertToLatLng(it.next()));
        }
        return arrayList;
    }

    public static String convertToTime(long time) {
        return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date(time));
    }

    public static String getFriendlyTime(int second) {
        if (second > 3600) {
            return (second / 3600) + "小时" + ((second % 3600) / 60) + "分钟";
        }
        if (second >= 60) {
            return (second / 60) + "分钟";
        }
        return second + "秒";
    }

    public static int getDriveActionID(String actionName) {
        if (actionName == null || actionName.equals("")) {
            return AMapR.AMAP_DRAWABLE_DIR3;
        }
        if ("左转".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR2;
        }
        if ("右转".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR1;
        }
        if ("向左前方行驶".equals(actionName) || "靠左".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR6;
        }
        if ("向右前方行驶".equals(actionName) || "靠右".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR5;
        }
        if ("向左后方行驶".equals(actionName) || "左转调头".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR7;
        }
        if ("向右后方行驶".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR8;
        }
        if ("直行".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR3;
        }
        if ("减速行驶".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR4;
        }
        return AMapR.AMAP_DRAWABLE_DIR3;
    }

    public static int getWalkActionID(String actionName) {
        if (actionName == null || actionName.equals("")) {
            return AMapR.AMAP_DRAWABLE_DIR13;
        }
        if ("左转".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR2;
        }
        if ("右转".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR1;
        }
        if ("向左前方".equals(actionName) || "靠左".equals(actionName) || actionName.contains("向左前方")) {
            return AMapR.AMAP_DRAWABLE_DIR6;
        }
        if ("向右前方".equals(actionName) || "靠右".equals(actionName) || actionName.contains("向右前方")) {
            return AMapR.AMAP_DRAWABLE_DIR5;
        }
        if ("向左后方".equals(actionName) || actionName.contains("向左后方")) {
            return AMapR.AMAP_DRAWABLE_DIR7;
        }
        if ("向右后方".equals(actionName) || actionName.contains("向右后方")) {
            return AMapR.AMAP_DRAWABLE_DIR8;
        }
        if ("直行".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR3;
        }
        if ("通过人行横道".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR9;
        }
        if ("通过过街天桥".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR11;
        }
        if ("通过地下通道".equals(actionName)) {
            return AMapR.AMAP_DRAWABLE_DIR10;
        }
        return AMapR.AMAP_DRAWABLE_DIR13;
    }

    public static String getBusPathTitle(BusPath busPath) {
        List<BusStep> steps;
        if (busPath == null || (steps = busPath.getSteps()) == null) {
            return "";
        }
        StringBuffer stringBuffer = new StringBuffer();
        for (BusStep busStep : steps) {
            StringBuffer stringBuffer2 = new StringBuffer();
            if (busStep.getBusLines().size() > 0) {
                for (RouteBusLineItem routeBusLineItem : busStep.getBusLines()) {
                    if (routeBusLineItem != null) {
                        stringBuffer2.append(getSimpleBusLineName(routeBusLineItem.getBusLineName()));
                        stringBuffer2.append(" / ");
                    }
                }
                stringBuffer.append(stringBuffer2.substring(0, stringBuffer2.length() - 3));
                stringBuffer.append(" > ");
            }
            if (busStep.getRailway() != null) {
                RouteRailwayItem railway = busStep.getRailway();
                stringBuffer.append(railway.getTrip() + Operators.BRACKET_START_STR + railway.getDeparturestop().getName() + " - " + railway.getArrivalstop().getName() + Operators.BRACKET_END_STR);
                stringBuffer.append(" > ");
            }
        }
        return stringBuffer.substring(0, stringBuffer.length() - 3);
    }

    public static String getBusPathDes(BusPath busPath) {
        if (busPath == null) {
            return "";
        }
        return String.valueOf(getFriendlyTime((int) busPath.getDuration()) + " | " + getFriendlyLength((int) busPath.getDistance()) + " | 步行" + getFriendlyLength((int) busPath.getWalkDistance()));
    }

    public static String getSimpleBusLineName(String busLineName) {
        return busLineName == null ? "" : busLineName.replaceAll("\\(.*?\\)", "");
    }
}
