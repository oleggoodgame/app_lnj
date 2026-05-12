import 'package:app_lnj/features/profile/domain/domain_repository_profile.dart';
import 'package:app_lnj/features/shoho/domain/urepository/shosho_domain_urepository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SendMessageWomanOvulationUsecase {
  final ShoshoDomainUrepository shoshoRepository;
  final DomainRepositoryProfile profileRepository;

  SendMessageWomanOvulationUsecase({
    required this.shoshoRepository,
    required this.profileRepository,
  });

  Future<void> call(String message) async {
    final user = FirebaseAuth.instance.currentUser!;
    final profile = await profileRepository.getCurrentProfile(user);

    if (profile == null) {
      throw Exception("Profile not found");
    }

    await shoshoRepository.sendMessageWomanOvulation(
      message: message,
      uid: profile.id,
      email: profile.email,
      name: profile.name,
      surname: profile.surname,
    );
  }
}