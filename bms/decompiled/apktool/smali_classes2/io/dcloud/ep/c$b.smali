.class Lio/dcloud/ep/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/ep/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field public static final a:Lio/dcloud/ep/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lio/dcloud/ep/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/dcloud/ep/c;-><init>(Lio/dcloud/ep/c$a;)V

    sput-object v0, Lio/dcloud/ep/c$b;->a:Lio/dcloud/ep/c;

    return-void
.end method
