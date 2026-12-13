import '../../view_models/account_view_model.dart';
import '../../view_models/add_account_view_model.dart';
import '../../view_models/app_bootstrap_view_model.dart';
import '../../view_models/auth_view_model.dart';
import '../../view_models/category_view_model.dart';
import '../../view_models/dashboard_view_model.dart';
import '../../view_models/onboarding_view_model.dart';
import '../../view_models/graphiques_view_model.dart';
import '../../view_models/reminder_view_model.dart';
import '../../view_models/settings_view_model.dart';
import '../../view_models/transaction_view_model.dart';
import '../../view_models/transfer_view_model.dart';
import '../../models/app_database.dart';
import '../../models/repositories/account_repository.dart';
import '../../models/repositories/bootstrap_repository.dart';
import '../../models/repositories/category_repository.dart';
import '../../models/repositories/financial_entry_repository.dart';
import '../../models/repositories/onboarding_repository.dart';
import '../../models/repositories/reminder_repository.dart';
import '../../models/repositories/transfer_repository.dart';
import '../../services/connectivity/connectivity_service.dart';
import '../../services/local/local_database_service.dart';
import '../../services/sync/sync_service.dart';
import '../../services/supabase/supabase_auth_service.dart';
import '../../services/supabase/supabase_data_service.dart';

class AppDependencies {
  AppDependencies({
    required this.database,
    required this.localDatabaseService,
    required this.authService,
    required this.dataService,
    required this.connectivityService,
    required this.syncService,
    required this.bootstrapRepository,
    required this.accountRepository,
    required this.categoryRepository,
    required this.financialEntryRepository,
    required this.onboardingRepository,
    required this.reminderRepository,
    required this.transferRepository,
    required this.appBootstrapViewModel,
    required this.authViewModel,
    required this.dashboardViewModel,
    required this.transactionViewModel,
    required this.accountViewModel,
    required this.categoryViewModel,
    required this.onboardingViewModel,
    required this.reminderViewModel,
    required this.transferViewModel,
    required this.graphiquesViewModel,
    required this.settingsViewModel,
  });

  final AppDatabase database;
  final LocalDatabaseService localDatabaseService;
  final SupabaseAuthService authService;
  final SupabaseDataService dataService;
  final ConnectivityService connectivityService;
  final SyncService syncService;
  final BootstrapRepository bootstrapRepository;
  final AccountRepository accountRepository;
  final CategoryRepository categoryRepository;
  final FinancialEntryRepository financialEntryRepository;
  final OnboardingRepository onboardingRepository;
  final ReminderRepository reminderRepository;
  final TransferRepository transferRepository;
  final AppBootstrapViewModel appBootstrapViewModel;
  final AuthViewModel authViewModel;
  final DashboardViewModel dashboardViewModel;
  final TransactionViewModel transactionViewModel;
  final AccountViewModel accountViewModel;
  final CategoryViewModel categoryViewModel;
  final OnboardingViewModel onboardingViewModel;
  final ReminderViewModel reminderViewModel;
  final TransferViewModel transferViewModel;
  final GraphiquesViewModel graphiquesViewModel;
  final SettingsViewModel settingsViewModel;

  /// Creates a fresh view model for the add-account screen, which owns and
  /// disposes it.
  AddAccountViewModel createAddAccountViewModel() {
    return AddAccountViewModel(
      authService: authService,
      accountRepository: accountRepository,
    );
  }
}
