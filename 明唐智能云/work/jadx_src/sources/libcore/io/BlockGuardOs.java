package libcore.io;

import android.system.ErrnoException;
import android.system.StructStat;
import android.system.StructStatVfs;
import android.util.MutableLong;
import java.io.FileDescriptor;
import java.io.InterruptedIOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes2.dex */
public class BlockGuardOs implements Os {
    @Override // libcore.io.Os
    public void chmod(String str, int i) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public void chown(String str, int i, int i2) throws ErrnoException {
    }

    public void close(FileDescriptor fileDescriptor) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public void fchmod(FileDescriptor fileDescriptor, int i) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public void fchown(FileDescriptor fileDescriptor, int i, int i2) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public void fdatasync(FileDescriptor fileDescriptor) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public StructStat fstat(FileDescriptor fileDescriptor) throws ErrnoException {
        return null;
    }

    @Override // libcore.io.Os
    public StructStatVfs fstatvfs(FileDescriptor fileDescriptor) throws ErrnoException {
        return null;
    }

    @Override // libcore.io.Os
    public void lchown(String str, int i, int i2) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public void link(String str, String str2) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public long lseek(FileDescriptor fileDescriptor, long j, int i) throws ErrnoException {
        return 0L;
    }

    @Override // libcore.io.Os
    public StructStat lstat(String str) throws ErrnoException {
        return null;
    }

    @Override // libcore.io.Os
    public void mkdir(String str, int i) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public void mkfifo(String str, int i) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public FileDescriptor open(String str, int i, int i2) throws ErrnoException {
        return null;
    }

    @Override // libcore.io.Os
    public void posix_fallocate(FileDescriptor fileDescriptor, long j, long j2) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public int pread(FileDescriptor fileDescriptor, ByteBuffer byteBuffer, long j) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public int pread(FileDescriptor fileDescriptor, byte[] bArr, int i, int i2, long j) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public int pwrite(FileDescriptor fileDescriptor, ByteBuffer byteBuffer, long j) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public int pwrite(FileDescriptor fileDescriptor, byte[] bArr, int i, int i2, long j) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public int read(FileDescriptor fileDescriptor, ByteBuffer byteBuffer) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public int read(FileDescriptor fileDescriptor, byte[] bArr, int i, int i2) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public String readlink(String str) throws ErrnoException {
        return null;
    }

    @Override // libcore.io.Os
    public int readv(FileDescriptor fileDescriptor, Object[] objArr, int[] iArr, int[] iArr2) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public String realpath(String str) throws ErrnoException {
        return null;
    }

    @Override // libcore.io.Os
    public void remove(String str) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public void rename(String str, String str2) {
    }

    @Override // libcore.io.Os
    public long sendfile(FileDescriptor fileDescriptor, FileDescriptor fileDescriptor2, MutableLong mutableLong, long j) throws ErrnoException {
        return 0L;
    }

    @Override // libcore.io.Os
    public StructStat stat(String str) throws ErrnoException {
        return null;
    }

    @Override // libcore.io.Os
    public StructStatVfs statvfs(String str) throws ErrnoException {
        return null;
    }

    @Override // libcore.io.Os
    public void symlink(String str, String str2) throws ErrnoException {
    }

    @Override // libcore.io.Os
    public int write(FileDescriptor fileDescriptor, ByteBuffer byteBuffer) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public int write(FileDescriptor fileDescriptor, byte[] bArr, int i, int i2) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    @Override // libcore.io.Os
    public int writev(FileDescriptor fileDescriptor, Object[] objArr, int[] iArr, int[] iArr2) throws ErrnoException, InterruptedIOException {
        return 0;
    }

    public BlockGuardOs(Os os) {
    }
}
