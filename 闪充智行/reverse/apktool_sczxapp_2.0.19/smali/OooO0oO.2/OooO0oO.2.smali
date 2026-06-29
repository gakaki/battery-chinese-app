.class public final LOooO0oO/OooO0oO;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic OooO00o:LOooO0oO/OooO0oo;


# direct methods
.method public constructor <init>(LOooO0oO/OooO0oo;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Ljava/util/List;

    .line 1
    iget-object v0, p0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v0, v0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    new-instance v1, LOooO0oO/OooO0o;

    invoke-direct {v1, p0, p1}, LOooO0oO/OooO0o;-><init>(LOooO0oO/OooO0oO;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
