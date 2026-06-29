package c.t.m.g;

import android.location.GnssClock;
import android.location.GnssMeasurement;
import android.location.GnssMeasurementsEvent;
import android.location.GnssStatus;
import android.location.Location;
import android.os.Build;
import android.os.SystemClock;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class e8 {
    public static String a(Location location, GnssStatus gnssStatus) {
        String str = String.format(Locale.ENGLISH, "STAT,%d,%.7f,%.7f,%.1f,%.1f,%.0f,%.1f,%s;", Long.valueOf(location.getTime()), Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()), Double.valueOf(location.getAltitude()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getBearing()), Float.valueOf(location.getSpeed()), g5.g());
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < gnssStatus.getSatelliteCount(); i++) {
            sb.append(String.format(Locale.ENGLISH, "%d,%d,%.1f,%.1f,%d,%.0f,%d#", Integer.valueOf(gnssStatus.getConstellationType(i)), Integer.valueOf(gnssStatus.getSvid(i)), Float.valueOf(gnssStatus.getElevationDegrees(i)), Float.valueOf(gnssStatus.getAzimuthDegrees(i)), Integer.valueOf(Math.round(gnssStatus.getCarrierFrequencyHz(i) / 10000.0f)), Float.valueOf(gnssStatus.getCn0DbHz(i)), Integer.valueOf(gnssStatus.usedInFix(i) ? 1 : 0)));
        }
        return str + ((Object) sb);
    }

    public static String b(GnssMeasurement gnssMeasurement) {
        return gnssMeasurement.getSvid() + "," + z4.a(gnssMeasurement.getTimeOffsetNanos(), 6) + "," + gnssMeasurement.getState() + "," + gnssMeasurement.getReceivedSvTimeNanos() + "," + gnssMeasurement.getReceivedSvTimeUncertaintyNanos() + "," + z4.a(gnssMeasurement.getCn0DbHz(), 1) + ",";
    }

    public static String c(GnssMeasurement gnssMeasurement) {
        StringBuilder sb = new StringBuilder();
        sb.append(z4.a(gnssMeasurement.getPseudorangeRateMetersPerSecond(), 6));
        sb.append(",");
        sb.append(z4.a(gnssMeasurement.getPseudorangeRateUncertaintyMetersPerSecond(), 6));
        sb.append(",");
        sb.append(gnssMeasurement.getAccumulatedDeltaRangeState());
        sb.append(",");
        sb.append(z4.a(gnssMeasurement.getAccumulatedDeltaRangeMeters(), 6));
        sb.append(",");
        sb.append(z4.a(gnssMeasurement.getAccumulatedDeltaRangeUncertaintyMeters(), 6));
        sb.append(",");
        sb.append(gnssMeasurement.hasCarrierFrequencyHz() ? z4.a(gnssMeasurement.getCarrierFrequencyHz(), 2) : "");
        sb.append(",");
        sb.append(gnssMeasurement.hasCarrierCycles() ? String.valueOf(gnssMeasurement.getCarrierCycles()) : "");
        sb.append(",");
        sb.append(gnssMeasurement.hasCarrierPhase() ? z4.a(gnssMeasurement.getCarrierPhase(), 2) : "");
        sb.append(",");
        sb.append(gnssMeasurement.hasCarrierPhaseUncertainty() ? z4.a(gnssMeasurement.getCarrierPhaseUncertainty(), 6) : "");
        sb.append(",");
        sb.append(gnssMeasurement.getMultipathIndicator());
        sb.append(",");
        sb.append(gnssMeasurement.hasSnrInDb() ? z4.a(gnssMeasurement.getSnrInDb(), 1) : "");
        sb.append(",");
        sb.append(gnssMeasurement.getConstellationType());
        sb.append(",");
        sb.append(Build.VERSION.SDK_INT >= 29 ? gnssMeasurement.getCodeType() : "-1");
        sb.append(",");
        sb.append(System.currentTimeMillis());
        return sb.toString();
    }

    public static String a(GnssMeasurementsEvent gnssMeasurementsEvent) {
        StringBuilder sb = new StringBuilder(a(gnssMeasurementsEvent.getClock()) + com.alipay.sdk.m.y.j.b);
        Iterator it = gnssMeasurementsEvent.getMeasurements().iterator();
        while (it.hasNext()) {
            sb.append(a(e7$$ExternalSyntheticApiModelOutline0.m(it.next())));
            sb.append("#");
        }
        return sb.toString();
    }

    public static String a(GnssClock gnssClock) {
        if (gnssClock == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder("Raw,");
        sb.append(SystemClock.elapsedRealtime());
        sb.append(",");
        sb.append(gnssClock.getTimeNanos());
        sb.append(",");
        sb.append(gnssClock.hasLeapSecond() ? Integer.valueOf(gnssClock.getLeapSecond()) : "");
        sb.append(",");
        sb.append(gnssClock.hasTimeUncertaintyNanos() ? z4.a(gnssClock.getTimeUncertaintyNanos(), 6) : "");
        sb.append(",");
        sb.append(gnssClock.getFullBiasNanos());
        sb.append(",");
        sb.append(gnssClock.hasBiasNanos() ? z4.a(gnssClock.getBiasNanos(), 6) : "");
        sb.append(",");
        sb.append(gnssClock.hasBiasUncertaintyNanos() ? z4.a(gnssClock.getBiasUncertaintyNanos(), 6) : "");
        sb.append(",");
        sb.append(gnssClock.hasDriftNanosPerSecond() ? z4.a(gnssClock.getDriftNanosPerSecond(), 6) : "");
        sb.append(",");
        sb.append(gnssClock.hasDriftUncertaintyNanosPerSecond() ? z4.a(gnssClock.getDriftUncertaintyNanosPerSecond(), 6) : "");
        sb.append(",");
        sb.append(gnssClock.getHardwareClockDiscontinuityCount());
        return sb.toString();
    }

    public static String a(GnssMeasurement gnssMeasurement) {
        return b(gnssMeasurement) + c(gnssMeasurement);
    }
}
