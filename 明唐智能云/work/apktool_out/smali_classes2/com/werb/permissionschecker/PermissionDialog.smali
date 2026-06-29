.class public Lcom/werb/permissionschecker/PermissionDialog;
.super Ljava/lang/Object;
.source "PermissionDialog.java"


# static fields
.field private static final PACKAGE_URL_SCHEME:Ljava/lang/String; = "package:"


# instance fields
.field private activity:Landroid/app/Activity;

.field private builder:Landroidx/appcompat/app/AlertDialog$Builder;

.field private message:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/werb/permissionschecker/PermissionDialog;->activity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$000(Lcom/werb/permissionschecker/PermissionDialog;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/werb/permissionschecker/PermissionDialog;->startAppSettings()V

    return-void
.end method

.method private getMessage()Ljava/lang/String;
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->message:Ljava/lang/String;

    invoke-static {v0}, Lcom/werb/permissionschecker/PermissionsUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->activity:Landroid/app/Activity;

    sget v1, Lcom/werb/permissionschecker/R$string;->check_info_message:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->message:Ljava/lang/String;

    return-object v0
.end method

.method private getTitle()Ljava/lang/String;
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/werb/permissionschecker/PermissionsUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->activity:Landroid/app/Activity;

    sget v1, Lcom/werb/permissionschecker/R$string;->check_info_title:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->title:Ljava/lang/String;

    return-object v0
.end method

.method private startAppSettings()V
    .locals 3

    .line 75
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/werb/permissionschecker/PermissionDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 77
    iget-object v1, p0, Lcom/werb/permissionschecker/PermissionDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 3

    .line 51
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/werb/permissionschecker/PermissionDialog;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    .line 52
    invoke-direct {p0}, Lcom/werb/permissionschecker/PermissionDialog;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 53
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/werb/permissionschecker/PermissionDialog;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 55
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/werb/permissionschecker/PermissionDialog;->activity:Landroid/app/Activity;

    sget v2, Lcom/werb/permissionschecker/R$string;->check_info_exit:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/werb/permissionschecker/PermissionDialog$1;

    invoke-direct {v2, p0}, Lcom/werb/permissionschecker/PermissionDialog$1;-><init>(Lcom/werb/permissionschecker/PermissionDialog;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 62
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/werb/permissionschecker/PermissionDialog;->activity:Landroid/app/Activity;

    sget v2, Lcom/werb/permissionschecker/R$string;->check_info_setting:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/werb/permissionschecker/PermissionDialog$2;

    invoke-direct {v2, p0}, Lcom/werb/permissionschecker/PermissionDialog$2;-><init>(Lcom/werb/permissionschecker/PermissionDialog;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/werb/permissionschecker/PermissionDialog;->message:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/werb/permissionschecker/PermissionDialog;->title:Ljava/lang/String;

    return-void
.end method

.method public show()V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionDialog;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
