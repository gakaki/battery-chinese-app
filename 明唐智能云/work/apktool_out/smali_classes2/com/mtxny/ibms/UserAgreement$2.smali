.class Lcom/mtxny/ibms/UserAgreement$2;
.super Ljava/lang/Object;
.source "UserAgreement.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/UserAgreement;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/UserAgreement;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/UserAgreement;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/mtxny/ibms/UserAgreement$2;->this$0:Lcom/mtxny/ibms/UserAgreement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 31
    iget-object p1, p0, Lcom/mtxny/ibms/UserAgreement$2;->this$0:Lcom/mtxny/ibms/UserAgreement;

    invoke-virtual {p1}, Lcom/mtxny/ibms/UserAgreement;->finish()V

    return-void
.end method
