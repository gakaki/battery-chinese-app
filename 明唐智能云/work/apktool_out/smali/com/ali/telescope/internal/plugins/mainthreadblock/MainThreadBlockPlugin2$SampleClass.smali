.class public Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;
.super Ljava/lang/Object;
.source "MainThreadBlockPlugin2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SampleClass"
.end annotation


# instance fields
.field private lastTraceInfo:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mMethods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;",
            ">;"
        }
    .end annotation
.end field

.field private mSampleTimes:I

.field private stringBuilder:Ljava/lang/StringBuilder;

.field final synthetic this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;Landroid/content/Context;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mMethods:Ljava/util/List;

    .line 146
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mContext:Landroid/content/Context;

    return-void
.end method

.method private isSameMethod(Ljava/lang/StackTraceElement;Ljava/lang/StackTraceElement;)Z
    .locals 2

    .line 233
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

.method private output()V
    .locals 6

    .line 241
    :try_start_0
    iget v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mSampleTimes:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_4

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, "output is begin ...."

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 245
    invoke-static {v0, v2}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 247
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->stringBuilder:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->stringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    .line 248
    :goto_0
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->b(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "background"

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Ljava/lang/String;

    move-result-object v2

    .line 249
    :goto_1
    new-instance v3, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-direct {v3, v4, v5, v0, v2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    .line 251
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v4

    invoke-interface {v4}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 253
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->c(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 254
    invoke-static {}, Lcom/ali/telescope/internal/a/a;->a()Lcom/ali/telescope/internal/a/a;

    move-result-object v3

    const-string v4, "MainThreadBlockPlugin"

    invoke-virtual {v3, v4, v2, v0}, Lcom/ali/telescope/internal/a/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    const-string v0, "output is finish "

    new-array v1, v1, [Ljava/lang/Object;

    .line 257
    invoke-static {v0, v1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :cond_4
    :goto_2
    return-void

    :catch_0
    move-exception v0

    .line 259
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    return-void
.end method

.method private recordInfo()V
    .locals 2

    .line 219
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->stringBuilder:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    .line 220
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->lastTraceInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method

.method private recordLastTraceInfo()V
    .locals 4

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 211
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;

    const-string v3, "->"

    .line 212
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v1, "\n"

    .line 214
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->lastTraceInfo:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public doSample(II)V
    .locals 9

    .line 169
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->recordLastTraceInfo()V

    .line 171
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-static {p1}, Ldalvik/system/VMStack;->getThreadStackTrace(Ljava/lang/Thread;)[Ljava/lang/StackTraceElement;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 174
    :cond_0
    array-length p2, p1

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p2, :cond_1

    .line 175
    aget-object v3, p1, v2

    .line 176
    aget-object v4, p1, p2

    aput-object v4, p1, v2

    .line 177
    aput-object v3, p1, p2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 180
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 181
    array-length p2, p1

    .line 182
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_2

    if-ge v5, p2, :cond_2

    .line 185
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;

    .line 186
    iget-object v7, v6, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->a:Ljava/lang/StackTraceElement;

    aget-object v8, p1, v5

    invoke-direct {p0, v7, v8}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->isSameMethod(Ljava/lang/StackTraceElement;Ljava/lang/StackTraceElement;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 187
    iput-wide v2, v6, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->d:J

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    if-eq v5, p2, :cond_3

    const/4 v1, 0x1

    :cond_3
    sub-int/2addr v4, v0

    :goto_2
    if-lt v4, v5, :cond_4

    .line 196
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v4, v4, -0x1

    goto :goto_2

    :cond_4
    :goto_3
    if-ge v5, p2, :cond_5

    .line 200
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mMethods:Ljava/util/List;

    new-instance v3, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;

    aget-object v4, p1, v5

    const/4 v6, 0x0

    invoke-direct {v3, v4, v6}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;-><init>(Ljava/lang/StackTraceElement;Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 203
    :cond_5
    iget p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mSampleTimes:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mSampleTimes:I

    if-eqz v1, :cond_6

    .line 205
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->recordInfo()V

    :cond_6
    return-void
.end method

.method public finishSample(III)V
    .locals 0

    .line 227
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->recordInfo()V

    .line 228
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->output()V

    return-void
.end method

.method public startSample()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "startSample = > "

    .line 150
    invoke-static {v2, v1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 151
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mMethods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 152
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {v1}, Ldalvik/system/VMStack;->getThreadStackTrace(Ljava/lang/Thread;)[Ljava/lang/StackTraceElement;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 154
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 155
    aget-object v4, v1, v3

    .line 156
    aget-object v5, v1, v2

    aput-object v5, v1, v3

    .line 157
    aput-object v4, v1, v2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 160
    :cond_0
    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 161
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mMethods:Ljava/util/List;

    new-instance v6, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;

    const/4 v7, 0x0

    invoke-direct {v6, v4, v7}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;-><init>(Ljava/lang/StackTraceElement;Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 164
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->stringBuilder:Ljava/lang/StringBuilder;

    .line 165
    iput v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;->mSampleTimes:I

    return-void
.end method
