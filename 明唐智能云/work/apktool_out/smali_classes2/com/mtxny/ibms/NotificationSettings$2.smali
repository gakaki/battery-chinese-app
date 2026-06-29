.class Lcom/mtxny/ibms/NotificationSettings$2;
.super Ljava/lang/Object;
.source "NotificationSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/NotificationSettings;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/NotificationSettings;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/NotificationSettings;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mtxny/ibms/NotificationSettings$2;->this$0:Lcom/mtxny/ibms/NotificationSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 54
    iget-object p1, p0, Lcom/mtxny/ibms/NotificationSettings$2;->this$0:Lcom/mtxny/ibms/NotificationSettings;

    invoke-virtual {p1}, Lcom/mtxny/ibms/NotificationSettings;->finish()V

    return-void
.end method
