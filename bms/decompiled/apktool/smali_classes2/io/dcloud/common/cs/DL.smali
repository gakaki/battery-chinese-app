.class public Lio/dcloud/common/cs/DL;
.super Ljava/lang/Object;
.source "DL.java"

# interfaces
.implements Lio/dcloud/common/DHInterface/DCI;


# static fields
.field private static mInstance:Lio/dcloud/common/DHInterface/DCI;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native cfn(Ljava/lang/String;Ljava/lang/String;)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "f"
        }
    .end annotation
.end method

.method private native dtn(Ljava/lang/String;[B)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "f"
        }
    .end annotation
.end method

.method public static getInstance()Lio/dcloud/common/DHInterface/DCI;
    .locals 1

    sget-object v0, Lio/dcloud/common/cs/DL;->mInstance:Lio/dcloud/common/DHInterface/DCI;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Lio/dcloud/common/cs/DL;

    invoke-direct {v0}, Lio/dcloud/common/cs/DL;-><init>()V

    sput-object v0, Lio/dcloud/common/cs/DL;->mInstance:Lio/dcloud/common/DHInterface/DCI;

    :cond_0
    sget-object v0, Lio/dcloud/common/cs/DL;->mInstance:Lio/dcloud/common/DHInterface/DCI;

    return-object v0
.end method

.method private native lfn(Ljava/lang/String;Ljava/lang/String;[B)[B
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "f",
            "fd"
        }
    .end annotation
.end method


# virtual methods
.method public cf(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "f"
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1, p2}, Lio/dcloud/common/cs/DL;->cfn(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public dt(Ljava/lang/String;[B)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "f"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Lio/dcloud/common/cs/DL;->dtn(Ljava/lang/String;[B)Z

    move-result p1

    return p1
.end method

.method public lf(Ljava/lang/String;Ljava/lang/String;[B)[B
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "f",
            "fd"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/common/cs/DL;->lfn(Ljava/lang/String;Ljava/lang/String;[B)[B

    move-result-object p1

    return-object p1
.end method
