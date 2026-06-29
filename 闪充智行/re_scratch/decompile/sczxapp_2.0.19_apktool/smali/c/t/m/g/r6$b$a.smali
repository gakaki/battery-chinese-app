.class public Lc/t/m/g/r6$b$a;
.super Landroid/telephony/TelephonyManager$CellInfoCallback;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/r6$b;->a(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/r6$b;


# direct methods
.method public constructor <init>(Lc/t/m/g/r6$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/r6$b$a;->a:Lc/t/m/g/r6$b;

    invoke-direct {p0}, Landroid/telephony/TelephonyManager$CellInfoCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCellInfo(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    .line 1
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_0

    const-string v0, "CellPrivcay"

    const-string v1, "requestCellInfoUpdate, onCellinfo callback"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lc/t/m/g/r6$b$a;->a:Lc/t/m/g/r6$b;

    iget-object v0, v0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->e(Lc/t/m/g/r6;)Lc/t/m/g/r6$b;

    move-result-object v0

    const/16 v1, 0x2715

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2, p1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z

    return-void
.end method
