.class public Landroidtranscoder/engine/VideoTrackTranscoder;
.super Ljava/lang/Object;

# interfaces
.implements Landroidtranscoder/engine/TrackTranscoder;


# static fields
.field private static final DRAIN_STATE_CONSUMED:I = 0x2

.field private static final DRAIN_STATE_NONE:I = 0x0

.field private static final DRAIN_STATE_SHOULD_RETRY_IMMEDIATELY:I = 0x1

.field private static final TAG:Ljava/lang/String; = "VideoTrackTranscoder"


# instance fields
.field currentFrameCount:I

.field currentSecond:I

.field private frameRate:I

.field private mActualOutputFormat:Landroid/media/MediaFormat;

.field private final mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field private mDecoder:Landroid/media/MediaCodec;

.field private mDecoderInputBuffers:[Ljava/nio/ByteBuffer;

.field private mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

.field private mDecoderStarted:Z

.field private mEncoder:Landroid/media/MediaCodec;

.field private mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

.field private mEncoderOutputBuffers:[Ljava/nio/ByteBuffer;

.field private mEncoderStarted:Z

.field private final mExtractor:Landroid/media/MediaExtractor;

.field private mIsDecoderEOS:Z

.field private mIsEncoderEOS:Z

.field private mIsExtractorEOS:Z

.field private final mMuxer:Landroidtranscoder/engine/QueuedMuxer;

.field private final mOutputFormat:Landroid/media/MediaFormat;

.field private final mTrackIndex:I

.field private mWrittenPresentationTimeUs:J


# direct methods
.method public constructor <init>(Landroid/media/MediaExtractor;ILandroid/media/MediaFormat;Landroidtranscoder/engine/QueuedMuxer;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const/4 v0, 0x0

    iput v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentSecond:I

    iput v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentFrameCount:I

    iput-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mExtractor:Landroid/media/MediaExtractor;

    iput p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mTrackIndex:I

    iput-object p3, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mOutputFormat:Landroid/media/MediaFormat;

    iput-object p4, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mMuxer:Landroidtranscoder/engine/QueuedMuxer;

    return-void
.end method

.method private drainDecoder(J)I
    .locals 4

    iget-boolean v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mIsDecoderEOS:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    iget-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 2
    invoke-virtual {v0, v2, p1, p2}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result p1

    const/4 p2, -0x3

    const/4 v0, 0x1

    if-eq p1, p2, :cond_a

    const/4 p2, -0x2

    if-eq p1, p2, :cond_a

    const/4 p2, -0x1

    if-eq p1, p2, :cond_9

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 10
    iget p2, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_1

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    .line 11
    invoke-virtual {p2}, Landroid/media/MediaCodec;->signalEndOfInputStream()V

    iput-boolean v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mIsDecoderEOS:Z

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 13
    iput v1, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    :cond_1
    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 15
    iget p2, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez p2, :cond_2

    const/4 p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    iget-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    .line 18
    invoke-virtual {v2, p1, p2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    if-eqz p2, :cond_8

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

    .line 22
    invoke-virtual {p1}, Landroidtranscoder/engine/OutputSurface;->awaitNewImage()V

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 24
    iget-wide p1, p1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const-wide/32 v2, 0xf4240

    div-long/2addr p1, v2

    long-to-int p2, p1

    iget p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentSecond:I

    if-ne p1, p2, :cond_3

    iget p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentFrameCount:I

    add-int/2addr p1, v0

    iput p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentFrameCount:I

    goto :goto_1

    :cond_3
    iput p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentSecond:I

    iput v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentFrameCount:I

    :goto_1
    iget p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->frameRate:I

    const/16 p2, 0x1e

    const-wide/16 v0, 0x3e8

    if-gt p1, p2, :cond_4

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

    .line 40
    invoke-virtual {p1}, Landroidtranscoder/engine/OutputSurface;->drawImage()V

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 41
    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    mul-long v2, v2, v0

    invoke-virtual {p1, v2, v3}, Landroidtranscoder/engine/InputSurface;->setPresentationTime(J)V

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    .line 42
    invoke-virtual {p1}, Landroidtranscoder/engine/InputSurface;->swapBuffers()Z

    goto :goto_2

    :cond_4
    const/16 p2, 0x32

    if-gt p1, p2, :cond_6

    iget p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentFrameCount:I

    .line 45
    rem-int/lit8 p1, p1, 0x5

    if-nez p1, :cond_5

    goto :goto_2

    :cond_5
    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

    .line 48
    invoke-virtual {p1}, Landroidtranscoder/engine/OutputSurface;->drawImage()V

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 49
    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    mul-long v2, v2, v0

    invoke-virtual {p1, v2, v3}, Landroidtranscoder/engine/InputSurface;->setPresentationTime(J)V

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    .line 50
    invoke-virtual {p1}, Landroidtranscoder/engine/InputSurface;->swapBuffers()Z

    goto :goto_2

    :cond_6
    iget p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->currentFrameCount:I

    .line 54
    rem-int/lit8 p1, p1, 0x3

    if-nez p1, :cond_7

    goto :goto_2

    :cond_7
    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

    .line 57
    invoke-virtual {p1}, Landroidtranscoder/engine/OutputSurface;->drawImage()V

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 58
    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    mul-long v2, v2, v0

    invoke-virtual {p1, v2, v3}, Landroidtranscoder/engine/InputSurface;->setPresentationTime(J)V

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    .line 59
    invoke-virtual {p1}, Landroidtranscoder/engine/InputSurface;->swapBuffers()Z

    :cond_8
    :goto_2
    const/4 p1, 0x2

    return p1

    :cond_9
    return v1

    :cond_a
    return v0
.end method

.method private drainEncoder(J)I
    .locals 8

    iget-boolean v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mIsEncoderEOS:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    iget-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 2
    invoke-virtual {v0, v2, p1, p2}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result p1

    const/4 p2, -0x3

    const/4 v0, 0x1

    if-eq p1, p2, :cond_7

    const/4 p2, -0x2

    if-eq p1, p2, :cond_5

    const/4 p2, -0x1

    if-eq p1, p2, :cond_4

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mActualOutputFormat:Landroid/media/MediaFormat;

    if-eqz p2, :cond_3

    iget-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 20
    iget v7, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 p2, v7, 0x4

    if-eqz p2, :cond_1

    iput-boolean v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mIsEncoderEOS:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    .line 22
    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    :cond_1
    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 43
    iget v2, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v3, 0x2

    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    .line 45
    invoke-virtual {p2, p1, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    return v0

    :cond_2
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mMuxer:Landroidtranscoder/engine/QueuedMuxer;

    .line 48
    sget-object v2, Landroidtranscoder/engine/QueuedMuxer$SampleType;->VIDEO:Landroidtranscoder/engine/QueuedMuxer$SampleType;

    iget-object v4, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderOutputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v4, v4, p1

    invoke-virtual {v0, v2, v4, p2}, Landroidtranscoder/engine/QueuedMuxer;->writeSampleData(Landroidtranscoder/engine/QueuedMuxer$SampleType;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 49
    iget-wide v4, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iput-wide v4, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mWrittenPresentationTimeUs:J

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    .line 50
    invoke-virtual {p2, p1, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    return v3

    .line 51
    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Could not determine actual output format."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    return v1

    :cond_5
    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mActualOutputFormat:Landroid/media/MediaFormat;

    if-nez p1, :cond_6

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    .line 25
    invoke-virtual {p1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object p1

    iput-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mActualOutputFormat:Landroid/media/MediaFormat;

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mMuxer:Landroidtranscoder/engine/QueuedMuxer;

    .line 26
    sget-object v1, Landroidtranscoder/engine/QueuedMuxer$SampleType;->VIDEO:Landroidtranscoder/engine/QueuedMuxer$SampleType;

    invoke-virtual {p2, v1, p1}, Landroidtranscoder/engine/QueuedMuxer;->setOutputFormat(Landroidtranscoder/engine/QueuedMuxer$SampleType;Landroid/media/MediaFormat;)V

    return v0

    .line 27
    :cond_6
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Video output format changed twice."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    .line 32
    invoke-virtual {p1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderOutputBuffers:[Ljava/nio/ByteBuffer;

    return v0
.end method

.method private drainExtractor(J)I
    .locals 10

    iget-boolean v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mIsExtractorEOS:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mExtractor:Landroid/media/MediaExtractor;

    .line 2
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->getSampleTrackIndex()I

    move-result v0

    if-ltz v0, :cond_1

    iget v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mTrackIndex:I

    if-eq v0, v2, :cond_1

    return v1

    :cond_1
    iget-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    .line 6
    invoke-virtual {v2, p1, p2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v4

    if-gez v4, :cond_2

    return v1

    :cond_2
    const/4 p1, 0x1

    if-gez v0, :cond_3

    iput-boolean p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mIsExtractorEOS:Z

    iget-object v3, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x4

    .line 10
    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    return v1

    :cond_3
    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mExtractor:Landroid/media/MediaExtractor;

    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderInputBuffers:[Ljava/nio/ByteBuffer;

    .line 13
    aget-object v0, v0, v4

    invoke-virtual {p2, v0, v1}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v6

    iget-object p2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mExtractor:Landroid/media/MediaExtractor;

    .line 14
    invoke-virtual {p2}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result p2

    and-int/2addr p2, p1

    if-eqz p2, :cond_4

    const/4 v9, 0x1

    goto :goto_0

    :cond_4
    const/4 v9, 0x0

    :goto_0
    iget-object v3, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mExtractor:Landroid/media/MediaExtractor;

    .line 15
    invoke-virtual {p1}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    iget-object p1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mExtractor:Landroid/media/MediaExtractor;

    .line 16
    invoke-virtual {p1}, Landroid/media/MediaExtractor;->advance()Z

    const/4 p1, 0x2

    return p1
.end method


# virtual methods
.method public getDeterminedFormat()Landroid/media/MediaFormat;
    .locals 1

    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mActualOutputFormat:Landroid/media/MediaFormat;

    return-object v0
.end method

.method public getWrittenPresentationTimeUs()J
    .locals 2

    iget-wide v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mWrittenPresentationTimeUs:J

    return-wide v0
.end method

.method public isFinished()Z
    .locals 1

    iget-boolean v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mIsEncoderEOS:Z

    return v0
.end method

.method public release()V
    .locals 3

    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Landroidtranscoder/engine/OutputSurface;->release()V

    iput-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

    :cond_0
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    if-eqz v0, :cond_1

    .line 6
    invoke-virtual {v0}, Landroidtranscoder/engine/InputSurface;->release()V

    iput-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    :cond_1
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_3

    iget-boolean v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderStarted:Z

    if-eqz v2, :cond_2

    .line 10
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    :cond_2
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    .line 11
    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    iput-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    :cond_3
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_5

    iget-boolean v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderStarted:Z

    if-eqz v2, :cond_4

    .line 15
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    :cond_4
    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    .line 16
    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    iput-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    :cond_5
    return-void
.end method

.method public setup()V
    .locals 7

    const-string v0, "mime"

    iget-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mExtractor:Landroid/media/MediaExtractor;

    iget v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mTrackIndex:I

    .line 1
    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->selectTrack(I)V

    :try_start_0
    iget-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mOutputFormat:Landroid/media/MediaFormat;

    .line 3
    invoke-virtual {v1, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    iget-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mOutputFormat:Landroid/media/MediaFormat;

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 7
    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 8
    new-instance v1, Landroidtranscoder/engine/InputSurface;

    iget-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidtranscoder/engine/InputSurface;-><init>(Landroid/view/Surface;)V

    iput-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderInputSurfaceWrapper:Landroidtranscoder/engine/InputSurface;

    .line 9
    invoke-virtual {v1}, Landroidtranscoder/engine/InputSurface;->makeCurrent()V

    iget-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    .line 10
    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V

    iput-boolean v4, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderStarted:Z

    iget-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoder:Landroid/media/MediaCodec;

    .line 12
    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mEncoderOutputBuffers:[Ljava/nio/ByteBuffer;

    iget-object v1, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mExtractor:Landroid/media/MediaExtractor;

    iget v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mTrackIndex:I

    .line 14
    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v1

    const-string v2, "rotation-degrees"

    .line 15
    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    .line 19
    invoke-virtual {v1, v2, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 22
    :cond_0
    invoke-virtual {v1, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "video/"

    .line 23
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "frame-rate"

    .line 24
    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 25
    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->frameRate:I

    .line 29
    :cond_1
    new-instance v2, Landroidtranscoder/engine/OutputSurface;

    invoke-direct {v2}, Landroidtranscoder/engine/OutputSurface;-><init>()V

    iput-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

    .line 31
    :try_start_1
    invoke-virtual {v1, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0

    iput-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    iget-object v2, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderOutputSurfaceWrapper:Landroidtranscoder/engine/OutputSurface;

    .line 35
    invoke-virtual {v2}, Landroidtranscoder/engine/OutputSurface;->getSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    .line 36
    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    iput-boolean v4, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderStarted:Z

    iget-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoder:Landroid/media/MediaCodec;

    .line 38
    invoke-virtual {v0}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroidtranscoder/engine/VideoTrackTranscoder;->mDecoderInputBuffers:[Ljava/nio/ByteBuffer;

    return-void

    :catch_0
    move-exception v0

    .line 39
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 40
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public stepPipeline()Z
    .locals 5

    const/4 v0, 0x0

    :goto_0
    const-wide/16 v1, 0x0

    .line 1
    invoke-direct {p0, v1, v2}, Landroidtranscoder/engine/VideoTrackTranscoder;->drainEncoder(J)I

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    .line 3
    :cond_0
    invoke-direct {p0, v1, v2}, Landroidtranscoder/engine/VideoTrackTranscoder;->drainDecoder(J)I

    move-result v3

    if-eqz v3, :cond_1

    const/4 v0, 0x1

    :cond_1
    if-eq v3, v4, :cond_0

    .line 7
    :goto_1
    invoke-direct {p0, v1, v2}, Landroidtranscoder/engine/VideoTrackTranscoder;->drainExtractor(J)I

    move-result v3

    if-eqz v3, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    return v0
.end method
