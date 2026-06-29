.class public Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;
.super Ljava/lang/Object;
.source "MainThreadBlockPlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SampleClass"
.end annotation


# static fields
.field private static final METHOD_ENTER:I = 0x0

.field private static final METHOD_EXIT:I = 0x1


# instance fields
.field private mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

.field private mContext:Landroid/content/Context;

.field private mHoleBytes:[B

.field private mIdToPosition:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mLastTrace:[Ljava/lang/StackTraceElement;

.field private mMethods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/StackTraceElement;",
            ">;"
        }
    .end annotation
.end field

.field private mNumMethodCalls:I

.field private mSampleTimes:I

.field private mTidBytes:[B

.field final synthetic this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;Landroid/content/Context;)V
    .locals 1

    .line 168
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mMethods:Ljava/util/List;

    .line 154
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mIdToPosition:Ljava/util/Map;

    .line 156
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    const/16 v0, 0x1000

    invoke-direct {p1, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    const/4 p1, 0x2

    new-array p1, p1, [B

    .line 158
    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mTidBytes:[B

    const/16 p1, 0xe

    new-array p1, p1, [B

    .line 160
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mHoleBytes:[B

    .line 169
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mContext:Landroid/content/Context;

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x0t
    .end array-data
.end method

.method private encodeTraceMethod(Ljava/lang/StackTraceElement;)I
    .locals 3

    .line 268
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    mul-int v0, v0, v1

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v1

    add-int/2addr v0, v1

    .line 269
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mIdToPosition:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 272
    :cond_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mIdToPosition:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    :goto_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mIdToPosition:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method private initHeader()V
    .locals 3

    .line 239
    :try_start_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 240
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    const v1, 0x574f4c53

    invoke-static {v1}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 241
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    const/4 v1, 0x3

    invoke-static {v1}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 242
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x20

    invoke-static {v1}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 243
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/ali/telescope/util/b;->a(J)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 244
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0xe

    invoke-static {v1}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 245
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mHoleBytes:[B

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 247
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private isSameMethod(Ljava/lang/StackTraceElement;Ljava/lang/StackTraceElement;)Z
    .locals 2

    .line 279
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p1

    invoke-virtual {p2}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p2

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private methodEvent(Ljava/lang/StackTraceElement;ZII)V
    .locals 1

    .line 254
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->encodeTraceMethod(Ljava/lang/StackTraceElement;)I

    move-result p1

    shl-int/lit8 p1, p1, 0x2

    xor-int/lit8 p2, p2, 0x1

    or-int/2addr p1, p2

    .line 258
    :try_start_0
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mTidBytes:[B

    invoke-virtual {p2, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 259
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    invoke-static {p1}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 260
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    invoke-static {p4}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 261
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    invoke-static {p3}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 263
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private onMethodEnter(Ljava/lang/StackTraceElement;II)V
    .locals 1

    const/4 v0, 0x1

    .line 229
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->methodEvent(Ljava/lang/StackTraceElement;ZII)V

    .line 230
    iget p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mNumMethodCalls:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mNumMethodCalls:I

    return-void
.end method

.method private onMethodExit(Ljava/lang/StackTraceElement;II)V
    .locals 1

    const/4 v0, 0x0

    .line 234
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->methodEvent(Ljava/lang/StackTraceElement;ZII)V

    return-void
.end method

.method private output(III)V
    .locals 6

    const-string p3, "\t"

    .line 287
    :try_start_0
    iget v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mSampleTimes:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_8

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    const-string v0, "output is begin ...."

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 291
    invoke-static {v0, v2}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "*extra-info\n"

    .line 293
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "current-page="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "\n"

    if-nez v3, :cond_1

    :try_start_1
    const-string v3, ""

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-static {v5}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "msg-time="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sample-times="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mSampleTimes:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "time="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "last-pause-time="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "*extra-info-end\n"

    .line 299
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "*version\n"

    .line 300
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "3\n"

    .line 301
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "data-file-overflow=false\n"

    .line 302
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "clock=dual\n"

    .line 303
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "elapsed-time-usec="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "num-method-calls="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mNumMethodCalls:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "clock-call-overhead-nsec=0\n"

    .line 306
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "vm=art\n"

    .line 307
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "pid="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "*threads\n"

    .line 309
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "1\tmain\n"

    .line 310
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "*methods\n"

    .line 311
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/4 v2, 0x2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/StackTraceElement;

    .line 313
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0x"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->encodeTraceMethod(Ljava/lang/StackTraceElement;)I

    move-result v5

    shl-int/lit8 v2, v5, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\t()V"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const-string p1, "*end\n"

    .line 315
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "utf-8"

    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 318
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mByteArrayOutputStream:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    new-array p3, v2, [[B

    aput-object p1, p3, v1

    const/4 p1, 0x1

    aput-object p2, p3, p1

    .line 320
    invoke-static {p3}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object p1

    .line 322
    new-instance p2, Ljava/io/FileOutputStream;

    new-instance p3, Ljava/io/File;

    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v5, "ok.txt"

    invoke-direct {p3, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p2, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 323
    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 324
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 326
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 329
    :try_start_2
    new-instance p3, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {p3, p2}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 330
    :try_start_3
    invoke-virtual {p3, p1}, Ljava/util/zip/GZIPOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 333
    :try_start_4
    invoke-virtual {p3}, Ljava/util/zip/GZIPOutputStream;->close()V

    .line 337
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    .line 338
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V

    if-eqz p3, :cond_6

    .line 340
    array-length p2, p3

    if-nez p2, :cond_3

    goto :goto_3

    .line 345
    :cond_3
    invoke-static {p3, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p2

    .line 346
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-static {p3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->b(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Z

    move-result p3

    if-eqz p3, :cond_4

    const-string p3, "background"

    goto :goto_2

    :cond_4
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-static {p3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Ljava/lang/String;

    move-result-object p3

    .line 347
    :goto_2
    new-instance v2, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v2, v3, v4, p2, p3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    .line 349
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v3

    invoke-interface {v3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 351
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->c(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 352
    invoke-static {}, Lcom/ali/telescope/internal/a/a;->a()Lcom/ali/telescope/internal/a/a;

    move-result-object v2

    const-string v3, "MainThreadBlockPlugin"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, p3, v0}, Lcom/ali/telescope/internal/a/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 355
    :cond_5
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "output is finish , before size : "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " decode size : "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_6

    :cond_6
    :goto_3
    const-string p1, "bytes compressed failed"

    new-array p2, v1, [Ljava/lang/Object;

    .line 341
    invoke-static {p1, p2}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception p1

    move-object v4, p3

    goto :goto_4

    :catchall_1
    move-exception p1

    :goto_4
    if-eqz v4, :cond_7

    .line 333
    invoke-virtual {v4}, Ljava/util/zip/GZIPOutputStream;->close()V

    :cond_7
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_8
    :goto_5
    return-void

    :catch_0
    move-exception p1

    .line 357
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_6
    return-void
.end method


# virtual methods
.method public doSample(II)V
    .locals 5

    .line 183
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {v0}, Ldalvik/system/VMStack;->getThreadStackTrace(Ljava/lang/Thread;)[Ljava/lang/StackTraceElement;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 186
    :cond_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    if-nez v1, :cond_1

    .line 187
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    .line 188
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_5

    .line 189
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    aget-object v2, v2, v1

    invoke-direct {p0, v2, p1, p2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->onMethodEnter(Ljava/lang/StackTraceElement;II)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 192
    :cond_1
    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    .line 193
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    :goto_1
    if-ltz v1, :cond_3

    if-ltz v2, :cond_3

    .line 196
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    aget-object v3, v3, v1

    aget-object v4, v0, v2

    invoke-direct {p0, v3, v4}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->isSameMethod(Ljava/lang/StackTraceElement;Ljava/lang/StackTraceElement;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_3
    :goto_2
    const/4 v3, 0x0

    :goto_3
    if-gt v3, v1, :cond_4

    .line 202
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    aget-object v4, v4, v3

    invoke-direct {p0, v4, p1, p2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->onMethodExit(Ljava/lang/StackTraceElement;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    if-ltz v2, :cond_5

    .line 206
    aget-object v1, v0, v2

    invoke-direct {p0, v1, p1, p2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->onMethodEnter(Ljava/lang/StackTraceElement;II)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_4

    .line 209
    :cond_5
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    .line 210
    iget p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mSampleTimes:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mSampleTimes:I

    return-void
.end method

.method public finishSample(III)V
    .locals 3

    add-int/lit8 p3, p3, 0x1

    .line 217
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 220
    :goto_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 221
    aget-object v1, v1, v0

    invoke-direct {p0, v1, p2, p3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->onMethodExit(Ljava/lang/StackTraceElement;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 224
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->output(III)V

    return-void
.end method

.method public startSample()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "startSample = > "

    .line 173
    invoke-static {v2, v1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 174
    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mLastTrace:[Ljava/lang/StackTraceElement;

    .line 175
    iput v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mNumMethodCalls:I

    .line 176
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 177
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mIdToPosition:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 178
    iput v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->mSampleTimes:I

    .line 179
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;->initHeader()V

    return-void
.end method
