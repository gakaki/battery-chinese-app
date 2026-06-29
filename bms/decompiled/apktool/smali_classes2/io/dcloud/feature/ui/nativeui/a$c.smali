.class public Lio/dcloud/feature/ui/nativeui/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/ui/nativeui/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field final synthetic d:Lio/dcloud/feature/ui/nativeui/a;


# direct methods
.method public constructor <init>(Lio/dcloud/feature/ui/nativeui/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/a$c;->d:Lio/dcloud/feature/ui/nativeui/a;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p3, :cond_0

    const-string p1, "normal"

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/a$c;->b:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iput-object p3, p0, Lio/dcloud/feature/ui/nativeui/a$c;->b:Ljava/lang/String;

    :goto_0
    iput-object p2, p0, Lio/dcloud/feature/ui/nativeui/a$c;->a:Ljava/lang/String;

    iput-object p4, p0, Lio/dcloud/feature/ui/nativeui/a$c;->c:Ljava/lang/String;

    return-void
.end method
