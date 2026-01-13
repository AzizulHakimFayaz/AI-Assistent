import '../../app_imports.dart';

class LandingScreen extends ConsumerStatefulWidget {
  const LandingScreen({super.key});

  @override
  ConsumerState<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends ConsumerState<LandingScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSend() {
    final query = _searchController.text;
    if (query.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Type a question first")),
      );
      return;
    }
    // Unfocus keyboard
    FocusScope.of(context).unfocus();

    // RIVERPOD MIGRATION: ref.read instead of context.read
    ref.read(landingControllerProvider.notifier).generateResponse(query);
  }

  @override
  Widget build(BuildContext context) {
    // RIVERPOD MIGRATION: ref.watch
    final landingState = ref.watch(landingControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              // Header Section
              const Text(
                "Jiji",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blackText,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Your AI Friend",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.blackLight,
                ),
              ),
              const SizedBox(height: 24),

              // Avatar
              Container(
                height: 250, // Increased height for half-body look
                decoration: const BoxDecoration(
                    // No background color or shape, assuming transparent PNG
                    ),
                child: Image.asset(
                  'assets/agent_background_remove.png',
                  fit: BoxFit.contain,
                  alignment: Alignment.bottomCenter,
                ),
              ),

              // Search Input
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: AppColors.greyText),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: const InputDecoration(
                          hintText: "Write Here....",
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.black38),
                        ),
                        onSubmitted: (_) => _handleSend(),
                      ),
                    ),
                    IconButton(
                      icon: landingState.state == LandingState.loading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.send, color: AppColors.teal),
                      onPressed: landingState.state == LandingState.loading
                          ? null
                          : _handleSend,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Response Section
              if (landingState.state == LandingState.error)
                Text(
                  landingState.errorMessage ?? "Error occurred",
                  style: const TextStyle(color: AppColors.red),
                )
              else if (landingState.state == LandingState.success &&
                  landingState.response != null)
                ResponseCardWidget(response: landingState.response!)
              else
                const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
