.class public Lio/dcloud/common/util/TestUtil$DCErrorInfo;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/common/util/TestUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DCErrorInfo"
.end annotation


# instance fields
.field ec:I

.field et:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lio/dcloud/common/util/TestUtil$DCErrorInfo;->ec:I

    .line 3
    iput p2, p0, Lio/dcloud/common/util/TestUtil$DCErrorInfo;->et:I

    return-void
.end method
