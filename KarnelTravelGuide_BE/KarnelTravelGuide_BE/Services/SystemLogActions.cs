namespace KarnelTravelGuide_BE.Services
{
    /// <summary>Values stored in SystemLogs.action_type (VARCHAR(50)).</summary>
    public static class SystemLogActions
    {
        public const string UserRegister = "USER_REGISTER";
        public const string UserLogin = "USER_LOGIN";
        public const string UserLoginFailed = "USER_LOGIN_FAILED";
        public const string PasswordChange = "PASSWORD_CHANGE";
        public const string PasswordResetRequest = "PASSWORD_RESET_REQUEST";
        public const string PasswordReset = "PASSWORD_RESET";
        public const string UserLock = "USER_LOCK";
        public const string UserUnlock = "USER_UNLOCK";
        public const string PromotionCreate = "PROMOTION_CREATE";
        public const string PromotionUpdate = "PROMOTION_UPDATE";
        public const string PromotionDelete = "PROMOTION_DELETE";
        public const string DatabaseBackup = "DB_BACKUP";
        public const string DatabaseBackupFailed = "DB_BACKUP_FAILED";
    }
}
