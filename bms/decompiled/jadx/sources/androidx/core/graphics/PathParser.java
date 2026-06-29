package androidx.core.graphics;

import android.graphics.Path;
import android.util.Log;
import androidx.appcompat.app.AppCompatDelegate;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.util.JSUtil;
import java.util.ArrayList;
import org.mozilla.universalchardet.prober.CharsetProber;

/* JADX INFO: loaded from: classes.dex */
public class PathParser {
    private static final String LOGTAG = "PathParser";

    static float[] copyOfRange(float[] original, int start, int end) {
        if (start > end) {
            throw new IllegalArgumentException();
        }
        int length = original.length;
        if (start < 0 || start > length) {
            throw new ArrayIndexOutOfBoundsException();
        }
        int i = end - start;
        int iMin = Math.min(i, length - start);
        float[] fArr = new float[i];
        System.arraycopy(original, start, fArr, 0, iMin);
        return fArr;
    }

    public static Path createPathFromPathData(String pathData) {
        Path path = new Path();
        PathDataNode[] pathDataNodeArrCreateNodesFromPathData = createNodesFromPathData(pathData);
        if (pathDataNodeArrCreateNodesFromPathData == null) {
            return null;
        }
        try {
            PathDataNode.nodesToPath(pathDataNodeArrCreateNodesFromPathData, path);
            return path;
        } catch (RuntimeException e) {
            throw new RuntimeException("Error in parsing " + pathData, e);
        }
    }

    public static PathDataNode[] createNodesFromPathData(String pathData) {
        if (pathData == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        int i = 1;
        int i2 = 0;
        while (i < pathData.length()) {
            int iNextStart = nextStart(pathData, i);
            String strTrim = pathData.substring(i2, iNextStart).trim();
            if (strTrim.length() > 0) {
                addNode(arrayList, strTrim.charAt(0), getFloats(strTrim));
            }
            i2 = iNextStart;
            i = iNextStart + 1;
        }
        if (i - i2 == 1 && i2 < pathData.length()) {
            addNode(arrayList, pathData.charAt(i2), new float[0]);
        }
        return (PathDataNode[]) arrayList.toArray(new PathDataNode[arrayList.size()]);
    }

    public static PathDataNode[] deepCopyNodes(PathDataNode[] source) {
        if (source == null) {
            return null;
        }
        PathDataNode[] pathDataNodeArr = new PathDataNode[source.length];
        for (int i = 0; i < source.length; i++) {
            pathDataNodeArr[i] = new PathDataNode(source[i]);
        }
        return pathDataNodeArr;
    }

    public static boolean canMorph(PathDataNode[] nodesFrom, PathDataNode[] nodesTo) {
        if (nodesFrom == null || nodesTo == null || nodesFrom.length != nodesTo.length) {
            return false;
        }
        for (int i = 0; i < nodesFrom.length; i++) {
            if (nodesFrom[i].mType != nodesTo[i].mType || nodesFrom[i].mParams.length != nodesTo[i].mParams.length) {
                return false;
            }
        }
        return true;
    }

    public static void updateNodes(PathDataNode[] target, PathDataNode[] source) {
        for (int i = 0; i < source.length; i++) {
            target[i].mType = source[i].mType;
            for (int i2 = 0; i2 < source[i].mParams.length; i2++) {
                target[i].mParams[i2] = source[i].mParams[i2];
            }
        }
    }

    private static int nextStart(String s, int end) {
        while (end < s.length()) {
            char cCharAt = s.charAt(end);
            if (((cCharAt - 'A') * (cCharAt - 'Z') <= 0 || (cCharAt - 'a') * (cCharAt - 'z') <= 0) && cCharAt != 'e' && cCharAt != 'E') {
                return end;
            }
            end++;
        }
        return end;
    }

    private static void addNode(ArrayList<PathDataNode> list, char cmd, float[] val) {
        list.add(new PathDataNode(cmd, val));
    }

    private static class ExtractFloatResult {
        int mEndPosition;
        boolean mEndWithNegOrDot;

        ExtractFloatResult() {
        }
    }

    private static float[] getFloats(String s) {
        if (s.charAt(0) == 'z' || s.charAt(0) == 'Z') {
            return new float[0];
        }
        try {
            float[] fArr = new float[s.length()];
            ExtractFloatResult extractFloatResult = new ExtractFloatResult();
            int length = s.length();
            int i = 1;
            int i2 = 0;
            while (i < length) {
                extract(s, i, extractFloatResult);
                int i3 = extractFloatResult.mEndPosition;
                if (i < i3) {
                    fArr[i2] = Float.parseFloat(s.substring(i, i3));
                    i2++;
                }
                i = extractFloatResult.mEndWithNegOrDot ? i3 : i3 + 1;
            }
            return copyOfRange(fArr, 0, i2);
        } catch (NumberFormatException e) {
            throw new RuntimeException("error in parsing \"" + s + JSUtil.QUOTE, e);
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0035  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x003a A[LOOP:0: B:3:0x0007->B:24:0x003a, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x003d A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void extract(String s, int start, ExtractFloatResult result) {
        result.mEndWithNegOrDot = false;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        for (int i = start; i < s.length(); i++) {
            char cCharAt = s.charAt(i);
            if (cCharAt == ' ') {
                z = false;
                z3 = true;
                if (z3) {
                }
            } else {
                if (cCharAt != 'E' && cCharAt != 'e') {
                    switch (cCharAt) {
                        case ',':
                            break;
                        case '-':
                            if (i != start && !z) {
                                result.mEndWithNegOrDot = true;
                                z = false;
                                z3 = true;
                            }
                            z = false;
                            break;
                        case '.':
                            if (z2) {
                                result.mEndWithNegOrDot = true;
                                z = false;
                                z3 = true;
                            } else {
                                z = false;
                                z2 = true;
                            }
                            break;
                        default:
                            z = false;
                            break;
                    }
                } else {
                    z = true;
                }
                if (z3) {
                }
            }
            result.mEndPosition = i;
        }
        result.mEndPosition = i;
    }

    public static boolean interpolatePathDataNodes(PathDataNode[] target, PathDataNode[] from, PathDataNode[] to, float fraction) {
        if (target == null || from == null || to == null) {
            throw new IllegalArgumentException("The nodes to be interpolated and resulting nodes cannot be null");
        }
        if (target.length != from.length || from.length != to.length) {
            throw new IllegalArgumentException("The nodes to be interpolated and resulting nodes must have the same length");
        }
        if (!canMorph(from, to)) {
            return false;
        }
        for (int i = 0; i < target.length; i++) {
            target[i].interpolatePathDataNode(from[i], to[i], fraction);
        }
        return true;
    }

    public static class PathDataNode {
        public float[] mParams;
        public char mType;

        PathDataNode(char type, float[] params) {
            this.mType = type;
            this.mParams = params;
        }

        PathDataNode(PathDataNode n) {
            this.mType = n.mType;
            float[] fArr = n.mParams;
            this.mParams = PathParser.copyOfRange(fArr, 0, fArr.length);
        }

        public static void nodesToPath(PathDataNode[] node, Path path) {
            float[] fArr = new float[6];
            char c = 'm';
            for (int i = 0; i < node.length; i++) {
                PathDataNode pathDataNode = node[i];
                addCommand(path, fArr, c, pathDataNode.mType, pathDataNode.mParams);
                c = node[i].mType;
            }
        }

        public void interpolatePathDataNode(PathDataNode nodeFrom, PathDataNode nodeTo, float fraction) {
            this.mType = nodeFrom.mType;
            int i = 0;
            while (true) {
                float[] fArr = nodeFrom.mParams;
                if (i >= fArr.length) {
                    return;
                }
                this.mParams[i] = (fArr[i] * (1.0f - fraction)) + (nodeTo.mParams[i] * fraction);
                i++;
            }
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        private static void addCommand(Path path, float[] current, char previousCmd, char cmd, float[] val) {
            int i;
            int i2;
            float f;
            float f2;
            float f3;
            float f4;
            float f5;
            float f6;
            float f7;
            float f8;
            char c = cmd;
            float f9 = current[0];
            float f10 = current[1];
            float f11 = current[2];
            float f12 = current[3];
            float f13 = current[4];
            float f14 = current[5];
            switch (c) {
                case CharsetProber.ASCII_A_CAPITAL /* 65 */:
                case CharsetProber.ASCII_A /* 97 */:
                    i = 7;
                    break;
                case 'C':
                case 'c':
                    i = 6;
                    break;
                case IMgr.WindowEvent.WINDOW_CRATE_TITLENVIEW /* 72 */:
                case 'V':
                case 'h':
                case 'v':
                    i = 1;
                    break;
                case IMgr.WindowEvent.CHECK_RESTART_TOP_WEBVIEW /* 76 */:
                case IMgr.WindowEvent.TITLE_BAR_MENU_ITEM_CLICK /* 77 */:
                case 'T':
                case AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR /* 108 */:
                case AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY /* 109 */:
                case 't':
                default:
                    i = 2;
                    break;
                case IMgr.WindowEvent.OBTAIN_APP_TOP_PAGE_DIRECT /* 81 */:
                case 'S':
                case 'q':
                case 's':
                    i = 4;
                    break;
                case 'Z':
                case CharsetProber.ASCII_Z /* 122 */:
                    path.close();
                    path.moveTo(f13, f14);
                    f9 = f13;
                    f11 = f9;
                    f10 = f14;
                    f12 = f10;
                    i = 2;
                    break;
            }
            float f15 = f9;
            float f16 = f10;
            float f17 = f13;
            float f18 = f14;
            int i3 = 0;
            char c2 = previousCmd;
            while (i3 < val.length) {
                if (c != 'A') {
                    if (c == 'C') {
                        i2 = i3;
                        int i4 = i2 + 2;
                        int i5 = i2 + 3;
                        int i6 = i2 + 4;
                        int i7 = i2 + 5;
                        path.cubicTo(val[i2], val[i2 + 1], val[i4], val[i5], val[i6], val[i7]);
                        f15 = val[i6];
                        float f19 = val[i7];
                        float f20 = val[i4];
                        float f21 = val[i5];
                        f16 = f19;
                        f12 = f21;
                        f11 = f20;
                    } else if (c == 'H') {
                        i2 = i3;
                        path.lineTo(val[i2], f16);
                        f15 = val[i2];
                    } else if (c == 'Q') {
                        i2 = i3;
                        int i8 = i2 + 1;
                        int i9 = i2 + 2;
                        int i10 = i2 + 3;
                        path.quadTo(val[i2], val[i8], val[i9], val[i10]);
                        float f22 = val[i2];
                        float f23 = val[i8];
                        f15 = val[i9];
                        f16 = val[i10];
                        f11 = f22;
                        f12 = f23;
                    } else if (c == 'V') {
                        i2 = i3;
                        path.lineTo(f15, val[i2]);
                        f16 = val[i2];
                    } else if (c != 'a') {
                        if (c != 'c') {
                            if (c == 'h') {
                                path.rLineTo(val[i3], 0.0f);
                                f15 += val[i3];
                            } else if (c != 'q') {
                                if (c == 'v') {
                                    path.rLineTo(0.0f, val[i3]);
                                    f4 = val[i3];
                                } else if (c == 'L') {
                                    int i11 = i3 + 1;
                                    path.lineTo(val[i3], val[i11]);
                                    f15 = val[i3];
                                    f16 = val[i11];
                                } else if (c == 'M') {
                                    f15 = val[i3];
                                    f16 = val[i3 + 1];
                                    if (i3 > 0) {
                                        path.lineTo(f15, f16);
                                    } else {
                                        path.moveTo(f15, f16);
                                        i2 = i3;
                                        f18 = f16;
                                        f17 = f15;
                                    }
                                } else if (c == 'S') {
                                    if (c2 == 'c' || c2 == 's' || c2 == 'C' || c2 == 'S') {
                                        f15 = (f15 * 2.0f) - f11;
                                        f16 = (f16 * 2.0f) - f12;
                                    }
                                    float f24 = f15;
                                    int i12 = i3 + 1;
                                    int i13 = i3 + 2;
                                    int i14 = i3 + 3;
                                    path.cubicTo(f24, f16, val[i3], val[i12], val[i13], val[i14]);
                                    f = val[i3];
                                    f2 = val[i12];
                                    f15 = val[i13];
                                    f16 = val[i14];
                                    f11 = f;
                                    f12 = f2;
                                } else if (c == 'T') {
                                    if (c2 == 'q' || c2 == 't' || c2 == 'Q' || c2 == 'T') {
                                        f15 = (f15 * 2.0f) - f11;
                                        f16 = (f16 * 2.0f) - f12;
                                    }
                                    int i15 = i3 + 1;
                                    path.quadTo(f15, f16, val[i3], val[i15]);
                                    i2 = i3;
                                    f12 = f16;
                                    f11 = f15;
                                    f15 = val[i3];
                                    f16 = val[i15];
                                } else if (c == 'l') {
                                    int i16 = i3 + 1;
                                    path.rLineTo(val[i3], val[i16]);
                                    f15 += val[i3];
                                    f4 = val[i16];
                                } else if (c == 'm') {
                                    float f25 = val[i3];
                                    f15 += f25;
                                    float f26 = val[i3 + 1];
                                    f16 += f26;
                                    if (i3 > 0) {
                                        path.rLineTo(f25, f26);
                                    } else {
                                        path.rMoveTo(f25, f26);
                                        i2 = i3;
                                        f18 = f16;
                                        f17 = f15;
                                    }
                                } else if (c == 's') {
                                    if (c2 == 'c' || c2 == 's' || c2 == 'C' || c2 == 'S') {
                                        float f27 = f15 - f11;
                                        f5 = f16 - f12;
                                        f6 = f27;
                                    } else {
                                        f6 = 0.0f;
                                        f5 = 0.0f;
                                    }
                                    int i17 = i3 + 1;
                                    int i18 = i3 + 2;
                                    int i19 = i3 + 3;
                                    path.rCubicTo(f6, f5, val[i3], val[i17], val[i18], val[i19]);
                                    f = val[i3] + f15;
                                    f2 = val[i17] + f16;
                                    f15 += val[i18];
                                    f3 = val[i19];
                                } else if (c == 't') {
                                    if (c2 == 'q' || c2 == 't' || c2 == 'Q' || c2 == 'T') {
                                        f7 = f15 - f11;
                                        f8 = f16 - f12;
                                    } else {
                                        f8 = 0.0f;
                                        f7 = 0.0f;
                                    }
                                    int i20 = i3 + 1;
                                    path.rQuadTo(f7, f8, val[i3], val[i20]);
                                    float f28 = f7 + f15;
                                    float f29 = f8 + f16;
                                    f15 += val[i3];
                                    f16 += val[i20];
                                    f12 = f29;
                                    f11 = f28;
                                }
                                f16 += f4;
                            } else {
                                int i21 = i3 + 1;
                                int i22 = i3 + 2;
                                int i23 = i3 + 3;
                                path.rQuadTo(val[i3], val[i21], val[i22], val[i23]);
                                f = val[i3] + f15;
                                f2 = val[i21] + f16;
                                f15 += val[i22];
                                f3 = val[i23];
                            }
                            i2 = i3;
                        } else {
                            int i24 = i3 + 2;
                            int i25 = i3 + 3;
                            int i26 = i3 + 4;
                            int i27 = i3 + 5;
                            path.rCubicTo(val[i3], val[i3 + 1], val[i24], val[i25], val[i26], val[i27]);
                            f = val[i24] + f15;
                            f2 = val[i25] + f16;
                            f15 += val[i26];
                            f3 = val[i27];
                        }
                        f16 += f3;
                        f11 = f;
                        f12 = f2;
                        i2 = i3;
                    } else {
                        int i28 = i3 + 5;
                        int i29 = i3 + 6;
                        i2 = i3;
                        drawArc(path, f15, f16, val[i28] + f15, val[i29] + f16, val[i3], val[i3 + 1], val[i3 + 2], val[i3 + 3] != 0.0f, val[i3 + 4] != 0.0f);
                        f15 += val[i28];
                        f16 += val[i29];
                    }
                    i3 = i2 + i;
                    c2 = cmd;
                    c = c2;
                } else {
                    i2 = i3;
                    int i30 = i2 + 5;
                    int i31 = i2 + 6;
                    drawArc(path, f15, f16, val[i30], val[i31], val[i2], val[i2 + 1], val[i2 + 2], val[i2 + 3] != 0.0f, val[i2 + 4] != 0.0f);
                    f15 = val[i30];
                    f16 = val[i31];
                }
                f12 = f16;
                f11 = f15;
                i3 = i2 + i;
                c2 = cmd;
                c = c2;
            }
            current[0] = f15;
            current[1] = f16;
            current[2] = f11;
            current[3] = f12;
            current[4] = f17;
            current[5] = f18;
        }

        private static void drawArc(Path p, float x0, float y0, float x1, float y1, float a, float b, float theta, boolean isMoreThanHalf, boolean isPositiveArc) {
            double d;
            double d2;
            double radians = Math.toRadians(theta);
            double dCos = Math.cos(radians);
            double dSin = Math.sin(radians);
            double d3 = x0;
            Double.isNaN(d3);
            double d4 = d3 * dCos;
            double d5 = y0;
            Double.isNaN(d5);
            double d6 = a;
            Double.isNaN(d6);
            double d7 = (d4 + (d5 * dSin)) / d6;
            double d8 = -x0;
            Double.isNaN(d8);
            Double.isNaN(d5);
            double d9 = (d8 * dSin) + (d5 * dCos);
            double d10 = b;
            Double.isNaN(d10);
            double d11 = d9 / d10;
            double d12 = x1;
            Double.isNaN(d12);
            double d13 = y1;
            Double.isNaN(d13);
            Double.isNaN(d6);
            double d14 = ((d12 * dCos) + (d13 * dSin)) / d6;
            double d15 = -x1;
            Double.isNaN(d15);
            Double.isNaN(d13);
            Double.isNaN(d10);
            double d16 = ((d15 * dSin) + (d13 * dCos)) / d10;
            double d17 = d7 - d14;
            double d18 = d11 - d16;
            double d19 = (d7 + d14) / 2.0d;
            double d20 = (d11 + d16) / 2.0d;
            double d21 = (d17 * d17) + (d18 * d18);
            if (d21 == 0.0d) {
                Log.w(PathParser.LOGTAG, " Points are coincident");
                return;
            }
            double d22 = (1.0d / d21) - 0.25d;
            if (d22 < 0.0d) {
                Log.w(PathParser.LOGTAG, "Points are too far apart " + d21);
                float fSqrt = (float) (Math.sqrt(d21) / 1.99999d);
                drawArc(p, x0, y0, x1, y1, a * fSqrt, b * fSqrt, theta, isMoreThanHalf, isPositiveArc);
                return;
            }
            double dSqrt = Math.sqrt(d22);
            double d23 = d17 * dSqrt;
            double d24 = dSqrt * d18;
            if (isMoreThanHalf == isPositiveArc) {
                d = d19 - d24;
                d2 = d20 + d23;
            } else {
                d = d19 + d24;
                d2 = d20 - d23;
            }
            double dAtan2 = Math.atan2(d11 - d2, d7 - d);
            double dAtan22 = Math.atan2(d16 - d2, d14 - d) - dAtan2;
            if (isPositiveArc != (dAtan22 >= 0.0d)) {
                dAtan22 = dAtan22 > 0.0d ? dAtan22 - 6.283185307179586d : dAtan22 + 6.283185307179586d;
            }
            Double.isNaN(d6);
            double d25 = d * d6;
            Double.isNaN(d10);
            double d26 = d2 * d10;
            arcToBezier(p, (d25 * dCos) - (d26 * dSin), (d25 * dSin) + (d26 * dCos), d6, d10, d3, d5, radians, dAtan2, dAtan22);
        }

        private static void arcToBezier(Path p, double cx, double cy, double a, double b, double e1x, double e1y, double theta, double start, double sweep) {
            double d = a;
            int iCeil = (int) Math.ceil(Math.abs((sweep * 4.0d) / 3.141592653589793d));
            double dCos = Math.cos(theta);
            double dSin = Math.sin(theta);
            double dCos2 = Math.cos(start);
            double dSin2 = Math.sin(start);
            double d2 = -d;
            double d3 = d2 * dCos;
            double d4 = b * dSin;
            double d5 = (d3 * dSin2) - (d4 * dCos2);
            double d6 = d2 * dSin;
            double d7 = b * dCos;
            double d8 = (dSin2 * d6) + (dCos2 * d7);
            double d9 = iCeil;
            Double.isNaN(d9);
            double d10 = sweep / d9;
            double d11 = start;
            double d12 = d8;
            double d13 = d5;
            int i = 0;
            double d14 = e1x;
            double d15 = e1y;
            while (i < iCeil) {
                double d16 = d11 + d10;
                double dSin3 = Math.sin(d16);
                double dCos3 = Math.cos(d16);
                double d17 = (cx + ((d * dCos) * dCos3)) - (d4 * dSin3);
                double d18 = cy + (d * dSin * dCos3) + (d7 * dSin3);
                double d19 = (d3 * dSin3) - (d4 * dCos3);
                double d20 = (dSin3 * d6) + (dCos3 * d7);
                double d21 = d16 - d11;
                double dTan = Math.tan(d21 / 2.0d);
                double dSin4 = (Math.sin(d21) * (Math.sqrt(((dTan * 3.0d) * dTan) + 4.0d) - 1.0d)) / 3.0d;
                double d22 = d14 + (d13 * dSin4);
                p.rLineTo(0.0f, 0.0f);
                p.cubicTo((float) d22, (float) (d15 + (d12 * dSin4)), (float) (d17 - (dSin4 * d19)), (float) (d18 - (dSin4 * d20)), (float) d17, (float) d18);
                i++;
                d10 = d10;
                dSin = dSin;
                d14 = d17;
                d6 = d6;
                dCos = dCos;
                d11 = d16;
                d12 = d20;
                d13 = d19;
                iCeil = iCeil;
                d15 = d18;
                d = a;
            }
        }
    }

    private PathParser() {
    }
}
