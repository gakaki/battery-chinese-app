package com.google.zxing.maxicode.decoder;

import androidx.constraintlayout.solver.widgets.Optimizer;
import androidx.core.app.FrameMetricsAggregator;
import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.feedback.xblink.webview.XBHybridWebView;
import com.amap.api.maps.utils.SpatialRelationUtil;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.autonavi.amap.mapcore.tools.GlMapUtil;
import com.autonavi.base.ae.gmap.glyph.FontStyle;
import com.google.zxing.common.BitMatrix;
import com.taobao.accs.ErrorCode;
import com.taobao.accs.common.Constants;
import com.taobao.sophix.PatchStatus;
import com.uc.crashsdk.export.LogType;
import com.umeng.commonsdk.stateless.b;
import com.vivo.push.BuildConfig;
import okhttp3.internal.http.StatusLine;
import org.apache.commons.net.bsd.RCommandClient;
import org.apache.commons.net.ftp.FTPReply;
import org.apache.commons.net.imap.IMAP;
import org.apache.commons.net.nntp.NNTPReply;
import org.apache.commons.net.smtp.SMTPReply;
import org.apache.commons.net.telnet.TelnetCommand;

/* JADX INFO: loaded from: classes2.dex */
final class BitMatrixParser {
    private static final int[][] BITNR = {new int[]{121, 120, 127, 126, PatchStatus.CODE_LOAD_LIB_JSON, PatchStatus.CODE_LOAD_LIB_CPUABIS, 139, 138, 145, 144, 151, FTPReply.FILE_STATUS_OK, 157, 156, 163, 162, 169, 168, 175, 174, 181, 180, 187, 186, 193, 192, NNTPReply.DEBUG_OUTPUT, 198, -2, -2}, new int[]{123, 122, 129, 128, PatchStatus.CODE_LOAD_LIB_UNZIP, PatchStatus.CODE_LOAD_LIB_LOST, 141, 140, 147, 146, 153, 152, 159, 158, 165, 164, 171, 170, 177, 176, 183, 182, 189, 188, 195, 194, 201, 200, 816, -3}, new int[]{FTPReply.DATA_CONNECTION_ALREADY_OPEN, 124, PatchStatus.CODE_LOAD_LIB_UNDEFINED, 130, PatchStatus.CODE_LOAD_LIB_NS, PatchStatus.CODE_LOAD_LIB_INJECT, IMAP.DEFAULT_PORT, 142, 149, 148, 155, 154, 161, GlMapUtil.DEVICE_DISPLAY_DPI_NORMAL, 167, 166, 173, 172, 179, 178, 185, 184, 191, 190, 197, 196, 203, 202, 818, 817}, new int[]{283, 282, 277, 276, 271, 270, 265, 264, 259, 258, TelnetCommand.DO, TelnetCommand.WONT, TelnetCommand.EC, TelnetCommand.AYT, TelnetCommand.NOP, 240, 235, FTPReply.SECURITY_DATA_EXCHANGE_COMPLETE, FTPReply.ENTERING_EPSV_MODE, 228, NNTPReply.ARTICLE_RETRIEVED_REQUEST_TEXT_SEPARATELY, 222, 217, 216, 211, 210, NNTPReply.CLOSING_CONNECTION, 204, 819, -3}, new int[]{285, 284, 279, 278, b.a, 272, 267, 266, 261, 260, 255, 254, TelnetCommand.GA, TelnetCommand.EL, TelnetCommand.BREAK, 242, TelnetCommand.SUSP, TelnetCommand.EOF, NNTPReply.NEW_NEWSGROUP_LIST_FOLLOWS, 230, FTPReply.DATA_CONNECTION_OPEN, 224, 219, 218, FTPReply.FILE_STATUS, FTPReply.DIRECTORY_STATUS, 207, HttpConstant.SC_PARTIAL_CONTENT, 821, 820}, new int[]{287, 286, NNTPReply.AUTHENTICATION_ACCEPTED, 280, 275, 274, 269, 268, Optimizer.OPTIMIZATION_STANDARD, 262, 257, 256, 251, 250, TelnetCommand.AO, TelnetCommand.IP, TelnetCommand.EOR, TelnetCommand.ABORT, 233, 232, FTPReply.ENTERING_PASSIVE_MODE, FTPReply.CLOSING_DATA_CONNECTION, 221, 220, FTPReply.NAME_SYSTEM_TYPE, 214, 209, 208, 822, -3}, new int[]{289, 288, 295, 294, 301, 300, StatusLine.HTTP_TEMP_REDIRECT, 306, 313, 312, 319, 318, 325, 324, FTPReply.NEED_PASSWORD, 330, 337, 336, 343, 342, 349, 348, 355, SMTPReply.START_MAIL_INPUT, 361, SpatialRelationUtil.A_CIRCLE_DEGREE, 367, 366, 824, 823}, new int[]{291, 290, 297, 296, ErrorCode.DM_APPKEY_INVALID, ErrorCode.DM_DEVICEID_INVALID, 309, StatusLine.HTTP_PERM_REDIRECT, 315, 314, 321, GlMapUtil.DEVICE_DISPLAY_DPI_HIGH, 327, 326, AMapEngineUtils.ARROW_LINE_SHADOW_TEXTURE_ID, FTPReply.NEED_ACCOUNT, 339, 338, 345, 344, 351, FTPReply.FILE_ACTION_PENDING, 357, 356, 363, 362, 369, 368, 825, -3}, new int[]{293, 292, 299, 298, 305, 304, 311, 310, 317, 316, 323, 322, 329, 328, 335, FTPReply.SECURITY_MECHANISM_IS_OK, 341, NNTPReply.SEND_ARTICLE_TO_POST, 347, 346, 353, 352, 359, 358, 365, 364, 371, 370, 827, 826}, new int[]{409, 408, 403, XBHybridWebView.NOTIFY_PAGE_ERROR, 397, 396, 391, 390, 79, 78, -2, -2, 13, 12, 37, 36, 2, -1, 44, 43, 109, 108, 385, 384, 379, 378, 373, 372, 828, -3}, new int[]{NNTPReply.NO_SUCH_NEWSGROUP, 410, XBHybridWebView.NOTIFY_SAVE_IMAGE_FAIL, XBHybridWebView.NOTIFY_SAVE_IMAGE_SUCCESS, 399, 398, 393, 392, 81, 80, 40, -2, 15, 14, 39, 38, 3, -1, -1, 45, 111, 110, 387, 386, NNTPReply.MORE_AUTH_INFO_REQUIRED, 380, 375, 374, 830, 829}, new int[]{413, NNTPReply.NO_NEWSGROUP_SELECTED, 407, XBHybridWebView.NOTIFY_TOOL_BAR_SETTING, 401, 400, 395, 394, 83, 82, 41, -3, -3, -3, -3, -3, 5, 4, 47, 46, 113, 112, 389, 388, 383, 382, 377, 376, 831, -3}, new int[]{415, 414, 421, 420, 427, FTPReply.TRANSFER_ABORTED, 103, 102, 55, 54, 16, -3, -3, -3, -3, -3, -3, -3, 20, 19, 85, 84, 433, 432, 439, 438, 445, 444, 833, 832}, new int[]{417, HttpConstant.SC_REQUESTED_RANGE_NOT_SATISFIABLE, NNTPReply.NO_SUCH_ARTICLE_NUMBER, 422, 429, 428, 105, 104, 57, 56, -3, -3, -3, -3, -3, -3, -3, -3, 22, 21, 87, 86, NNTPReply.ARTICLE_NOT_WANTED, 434, NNTPReply.POSTING_FAILED, NNTPReply.POSTING_NOT_ALLOWED, 447, 446, 834, -3}, new int[]{419, 418, FTPReply.CANNOT_OPEN_DATA_CONNECTION, 424, FTPReply.UNAVAILABLE_RESOURCE, NNTPReply.NO_SUCH_ARTICLE_FOUND, 107, 106, 59, 58, -3, -3, -3, -3, -3, -3, -3, -3, -3, 23, 89, 88, NNTPReply.ARTICLE_REJECTED, NNTPReply.TRANSFER_FAILED, Constants.PORT, 442, 449, 448, 836, 835}, new int[]{481, 480, 475, 474, 469, 468, 48, -2, 30, -3, -3, -3, -3, -3, -3, -3, -3, -3, -3, 0, 53, 52, 463, 462, 457, 456, 451, 450, 837, -3}, new int[]{483, NNTPReply.AUTHENTICATION_REJECTED, 477, 476, 471, 470, 49, -1, -2, -3, -3, -3, -3, -3, -3, -3, -3, -3, -3, -3, -2, -1, 465, 464, 459, 458, 453, 452, 839, 838}, new int[]{485, BuildConfig.VERSION_CODE, 479, 478, 473, 472, 51, 50, 31, -3, -3, -3, -3, -3, -3, -3, -3, -3, -3, 1, -2, 42, 467, 466, 461, 460, 455, 454, 840, -3}, new int[]{487, 486, 493, 492, 499, 498, 97, 96, 61, 60, -3, -3, -3, -3, -3, -3, -3, -3, -3, 26, 91, 90, 505, 504, FrameMetricsAggregator.EVERY_DURATION, 510, 517, 516, 842, 841}, new int[]{489, 488, 495, 494, 501, 500, 99, 98, 63, 62, -3, -3, -3, -3, -3, -3, -3, -3, 28, 27, 93, 92, 507, 506, 513, 512, 519, 518, 843, -3}, new int[]{491, 490, 497, 496, 503, 502, 101, 100, 65, 64, 17, -3, -3, -3, -3, -3, -3, -3, 18, 29, 95, 94, 509, 508, 515, RCommandClient.DEFAULT_PORT, 521, 520, 845, 844}, new int[]{559, 558, 553, 552, 547, 546, 541, 540, 73, 72, 32, -3, -3, -3, -3, -3, -3, 10, 67, 66, 115, 114, FTPReply.FAILED_SECURITY_CHECK, FTPReply.REQUEST_DENIED, 529, 528, 523, 522, 846, -3}, new int[]{561, 560, 555, SMTPReply.TRANSACTION_FAILED, 549, 548, 543, 542, 75, 74, -2, -1, 7, 6, 35, 34, 11, -2, 69, 68, 117, 116, 537, FTPReply.REQUESTED_PROT_LEVEL_NOT_SUPPORTED, 531, FTPReply.NOT_LOGGED_IN, 525, 524, 848, 847}, new int[]{563, 562, 557, 556, 551, 550, 545, 544, 77, 76, -2, 33, 9, 8, 25, 24, -1, -2, 71, 70, 119, 118, 539, 538, FTPReply.DENIED_FOR_POLICY_REASONS, FTPReply.NEED_ACCOUNT_FOR_STORING_FILES, 527, 526, 849, -3}, new int[]{565, 564, 571, 570, 577, 576, 583, 582, 589, 588, 595, 594, 601, 600, 607, 606, 613, 612, 619, 618, 625, 624, 631, 630, 637, 636, 643, 642, 851, 850}, new int[]{567, 566, 573, 572, 579, 578, 585, 584, 591, 590, 597, 596, 603, 602, 609, 608, 615, 614, 621, 620, 627, 626, 633, 632, 639, 638, 645, 644, 852, -3}, new int[]{569, 568, 575, 574, 581, 580, 587, 586, 593, 592, 599, 598, 605, 604, 611, 610, 617, 616, 623, 622, 629, 628, 635, 634, 641, GlMapUtil.DEVICE_DISPLAY_DPI_XXHIGH, 647, 646, 854, 853}, new int[]{727, 726, 721, 720, 715, 714, 709, 708, 703, 702, 697, 696, 691, 690, 685, 684, 679, 678, 673, 672, 667, 666, 661, 660, 655, 654, 649, 648, 855, -3}, new int[]{729, 728, 723, 722, 717, 716, 711, 710, 705, 704, 699, 698, 693, 692, 687, 686, 681, 680, 675, 674, 669, 668, 663, 662, 657, 656, 651, 650, 857, 856}, new int[]{731, 730, 725, 724, 719, 718, 713, 712, 707, 706, 701, FontStyle.WEIGHT_BOLD, 695, 694, 689, 688, 683, 682, 677, 676, 671, 670, 665, 664, 659, 658, 653, 652, 858, -3}, new int[]{733, 732, 739, 738, 745, 744, 751, 750, 757, 756, 763, 762, 769, LogType.UNEXP_OTHER, 775, 774, 781, 780, 787, 786, 793, 792, 799, 798, 805, 804, 811, 810, 860, 859}, new int[]{735, 734, 741, 740, 747, 746, 753, 752, 759, 758, 765, 764, 771, 770, 777, 776, 783, 782, 789, 788, 795, 794, 801, 800, 807, 806, 813, 812, 861, -3}, new int[]{737, 736, 743, 742, 749, 748, 755, 754, 761, 760, 767, 766, 773, 772, 779, 778, 785, 784, 791, 790, 797, 796, 803, 802, 809, 808, 815, 814, 863, 862}};
    private final BitMatrix bitMatrix;

    BitMatrixParser(BitMatrix bitMatrix) {
        this.bitMatrix = bitMatrix;
    }

    byte[] readCodewords() {
        byte[] bArr = new byte[144];
        int height = this.bitMatrix.getHeight();
        int width = this.bitMatrix.getWidth();
        for (int i = 0; i < height; i++) {
            int[] iArr = BITNR[i];
            for (int i2 = 0; i2 < width; i2++) {
                int i3 = iArr[i2];
                if (i3 >= 0 && this.bitMatrix.get(i2, i)) {
                    int i4 = i3 / 6;
                    bArr[i4] = (byte) (((byte) (1 << (5 - (i3 % 6)))) | bArr[i4]);
                }
            }
        }
        return bArr;
    }
}
