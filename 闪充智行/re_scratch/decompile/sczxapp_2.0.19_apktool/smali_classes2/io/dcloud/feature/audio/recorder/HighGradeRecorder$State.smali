.class public Lio/dcloud/feature/audio/recorder/HighGradeRecorder$State;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/audio/recorder/HighGradeRecorder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "State"
.end annotation


# static fields
.field public static final INITIALIZED:I = 0x0

.field public static final PAUSED:I = 0x3

.field public static final PREPARED:I = 0x1

.field public static final RECORDING:I = 0x2

.field public static final STOPPED:I = 0x4

.field public static final UNINITIALIZED:I = -0x1


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/audio/recorder/HighGradeRecorder;


# direct methods
.method public constructor <init>(Lio/dcloud/feature/audio/recorder/HighGradeRecorder;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lio/dcloud/feature/audio/recorder/HighGradeRecorder$State;->this$0:Lio/dcloud/feature/audio/recorder/HighGradeRecorder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
