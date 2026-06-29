.class public Lio/dcloud/feature/audio/recorder/AudioRecorder;
.super Lio/dcloud/feature/audio/recorder/AbsRecorder;


# instance fields
.field private mRecorder:Landroid/media/MediaRecorder;


# direct methods
.method public constructor <init>(Lio/dcloud/feature/audio/recorder/RecordOption;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Lio/dcloud/feature/audio/recorder/AbsRecorder;-><init>()V

    .line 2
    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 4
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    iget-object v0, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x0

    .line 5
    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 6
    iget-object v0, p1, Lio/dcloud/feature/audio/recorder/RecordOption;->mFileName:Ljava/lang/String;

    .line 7
    invoke-static {v0}, Lio/dcloud/common/adapter/io/DHFile;->isExist(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 8
    invoke-static {v0}, Lio/dcloud/common/adapter/io/DHFile;->createFileHandler(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/common/adapter/io/DHFile;->createNewFile(Ljava/lang/Object;)B

    :cond_0
    iget-object v2, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 10
    invoke-virtual {v2, v0}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v2, 0x3

    const/4 v3, 0x1

    :try_start_1
    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 14
    iget v5, p1, Lio/dcloud/feature/audio/recorder/RecordOption;->mSamplingRate:I

    invoke-virtual {v4, v5}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 15
    iget v4, p1, Lio/dcloud/feature/audio/recorder/RecordOption;->mSamplingRate:I

    const v5, 0xac44

    if-ne v4, v5, :cond_1

    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 16
    invoke-virtual {v4, v3}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 17
    invoke-virtual {v4, v2}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    goto :goto_1

    :cond_1
    const/16 v5, 0x3e80

    if-ne v4, v5, :cond_2

    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    const/4 v5, 0x4

    .line 19
    invoke-virtual {v4, v5}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    const/4 v5, 0x2

    .line 20
    invoke-virtual {v4, v5}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    goto :goto_1

    :cond_2
    const/16 v5, 0x1f40

    if-ne v4, v5, :cond_3

    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 22
    invoke-virtual {v4, v2}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 23
    invoke-virtual {v4, v3}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    goto :goto_1

    :cond_3
    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 25
    invoke-virtual {v4, v1}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    iget-object v4, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 26
    invoke-virtual {v4, v1}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    :try_start_2
    iget-object v5, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 29
    invoke-virtual {v5}, Landroid/media/MediaRecorder;->reset()V

    iget-object v5, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 30
    invoke-virtual {v5, v1}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    iget-object v5, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 31
    invoke-virtual {v5, v0}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    const-string v0, "HighGradeRecorder.getRecorderInstence"

    .line 32
    invoke-static {v0, v4}, Lio/dcloud/common/adapter/util/Logger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 33
    iget-object p1, p1, Lio/dcloud/feature/audio/recorder/RecordOption;->mFormat:Ljava/lang/String;

    const-string v0, "3gp"

    invoke-static {p1, v0}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 34
    invoke-virtual {p1, v3}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    goto :goto_0

    .line 35
    :cond_4
    sget p1, Lio/dcloud/common/adapter/util/DeviceInfo;->sDeviceSdkVer:I

    const/16 v0, 0xa

    if-lt p1, v0, :cond_5

    iget-object p1, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 36
    invoke-virtual {p1, v2}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    goto :goto_0

    :cond_5
    iget-object p1, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 38
    invoke-virtual {p1, v1}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 40
    invoke-virtual {p1, v3}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    :goto_1
    iget-object p1, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 42
    invoke-virtual {p1}, Landroid/media/MediaRecorder;->prepare()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 44
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-void
.end method


# virtual methods
.method public pause()V
    .locals 0

    return-void
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 1
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    return-void
.end method

.method public resume()V
    .locals 0

    return-void
.end method

.method public start()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 1
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->start()V

    return-void
.end method

.method public stop()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/audio/recorder/AudioRecorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 1
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    return-void
.end method
