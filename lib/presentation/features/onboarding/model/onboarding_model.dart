class OnboardingModel {
  final String title;
  final String description;
  final String image;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });
}

final List<OnboardingModel> onboardingListProvider = [
  OnboardingModel(
    title: 'Form a clan',
    description:
        'Add friends from any part of the world to join your clan to make contributions',
    image: 'assets/images/onboard_image_one.png',
  ),
  OnboardingModel(
    title: 'Contribute daily weekly or monthly',
    description: 'Agree with your clan when to contribute',
    image: 'assets/images/onboard_image_two.png',
  ),
  OnboardingModel(
    title: 'Get paid seamlessly when due',
    description:
        'Receive pooled clan funds directly into your account when its your turn',
    image: 'assets/images/onboard_image_three.png',
  ),
];
