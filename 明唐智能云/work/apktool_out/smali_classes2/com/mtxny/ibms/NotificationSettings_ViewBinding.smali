.class public Lcom/mtxny/ibms/NotificationSettings_ViewBinding;
.super Ljava/lang/Object;
.source "NotificationSettings_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/NotificationSettings;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/NotificationSettings;)V
    .locals 1

    .line 18
    invoke-virtual {p1}, Lcom/mtxny/ibms/NotificationSettings;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/NotificationSettings_ViewBinding;-><init>(Lcom/mtxny/ibms/NotificationSettings;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/NotificationSettings;Landroid/view/View;)V
    .locals 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/mtxny/ibms/NotificationSettings_ViewBinding;->target:Lcom/mtxny/ibms/NotificationSettings;

    .line 25
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0901e7

    const-string v2, "field \'tvNotificationsettings\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/mtxny/ibms/NotificationSettings;->tvNotificationsettings:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/mtxny/ibms/NotificationSettings_ViewBinding;->target:Lcom/mtxny/ibms/NotificationSettings;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 33
    iput-object v1, p0, Lcom/mtxny/ibms/NotificationSettings_ViewBinding;->target:Lcom/mtxny/ibms/NotificationSettings;

    .line 35
    iput-object v1, v0, Lcom/mtxny/ibms/NotificationSettings;->tvNotificationsettings:Landroid/widget/TextView;

    return-void

    .line 32
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
