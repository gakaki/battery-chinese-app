package libcore.io;

import android.system.ErrnoException;
import android.system.StructStat;
import android.system.StructStatVfs;
import android.util.MutableLong;
import com.ali.telescope.util.f;
import java.io.FileDescriptor;
import java.io.InterruptedIOException;
import java.lang.reflect.Field;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes2.dex */
public class BlockGuardOsWrapper extends BlockGuardOs {
    private static BlockGuardOsWrapper sInstance;
    private FDNewListener mFDNewListener;
    private IOEventListener mIOEventListener;

    public interface FDNewListener {
        void onNewFd(FileDescriptor fileDescriptor);
    }

    public interface IOEventListener {
        void onReadFromDisk(int i);

        void onWriteToDisk(int i);
    }

    private BlockGuardOsWrapper(Os os) {
        super(os);
    }

    public void setIOEventListener(IOEventListener iOEventListener) {
        this.mIOEventListener = iOEventListener;
    }

    public void setFDNewListener(FDNewListener fDNewListener) {
        this.mFDNewListener = fDNewListener;
    }

    public static synchronized BlockGuardOsWrapper instance() {
        BlockGuardOsWrapper blockGuardOsWrapper;
        if (sInstance == null) {
            try {
                try {
                    Field fieldA = f.a(BlockGuardOsWrapper.class.getClassLoader(), "libcore.io.Libcore", "os");
                    fieldA.setAccessible(true);
                    Object obj = fieldA.get(null);
                    Field declaredField = null;
                    for (Class<? super Object> superclass = obj.getClass().getSuperclass(); superclass != null; superclass = superclass.getSuperclass()) {
                        try {
                            declaredField = superclass.getDeclaredField("os");
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                        if (declaredField != null) {
                            break;
                        }
                    }
                    if (declaredField != null) {
                        declaredField.setAccessible(true);
                        BlockGuardOsWrapper blockGuardOsWrapper2 = new BlockGuardOsWrapper((Os) declaredField.get(obj));
                        sInstance = blockGuardOsWrapper2;
                        fieldA.set(null, blockGuardOsWrapper2);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                    if (sInstance == null) {
                        blockGuardOsWrapper = new BlockGuardOsWrapper(null);
                    }
                }
                if (sInstance == null) {
                    blockGuardOsWrapper = new BlockGuardOsWrapper(null);
                    sInstance = blockGuardOsWrapper;
                }
            } catch (Throwable th) {
                if (sInstance == null) {
                    sInstance = new BlockGuardOsWrapper(null);
                }
                throw th;
            }
        }
        return sInstance;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void chmod(String str, int i) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.chmod(str, i);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void chown(String str, int i, int i2) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.chown(str, i, i2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void fchmod(FileDescriptor fileDescriptor, int i) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.fchmod(fileDescriptor, i);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void fchown(FileDescriptor fileDescriptor, int i, int i2) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.fchown(fileDescriptor, i, i2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void fdatasync(FileDescriptor fileDescriptor) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.fdatasync(fileDescriptor);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public StructStat fstat(FileDescriptor fileDescriptor) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        StructStat structStatFstat = super.fstat(fileDescriptor);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return structStatFstat;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public StructStatVfs fstatvfs(FileDescriptor fileDescriptor) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        StructStatVfs structStatVfsFstatvfs = super.fstatvfs(fileDescriptor);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return structStatVfsFstatvfs;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void lchown(String str, int i, int i2) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.lchown(str, i, i2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void link(String str, String str2) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.link(str, str2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public long lseek(FileDescriptor fileDescriptor, long j, int i) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jLseek = super.lseek(fileDescriptor, j, i);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return jLseek;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public StructStat lstat(String str) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        StructStat structStatLstat = super.lstat(str);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return structStatLstat;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void mkdir(String str, int i) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.mkdir(str, i);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void mkfifo(String str, int i) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.mkfifo(str, i);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public FileDescriptor open(String str, int i, int i2) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        FileDescriptor fileDescriptorOpen = super.open(str, i, i2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return fileDescriptorOpen;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void posix_fallocate(FileDescriptor fileDescriptor, long j, long j2) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.posix_fallocate(fileDescriptor, j, j2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int pread(FileDescriptor fileDescriptor, ByteBuffer byteBuffer, long j) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int iPread = super.pread(fileDescriptor, byteBuffer, j);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return iPread;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int pread(FileDescriptor fileDescriptor, byte[] bArr, int i, int i2, long j) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int iPread = super.pread(fileDescriptor, bArr, i, i2, j);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return iPread;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int pwrite(FileDescriptor fileDescriptor, ByteBuffer byteBuffer, long j) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int iPwrite = super.pwrite(fileDescriptor, byteBuffer, j);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return iPwrite;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int pwrite(FileDescriptor fileDescriptor, byte[] bArr, int i, int i2, long j) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int iPwrite = super.pwrite(fileDescriptor, bArr, i, i2, j);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return iPwrite;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int read(FileDescriptor fileDescriptor, ByteBuffer byteBuffer) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int i = super.read(fileDescriptor, byteBuffer);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return i;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int read(FileDescriptor fileDescriptor, byte[] bArr, int i, int i2) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int i3 = super.read(fileDescriptor, bArr, i, i2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return i3;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public String readlink(String str) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        String str2 = super.readlink(str);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return str2;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public String realpath(String str) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        String strRealpath = super.realpath(str);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return strRealpath;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int readv(FileDescriptor fileDescriptor, Object[] objArr, int[] iArr, int[] iArr2) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int vVar = super.readv(fileDescriptor, objArr, iArr, iArr2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return vVar;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void remove(String str) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.remove(str);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void rename(String str, String str2) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.rename(str, str2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public long sendfile(FileDescriptor fileDescriptor, FileDescriptor fileDescriptor2, MutableLong mutableLong, long j) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jSendfile = super.sendfile(fileDescriptor, fileDescriptor2, mutableLong, j);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return jSendfile;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public StructStat stat(String str) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        StructStat structStatStat = super.stat(str);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return structStatStat;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public StructStatVfs statvfs(String str) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        StructStatVfs structStatVfsStatvfs = super.statvfs(str);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return structStatVfsStatvfs;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public void symlink(String str, String str2) throws ErrnoException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.symlink(str, str2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onReadFromDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int write(FileDescriptor fileDescriptor, ByteBuffer byteBuffer) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int iWrite = super.write(fileDescriptor, byteBuffer);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return iWrite;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int write(FileDescriptor fileDescriptor, byte[] bArr, int i, int i2) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int iWrite = super.write(fileDescriptor, bArr, i, i2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return iWrite;
    }

    @Override // libcore.io.BlockGuardOs, libcore.io.Os
    public int writev(FileDescriptor fileDescriptor, Object[] objArr, int[] iArr, int[] iArr2) throws ErrnoException, InterruptedIOException {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int iWritev = super.writev(fileDescriptor, objArr, iArr, iArr2);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        IOEventListener iOEventListener = this.mIOEventListener;
        if (iOEventListener != null) {
            iOEventListener.onWriteToDisk((int) (jCurrentTimeMillis2 - jCurrentTimeMillis));
        }
        return iWritev;
    }

    @Override // libcore.io.BlockGuardOs
    public void close(FileDescriptor fileDescriptor) throws ErrnoException {
        FDNewListener fDNewListener = this.mFDNewListener;
        if (fDNewListener != null) {
            fDNewListener.onNewFd(fileDescriptor);
        }
        super.close(fileDescriptor);
    }
}
