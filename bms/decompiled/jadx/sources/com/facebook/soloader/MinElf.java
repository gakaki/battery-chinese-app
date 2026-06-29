package com.facebook.soloader;

import android.util.Log;
import com.bun.miitmdid.core.Utils;
import io.dcloud.feature.uniapp.adapter.AbsURIAdapter;
import java.io.File;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.channels.ClosedByInterruptException;
import kotlin.UShort;
import net.lingala.zip4j.util.InternalZipConstants;

/* JADX INFO: loaded from: classes2.dex */
public final class MinElf {
    public static final int DT_NEEDED = 1;
    public static final int DT_NULL = 0;
    public static final int DT_STRTAB = 5;
    public static final int ELF_MAGIC = 1179403647;
    public static final int PN_XNUM = 65535;
    public static final int PT_DYNAMIC = 2;
    public static final int PT_LOAD = 1;
    private static final String TAG = "MinElf";

    public enum ISA {
        NOT_SO("not_so"),
        X86(Utils.CPU_ABI_X86),
        ARM("armeabi-v7a"),
        X86_64("x86_64"),
        AARCH64("arm64-v8a"),
        OTHERS(AbsURIAdapter.OTHERS);

        private final String value;

        @Override // java.lang.Enum
        public String toString() {
            return this.value;
        }

        ISA(String str) {
            this.value = str;
        }
    }

    public static String[] extract_DT_NEEDED(File file) throws IOException {
        ElfFileChannel elfFileChannel = new ElfFileChannel(file);
        try {
            String[] strArrExtract_DT_NEEDED = extract_DT_NEEDED(elfFileChannel);
            elfFileChannel.close();
            return strArrExtract_DT_NEEDED;
        } catch (Throwable th) {
            try {
                elfFileChannel.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static String[] extract_DT_NEEDED_with_retries(ElfFileChannel elfFileChannel) throws IOException {
        int i = 0;
        while (true) {
            try {
                return extract_DT_NEEDED_no_retries(elfFileChannel);
            } catch (ClosedByInterruptException e) {
                i++;
                if (i > 4) {
                    throw e;
                }
                Thread.interrupted();
                Log.e(TAG, "retrying extract_DT_NEEDED due to ClosedByInterruptException", e);
                elfFileChannel.openChannel();
            }
        }
    }

    public static String[] extract_DT_NEEDED(ElfByteChannel elfByteChannel) throws IOException {
        if (elfByteChannel instanceof ElfFileChannel) {
            return extract_DT_NEEDED_with_retries((ElfFileChannel) elfByteChannel);
        }
        return extract_DT_NEEDED_no_retries(elfByteChannel);
    }

    private static String[] extract_DT_NEEDED_no_retries(ElfByteChannel elfByteChannel) throws IOException {
        long j;
        long j2;
        String str;
        long j3;
        long j4;
        String str2;
        long j5;
        long j6;
        long j7;
        long j8;
        long j9;
        long j10;
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(8);
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        long j11 = getu32(elfByteChannel, byteBufferAllocate, 0L);
        if (j11 != 1179403647) {
            throw new ElfError("file is not ELF: 0x" + Long.toHexString(j11));
        }
        boolean z = getu8(elfByteChannel, byteBufferAllocate, 4L) == 1;
        if (getu8(elfByteChannel, byteBufferAllocate, 5L) == 2) {
            byteBufferAllocate.order(ByteOrder.BIG_ENDIAN);
        }
        long j12 = z ? getu32(elfByteChannel, byteBufferAllocate, 28L) : get64(elfByteChannel, byteBufferAllocate, 32L);
        long j13 = z ? getu16(elfByteChannel, byteBufferAllocate, 44L) : getu16(elfByteChannel, byteBufferAllocate, 56L);
        int i = getu16(elfByteChannel, byteBufferAllocate, z ? 42L : 54L);
        if (j13 == 65535) {
            long j14 = z ? getu32(elfByteChannel, byteBufferAllocate, 32L) : get64(elfByteChannel, byteBufferAllocate, 40L);
            if (z) {
                j13 = getu32(elfByteChannel, byteBufferAllocate, j14 + 28);
            } else {
                j13 = getu32(elfByteChannel, byteBufferAllocate, j14 + 44);
            }
        }
        long j15 = j12;
        long j16 = 0;
        while (true) {
            j = 1;
            if (j16 >= j13) {
                j2 = 0;
                break;
            }
            if (z) {
                j10 = getu32(elfByteChannel, byteBufferAllocate, j15);
            } else {
                j10 = getu32(elfByteChannel, byteBufferAllocate, j15);
            }
            if (j10 != 2) {
                j15 += (long) i;
                j16++;
            } else if (z) {
                j2 = getu32(elfByteChannel, byteBufferAllocate, j15 + 4);
            } else {
                j2 = get64(elfByteChannel, byteBufferAllocate, j15 + 8);
            }
        }
        if (j2 == 0) {
            throw new ElfError("ELF file does not contain dynamic linking information");
        }
        long j17 = j2;
        int i2 = 0;
        long j18 = 0;
        while (true) {
            long j19 = z ? getu32(elfByteChannel, byteBufferAllocate, j17) : get64(elfByteChannel, byteBufferAllocate, j17);
            long j20 = j2;
            if (j19 == 1) {
                if (i2 == Integer.MAX_VALUE) {
                    throw new ElfError("malformed DT_NEEDED section");
                }
                i2++;
                str = "malformed DT_NEEDED section";
            } else if (j19 == 5) {
                str = "malformed DT_NEEDED section";
                j18 = z ? getu32(elfByteChannel, byteBufferAllocate, j17 + 4) : get64(elfByteChannel, byteBufferAllocate, j17 + 8);
            } else {
                str = "malformed DT_NEEDED section";
            }
            j17 += z ? 8L : 16L;
            if (j19 != 0) {
                j2 = j20;
            } else {
                if (j18 == 0) {
                    throw new ElfError("Dynamic section string-table not found");
                }
                long j21 = j12;
                int i3 = 0;
                while (true) {
                    if (i3 >= j13) {
                        j3 = 0;
                        j4 = 0;
                        break;
                    }
                    if (z) {
                        j5 = getu32(elfByteChannel, byteBufferAllocate, j21);
                    } else {
                        j5 = getu32(elfByteChannel, byteBufferAllocate, j21);
                    }
                    if (j5 == j) {
                        if (z) {
                            j7 = getu32(elfByteChannel, byteBufferAllocate, j21 + 8);
                        } else {
                            j7 = get64(elfByteChannel, byteBufferAllocate, j21 + 16);
                        }
                        if (z) {
                            j6 = j13;
                            j8 = getu32(elfByteChannel, byteBufferAllocate, j21 + 20);
                        } else {
                            j6 = j13;
                            j8 = get64(elfByteChannel, byteBufferAllocate, j21 + 40);
                        }
                        if (j7 <= j18 && j18 < j8 + j7) {
                            if (z) {
                                j9 = getu32(elfByteChannel, byteBufferAllocate, j21 + 4);
                            } else {
                                j9 = get64(elfByteChannel, byteBufferAllocate, j21 + 8);
                            }
                            j4 = j9 + (j18 - j7);
                            j3 = 0;
                        }
                    } else {
                        j6 = j13;
                    }
                    j21 += (long) i;
                    i3++;
                    j13 = j6;
                    j = 1;
                }
                if (j4 == j3) {
                    throw new ElfError("did not find file offset of DT_STRTAB table");
                }
                String[] strArr = new String[i2];
                long j22 = j20;
                int i4 = 0;
                while (true) {
                    long j23 = z ? getu32(elfByteChannel, byteBufferAllocate, j22) : get64(elfByteChannel, byteBufferAllocate, j22);
                    if (j23 == 1) {
                        strArr[i4] = getSz(elfByteChannel, byteBufferAllocate, (z ? getu32(elfByteChannel, byteBufferAllocate, j22 + 4) : get64(elfByteChannel, byteBufferAllocate, j22 + 8)) + j4);
                        if (i4 == Integer.MAX_VALUE) {
                            throw new ElfError(str);
                        }
                        i4++;
                        str2 = str;
                    } else {
                        str2 = str;
                    }
                    j22 += z ? 8L : 16L;
                    if (j23 == 0) {
                        if (i4 == i2) {
                            return strArr;
                        }
                        throw new ElfError(str2);
                    }
                    str = str2;
                }
            }
        }
    }

    private static String getSz(ElfByteChannel elfByteChannel, ByteBuffer byteBuffer, long j) throws IOException {
        StringBuilder sb = new StringBuilder();
        while (true) {
            long j2 = 1 + j;
            short u8Var = getu8(elfByteChannel, byteBuffer, j);
            if (u8Var != 0) {
                sb.append((char) u8Var);
                j = j2;
            } else {
                return sb.toString();
            }
        }
    }

    private static void read(ElfByteChannel elfByteChannel, ByteBuffer byteBuffer, int i, long j) throws IOException {
        int i2;
        byteBuffer.position(0);
        byteBuffer.limit(i);
        while (byteBuffer.remaining() > 0 && (i2 = elfByteChannel.read(byteBuffer, j)) != -1) {
            j += (long) i2;
        }
        if (byteBuffer.remaining() > 0) {
            throw new ElfError("ELF file truncated");
        }
        byteBuffer.position(0);
    }

    private static long get64(ElfByteChannel elfByteChannel, ByteBuffer byteBuffer, long j) throws IOException {
        read(elfByteChannel, byteBuffer, 8, j);
        return byteBuffer.getLong();
    }

    private static long getu32(ElfByteChannel elfByteChannel, ByteBuffer byteBuffer, long j) throws IOException {
        read(elfByteChannel, byteBuffer, 4, j);
        return ((long) byteBuffer.getInt()) & InternalZipConstants.ZIP_64_SIZE_LIMIT;
    }

    private static int getu16(ElfByteChannel elfByteChannel, ByteBuffer byteBuffer, long j) throws IOException {
        read(elfByteChannel, byteBuffer, 2, j);
        return byteBuffer.getShort() & UShort.MAX_VALUE;
    }

    private static short getu8(ElfByteChannel elfByteChannel, ByteBuffer byteBuffer, long j) throws IOException {
        read(elfByteChannel, byteBuffer, 1, j);
        return (short) (byteBuffer.get() & 255);
    }

    private static class ElfError extends RuntimeException {
        ElfError(String str) {
            super(str);
        }
    }
}
