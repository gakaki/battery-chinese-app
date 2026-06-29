package net.lingala.zip4j.tasks;

import com.taobao.weex.p023el.parse.Operators;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.nio.charset.Charset;
import java.util.List;
import net.lingala.zip4j.exception.ZipException;
import net.lingala.zip4j.headers.HeaderSignature;
import net.lingala.zip4j.headers.HeaderWriter;
import net.lingala.zip4j.model.EndOfCentralDirectoryRecord;
import net.lingala.zip4j.model.FileHeader;
import net.lingala.zip4j.model.Zip4jConfig;
import net.lingala.zip4j.model.Zip64EndOfCentralDirectoryLocator;
import net.lingala.zip4j.model.Zip64EndOfCentralDirectoryRecord;
import net.lingala.zip4j.model.ZipModel;
import net.lingala.zip4j.model.enums.RandomAccessFileMode;
import net.lingala.zip4j.progress.ProgressMonitor;
import net.lingala.zip4j.tasks.AsyncZipTask;
import net.lingala.zip4j.util.FileUtils;
import net.lingala.zip4j.util.RawIO;

/* JADX INFO: loaded from: classes2.dex */
public class MergeSplitZipFileTask extends AsyncZipTask<MergeSplitZipFileTaskParameters> {
    private final RawIO rawIO;
    private final ZipModel zipModel;

    public static class MergeSplitZipFileTaskParameters extends AbstractZipTaskParameters {
        private File outputZipFile;

        public MergeSplitZipFileTaskParameters(File file, Zip4jConfig zip4jConfig) {
            super(zip4jConfig);
            this.outputZipFile = file;
        }
    }

    public MergeSplitZipFileTask(ZipModel zipModel, AsyncZipTask.AsyncTaskParameters asyncTaskParameters) {
        super(asyncTaskParameters);
        this.rawIO = new RawIO();
        this.zipModel = zipModel;
    }

    private RandomAccessFile createSplitZipFileStream(ZipModel zipModel, int i) throws FileNotFoundException {
        return new RandomAccessFile(getNextSplitZipFile(zipModel, i), RandomAccessFileMode.READ.getValue());
    }

    private File getNextSplitZipFile(ZipModel zipModel, int i) {
        if (i == zipModel.getEndOfCentralDirectoryRecord().getNumberOfThisDisk()) {
            return zipModel.getZipFile();
        }
        return new File(zipModel.getZipFile().getPath().substring(0, zipModel.getZipFile().getPath().lastIndexOf(Operators.DOT_STR)) + (i >= 9 ? ".z" : ".z0") + (i + 1));
    }

    private void updateFileHeaderOffsetsForIndex(List<FileHeader> list, long j, int i, int i2) {
        for (FileHeader fileHeader : list) {
            if (fileHeader.getDiskNumberStart() == i) {
                fileHeader.setOffsetLocalHeader((fileHeader.getOffsetLocalHeader() + j) - ((long) i2));
                fileHeader.setDiskNumberStart(0);
            }
        }
    }

    private void updateHeadersForMergeSplitFileAction(ZipModel zipModel, long j, OutputStream outputStream, Charset charset) throws IOException, CloneNotSupportedException {
        ZipModel zipModel2 = (ZipModel) zipModel.clone();
        zipModel2.getEndOfCentralDirectoryRecord().setOffsetOfStartOfCentralDirectory(j);
        updateSplitZipModel(zipModel2, j);
        new HeaderWriter().finalizeZipFileWithoutValidations(zipModel2, outputStream, charset);
    }

    private void updateSplitEndCentralDirectory(ZipModel zipModel) {
        int size = zipModel.getCentralDirectory().getFileHeaders().size();
        EndOfCentralDirectoryRecord endOfCentralDirectoryRecord = zipModel.getEndOfCentralDirectoryRecord();
        endOfCentralDirectoryRecord.setNumberOfThisDisk(0);
        endOfCentralDirectoryRecord.setNumberOfThisDiskStartOfCentralDir(0);
        endOfCentralDirectoryRecord.setTotalNumberOfEntriesInCentralDirectory(size);
        endOfCentralDirectoryRecord.setTotalNumberOfEntriesInCentralDirectoryOnThisDisk(size);
    }

    private void updateSplitZip64EndCentralDirLocator(ZipModel zipModel, long j) {
        if (zipModel.getZip64EndOfCentralDirectoryLocator() == null) {
            return;
        }
        Zip64EndOfCentralDirectoryLocator zip64EndOfCentralDirectoryLocator = zipModel.getZip64EndOfCentralDirectoryLocator();
        zip64EndOfCentralDirectoryLocator.setNumberOfDiskStartOfZip64EndOfCentralDirectoryRecord(0);
        zip64EndOfCentralDirectoryLocator.setOffsetZip64EndOfCentralDirectoryRecord(zip64EndOfCentralDirectoryLocator.getOffsetZip64EndOfCentralDirectoryRecord() + j);
        zip64EndOfCentralDirectoryLocator.setTotalNumberOfDiscs(1);
    }

    private void updateSplitZip64EndCentralDirRec(ZipModel zipModel, long j) {
        if (zipModel.getZip64EndOfCentralDirectoryRecord() == null) {
            return;
        }
        Zip64EndOfCentralDirectoryRecord zip64EndOfCentralDirectoryRecord = zipModel.getZip64EndOfCentralDirectoryRecord();
        zip64EndOfCentralDirectoryRecord.setNumberOfThisDisk(0);
        zip64EndOfCentralDirectoryRecord.setNumberOfThisDiskStartOfCentralDirectory(0);
        zip64EndOfCentralDirectoryRecord.setTotalNumberOfEntriesInCentralDirectoryOnThisDisk(zipModel.getEndOfCentralDirectoryRecord().getTotalNumberOfEntriesInCentralDirectory());
        zip64EndOfCentralDirectoryRecord.setOffsetStartCentralDirectoryWRTStartDiskNumber(zip64EndOfCentralDirectoryRecord.getOffsetStartCentralDirectoryWRTStartDiskNumber() + j);
    }

    private void updateSplitZipModel(ZipModel zipModel, long j) {
        zipModel.setSplitArchive(false);
        updateSplitEndCentralDirectory(zipModel);
        if (zipModel.isZip64Format()) {
            updateSplitZip64EndCentralDirLocator(zipModel, j);
            updateSplitZip64EndCentralDirRec(zipModel, j);
        }
    }

    @Override // net.lingala.zip4j.tasks.AsyncZipTask
    protected ProgressMonitor.Task getTask() {
        return ProgressMonitor.Task.MERGE_ZIP_FILES;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // net.lingala.zip4j.tasks.AsyncZipTask
    public long calculateTotalWork(MergeSplitZipFileTaskParameters mergeSplitZipFileTaskParameters) {
        long length = 0;
        if (!this.zipModel.isSplitArchive()) {
            return 0L;
        }
        for (int i = 0; i <= this.zipModel.getEndOfCentralDirectoryRecord().getNumberOfThisDisk(); i++) {
            length += getNextSplitZipFile(this.zipModel, i).length();
        }
        return length;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Removed duplicated region for block: B:20:0x005c A[Catch: all -> 0x0050, TRY_LEAVE, TryCatch #1 {all -> 0x0050, blocks: (B:12:0x0037, B:20:0x005c, B:15:0x004c), top: B:71:0x0037 }] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x008e  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0090  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x00bb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:86:? A[Catch: all -> 0x00e7, SYNTHETIC, TryCatch #4 {all -> 0x00e7, blocks: (B:30:0x00a3, B:45:0x00c4, B:44:0x00c1, B:46:0x00c5, B:50:0x00de, B:51:0x00e6, B:40:0x00bb), top: B:77:0x001f, inners: #7 }] */
    @Override // net.lingala.zip4j.tasks.AsyncZipTask
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void executeTask(MergeSplitZipFileTaskParameters mergeSplitZipFileTaskParameters, ProgressMonitor progressMonitor) throws Throwable {
        FileOutputStream fileOutputStream;
        RandomAccessFile randomAccessFile;
        Throwable th;
        int i;
        int i2;
        if (!this.zipModel.isSplitArchive()) {
            ZipException zipException = new ZipException("archive not a split zip file");
            progressMonitor.endProgressMonitor(zipException);
            throw zipException;
        }
        try {
            FileOutputStream fileOutputStream2 = new FileOutputStream(mergeSplitZipFileTaskParameters.outputZipFile);
            try {
                int numberOfThisDisk = this.zipModel.getEndOfCentralDirectoryRecord().getNumberOfThisDisk();
                try {
                    if (numberOfThisDisk <= 0) {
                        throw new ZipException("zip archive not a split zip file");
                    }
                    long j = 0;
                    long j2 = 0;
                    int i3 = 0;
                    int i4 = 0;
                    while (i4 <= numberOfThisDisk) {
                        RandomAccessFile randomAccessFileCreateSplitZipFileStream = createSplitZipFileStream(this.zipModel, i4);
                        try {
                            long length = randomAccessFileCreateSplitZipFileStream.length();
                            if (i4 == 0) {
                                try {
                                    if (this.rawIO.readIntLittleEndian(randomAccessFileCreateSplitZipFileStream) == HeaderSignature.SPLIT_ZIP.getValue()) {
                                        i = 4;
                                        i2 = 4;
                                        if (i4 == numberOfThisDisk) {
                                            length = this.zipModel.getEndOfCentralDirectoryRecord().getOffsetOfStartOfCentralDirectory();
                                        }
                                        long j3 = length;
                                        long j4 = i;
                                        randomAccessFile = randomAccessFileCreateSplitZipFileStream;
                                        try {
                                            FileUtils.copyFile(randomAccessFileCreateSplitZipFileStream, fileOutputStream2, j4, j3, progressMonitor, mergeSplitZipFileTaskParameters.zip4jConfig.getBufferSize());
                                            j2 += j3 - j4;
                                            int i5 = i4;
                                            long j5 = j;
                                            int i6 = numberOfThisDisk;
                                            fileOutputStream = fileOutputStream2;
                                        } catch (Throwable th2) {
                                            th = th2;
                                            fileOutputStream = fileOutputStream2;
                                        }
                                        try {
                                            updateFileHeaderOffsetsForIndex(this.zipModel.getCentralDirectory().getFileHeaders(), i4 == 0 ? j : j2, i5, i2);
                                            verifyIfTaskIsCancelled();
                                            randomAccessFile.close();
                                            i4 = i5 + 1;
                                            numberOfThisDisk = i6;
                                            fileOutputStream2 = fileOutputStream;
                                            j = j5;
                                            i3 = i2;
                                        } catch (Throwable th3) {
                                            th = th3;
                                            th = th;
                                            if (randomAccessFile != null) {
                                            }
                                        }
                                    } else {
                                        randomAccessFileCreateSplitZipFileStream.seek(j);
                                        i2 = i3;
                                        i = 0;
                                        if (i4 == numberOfThisDisk) {
                                        }
                                        long j32 = length;
                                        long j42 = i;
                                        randomAccessFile = randomAccessFileCreateSplitZipFileStream;
                                        FileUtils.copyFile(randomAccessFileCreateSplitZipFileStream, fileOutputStream2, j42, j32, progressMonitor, mergeSplitZipFileTaskParameters.zip4jConfig.getBufferSize());
                                        j2 += j32 - j42;
                                        int i52 = i4;
                                        long j52 = j;
                                        int i62 = numberOfThisDisk;
                                        fileOutputStream = fileOutputStream2;
                                        updateFileHeaderOffsetsForIndex(this.zipModel.getCentralDirectory().getFileHeaders(), i4 == 0 ? j : j2, i52, i2);
                                        verifyIfTaskIsCancelled();
                                        randomAccessFile.close();
                                        i4 = i52 + 1;
                                        numberOfThisDisk = i62;
                                        fileOutputStream2 = fileOutputStream;
                                        j = j52;
                                        i3 = i2;
                                    }
                                } catch (Throwable th4) {
                                    th = th4;
                                    fileOutputStream = fileOutputStream2;
                                    randomAccessFile = randomAccessFileCreateSplitZipFileStream;
                                }
                            } else {
                                i2 = i3;
                                i = 0;
                                if (i4 == numberOfThisDisk) {
                                }
                                long j322 = length;
                                long j422 = i;
                                randomAccessFile = randomAccessFileCreateSplitZipFileStream;
                                FileUtils.copyFile(randomAccessFileCreateSplitZipFileStream, fileOutputStream2, j422, j322, progressMonitor, mergeSplitZipFileTaskParameters.zip4jConfig.getBufferSize());
                                j2 += j322 - j422;
                                int i522 = i4;
                                long j522 = j;
                                int i622 = numberOfThisDisk;
                                fileOutputStream = fileOutputStream2;
                                updateFileHeaderOffsetsForIndex(this.zipModel.getCentralDirectory().getFileHeaders(), i4 == 0 ? j : j2, i522, i2);
                                verifyIfTaskIsCancelled();
                                randomAccessFile.close();
                                i4 = i522 + 1;
                                numberOfThisDisk = i622;
                                fileOutputStream2 = fileOutputStream;
                                j = j522;
                                i3 = i2;
                            }
                        } catch (Throwable th5) {
                            th = th5;
                            fileOutputStream = fileOutputStream2;
                            randomAccessFile = randomAccessFileCreateSplitZipFileStream;
                        }
                        if (randomAccessFile != null) {
                            throw th;
                        }
                        try {
                            randomAccessFile.close();
                            throw th;
                        } catch (Throwable th6) {
                            th.addSuppressed(th6);
                            throw th;
                        }
                    }
                    FileOutputStream fileOutputStream3 = fileOutputStream2;
                    updateHeadersForMergeSplitFileAction(this.zipModel, j2, fileOutputStream3, mergeSplitZipFileTaskParameters.zip4jConfig.getCharset());
                    progressMonitor.endProgressMonitor();
                    fileOutputStream3.close();
                } catch (Throwable th7) {
                    th = th7;
                    Throwable th8 = th;
                    try {
                        fileOutputStream.close();
                        throw th8;
                    } catch (Throwable th9) {
                        th8.addSuppressed(th9);
                        throw th8;
                    }
                }
            } catch (Throwable th10) {
                th = th10;
                fileOutputStream = fileOutputStream2;
            }
        } catch (CloneNotSupportedException e) {
            throw new ZipException(e);
        }
    }
}
