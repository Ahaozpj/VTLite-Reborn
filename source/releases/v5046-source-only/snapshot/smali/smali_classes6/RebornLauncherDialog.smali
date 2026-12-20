.class public final LRebornLauncherDialog;
.super Ljava/lang/Object;
.source "RebornLauncherDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LRebornLauncherDialog$Confirm;,
        LRebornLauncherDialog$Cancel;
    }
.end annotation


# static fields
.field private static final KEYS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 18
    const-string v0, "standard"

    const-string v1, "vkontakte"

    const-string v2, "vt"

    const-string v3, "vtlite_legacy"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, LRebornLauncherDialog;->KEYS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 25
    sget-object v0, LB3;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    sget-object v0, LB3;->a:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_2c

    .line 27
    :cond_12
    :try_start_12
    invoke-static {p1, p2}, LB3;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "appname"

    invoke-interface {p0, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "selectedicon"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_29} :catch_2a

    return p0

    .line 29
    :catch_2a
    move-exception p0

    return v1

    .line 25
    :cond_2c
    :goto_2c
    return v1
.end method

.method static selectedLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 21
    sget-object v0, LRebornLauncherDialog;->KEYS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    return-object v3

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 22
    :cond_12
    const-string p0, "vt"

    return-object p0
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;)V
    .registers 11

    .line 32
    if-eqz p0, :cond_c3

    sget-object v0, LB3;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_c3

    .line 33
    :cond_c
    invoke-static {}, Lru/vtosters/hooks/other/Preferences;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 34
    const-string v1, "appname"

    const-string v2, "vt"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRebornLauncherDialog;->selectedLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 35
    new-instance v2, Landroid/widget/RadioGroup;

    invoke-direct {v2, p0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 36
    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v3}, Lru/vtosters/lite/utils/AndroidUtils;->dp2px(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v5}, Lru/vtosters/lite/utils/AndroidUtils;->dp2px(F)I

    move-result v5

    invoke-static {v3}, Lru/vtosters/lite/utils/AndroidUtils;->dp2px(F)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v3, v6}, Landroid/widget/RadioGroup;->setPadding(IIII)V

    .line 37
    const v3, 0x7f12151e

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "VTLite Reborn"

    const-string v5, "VTLite"

    const-string v7, "VK"

    filled-new-array {v4, v5, v7, v3}, [Ljava/lang/String;

    move-result-object v3

    .line 38
    const/4 v4, 0x0

    :goto_47
    sget-object v5, LRebornLauncherDialog;->KEYS:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_97

    .line 39
    new-instance v5, Landroid/widget/RadioButton;

    new-instance v7, Landroidx/appcompat/view/ContextThemeWrapper;

    const v8, 0x7f1303e6

    invoke-direct {v7, p0, v8}, Landroidx/appcompat/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v5, v7}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/RadioButton;->setId(I)V

    .line 41
    sget-object v7, LRebornLauncherDialog;->KEYS:[Ljava/lang/String;

    aget-object v7, v7, v4

    invoke-virtual {v5, v7}, Landroid/widget/RadioButton;->setTag(Ljava/lang/Object;)V

    .line 42
    invoke-static {v5}, Lru/vtosters/hooks/SwitchHook;->setCompoundButton(Landroid/widget/CompoundButton;)V

    .line 43
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v7}, Lru/vtosters/lite/utils/AndroidUtils;->dp2px(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v6, v7}, Landroid/widget/RadioButton;->setTextSize(IF)V

    .line 44
    invoke-static {}, Lru/vtosters/hooks/other/ThemesUtils;->getTextAttr()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 45
    aget-object v7, v3, v4

    invoke-virtual {v5, v7}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 46
    invoke-virtual {v2, v5}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 47
    sget-object v7, LRebornLauncherDialog;->KEYS:[Ljava/lang/String;

    aget-object v7, v7, v4

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_94

    invoke-virtual {v5}, Landroid/widget/RadioButton;->getId()I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/RadioGroup;->check(I)V

    .line 38
    :cond_94
    add-int/lit8 v4, v4, 0x1

    goto :goto_47

    .line 49
    :cond_97
    new-instance v1, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    invoke-direct {v1, p0}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 50
    const v3, 0x7f121520

    invoke-virtual {v1, v3}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->setTitle(I)Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    move-result-object v1

    .line 51
    invoke-virtual {v1, v2}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->setView(Landroid/view/View;)Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    move-result-object v1

    new-instance v3, LRebornLauncherDialog$Confirm;

    invoke-direct {v3, p0, v0, v2, p1}, LRebornLauncherDialog$Confirm;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/widget/RadioGroup;Ljava/lang/String;)V

    .line 52
    const p0, 0x7f1217c8

    invoke-virtual {v1, p0, v3}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    move-result-object p0

    new-instance p1, LRebornLauncherDialog$Cancel;

    invoke-direct {p1}, LRebornLauncherDialog$Cancel;-><init>()V

    .line 53
    const v0, 0x7f12018a

    invoke-virtual {p0, v0, p1}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    move-result-object p0

    .line 54
    invoke-virtual {p0}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 55
    return-void

    .line 32
    :cond_c3
    :goto_c3
    return-void
.end method
