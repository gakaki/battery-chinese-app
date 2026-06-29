.class Lio/dcloud/common/util/ThreadPool$ThreadPoolHolder;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/common/util/ThreadPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ThreadPoolHolder"
.end annotation


# static fields
.field static mInstance:Lio/dcloud/common/util/ThreadPool;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lio/dcloud/common/util/ThreadPool;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/dcloud/common/util/ThreadPool;-><init>(Lio/dcloud/common/util/ThreadPool$1;)V

    sput-object v0, Lio/dcloud/common/util/ThreadPool$ThreadPoolHolder;->mInstance:Lio/dcloud/common/util/ThreadPool;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
