.class public final Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field private final owner:Lru/vtosters/lite/ui/fragments/VTSettings;

.field private warning:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method private constructor <init>(Lru/vtosters/lite/ui/fragments/VTSettings;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->owner:Lru/vtosters/lite/ui/fragments/VTSettings;

    return-void
.end method

.method private activity()Landroidx/fragment/app/FragmentActivity;
    .registers 4

    iget-object v0, p0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->owner:Lru/vtosters/lite/ui/fragments/VTSettings;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isResumed()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isStateSaved()Z

    move-result v1

    if-nez v1, :cond_27

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_27

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_27

    return-object v0

    :cond_27
    const/4 v0, 0x0

    return-object v0
.end method

.method public static dismissFor(Lru/vtosters/lite/ui/fragments/VTSettings;)V
    .registers 4

    invoke-virtual {p0}, Lcom/vtosters/lite/general/fragments/MaterialPreferenceToolbarFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object v0

    if-eqz v0, :cond_26

    const-string v1, "reborn_experimental_settings"

    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Landroidx/preference/Preference;->getOnPreferenceClickListener()Landroidx/preference/Preference$OnPreferenceClickListener;

    move-result-object v0

    instance-of v1, v0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;

    if-eqz v1, :cond_26

    check-cast v0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;

    iget-object v1, v0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->owner:Lru/vtosters/lite/ui/fragments/VTSettings;

    if-ne v1, p0, :cond_26

    iget-object v1, v0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->warning:Landroidx/appcompat/app/AlertDialog;

    const/4 v2, 0x0

    iput-object v2, v0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->warning:Landroidx/appcompat/app/AlertDialog;

    if-eqz v1, :cond_26

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_26
    return-void
.end method

.method public static install(Lru/vtosters/lite/ui/fragments/VTSettings;)V
    .registers 7

    invoke-virtual {p0}, Lcom/vtosters/lite/general/fragments/MaterialPreferenceToolbarFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object v0

    if-eqz v0, :cond_3e

    const-string v1, "reborn_experimental_settings"

    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    if-nez v2, :cond_3e

    invoke-virtual {v0}, Landroidx/preference/PreferenceScreen;->getContext()Landroid/content/Context;

    move-result-object v4

    move-object v2, v4

    const v5, 0x7f08038e

    invoke-virtual {v4, v5}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_2d

    invoke-static {v2, v4}, Lorg/vtlite/reborn/experimental/ExperimentalIcon;->preferred(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-static {}, Lru/vtosters/hooks/other/ThemesUtils;->getAccentColor()I

    move-result v5

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v5, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_2d
    const-string v2, "\u0422\u0435\u0441\u0442\u043e\u0432\u044b\u0435 \u043c\u043e\u0434\u0438\u0444\u0438\u043a\u0430\u0446\u0438\u0438 Reborn"

    const-string v3, "\u042d\u043a\u0441\u043f\u0435\u0440\u0438\u043c\u0435\u043d\u0442\u0430\u043b\u044c\u043d\u044b\u0435 \u0444\u0443\u043d\u043a\u0446\u0438\u0438"

    new-instance v5, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;

    invoke-direct {v5, p0}, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;-><init>(Lru/vtosters/lite/ui/fragments/VTSettings;)V

    invoke-static/range {v0 .. v5}, LH2;->d(Landroidx/preference/PreferenceScreen;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroidx/preference/Preference$OnPreferenceClickListener;)Landroidx/preference/Preference;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroidx/preference/Preference;->setPersistent(Z)V

    :cond_3e
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->warning:Landroidx/appcompat/app/AlertDialog;

    if-eqz v0, :cond_1d

    if-ne p1, v0, :cond_1d

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_1d

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1d

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->warning:Landroidx/appcompat/app/AlertDialog;

    invoke-direct {p0}, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->activity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_1d

    const-class v1, Lorg/vtlite/reborn/experimental/ExperimentalSettingsFragment;

    invoke-static {v0, v1}, LF6;->y(Landroid/content/Context;Ljava/lang/Class;)V

    :cond_1d
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object v0, p0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->warning:Landroidx/appcompat/app/AlertDialog;

    if-ne v0, p1, :cond_7

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->warning:Landroidx/appcompat/app/AlertDialog;

    :cond_7
    return-void
.end method

.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 5

    invoke-direct {p0}, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->activity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_39

    iget-object v1, p0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->warning:Landroidx/appcompat/app/AlertDialog;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-nez v2, :cond_39

    :cond_10
    new-instance v1, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    invoke-direct {v1, v0}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u0422\u0435\u0441\u0442\u043e\u0432\u044b\u0435 \u043c\u043e\u0434\u0438\u0444\u0438\u043a\u0430\u0446\u0438\u0438 Reborn"

    invoke-virtual {v1, v0}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    const-string v0, "\u042d\u0442\u0438 \u043c\u043e\u0434\u0438\u0444\u0438\u043a\u0430\u0446\u0438\u0438 \u043d\u0430\u0445\u043e\u0434\u044f\u0442\u0441\u044f \u043d\u0430 \u0441\u0442\u0430\u0434\u0438\u0438 \u0442\u0435\u0441\u0442\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u044f. \u041e\u043d\u0438 \u043c\u043e\u0433\u0443\u0442 \u0441\u043e\u0432\u0441\u0435\u043c \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0442\u044c, \u0440\u0430\u0431\u043e\u0442\u0430\u0442\u044c \u0447\u0430\u0441\u0442\u0438\u0447\u043d\u043e \u0438\u043b\u0438 \u0443\u0436\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0442\u044c \u043d\u043e\u0440\u043c\u0430\u043b\u044c\u043d\u043e."

    invoke-virtual {v1, v0}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    const-string v0, "\u041f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c"

    invoke-virtual {v1, v0, p0}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    const-string v0, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;

    invoke-virtual {v1}, Lcom/vk/core/dialogs/alert/VkAlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iput-object v0, p0, Lorg/vtlite/reborn/experimental/ExperimentalSettingsEntry;->warning:Landroidx/appcompat/app/AlertDialog;

    :cond_39
    const/4 v0, 0x1

    return v0
.end method
